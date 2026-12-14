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

### skill-anatomy → writing-agent-instructions

`docs/skill-anatomy.md` (разделы «Writing Principles», «Write the Procedure, Not the Workaround», «Context Efficiency»), `CONTRIBUTING.md` («Skill Quality Bar»), коммит `57d90c8`, проверено 2026-12-14.

Взято:

- Token-conscious → Every line changes behavior
- Specific over general → Be specific

Не взято:

- Cross-Skill References, «don't duplicate content» — структурное правило, требует смотреть соседние скиллы, вернуться позже
- Write the Procedure, Not the Workaround — требует обоснования, вернуться позже
- лимиты размера (500 строк, вынос от 100 строк) — наши скиллы далеко от порогов
- шаблон разделов (Rationalizations, Red Flags, Verification) — это структура, а не качество текста

## pstack (cursor-plugins), версия 0.15.51

### technical-writing, no-prose, unslop → writing-agent-instructions

`skills/technical-writing/SKILL.md`, `skills/no-prose/SKILL.md`, `skills/unslop/SKILL.md`, проверено 2026-12-14.

Взято:

- technical-writing «Cut every word that does no work», unslop 23 → Cut words that do no work
- technical-writing «short, everyday word», unslop 8, 31 → Use the plain word
- technical-writing «Don't pre-announce» → Don't announce
- unslop 25 → No closing summary
- unslop 24 → Hedge once at most
- unslop 30 → Cut adverbs
- unslop 3 → No trailing "-ing" phrases
- unslop 9 → No "not just X, but Y"

Не взято:

- no-prose, шаг 2.1 (удалять то, что уже закреплено кодом или линтером) — структурное правило, требует читать код проекта, вернуться позже
- слепой ablation-эксперимент и перевод правил в линты из no-prose — отдельная тяжёлая механика
- правила структуры предложений (условие перед инструкцией, одна инструкция в предложении, одно имя для вещи) — не сокращают текст, вернуться позже
- Diátaxis, типографика, тире — стиль документации, а не инструкций
- остальные пункты unslop — AI-штампы закрывает stop-slop

## На будущее

Ещё не изученные скиллы, в которых можно поискать вдохновение:

- garrytan/gstack
- mattpocock/skills
- JuliusBrussee/caveman — сжатие прозы; копия есть в ponytail, `benchmarks/arms/caveman-SKILL.md`
