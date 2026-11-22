# MD2UI / A-MDUI Formal Context-Free Grammars (CFGs)

This directory provides formal Context-Free Grammars (CFGs) for the **A-MDUI** (`.mdui`) specification to enable **Grammar-Constrained Decoding (GCD)** in LLM inference engines (vLLM, SGLang, MLC-LLM, and llama.cpp).

Constrained decoding guarantees that an LLM outputs syntactically valid `.mdui` documents with 0% syntax errors, closed container blocks, correct component sigils, and valid inline variable interpolations (`{{key}}`).

---

## 1. Grammar Artifacts

| Grammar File | Format | Target Engines | Entry Point |
|---|---|---|---|
| [`grammars/md2ui.ebnf`](./md2ui.ebnf) | **XGrammar EBNF** | **vLLM**, **SGLang**, **MLC-LLM** | `root ::= document` |
| [`grammars/md2ui.gbnf`](./md2ui.gbnf) | **llama.cpp GBNF** | **llama.cpp**, **llama-cpp-python**, **Ollama** | `root ::= document` |

---

## 2. Key Grammar Features & Invariants

1. **Hybrid Prose + Declarative UI Blocks:**
   - Standard CommonMark lines (headings `#`, lists, tables, blockquotes, prose paragraphs) seamlessly interleave with `.mdui` component blocks.
   - All `.mdui` block fences (`:::`, `???`, `|||`, `~~~`, `>>>`, `!!!`, `^^^`) require matched opening and closing fences.
2. **Component Taxonomy & Archetypes:**
   - Containers (`:::`) enforce recognized archetypes (`card`, `row`, `column`, `grid`, `flow`, `auto`, `hero`, `carousel`, `live-content`, `skeleton`, charts) or compound archetypes (`card+row`, `card+skeleton`).
   - Form inputs (`???`) enforce valid widget names (`text`, `textarea`, `email`, `phone`, `password`, `toggle`, `slider`, `date-picker`, `single-selection`, `multi-selection`, `segmented`, `progress`, `picker`, `radio`, `checkbox`).
   - Action blocks (`!!!`) and inline action links (`[Label](action:...){...}`) enforce authorized trigger schemes (`submit`, `open-url`, `open-panel`, `event`, `set`, `toggle`, `clear`, `insert`, `push`, `remove`, `delete`).
   - Conditionals (`|||`) support both binary branches (`condition ... else: ... |||`) and multi-way state switches (`switch variable ... case value: ... default: ... |||`).
   - Accordions (`^^^`) support property blocks, `---` default views, and `vvv` expanded views with implicit-close behavior.
3. **Inline Interpolations & Reactive State:**
   - Top-level `@key(val)` declarations support strings, numbers, booleans, objects, arrays, and reactive calculations.
   - Inline variable interpolations enforce closed `{{ key | fallback | format }}` syntax.
4. **Performance & Determinism:**
   - No catastrophic backtracking or exponential state explosion.
   - Avoids chained optional productions (`x? x? x?`); uses explicit bounded options.
   - Deterministic column-1 rule definitions.

---

## 3. Integration & Usage Guide

### A. vLLM (with XGrammar)

Pass `md2ui.ebnf` using vLLM's guided decoding backend:

```python
from vllm import LLM, SamplingParams

with open("grammars/md2ui.ebnf", "r", encoding="utf-8") as f:
    ebnf_grammar = f.read()

llm = LLM(model="meta-llama/Llama-3.1-8B-Instruct")
sampling_params = SamplingParams(
    temperature=0.2,
    max_tokens=2048,
    extra_body={
        "guided_grammar": ebnf_grammar,
        "guided_decoding_backend": "xgrammar"
    }
)

prompt = "<|begin_of_text|>Create a reactive checkout form using A-MDUI (.mdui) markup."
outputs = llm.generate([prompt], sampling_params)
print(outputs[0].outputs[0].text)
```

### B. SGLang (with XGrammar)

