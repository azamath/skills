---
name: code-maintainability
description: Use whenever you write, edit, or review code in any language, even a one-line change, and before you finish any code change. Contains rules that keep code readable and maintainable, and rules for code comments.
---

# Code Maintainability

Rules that keep code easy to understand and change safely. They apply to the code a change adds or touches, and may restructure it within a function or file. What a module exposes and what it depends on are out of scope.

## Readability rules

- **Name for intent.** Names should reveal purpose and read naturally. Avoid abbreviations, single letters (outside tight loops), and vague names like `data`, `tmp`, `handle`, `manager`.
- **Order top-down.** Place the main exported functions and types first, internal helpers after — the reader meets the public surface before the details.
- **Keep related code together.** Place declarations that serve the same purpose next to each other, within the top-down order, instead of scattering them across the file.
- **Avoid needless cleverness.** Write the clear version, not the shortest or most impressive one. Optimize only where a real bottleneck justifies the loss in readability.
- **Keep control flow flat.** Avoid nested ternaries and deeply nested callbacks. Prefer early returns, named intermediate values, and `async`/`await`.
- **Let tools own formatting.** Defer whitespace, quotes, and line width to the project's formatter and linter. Don't hand-format against them or reformat unrelated lines.

## Simplicity rules

- **Prefer less code.** When a shorter version reads just as clearly — an existing helper, the standard library, fewer steps — use it. Fewer steps, not denser syntax.
- **Make abstractions earn their place.** Don't add a helper, parameter, option, interface, or generic for a single use. Generalize at the third use, not before.
- **Leave nothing that does nothing.** Remove no-op variables such as `_unused` and backwards-compatibility shims.
- **Keep special cases out of unrelated flows.** When a change needs a special case, don't add a conditional to a function whose job is something else. Give the case its own helper, state, or policy. A bolted-on conditional is a design problem, not a nit.
- **Replace repeated conditionals with a model.** When branches on the same shape repeat, replace them with a typed model or a dispatcher: a table, a map, or a method. A "temporary" branch usually becomes permanent debt.

## Code comments rules

Delete every comment except these kinds:

- **License or legal headers.**
- **Tool directives:** comments a tool reads as configuration, such as `prettier-ignore`, `eslint-disable`, `@ts-expect-error`, `swiftlint:disable`, or `# noqa`.
- **Editor navigation markers** such as Xcode's `// MARK:` or `#region`.
- **External constraints:** non-obvious behavior forced by a dependency, platform, vendor, or protocol this code cannot change.
- **Issue or spec links** that explain a constraint the code cannot express.
- **Public API docs**, as defined below.

### Public API docs

A doc comment is public API documentation only when it reaches a reader outside this repository, in one of these ways:

- **Published library:** a doc comment on an export of a package published to a registry such as npm, PyPI, or CocoaPods. Readers see it in their editor or the package docs.
- **Generated API reference:** a doc comment or schema description that a generator publishes for outside readers, such as an OpenAPI `description`, TypeDoc, or DocC.

Any other comment is not public API docs, even on an API schema, a route, or a database column.

### Kept comments

- Keep every comment true: fix or delete a wrong one together with the code it describes.
- In an external constraint, state what this code relies on, not how the dependency behaves.
- Write a navigation marker as a section name only.
- Leave tool directives as they are: whether they are justified is out of scope here.
- Write public API docs in the language's doc format, such as JSDoc, docstrings, or `///`. State only what the name and type cannot: meaning, units, defaults, what a missing or null value means. Leave out the implementation, guarantees that only restate logic visible in the same file, rationale, history, and walkthroughs.

### Deleting a comment

Before deleting a comment, move what it says into code:

- When a local change can say it, make that change: a clearer name, an extracted function, a named constant, a default value, or a type.
- When code can say it only after a broader refactoring or an architecture decision, delete the comment and report the fact it held and the change that would let code say it. The caller decides whether to make that change; if they don't, restore the comment.
