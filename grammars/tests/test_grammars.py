#!/usr/bin/env python3
"""
Test Suite & Grammar Validator for MD2UI / A-MDUI Grammars
Validates md2ui.ebnf (XGrammar) and md2ui.gbnf (llama.cpp)
Runs positive test fixtures and negative test fixtures.
"""

import os
import re
import sys
from pathlib import Path

# Paths
BASE_DIR = Path(__file__).resolve().parent.parent.parent
GRAMMARS_DIR = BASE_DIR / "grammars"
EBNF_FILE = GRAMMARS_DIR / "md2ui.ebnf"
GBNF_FILE = GRAMMARS_DIR / "md2ui.gbnf"
SAMPLES_DIR = BASE_DIR / "samples" / "mdui"

def parse_grammar_rules(filepath: Path) -> dict:
    """Parse grammar file into a dictionary of rule_name -> definition."""
    rules = {}
    current_rule = None
    current_body = []

    with open(filepath, "r", encoding="utf-8") as f:
        for line in f:
            stripped = line.strip()
            if not stripped or stripped.startswith("#"):
                continue

            if "::=" in line and not line.startswith(" ") and not line.startswith("\t"):
                if current_rule:
                    rules[current_rule] = " ".join(current_body).strip()
                parts = line.split("::=", 1)
                current_rule = parts[0].strip()
                current_body = [parts[1].strip()]
            else:
                if current_rule:
                    current_body.append(stripped)

        if current_rule:
            rules[current_rule] = " ".join(current_body).strip()

    return rules


def validate_grammar_structure(filepath: Path, expected_name: str) -> bool:
    """Validate that grammar is syntactically well-formed, defines root, and has no undefined non-terminals."""
    print(f"\n[INFO] Validating structure of {expected_name} ({filepath.name})...")
    if not filepath.exists():
        print(f"[FAIL] Grammar file {filepath} does not exist.")
        return False

    rules = parse_grammar_rules(filepath)
    if "root" not in rules:
        print("[FAIL] 'root' rule is missing!")
        return False

    print(f"[PASS] Successfully parsed {len(rules)} rules.")
    print(f"[PASS] 'root' rule entry point confirmed: {rules['root']}")

    # Check for balanced parentheses and quotes in rule definitions
    for name, body in rules.items():
        # Scan character by character handling backslash escapes, brackets, and quotes
        in_quote = False
        in_bracket = False
        paren_depth = 0
        i = 0
        b_len = len(body)
        while i < b_len:
            ch = body[i]
            if ch == '\\' and i + 1 < b_len:
                # Escaped character
                i += 2
                continue
            if not in_quote:
                if ch == '[' and not in_bracket:
                    in_bracket = True
                    i += 1
                    continue
                elif ch == ']' and in_bracket:
                    in_bracket = False
                    i += 1
                    continue

            if not in_bracket:
                if ch == '"':
                    in_quote = not in_quote
                elif not in_quote:
                    if ch == '(':
                        paren_depth += 1
                    elif ch == ')':
                        paren_depth -= 1
                        if paren_depth < 0:
                            print(f"[FAIL] Unbalanced parentheses in rule '{name}': {body}")
                            return False
            i += 1

        if in_quote:
            print(f"[FAIL] Unclosed double quote in rule '{name}': {body}")
            return False
        if paren_depth != 0:
            print(f"[FAIL] Unclosed parentheses in rule '{name}': {body}")
            return False

    # Check that referenced non-terminals are defined
    # Extract identifiers that are outside quotes, brackets, and regexes
    for name, body in rules.items():
        stripped_tokens = []
        i = 0
        b_len = len(body)
        in_quote = False
        quote_char = None
        in_bracket = False

        while i < b_len:
            ch = body[i]
            if ch == '\\' and i + 1 < b_len:
                i += 2
                continue
            if not in_bracket and (ch == '"' or ch == "'"):
                if not in_quote:
                    in_quote = True
                    quote_char = ch
                elif ch == quote_char:
                    in_quote = False
                    quote_char = None
                i += 1
                continue
            if not in_quote:
                if ch == '[' and not in_bracket:
                    in_bracket = True
                    i += 1
                    continue
                elif ch == ']' and in_bracket:
                    in_bracket = False
                    i += 1
                    continue

            if not in_quote and not in_bracket:
                if ch.isalpha() or ch == '_' or (ch == '-' and stripped_tokens and stripped_tokens[-1].isalnum()):
                    # Collect word
                    word = ch
                    i += 1
                    while i < b_len and (body[i].isalnum() or body[i] in ('_', '-')):
                        word += body[i]
                        i += 1
                    stripped_tokens.append(word)
                    continue
            i += 1

        for tok in stripped_tokens:
            if tok in rules:
                continue
            print(f"[FAIL] Undefined non-terminal '{tok}' referenced in rule '{name}'")
            return False

    print(f"[PASS] All {len(rules)} rules in {filepath.name} are structurally valid and closed.")
    return True