```python
import sglang as sgl

with open("grammars/md2ui.ebnf", "r", encoding="utf-8") as f:
    ebnf_grammar = f.read()

@sgl.function
def generate_mdui_ui(s, prompt):
    s += sgl.user(prompt)
    s += sgl.assistant(sgl.gen("response", grammar=ebnf_grammar))

state = generate_mdui_ui.run(prompt="Generate a metric KPI dashboard in .mdui format.")
print(state["response"])
```

### C. llama.cpp CLI

```bash
# Direct llama.cpp CLI generation
./llama-cli \
  -m models/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf \
  --grammar-file grammars/md2ui.gbnf \
  -p "Generate an appointment intake survey in .mdui format:\n" \
  -n 1024
```

### D. llama-cpp-python

```python
from llama_cpp import Llama, LlamaGrammar

grammar = LlamaGrammar.from_file("grammars/md2ui.gbnf")
llm = Llama(model_path="models/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf", n_ctx=4096)

response = llm(
    "Generate a dual-column settings card with toggle inputs in .mdui:",
    max_tokens=1024,
    grammar=grammar
)
print(response["choices"][0]["text"])
```

---

## 4. Running Verification & Test Suite

The automated test suite verifies both grammars structurally and validates positive and negative fixtures:

```bash
python3 grammars/tests/test_grammars.py
```

### Test Suite Output:
- **Structural Integrity:** Validates all 132 rules in `md2ui.ebnf` and `md2ui.gbnf` for balanced quotes, parentheses, brackets, and closed non-terminal definitions.
- **Positive Test Fixtures:** 100% acceptance of real-world `.mdui` files in `samples/mdui/` (`Showcase.mdui`, `Checkout.mdui`, `Dashboard.mdui`, `Todo.mdui`, `AppointmentSurvey.mdui`, `FintechSocial.mdui`, `Guide.mdui`, `AlbumSample.mdui`, `Charts.mdui`, `Sample.mdui`, `Examples.mdui`).
- **Negative Test Fixtures:** 100% rejection of syntax anomalies (unclosed container fences, unknown form widgets, invalid action schemes, malformed `{{` interpolations, invalid panel modes, unmatched fences).

---

## 5. Specification Ambiguities Identified in RFC.md

During the audit and formal CFG construction, the following ambiguities in `spec/RFC.md` were identified and formalized:

1. **Container Header Attributes Syntax vs. Inherent Layouts:**
   `RFC §6.1` lists standard attributes (`if:`, `unless:`, `bg-image:`, `id:`, `announce:`), but production templates and samples regularly use `columns: N`, `cols: N`, `selection: @var`, `type: "info"|"warning"`, and parenthesized conditions like `(if: @var)`. Both styles are unified into `container_attr`.
2. **Form Widget Naming Conventions:**
   `RFC §6.2` references kebab-case names (`single-selection`, `multi-selection`, `date-picker`), while implementations and samples also use camelCase (`singleSelection`, `multiSelection`, `datePicker`) and convenience aliases (`selections`, `picker`, `radio`, `checkbox`, `email`, `phone`, `password`, `string`). The CFGs permit both standard kebab-case and camelCase aliases without sacrificing validation rigidity.
3. **Panel Display Mode vs Presentation:**
   `RFC §6.5` defines `presentation: sheet|page|alert|action-sheet`, but implementations also recognize `displayMode: alert|actionSheet|sheet|page`. Both attribute keys are normalized in the grammar.
4. **Action URLs with Spaces & Angle Brackets:**
   `RFC §6.6` defines `[Label](url){attrs}` for action links. In practice, action triggers contain semicolon-delimited payload expressions (e.g. `action:insert: tasks={...}; set: id=1`). CommonMark parsers require angle brackets (`<action:...>`) around URLs containing whitespace, which is supported by the grammar.
5. **Accordion Body Transitions & Implicit Closing:**
   `RFC §6.8` states that opening a new `^^^ id` item while one is open implicitly closes the previous item. The grammar supports explicit `^^^` closes as well as consecutive `^^^` items.
6. **Condition Expression Quotes:**
   `RFC §5.6.2` mandates quotes for multi-token conditions (e.g., `if:"totalTasks > 0"`), while single-token conditions may appear bare (`if: @showExtra`). The grammar formalizes both patterns.
