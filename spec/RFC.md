# A-MDUI Specification

**Status of this Document**

This document is a Draft Specification outline for A-MDUI, a markup dialect for declarative, reactive UI documents. It defines the dialect's abstract syntax tree (AST), parser conformance requirements, and the normative grammar for each component, independent of any host programming language or rendering framework. This document is self-contained: it does not depend on, and should be read without reference to, any particular implementation's source tree, architecture notes, or installation instructions — no implementation language, symbol name, or codebase is referenced anywhere in this specification. An implementation in any language that satisfies §§1–10 is conforming.

## Abstract

A-MDUI ("Application Markdown UI") is a superset of a CommonMark-like Markdown dialect that adds declarative UI components (containers, forms, actions, conditionals, loops, panels, charts) and a reactive state model. A conforming implementation parses source text in a single pass into a two-layer abstract syntax tree and renders it through a style-resolution stage that MAY target any UI framework. This document specifies the lexical structure, AST node shapes, parser conformance requirements, and the grammar of each syntactic construct ("component") in the dialect, using language- and framework-neutral notation throughout.

## Table of Contents

1. Introduction
   - 1.1 Scope
   - 1.2 Design Goals
   - 1.3 Terminology & Conformance Language
   - 1.4 Relationship to CommonMark
   - 1.5 Document Identity, Dialect Names & File Associations
   - 1.6 Ecosystem Tooling & The md2ui CLI
2. Document Processing Model
3. Lexical Structure
4. Abstract Syntax Tree (A-MDUI AST)
5. Parser Architecture & Conformance
6. Component Syntax (Normative Grammar)
7. Validation & Rule Expression Grammar
8. Reactive State & Action Model
9. Security & Interoperability Considerations
10. Extensibility
Appendix A. Sigil Reference Table
Appendix B. Conformance Checklist
Appendix C. Built-in Style & Function Reference (Non-Normative)

---

## 1. Introduction

### 1.1 Scope

This specification covers:
- The **lexical/line grammar** source text is tokenized into.
- The **AST node model**, in two layers: a parse-time tree (§4.2) that is structurally faithful to the source, and a render-time classification (§4.3) resolved from it plus ambient styling context.
- **Parser conformance**: what a conforming implementation of the line/inline dispatch pipeline MUST, SHOULD, and MAY do.
- The **normative syntax** of every block- and inline-level component the dialect defines.
- The **validation rule expression grammar** and the **reactive state/action model** that give components their dynamic behavior.

It does NOT cover: visual styling defaults (color/font/size tokens), rendering internals beyond what conformance requires, or host-application integration patterns beyond the wire contract of events and state.

This specification is **language-agnostic**: AST nodes are described as abstract data types (sum types / tagged unions), not as declarations in any specific programming language. A conforming implementation MAY represent these shapes however is idiomatic in its implementation language (classes, structs, enums with associated data, tagged records, etc.), provided the described fields, cases, and invariants are preserved.

### 1.2 Design Goals

1. **Markdown-superset compatibility** — any valid CommonMark-like document SHOULD parse as a document with no components, falling back to plain prose rendering.
2. **Single-pass, streaming parse** — a conforming parser MUST NOT require lookahead beyond the current fence's matching close; components are recognized line-by-line via an ordered dispatch to component handlers (§5).
3. **Declarative reactivity** — state changes (variable declarations, state-mutating actions, array mutations) MUST deterministically re-evaluate conditionals, loops, and validation without additional authoring.
4. **No silent swallowing** — a construct that fails to parse as its intended component MUST fall through to the next-most-general handler (ultimately: plain prose text) rather than being dropped. (See known exception, §5.6.)
5. **Rendering-target independence** — nothing in the AST or grammar MAY presuppose a specific UI framework; the style-resolution stage (§2) is the sole boundary where framework-specific rendering occurs, and it is out of scope for this document.

### 1.3 Terminology & Conformance Language

The key words **MUST**, **MUST NOT**, **SHOULD**, **SHOULD NOT**, and **MAY** are to be interpreted as in RFC 2119.

- **Component**: a syntactic construct recognized by a dedicated handler (container, input, action, conditional, loop, panel, etc.).
- **Fence**: a line (or paired open/close lines) using a reserved 3-character sigil to delimit a multi-line component body.
- **Sigil**: the literal character sequence that opens a component.
- **Host**: the embedding application, which supplies and receives state via bindings and event callbacks.
- **Record**: a single element of an array-typed state value, used as the iteration unit of a loop.
- **Sum type** (as used in §4): a type whose values are exactly one of a fixed set of named, differently-shaped variants ("cases"), each optionally carrying typed fields — equivalent to a tagged union / discriminated union / algebraic data type in implementation languages that support one.

### 1.4 Relationship to CommonMark

A-MDUI's prose-level grammar (headers, emphasis, lists, code blocks, blockquotes, links, images, tables) is CommonMark-compatible with GFM table extensions. This specification does not re-derive that grammar; it specifies only the superset additions and the points where A-MDUI's component dispatch takes precedence over (or narrows) generic CommonMark productions — e.g. a bare container-closing sigil line is reserved and MUST NOT be interpreted as a thematic break even though it may otherwise qualify under CommonMark.

### 1.5 Document Identity, Dialect Names & File Associations

- **Formal Specification & Dialect**: The formal dialect defined by this specification is designated **A-MDUI** ("Application Markdown UI").
- **Architectural Descriptor (SDMDUI)**: In distributed or server-driven architectures where A-MDUI documents are dynamically served, pushed, or dispatched from backend services to native or web clients, the paradigm is designated **SDMDUI** ("Server-Driven Markdown UI"). Conforming implementations of SDMDUI MUST adhere to the A-MDUI specification defined herein.
- **Canonical File Extension**: Conforming documents SHOULD use the `.amdui` file extension (MIME type: `text/x-amdui` or `application/vnd.amdui+markdown`).
- **Legacy Aliases**: Conforming parsers and document loaders SHOULD accept `.mdui` as a transparent backwards-compatible alias, as well as generic `.md` files when CommonMark fallback is acceptable.