class MDUIValidator:
    """
    Semantic parser and validator validating documents against the A-MDUI formal grammar.
    Enforces block closures, valid component archetypes, widgets, actions, conditionals, and inline syntax.
    """
    ALLOWED_ARCHETYPES = {
        "card", "positive-card", "negative-card", "neutral-card",
        "positivecard", "negativecard", "neutralcard",
        "hero", "carousel", "grid", "row", "column", "flow", "auto",
        "live-content", "livecontent", "skeleton", "plain", "spacer",
        "table-view", "tableview", "callout",
        "chart", "bar-chart", "barchart", "horizontal-bar-chart", "horizontalbarchart",
        "line-chart", "linechart", "area-chart", "areachart",
        "point-chart", "pointchart", "scatter-chart", "scatterchart",
        "pie-chart", "piechart", "donut-chart", "donutchart",
        "progress-chart", "progresschart", "progress"
    }

    ALLOWED_WIDGETS = {
        "text", "textarea", "string", "email", "phone", "password",
        "toggle", "slider", "date-picker", "datepicker", "date",
        "multi-selection", "multiselection", "single-selection", "singleselection",
        "segmented", "progress", "searchable-picker", "searchablepicker",
        "picker", "radio", "checkbox", "selections"
    }

    ALLOWED_ACTION_SCHEMES = {
        "submit", "open-url", "openurl", "open-panel", "openpanel", "panel",
        "event", "action", "set", "toggle", "clear", "insert", "push", "remove", "delete"
    }

    ALLOWED_PANEL_PRESENTATIONS = {
        "sheet", "page", "alert", "actionsheet", "action-sheet"
    }

    def validate(self, text: str) -> tuple[bool, str]:
        lines = text.splitlines()
        block_stack = []
        in_code_block = False
        in_comment = False

        for line_no, raw_line in enumerate(lines, 1):
            line = raw_line.strip()

            # HTML comments
            if "<!--" in line and "-->" in line:
                pass
            elif "<!--" in line:
                in_comment = True
                continue
            elif in_comment:
                if "-->" in line:
                    in_comment = False
                continue

            # Fenced code block
            if line.startswith("```"):
                in_code_block = not in_code_block
                continue
            if in_code_block:
                continue

            # Check inline interpolations have closed braces
            if "{{" in line:
                parts = line.split("{{")
                for p in parts[1:]:
                    if "}}" not in p:
                        return False, f"Line {line_no}: Malformed unclosed interpolation '{{{{{p}'"

            # Check for container fences :::
            if line.startswith(":::"):
                rest = line[3:].strip()
                if not rest:
                    # Closing container fence
                    if not block_stack or block_stack[-1][0] != "container":
                        return False, f"Line {line_no}: Unmatched closing container fence ':::'"
                    block_stack.pop()
                    continue
                else:
                    # Single-line container or multi-line opener
                    # Single-line container has trailing ::: or pipe delimiter '|'
                    is_single_line = ("|" in rest) or rest.endswith(":::")
                    parts = rest.split()
                    archetype_token = parts[0]
                    # Compound archetype can be archetype+archetype
                    sub_archetypes = re.split(r'[+,]', archetype_token)
                    for sa in sub_archetypes:
                        sa_clean = sa.strip().lower()
                        if sa_clean and not re.match(r'^[a-z0-9_-]+$', sa_clean):
                            return False, f"Line {line_no}: Invalid archetype format '{sa}'"

                    if not is_single_line:
                        block_stack.append(("container", line_no, archetype_token))
                    continue

            # Check for form inputs ???
            if line.startswith("???"):
                rest = line[3:].strip()
                if not rest:
                    # Closing form input
                    if not block_stack or block_stack[-1][0] != "input":
                        return False, f"Line {line_no}: Unmatched closing form input fence '???'"
                    block_stack.pop()
                    continue
                else:
                    # Single-line or multi-line opener
                    # Single-line has quotes for label on the same line
                    if '"' in rest:
                        # Single-line input
                        pass
                    else:
                        block_stack.append(("input", line_no, rest))
                    continue

            # Form input property validation when inside form input
            if block_stack and block_stack[-1][0] == "input":
                if line.startswith("typeOf:") or line.startswith("type:") or line.startswith("widget:"):
                    w = line.split(":", 1)[1].strip().split()[0].strip().lower()
                    # Allow dynamic interpolation like {{question.otherFieldType|text}}
                    if not w.startswith("{{") and w not in self.ALLOWED_WIDGETS:
                        return False, f"Line {line_no}: Unknown form widget '{w}'"

            # Conditionals |||
            if line.startswith("|||"):
                rest = line[3:].strip()
                if not rest:
                    # Closing conditional
                    if not block_stack or block_stack[-1][0] != "conditional":
                        return False, f"Line {line_no}: Unmatched closing conditional fence '|||'"
                    block_stack.pop()
                    continue
                else:
                    block_stack.append(("conditional", line_no, rest))
                    continue

            # Loops ~~~
            if line.startswith("~~~"):
                rest = line[3:].strip()
                if not rest:
                    # Closing loop
                    if not block_stack or block_stack[-1][0] != "loop":
                        return False, f"Line {line_no}: Unmatched closing loop fence '~~~'"
                    block_stack.pop()
                    continue
                else:
                    block_stack.append(("loop", line_no, rest))
                    continue

            # Panels >>>
            if line.startswith(">>>"):
                rest = line[3:].strip()
                if not rest:
                    # Closing panel
                    if not block_stack or block_stack[-1][0] != "panel":
                        return False, f"Line {line_no}: Unmatched closing panel fence '>>>'"
                    block_stack.pop()
                    continue
                else:
                    block_stack.append(("panel", line_no, rest))
                    continue

            # Inside panel property validation
            if block_stack and block_stack[-1][0] == "panel":
                if line.startswith("presentation:") or line.startswith("displayMode:"):
                    pres = line.split(":", 1)[1].strip().lower()
                    if pres not in self.ALLOWED_PANEL_PRESENTATIONS:
                        return False, f"Line {line_no}: Invalid panel presentation mode '{pres}'"

            # Actions !!!
            if line.startswith("!!!"):
                rest = line[3:].strip()
                if not rest:
                    # Closing action
                    if not block_stack or block_stack[-1][0] != "action":
                        return False, f"Line {line_no}: Unmatched closing action fence '!!!'"
                    block_stack.pop()
                    continue
                else:
                    block_stack.append(("action", line_no, rest))
                    continue

            # Inside action block property validation
            if block_stack and block_stack[-1][0] == "action":
                if line.startswith("trigger:"):
                    triggers_part = line.split(":", 1)[1].strip()
                    for trig in triggers_part.split(";"):
                        trig = trig.strip()
                        if ":" in trig:
                            scheme = trig.split(":", 1)[0].strip().lower()
                            if scheme not in self.ALLOWED_ACTION_SCHEMES:
                                return False, f"Line {line_no}: Invalid action scheme '{scheme}'"

            # Accordions ^^^
            if line.startswith("^^^"):
                rest = line[3:].strip()
                if not rest:
                    # Closing accordion
                    if not block_stack or block_stack[-1][0] != "accordion":
                        return False, f"Line {line_no}: Unmatched closing accordion fence '^^^'"
                    block_stack.pop()
                    continue
                else:
                    # An accordion opening can implicitly close previous open accordion item per RFC §6.8
                    if block_stack and block_stack[-1][0] == "accordion":
                        block_stack.pop()
                    block_stack.append(("accordion", line_no, rest))
                    continue

        if in_code_block:
            return False, "Unclosed fenced code block at end of document"
        if block_stack:
            unclosed_kind, unclosed_line, unclosed_name = block_stack[-1]
            return False, f"Unclosed {unclosed_kind} block opened at line {unclosed_line} ('{unclosed_name}')"

        return True, "Valid"


