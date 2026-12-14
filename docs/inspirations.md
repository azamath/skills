# Вдохновения

Чужие скиллы, которыми вдохновлены правила наших скиллов: что взято, что сознательно не взято и на какой версии это проверено.

## addyosmani/agent-skills

### code-review-and-quality → code-maintainability

`skills/code-review-and-quality/SKILL.md`, раздел «2. Readability & Simplicity», коммит `57d90c8`, проверено 2026-12-13.

Взято:

- straightforward control flow → Keep control flow flat
- code organized logically → Keep related code together
- fewer lines → Prefer less code
- abstractions earning their complexity → Make abstractions earn their place
- dead code artifacts → Leave nothing that does nothing
- conditional bolted onto unrelated flow → Keep special cases out of unrelated flows
- repeated conditionals → Replace repeated conditionals with a model

Не взято:

- «comments that help» — конфликтует с правилом удалять комментарии по умолчанию
- «clear module boundaries» — за границей скилла (связи модулей)
- naming, «clever» tricks — уже были в скилле

## На будущее

Ещё не изученные скиллы, в которых можно поискать вдохновение:

- garrytan/gstack
- mattpocock/skills
- JuliusBrussee/caveman — сжатие прозы; копия есть в ponytail, `benchmarks/arms/caveman-SKILL.md`
