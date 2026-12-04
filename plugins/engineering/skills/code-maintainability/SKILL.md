---
name: code-maintainability
description: Use whenever you write, edit, or review code in any language, even a one-line change, and before you finish any code change. Covers naming, declaration order, and code comments.
---

# Code Maintainability

Rules that keep code easy to understand and change safely. They cover code inside a module: lines, functions, and files. How modules relate to each other is out of scope.

## General rules

- **Name for intent.** Names should reveal purpose and read naturally. Avoid abbreviations, single letters (outside tight loops), and vague names like `data`, `tmp`, `handle`, `manager`.
- **Order top-down.** Place the main exported functions and types first, internal helpers after — the reader meets the public surface before the details.
- **Avoid needless cleverness.** Write the clear version, not the shortest or most impressive one. Optimize only where a real bottleneck justifies the loss in readability.
- **Let tools own formatting.** Defer whitespace, quotes, and line width to the project's formatter and linter. Don't hand-format against them or reformat unrelated lines.

## Code comments rules

Delete comments by default. A comment stays only when it fits one of the exceptions below. When it is unclear whether an exception applies, delete the comment.

Exceptions:

- **License or legal headers.**
- **External constraints.** Non-obvious behavior forced by a dependency, platform, vendor, or protocol this code cannot change. State the reliance, not the dependency's behavior.
- **Issue or spec links** that explain a constraint the code cannot express.
- **Public API doc comments.** Doc comments that define the contract of an exported function, type, constant, module, or member of an exported shape, in the language's doc format (JSDoc, docstrings, `///`). Purpose, parameters, and gotchas, not the implementation. Only the contract survives: rationale, history, and walkthroughs inside a doc comment are deleted like any other comment.
- **Tool directives** such as `prettier-ignore`, `eslint-disable`, `@ts-expect-error`, `swiftlint:disable`, or `# noqa`. They are configuration, not prose; whether they are justified is out of scope here.
- **Editor navigation markers** such as Xcode's `// MARK:` or `#region`. Keep them short: a section name, not an explanation.

Everything else goes: narration of what the code does, section banners, commented-out code, `TODO`s, and explanations of surprises in our own code. Markers like `IMPORTANT` or `do not remove` earn no pass: the comment stays only if its claim is true today and fits an exception. When a deleted comment explained our own code, the code is unclear: rename, extract, or use a type so it reads without the comment.

A kept comment must be true. A wrong one is deleted or fixed together with the code it describes.