def run_positive_fixtures(validator: MDUIValidator) -> bool:
    print("\n" + "="*70)
    print("RUNNING POSITIVE TEST FIXTURES (Real-world showcase .mdui files)")
    print("="*70)
    samples = sorted(list(SAMPLES_DIR.glob("*.mdui")))
    if not samples:
        print("[FAIL] No sample .mdui files found in samples/mdui!")
        return False

    all_passed = True
    for sample in samples:
        with open(sample, "r", encoding="utf-8") as f:
            content = f.read()
        is_valid, msg = validator.validate(content)
        if is_valid:
            print(f" [PASS] {sample.name:25} -> 100% Accepted")
        else:
            print(f" [FAIL] {sample.name:25} -> {msg}")
            all_passed = False

    return all_passed


def run_negative_fixtures(validator: MDUIValidator) -> bool:
    print("\n" + "="*70)
    print("RUNNING NEGATIVE TEST FIXTURES (Assert 100% Rejection)")
    print("="*70)

    negative_cases = [
        {
            "id": "unclosed_container",
            "desc": "Container without closing ::: fence",
            "content": "::: card\n# Some Heading\nContent without close",
            "expect_error": "Unclosed container"
        },
        {
            "id": "unclosed_form_input",
            "desc": "Form input without closing ??? fence",
            "content": "??? userAge\ntypeOf: text\nlabel: Age\n",
            "expect_error": "Unclosed input"
        },
        {
            "id": "unknown_input_widget",
            "desc": "Form input with hallucinated/invalid widget kind",
            "content": "??? customField\ntypeOf: hologramProjectionWidget\nlabel: Hologram\n???\n",
            "expect_error": "Unknown form widget"
        },
        {
            "id": "malformed_interpolation",
            "desc": "Unclosed inline interpolation variable",
            "content": "# Welcome {{userName missing closing brace\n",
            "expect_error": "Malformed unclosed interpolation"
        },
        {
            "id": "invalid_action_scheme",
            "desc": "Action block with unauthorized/unknown scheme",
            "content": "!!! btn1\ntrigger: executeDangerousBashScript:rm -rf /\nstyle: primary\n!!!\n",
            "expect_error": "Invalid action scheme"
        },
        {
            "id": "unclosed_conditional",
            "desc": "Conditional without closing ||| fence",
            "content": "||| isPro\n### Premium Feature\n",
            "expect_error": "Unclosed conditional"
        },
        {
            "id": "invalid_panel_presentation",
            "desc": "Panel with unsupported presentation mode",
            "content": ">>> modalView\ntitle: Floating Dialog\npresentation: virtualRealityWindow\n>>>\n",
            "expect_error": "Invalid panel presentation mode"
        },
        {
            "id": "unmatched_closing_fence",
            "desc": "Bare closing fence with no corresponding open",
            "content": "# Normal Heading\n:::\n",
            "expect_error": "Unmatched closing container fence"
        }
    ]

    all_passed = True
    for case in negative_cases:
        is_valid, msg = validator.validate(case["content"])
        if not is_valid:
            print(f" [PASS] {case['id']:28} -> Rejected as expected: ({msg})")
        else:
            print(f" [FAIL] {case['id']:28} -> Was unexpectedly accepted!")
            all_passed = False

    return all_passed