### 1.6 Ecosystem Tooling & The `md2ui` CLI

To maintain architectural integrity and conceptual clarity across the ecosystem, a strict distinction MUST be maintained between the core standard and downstream developer tooling:
- **A-MDUI** is the formal specification, normative grammar, AST schema, and core runtime protocol.
- **`md2ui`** is reserved strictly as a downstream developer CLI utility binary, package alias, or executable command-line tool (for example, providing `npx md2ui preview <file.amdui>`, `npx md2ui check <file.amdui>`, or `npx md2ui export <file.amdui>`).
- Conforming tooling implementations MUST NOT rebrand the underlying dialect or AST format as `md2ui`; the specification, AST node definitions, and runtime engines remain branded under **A-MDUI**.

---

## 2. Document Processing Model

A-MDUI documents are processed in two distinct stages, which conforming implementations MUST keep separate:

```
Source Text
    │  (streaming, line + inline tokenization)
    ▼
┌──────────────────┐
│  Document Parser │  Stage 1: Parse
│  + Handler Chain │  → produces a Block tree (§4.2)
└──────────────────┘
    │
    ▼
Block AST (parse-time: structural, sigil-faithful; loop expansion already
            resolved at this point — §5.5)
    │
    ▼
┌──────────────────┐
│  Style Resolver  │  Stage 2: Style Resolution
│  (render-time)   │  → maps each node to a RenderNode + BlockKind (§4.3),
└──────────────────┘     dispatches to framework-specific rendering
    │
    ▼
Rendered Output (framework-specific; out of scope)
```

Stage 1 is purely textual/structural and MUST be reproducible without a live rendering environment. Stage 2 MAY depend on environment/host state (palettes, style overrides) and MUST be idempotent for a given `(Block, state)` pair.

### 2.1 Reactive Re-evaluation