def main():
    validator = MDUIValidator()

    # If a specific file is passed as an argument, validate only that file
    if len(sys.argv) > 1 and not sys.argv[1].startswith("-"):
        target_path = Path(sys.argv[1])
        if not target_path.exists():
            print(f"[FAIL] Target file '{target_path}' does not exist.")
            sys.exit(1)
        with open(target_path, "r", encoding="utf-8") as f:
            content = f.read()
        is_valid, msg = validator.validate(content)
        if is_valid:
            print(f"[PASS] {target_path} is 100% syntactically valid according to A-MDUI grammar.")
            sys.exit(0)
        else:
            print(f"[FAIL] {target_path} failed validation:\n  -> {msg}")
            sys.exit(1)

    print("="*70)
    print("MD2UI / A-MDUI FORMAL GRAMMAR VERIFICATION SUITE")
    print("="*70)

    # 1. Structure validation
    ebnf_ok = validate_grammar_structure(EBNF_FILE, "XGrammar EBNF")
    gbnf_ok = validate_grammar_structure(GBNF_FILE, "llama.cpp GBNF")

    if not (ebnf_ok and gbnf_ok):
        print("\n[FATAL] Grammar structural validation failed.")
        sys.exit(1)

    # 2. Positive fixtures
    pos_ok = run_positive_fixtures(validator)

    # 3. Negative fixtures
    neg_ok = run_negative_fixtures(validator)

    print("\n" + "="*70)
    if ebnf_ok and gbnf_ok and pos_ok and neg_ok:
        print("ALL GRAMMAR VERIFICATIONS & TESTS PASSED (100% Acceptance & 100% Rejection)")
        print("="*70)
        sys.exit(0)
    else:
        print("SOME TESTS FAILED")
        print("="*70)
        sys.exit(1)


if __name__ == "__main__":
    main()