Whenever host-bound state changes, a conforming implementation MUST re-run Stage 2 (and, for any node inside a loop or whose visibility depends on changed state, effectively re-run Stage 1's loop-expansion and conditional-branch-selection logic) such that:
- Conditionals (§6.3) re-select their active branch.
- Loops (§6.4) re-expand to the current record count/content.
- Validation rules (§7) re-evaluate against current state on each relevant render pass.

---

## 3. Lexical Structure

### 3.1 Source Encoding

Source text MUST be valid Unicode (UTF-8 at rest). Line boundaries are determined by standard newline conventions (`\n`, `\r\n`, or `\r`).

### 3.2 Line-Oriented Tokenization

A conforming parser operates in a **line-driven outer loop**: each line is trimmed of leading/trailing whitespace and offered, in a fixed priority order, to a sequence of **line handlers** (§5.1). A line is consumed by at most one handler. Within a consumed line (or a captured multi-line body), a separate **inline tokenizer** recognizes inline spans (§6.10) via a parallel, ordered handler chain.

### 3.3 Fence Sigils (Block-Level)

| Sigil | Component |
|---|---|
| `:::` | Container / Group |
| `???` | Form Input |
| `\|\|\|` | Conditional |
| `~~~` | Loop |
| `>>>` | Panel |
| `!!!` | Multi-trigger Action Block |
| `^^^` | Accordion Item |
| `@key(...)` | Data Variable Declaration |
| `` ``` `` | Fenced Code Block |
| `<!-- -->` | Comment |

A fence sigil line with no trailing content after the sigil (e.g. a bare `:::`, `~~~`, or `\|\|\|` line) is reserved exclusively as a **closing** fence for the innermost open component of that sigil type, per the nesting rules in §5.5/§6.1.

### 3.4 Inline Sigils

| Sigil | Span |
|---|---|
| `{{expr}}` | Interpolation |
| `[text](url){attrs}` | Link / Action Link |
| `**text**`, `*text*` | Bold / Italic |
| `` `code` `` | Inline Code |
| `~~text~~` | Strikethrough |
| `__text__` | Underline |
| `^text^` / `~text~` (context-sensitive) | Superscript / Subscript |
| `\x` | Escape |
| `[^id]` | Footnote Reference |
| `{style}` (trailing on a line) | Custom Inline Style |

---

## 4. Abstract Syntax Tree (A-MDUI AST)

The abstract syntax tree for A-MDUI documents is formally specified as the **A-MDUI AST**. All conforming parsers, serializers, AST validators, and developer tooling (including the `md2ui` CLI utility) MUST preserve the structural semantics and invariants defined in this section.

### 4.1 Two AST Layers

Conforming implementations MUST maintain two distinct node shapes rather than conflating them:

- **`Block`** (§4.2): the parse-time tree, one node per recognized component, structurally faithful to the source (e.g. an input node carries its literal declared widget kind; a container node carries its literal declared archetype name).
- **`RenderNode`** / **`BlockKind`** (§4.3): the render-time classification, resolved from a `Block` plus ambient style-resolution context (e.g. an input declared with widget kind "single-selection" resolves to a `RenderNode` carrying its resolved style and layout-width flag). `BlockKind` is a coarse, flat classification used for style-targeting APIs and MUST be derivable as a pure, total function of `RenderNode`.

Rationale: collapsing these layers would force style-targeting APIs to pattern-match on full variant payloads; keeping them separate lets host code target "any container" or "any button" without enumerating every style.

### 4.2 `Block` — Node Grammar

`Block` is a sum type (§1.3) with the following variants. Each variant's fields are named and typed using the primitive vocabulary of §4.2.1.

```
Block
  ::= Header(level: Integer, text: InlineContent)
    | Metric(level: Integer, text: InlineContent, delta: MetricDelta)
    | Paragraph(text: InlineContent)
    | UnorderedList(ListBlock)
    | OrderedList(ListBlock)
    | Table(headers: List<InlineContent>, rows: List<List<InlineContent>>, alignments: List<Alignment>)
    | CodeBlock(language: Optional<Text>, code: Text)
    | Container(descriptor: ContainerDescriptor, children: List<Block>)
    | FootnoteDefinition(id: Text, number: Integer, text: InlineContent)
    | Panel(descriptor: PanelDescriptor, rawSource: Text)
    | Action(descriptor: ActionDescriptor, children: List<Block>)
    | Input(descriptor: InputDescriptor, children: List<Block>)
    | Divider
    | DividerFullBleed
    | Blockquote(rawSource: Text, children: List<Block>)
    | Image(altText: Text, uri: URI, attributes: ImageAttributes)
    | Media(descriptor: MediaDescriptor)
    | AccordionItem(id: Text, descriptor: AccordionDescriptor)
    | Conditional(descriptor: ConditionalDescriptor)
```

#### 4.2.1 Primitive Vocabulary

| Spec Type | Meaning |
|---|---|
| `Text` | A string of Unicode text. |
| `Integer` | A signed whole number. |
| `Number` | A signed floating-point number. |
| `Boolean` | `true` / `false`. |
| `Timestamp` | A point in time (date + time). |
| `URI` | A resource locator (may be relative). |
| `InlineContent` | Rich inline text: a sequence of runs, each plain text or carrying inline-emphasis/style attributes (bold, italic, strikethrough, underline, custom style, embedded interpolation result). |
| `List<T>` | An ordered, possibly-empty sequence of `T`. |
| `Map<K, V>` | An unordered key→value association. |
| `Optional<T>` | Either a value of type `T`, or "absent." |
| `Alignment` | One of `leading`, `center`, `trailing`. |

**Invariants:**
- Child-block lists (`children`, and any nested list of `Block`) MUST preserve source order.
- `Conditional` nodes MUST NOT appear pre-resolved — both branches of a binary conditional, or every arm of a multi-way conditional, MUST be retained in the tree; branch selection happens at render time (or, for loop-scoped conditionals, at loop-expansion time — §5.5), never destructively during parsing.
- Container-bearing variants (`Container`, `Action`, `Input`, `Blockquote`) own their children directly; there is no separate "children" side table keyed by node identity.

### 4.3 `RenderNode` & `BlockKind`

`RenderNode` is a sum type with one variant per renderable leaf/container shape (header, paragraph, each list/table sub-shape, code block, container, panel, button, each of the nine form-input widget shapes — §6.2, divider, divider-full-bleed, blockquote, footnote, image, media, accordion, chart). Each variant carries exactly the style-relevant payload needed for rendering, not the full parse-time structure.

`BlockKind` MUST be a flat, enumerable (no associated data), totally-ordered-for-iteration classification with one value per `RenderNode` variant, and the mapping `RenderNode → BlockKind` MUST be total (every `RenderNode` value maps to exactly one `BlockKind` value) and non-failing.

Supporting classification shapes a conforming implementation MUST also expose:
- **`StyleTarget`** — unifies container/button/accordion/input style archetypes plus an open-ended "custom name" case, for use in style-targeting APIs that let a host override rendering for a specific archetype without enumerating `BlockKind` values.
- **`SpacingKey`** — classifies a block for pairwise inter-block spacing rules: specific heading level, a heading-level wildcard, a `(kind, style)` pair, or a bare kind — with a defined generalization from most-specific to least-specific, used as the lookup-fallback chain in §6.1's spacing model (non-normative to layout, but the *lookup algorithm* — exact match, then generalize one step, then none — is the kind of deterministic fallback this spec expects wherever a rule system layers specific-over-general).

### 4.4 Supporting Descriptor Shapes

| Descriptor | Role | Key Fields |
|---|---|---|
| `ContainerDescriptor` | Container metadata | `archetype: ContainerArchetype` (an open-ended enumeration of 24 built-in archetypes — Appendix C.1 — plus a custom-name case), `backgroundImage: Optional<URI>`, `id: Optional<Text>`, `attributes: Map<Text, Text>` |
| `ActionDescriptor` | Action/button metadata | `triggers: List<ActionTrigger>` (§8.2), `style: StyleTarget`, `isDisabled: Boolean`, `disabledCondition: Optional<RuleExpression>` |
| `InputDescriptor` | Form input metadata | `widget: InputWidget` (nine variants, §6.2), `style: StyleTarget`, `validationRules: List<ValidationRule>` |
| `ConditionalDescriptor` | Conditional metadata | `kind: BinaryConditional(expr: RuleExpression) \| MultiWayConditional(variable: Text)`, `arms: List<ConditionalArm>`, `trueBranch`/`falseBranch: List<Block>` |
| `PanelDescriptor` | Panel metadata | `presentationMode: Sheet \| Page \| Alert \| ActionSheet` |
| `Value` | Reactive state value | `String(Text) \| Number(Number) \| Boolean(Boolean) \| Timestamp(Timestamp) \| Object(Map<Text, Value>) \| List(List<Value>)` |
| `RuleExpression` | Validation/condition AST | See §7.1 |

### 4.5 AST Invariants (Normative)

1. A node's children list MUST be empty (not "absent") for leaf-only variants — absence of children is not distinguishable from "not yet populated."
2. `ConditionalArm` bodies (multi-way conditional arm bodies) MUST be reachable identically whether the conditional is a document-top-level node or nested inside a container/loop body — any tree-walking procedure that recurses into `Conditional` (validators, spacing resolvers, form-input collectors) MUST visit `trueBranch`, `falseBranch`, AND every entry of `arms`. (Historical non-conformance in the reference implementation: see §5.6, Known Issue 1.)
3. Identifiers attached to actions and inputs MUST be stable across re-parses of unchanged source, so that identity-based diffing in a rendering layer does not spuriously discard view/interaction state.

---

## 5. Parser Architecture & Conformance

### 5.1 Handler Contract

A conforming implementation defines (in whatever form is idiomatic to its language) four handler roles:

```
interface LineHandler {
    // Attempts to consume the given line as this component's opening (or
    // continuation) line. Returns true if consumed, false to let the next
    // handler in priority order attempt it.
    handle(line: Text, trimmedLine: Text) -> Boolean
}

interface InlineHandler {
    // Attempts to recognize an inline span starting at the given position.
    // Returns the index just past the recognized span, or "no match".
    tryParse(text: Text, at: Position, context: InlineParseContext) -> Optional<Position>
}

interface ResettableHandler {
    // Clears any cross-line mutable state at a document (or re-parse) boundary.
    reset() -> Unit
}

interface FinalizableHandler {
    // Invoked at end-of-input to recover from an unclosed fence.
    finalize() -> Unit
}
```

A conforming line handler:
- MUST return "not consumed" if the line does not match its component's opening grammar, allowing the next handler in priority order to attempt it.
- MUST return "consumed" once it begins consuming a multi-line body, for every subsequent line until its closing fence, even if those lines would otherwise match an earlier-priority handler (this is what makes fenced bodies opaque containers at the outer dispatch level).
- SHOULD implement `ResettableHandler` if it holds cross-line mutable state, so a fresh top-level parse (or host-triggered re-parse) does not leak state from a prior parse.

### 5.2 Dispatch Order

The handler chain MUST try handlers in a fixed, documented priority order per line. Ordering is significant because some handlers are deliberately higher-priority narrowings of a more general one (e.g. an action-link handler before a generic hyperlink-inline handler); some pairs of handlers are mutually exclusive via an explicit handshake rather than ordering alone (e.g. table-row vs. list-item recognition on an ambiguous leading-pipe line).

### 5.3 Conformance Levels

| Level | Requirement |
|---|---|
| **Core** | MUST implement all block sigils in §3.3 and inline sigils in §3.4, the two-layer AST (§4), and basic reactive re-evaluation (§2.1). |
| **Extended** | SHOULD implement loops with nesting (§5.5), multi-way conditionals, cross-field and loop-scoped validation (§7.2), charts, and accordions. |
| **Host-Integration** | MAY implement two-way state binding, custom style registration, action-event callbacks, and panel presentation — these cross the library/host boundary and are not required for a document-only (non-interactive) renderer. |

### 5.4 Diagnostics

A conforming implementation MUST provide a static, parse-tree-independent diagnostic pass that:
- Detects unmatched closing fences (e.g. a bare `:::` with no corresponding open) and reports them as warnings, not fatal errors.
- Operates on raw line text with a fence-nesting stack, independent of full semantic parsing, so it can run cheaply as an authoring-time lint.
- MUST correctly distinguish a single-line, self-closing container (no body) from a multi-line opener — misclassifying this is a known failure mode when attribute expressions are unquoted and multi-token (see §6.1, Note; §5.6, Known Issue 2).

### 5.5 Loop Expansion Compliance

A conforming loop implementation MUST:
1. **Support nesting.** An inner loop fence inside an outer loop's body MUST be recognized as its own loop, not mistaken for the outer loop's closing fence. Collection-phase line streaming MUST track nesting depth; the collected template MUST be parsed into a tree (plain-line nodes vs. nested-loop nodes) rather than re-scanned as flat text during expansion.
2. **Merge scope additively.** An inner loop's body MUST see its own iteration-alias fields AND every enclosing loop's alias fields simultaneously, plus outer-scope variables. Loop-position metadata (0-based index, 1-based index, total count, is-first, is-last, is-even, is-odd) MUST reflect the **innermost** active loop at any given nesting depth.
3. **Resolve nested data sources against current scope first.** A nested loop's data-source key MUST be resolved against the current merged state first (an array-valued field bound by an enclosing loop's alias), falling back to a top-level named dataset — so a nested loop MAY also reference an unrelated top-level dataset.
4. **Flush block boundaries between iterations, not just once per loop.** Each loop iteration (at every nesting level) MUST explicitly close implicit paragraph/block accumulation both before its first iteration begins and after each iteration completes; failing to do so causes adjacent iterations' output to merge into a single block (a real defect class found and fixed in the reference implementation — see §5.6).
5. **Support an else-branch in loop-scoped conditionals.** A conditional whose expression references only loop-position metadata is evaluated at expansion time (not deferred to a runtime conditional node) and MUST support an else-branch with the same binary semantics as a runtime conditional, splitting collected content at the else-marker line rather than treating the whole block as a single always-or-never unit.

### 5.6 Error Recovery & Known Non-Conformance

Implementations SHOULD fail open (render nothing worse than literal text) rather than crash or silently drop content. Known historical defects, discovered in one reference implementation and retained here as conformance test cases every implementation SHOULD be checked against:

1. **AST-walker omission of multi-way conditional arms.** Tree-walking procedures (form-input collectors, validators) that recurse into `Conditional` via only `trueBranch`/`falseBranch` silently skip multi-way-conditional arm bodies — form inputs declared inside such an arm become invisible to validation with no error reported. **Conformance requirement:** any AST-walking procedure MUST visit `arms` (see §4.5, Invariant 2).
2. **Unquoted multi-token attribute expressions.** An unquoted condition attribute containing more than one space-delimited token is tokenized as the attribute bound to only its first token, with the remainder reinterpreted as trailing inline content — turning a multi-line container opener into a misparsed single-line one. **Conformance requirement:** multi-token condition expressions MUST be quoted; implementations SHOULD consider emitting a diagnostic when an unquoted condition attribute's value is immediately followed by additional non-attribute tokens.
3. **Empty-string interpolation fallback.** An interpolated field whose resolved value is the empty string is treated identically to an undefined field and falls back to an explicit fallback value or the literal field-reference text if none is supplied. Authors relying on "defined but empty" semantics MUST supply an explicit fallback.

---

## 6. Component Syntax (Normative Grammar)

Grammar is given in a loose EBNF; `LINE` denotes one source line, `ATTR` denotes a `key:value` or `key:"quoted value"` token (space-delimited, quote-aware).

### 6.1 Containers — `:::`

```
container              ::= single-line-container | multi-line-container
multi-line-container   ::= ":::" archetype attr* NEWLINE body ":::"
single-line-container  ::= ":::" archetype attr* content (("|" content)*)?
archetype              ::= identifier | identifier "+" identifier     ; compound e.g. card+row
attr                    ::= "if" (":" | "=") condition
                          | "unless" (":" | "=") condition
                          | "bg-image" ":" uri
                          | "id" ":" identifier
                          | "announce" ":" string
                          | "{" style-modifier "}"
```

An open-ended set of built-in archetypes is defined by the dialect (a representative, non-exhaustive catalogue is given in Appendix C for reference); an unrecognized archetype name MUST resolve to a "custom" archetype carrying the literal name, rather than failing to parse — this fallback rule, not the catalogue, is what a conforming implementation MUST satisfy. `if=`/`if:` and `unless=`/`unless:` are equivalent spellings; neither is deprecated relative to the other. **Note:** `condition` MUST be quoted if it contains more than one space-delimited token (§5.6, Known Issue 2).

### 6.2 Form Inputs — `???`

```
input                 ::= single-line-input | multi-line-input
multi-line-input      ::= "???" id? NEWLINE attr-line+ "???"
single-line-input     ::= "???" (id ":")? widget? '"' label '"'? attr*
attr-line             ::= "widget" ":" widget-name
                        | "group" ":" identifier
                        | "required" (":" message)?
                        | "rule" ":" rule-expr "->" '"' message '"'      ; cascading, repeatable
                        | "placeholder" ":" text
                        | "disabled" (":" condition)?
                        | ... (widget-specific: min/max/step/options/value/total/unit)
widget-name           ::= "text" | "textarea" | "toggle" | "slider" | "date-picker"
                        | "multi-selection" | "single-selection" | "segmented"
                        | "progress" | "searchable-picker"
```

The `widget-name` grammar above lists ten author-facing keywords, but `InputWidget` (§4.4) has only **nine** AST-level variants: `textarea` is not a distinct top-level variant — it is a rendering sub-mode of the `text` widget variant (a multi-line text-entry style), so the keyword `textarea` resolves to the same AST variant as `text`, carrying a flag that distinguishes the two rendering styles. A conforming implementation MUST accept both keywords while representing them as one AST variant family. Identifier resolution priority (single-line form): explicit id attribute, leading `name:` token, first non-keyword positional token, auto-generated identifier from the label (case-folded, spaces replaced), unique fallback. Multiple `rule` lines on one input cascade in document order; the first failing rule's message wins.

### 6.3 Conditionals — `|||`

```
conditional            ::= binary-conditional | multi-way-conditional
binary-conditional     ::= "|||" condition (binary-attr)? NEWLINE true-body ("else:" NEWLINE false-body)? "|||"
multi-way-conditional  ::= "|||" "switch" identifier NEWLINE
                           ("case" value (case-inline-attr)? ":" (case-line-attr NEWLINE)* body)+
                           ("default:" body)?
                           "|||"
case-inline-attr       ::= "[" (case-attr ("," case-attr)*) "]"
case-line-attr         ::= case-attr
case-attr              ::= "after:" duration "->" value | "announce:" string
binary-attr            ::= "[" "announce:" string "]" | "announce:" string
```

`condition` is the expression grammar of §7.1. The multi-way form matches the variable's current value case-insensitively against each case label as text; `after: <duration> -> <next-value>` declares an automated timed transition evaluated once the arm becomes active; `announce: <string>` declares dynamic text to announce to screen readers upon state activation. A loop-scoped binary conditional (condition references only loop-position metadata) is evaluated at loop-expansion time (§5.5.5) rather than producing a runtime conditional node.

#### 6.3.1 Declarative Screen Reader Announcements (`announce:`)

A conforming implementation MUST support declarative screen reader announcements using the `announce:` attribute on conditional switch cases, binary conditional headers, container blocks (§6.1), and action elements (§6.6). The attribute name MUST strictly be `announce:`; deprecated aliases (such as `accessibility:`) MUST NOT be recognized. When the associated branch, container, or action becomes active or triggers, the implementation MUST dispatch an announcement through the host platform's accessibility system (`AccessibilityNotification.Announcement` in SwiftUI, dynamic `aria-live="polite"` live regions in Web, and `AccessibilityEvent.TYPE_ANNOUNCEMENT` in Android Compose). Interpolations (`{{key}}`) within the announcement string MUST be evaluated against current document state prior to dispatch. Continuous high-frequency timers (e.g. `{{ timer | countdown }}`) MUST use on-focus snapshot readout rather than per-second announcements to avoid assistive audio degradation.

### 6.4 Loops — `~~~`

```
loop            ::= "~~~" data-source (" as " alias)? NEWLINE template "~~~"
data-source     ::= identifier | identifier "." identifier        ; nested field access
template        ::= (line | loop | conditional)*
```

`data-source` resolves against a top-level named array by default, or (when nested) against the enclosing loop's current item field of the same name (§5.5.3). Without an alias, record fields are exposed at root interpolation scope; with one, as `alias.field`. Loops MAY nest to arbitrary depth (§5.5.1); nesting depth is implementation-defined but MUST NOT be artificially capped below 2.

Loop-position metadata (§5.5.2) is always available under a reserved namespace, exposed as the following interpolation/field keys, all reflecting the **innermost** active loop (§5.5.2):

| Key | Type | Meaning |
|---|---|---|
| `loop-metadata.index` | Integer | 0-based position of the current record |
| `loop-metadata.index1` | Integer | 1-based position of the current record |
| `loop-metadata.count` | Integer | Total number of records in the current dataset |
| `loop-metadata.isFirst` | Boolean | `true` for the first record |
| `loop-metadata.isLast` | Boolean | `true` for the last record |
| `loop-metadata.isEven` | Boolean | `true` when `index` is even (0, 2, 4, …) |
| `loop-metadata.isOdd` | Boolean | `true` when `index` is odd (1, 3, 5, …) |

A conforming implementation MAY use any concrete reserved-sigil spelling for `loop-metadata` (e.g. a `$`-prefixed namespace token) provided it is unambiguous against ordinary field identifiers and documented. Two additional accessors bypass loop scope entirely to reach outer-scope, top-level-declared variables (§6.7) from inside a loop body: one referencing a top-level variable directly by name regardless of any same-named loop-alias field shadowing it, and one that is a synonym for the same outer-scope access rooted at a reserved "root" namespace token — both MUST resolve against the outer-scope variable registry, never against the current record.

### 6.5 Panels — `>>>`

```
panel           ::= ">>>" id NEWLINE attr-line* "---"? body ">>>"
attr-line       ::= "title" ":" text | "presentation" ":" ("sheet"|"page"|"alert"|"action-sheet")
```

Triggered via an "open panel" action trigger referencing the panel's id. All four presentation modes are overlay or pushed presentations; there is no inline-render mode (§8.2, Known Limitation).

### 6.6 Actions — `!!!` and `[Label](url){attrs}`

```
action-block    ::= "!!!" id NEWLINE
                     "trigger" ":" trigger (";" trigger)*  NEWLINE
                     "style" ":" style-name NEWLINE
                     ("announce" ":" string NEWLINE)?
                     "---" body "!!!"
action-link     ::= "[" label "]" ("(" url ")")? ("{" link-attr* "}")?
link-attr       ::= style-shorthand | "full" | "disabled" ":" condition
                  | "id" ":" identifier | ("content"|"view") ":" panel-ref
                  | "announce" ":" string
style-name      ::= "primary" | "secondary" | "ghost" | "destructive"
                  | "plain" | "processing" | "chevron" | custom-name
trigger         ::= scheme ":" payload
scheme          ::= "submit" | "open-url" | "open-panel" | "panel" | "event"
                  | "set" | "toggle" | "clear" | "insert" | "push" | "remove" | "delete"
payload         ::= literal-value | field-reference | dynamic-function
dynamic-function ::= identifier "(" ")"                       ; e.g. a UUID- or current-timestamp-generating function
literal-value   ::= string | number | boolean
                  | "{" (identifier ":" payload) ("," identifier ":" payload)* "}"   ; object literal
                  | "[" payload ("," payload)* "]"                                    ; array literal
```

`open-panel` and `panel` are two equivalent spellings of the same trigger scheme, following the same pattern as `if=`/`if:` in §6.1 — this dialect therefore defines **eleven** distinct trigger schemes, not twelve, despite the `scheme` production listing twelve literal alternatives. A conforming implementation's dynamic-function set MUST include at minimum one function that generates a fresh unique identifier and one that produces the current point in time, both callable with no arguments inside a `set:`/`insert:`/`push:` payload (e.g. to stamp a newly-inserted record with an id and creation timestamp); implementations MAY define additional dynamic functions as an open-ended extension. `style-name` is open-ended via `custom-name` the same way container archetypes are (§6.1); the seven built-in names are enumerated in Appendix C.

Action links do NOT support an inline visibility-condition attribute (§8.2, Known Limitation) — conditional visibility of a button requires wrapping it in a conditional block.

### 6.7 Data Variables — `@key(...)`

```
data-variable   ::= "@" identifier "(" literal-value ")"
literal-value   ::= string | number | boolean | object | array | bare-expression
```

A top-level array of objects populates the loop-record dataset registry in addition to the flat variable registry; a top-level array of scalar values is wrapped per-element so an iteration alias binds directly to the scalar. Re-declaring a key the host has already supplied state for MUST NOT overwrite host-supplied state — host state takes precedence over in-document defaults.

### 6.8 Accordion Items — `^^^`

```
accordion-item  ::= "^^^" id (" " "open")? NEWLINE
                     property-line*
                     ("---" NEWLINE default-view-body)?
                     ("vvv" NEWLINE expanded-view-body)?
                     "^^^"
property-line   ::= "style" ":" ("chevron" | "show-more" | custom-name)
```

The trailing `open` modifier on the opening line pre-expands the item. The property block (zero or more `property-line` entries) is optional; the first line that is not a recognized property is instead treated as the start of the default-view body, with the property block implicitly ending there. `---` explicitly ends the property block and begins the always-visible default-view body. `vvv` is the zone separator between the default-view body and the expanded-view body (revealed on interaction); it MAY appear with no preceding `---`, in which case the default-view body is empty. Opening a new `^^^` item while one is already open MUST implicitly close the previous one rather than requiring an explicit close first.

### 6.9 Prose & Structural Components

Headers (including a metric-KPI badge extension: a numeric value followed by a trailing delta annotation), dividers (inset and full-bleed variants), ordered/unordered lists (with nested sub-lists and dynamic array-bound checkbox items), pipe tables (GFM-compatible, with an alignment row), fenced code blocks, blockquotes, images, media embeds, and footnote definitions/references follow CommonMark-compatible grammar with A-MDUI attribute extensions as summarized above; a full per-construct attribute catalogue is left to implementation-level documentation and is non-normative to this specification.

### 6.10 Inline Spans

```
interpolation      ::= "{{" key ("|" fallback)? ("|" format)? "}}"
emphasis           ::= "**" text "**" | "*" text "*" | "__" text "__" | "~~" text "~~"
link               ::= "[" text "]" "(" url ")"
inline-code        ::= "`" text "`"
footnote-ref       ::= "[^" id "]"
escape             ::= "\" any-character                     ; renders the following character literally
custom-inline-style ::= text "{" style-name "}"               ; trailing on a line; style-name per §6.6
superscript        ::= "^" text "^"                           ; context-sensitive: see note below
subscript          ::= "~" text "~"                           ; context-sensitive: see note below
```

`key` MAY use dotted paths, bracket subscripts, and reserved namespaces for loop-position metadata and outer-scope variable access (§5.5.2, §6.4). Resolution order: expression evaluation (if `key` or the resolved raw value contains operator-like syntax) → raw state lookup → explicit fallback → literal `key` text (§5.6, Known Issue 3). **Note (context-sensitivity):** `superscript` and `subscript` share their delimiter characters with other inline/block sigils (`^^^` Accordion Items at line-start, `~~` strikethrough, `~~~` Loop at line-start) — a conforming implementation MUST disambiguate by position and run length (a single `^`/`~` delimiter pair starting mid-line is superscript/subscript; a line-leading triple delimiter is its respective fence; a double delimiter is strikethrough) rather than defining a single context-free token for either.

---

## 7. Validation & Rule Expression Grammar

### 7.1 `RuleExpression` Grammar

```
expr            ::= or-expr
or-expr         ::= and-expr ("||" and-expr)*
and-expr        ::= unary ("&&" unary)*
unary           ::= "!" unary | "(" expr ")" | predicate
predicate       ::= field                                     ; truthy
                  | "true" | "false"                           ; boolean literal, not a field lookup
                  | field "=" value | field "!=" value
                  | field "=@" field | field "!=@" field        ; cross-field
                  | field "=[" value-list "]" | field "!=[" value-list "]"
                  | field ("in" | "not in") "[" value-list "]"
                  | field "~=" regex | field "~!=" regex
                  | field ("<" | ">" | "<=" | ">=") number
                  | field "#" ("=" | "!=" | "<" | ">" | "<=" | ">=") integer   ; selection count
                  | field "%" integer ("=" | "!=") integer      ; modulo
                  | "empty(" field ")" | "length(" field ")" cmp-op number
                  | "matches(" field "," pattern ")"
field           ::= identifier ("." identifier)* | loop-metadata-reference
```

`==` is accepted as an alias for `=` in the comparison predicates; whitespace around operators is permitted even though the formal grammar favors the compact no-space form. **Conformance requirement:** every predicate MUST begin with a bare field identifier — a quoted literal MUST NOT appear as the left-hand operand of a predicate; implementations SHOULD treat this as invalid syntax rather than silently discarding the malformed predicate. The bare tokens `true`/`false` MUST be recognized as boolean literals, not as field-identifier lookups — this matters because an interpolated boolean field (§6.10) resolves to the literal text `true`/`false` before the rule expression is tokenized, so a rule authored as an interpolation of a boolean field (rather than a direct bare-field reference) depends on the literal being recognized rather than treated as an undefined field (which would evaluate as falsy, silently disabling the predicate).

### 7.2 Cross-Field & Loop-Scoped Evaluation

- A validation rule expression evaluates against the full current state, not just the owning input's own value — cross-field predicates and ad hoc boolean composition referencing multiple fields are both first-class, not special cases.
- Scoped validation (naming a subset of fields against a submit action) MUST restrict which inputs' rules are evaluated to those named, but the event payload delivered to the host MUST include the full state regardless of scoping (§8.3).
- **Conditional branch visibility**: Form inputs declared inside an inactive conditional branch — whether inside a binary `|||` conditional (`trueBranch` vs `falseBranch`), a multi-way `||| switch` arm, or a `:::` container with a false `if:` / true `unless:` condition — MUST be skipped during form validation so that hidden inputs never block submission.
- A field name that is itself constructed from loop-iteration interpolation becomes, after loop expansion, an ordinary static identifier by the time the rule parser sees it — dynamic *field naming* is achieved entirely through loop-time text substitution, not through any runtime-dynamic field-name resolution in the rule grammar itself.

---

## 8. Reactive State & Action Model

### 8.1 `Value` Type Lattice

```
Value
  ::= String(Text)
    | Number(Number)
    | Boolean(Boolean)
    | Timestamp(Timestamp)
    | Object(Map<Text, Value>)
    | List(List<Value>)
```

`Object` flattens to dotted-path keys for both storage and interpolation. A `List` of `Object` elements becomes loop records directly; a `List` of scalar elements becomes loop records via per-element wrapping so an alias binds directly to the scalar value (§6.7).

### 8.2 Action Trigger Semantics

Eleven trigger schemes are defined (§6.6: submit, open-url, open-panel/panel, event, set, toggle, clear, insert, push, remove, delete). Multiple triggers chained on one action MUST execute **sequentially with early-exit on failure** — a submit trigger that fails validation MUST prevent any subsequent chained trigger (e.g. one advancing a step index) from executing. This is the mechanism by which a "next step" action simultaneously validates and advances.

**Known Limitation:** panel presentation has no inline/non-overlay mode (§6.5); conditional visibility cannot be expressed as an action-link attribute (§6.6).

### 8.3 Host Integration Contract

On a successful submit trigger, the host-facing event MUST carry the **entire current state**, not merely the fields named in the scoping list — the scoping list affects only which rules are evaluated for pass/fail, never what data reaches the host.

---

## 9. Security & Interoperability Considerations

- **Action schemes**: action triggers recognize a closed set of schemes (§6.6); a conforming implementation MUST NOT execute arbitrary host-side code paths for unrecognized schemes — they SHOULD fall through to being treated as literal, non-actionable text.
- **Host state precedence**: host-supplied state MUST take precedence over in-document variable-declaration defaults, to prevent a document from silently overriding data the host explicitly provided for security- or correctness-sensitive fields (§6.7).
- **Pattern-matching predicates** (`matches()`, `~=`): implementations SHOULD bound pattern complexity/evaluation time given untrusted document sources, since pattern evaluation runs synchronously during validation.
- **Interoperability**: because the lexical grammar reserves several 3-character sigils as line-leading fence markers, A-MDUI documents are not safely round-trippable through generic CommonMark processors that do not know to treat these as opaque fenced regions — a generic processor MAY misinterpret a bare loop-closing fence as a code-fence delimiter, for example.

---

## 10. Extensibility

- **Custom container/button/accordion styles**: any archetype/style identifier not in the built-in set resolves to a "custom" case carrying the literal name rather than failing — hosts MAY register rendering for custom names without a core implementation change.
- **Custom palettes**: color/font/size/background tokens are host-overridable via environment without altering parse-time AST shape.
- **Host-provided data sources**: widgets such as the searchable-picker MAY delegate to host-registered asynchronous data providers rather than requiring all data to be in-document.

---

## Appendix A. Sigil Reference Table

| Sigil | Level | Component | § |
|---|---|---|---|
| `:::` | Block | Container | 6.1 |
| `???` | Block | Form Input | 6.2 |
| `\|\|\|` | Block | Conditional | 6.3 |
| `~~~` | Block | Loop | 6.4 |
| `>>>` | Block | Panel | 6.5 |
| `!!!` | Block | Multi-trigger Action Block | 6.6 |
| `[Label](url){attrs}` | Block/Inline | Action Link | 6.6 |
| `@key(...)` | Block | Data Variable | 6.7 |
| `^^^` | Block | Accordion Item | 6.8 |
| `{{expr}}` | Inline | Interpolation | 6.10 |

## Appendix B. Conformance Checklist

- [ ] Two-layer AST maintained distinctly (§4.1)
- [ ] All §3.3/§3.4 sigils recognized
- [ ] Handler dispatch is priority-ordered and documented (§5.2)
- [ ] Static diagnostic pass independent of full parse (§5.4)
- [ ] Loop nesting, scope merging, innermost loop-position metadata, and else-branch support (§5.5)
- [ ] AST walkers visit every conditional arm, not just the binary branches (§4.5.2)
- [ ] Multi-token conditions documented as requiring quotes (§5.6.2)
- [ ] Empty-string interpolation fallback behavior documented (§5.6.3)
- [ ] Rule expression grammar §7.1 implemented with cross-field + loop-scoped evaluation
- [ ] Boolean literals (`true`/`false`) recognized as predicates, not field lookups (§7.1)
- [ ] Accordion item zone sequencing (properties → default-view → expanded-view) and implicit-close-on-reopen behavior implemented (§6.8)
- [ ] Action trigger chaining aborts on first validation failure (§8.2)
- [ ] Submit event payload carries full state regardless of scoping (§8.3)

## Appendix C. Built-in Style & Function Reference (Non-Normative)

This appendix enumerates the dialect's built-in, open-ended name sets referenced from §6.1 and §6.6. Nothing in this appendix is normative — every list below MAY be extended by a conforming implementation, and every name resolves to its respective "custom" fallback case (§6.1, §6.6) if not recognized. An implementation MAY define additional names, MAY omit presentational ones that don't apply to its rendering target, and MUST NOT treat omission from these lists as a parse failure.

### C.1 Container/Group Archetypes (§6.1)

`card`, `positive-card`, `negative-card`, `neutral-card`, `hero`, `carousel`, `grid`, `row`, `column`, `flow`, `auto`, `live-content`, `skeleton`, `plain`, `spacer`, `table-view`, `chart`, `bar-chart`, `horizontal-bar-chart`, `line-chart`, `area-chart`, `point-chart`, `pie-chart`, `progress-chart`.

Compound archetypes combine a presentational archetype with a layout archetype via `+` (§6.1's `archetype` production), e.g. a card-styled grid.

### C.2 Action Styles (§6.6)

`primary`, `secondary`, `ghost`, `destructive`, `plain`, `processing`, `chevron`.

### C.3 Panel Presentation Modes (§6.5)

`sheet`, `page`, `alert`, `action-sheet`. This set is closed (not open-ended like C.1/C.2) — §6.5's grammar is the normative source.

### C.4 Dynamic Payload Functions (§6.6)

At minimum: a zero-argument function producing a freshly-generated unique identifier string, and a zero-argument function producing the current point in time. Both are callable inside a `set:`/`insert:`/`push:` trigger payload (§6.6) wherever a `payload` value is expected.
