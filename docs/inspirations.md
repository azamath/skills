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

Не взято:

- Token-conscious — его покрывает Rewrite shorter, а как отдельное правило агенты ссылались на него, чтобы ничего не убирать
- Specific over general — удлиняет текст и требует знать проект, а скилл про сокращение
- Cross-Skill References, «don't duplicate content» — структурное правило, требует смотреть соседние скиллы, вернуться позже
- Write the Procedure, Not the Workaround — требует обоснования, вернуться позже
- лимиты размера (500 строк, вынос от 100 строк) — наши скиллы далеко от порогов
- шаблон разделов (Rationalizations, Red Flags, Verification) — это структура, а не качество текста

### /ship → reviewing-code

`commands/ship.toml`, `references/orchestration-patterns.md`, коммит `57d90c8`, проверено 2026-12-14.

Взято:

- плоский fan-out: все ревьюеры запускаются одним сообщением, параллельно, и не вызывают друг друга
- сведение отчётов в основной сессии

Не взято:

- фиксированные пять осей в одном промпте — у нас каждая линза (lens) это отдельный скилл со своими правилами
- порог «≤ 2 файлов и < 50 строк — без fan-out» — ревью в основной сессии теряет независимость от автора кода
- шкала серьёзности и вердикт GO/NO-GO — ревьюер сам задаёт формат отчёта

## pstack (cursor-plugins), версия 0.15.51

### technical-writing, no-prose, unslop, ketchup-video → writing-agent-instructions

`skills/technical-writing/SKILL.md`, `skills/no-prose/SKILL.md`, `skills/unslop/SKILL.md`, `skills/ketchup-video/SKILL.md`, проверено 2026-12-14. technical-writing и unslop написаны для текста, который читают люди, поэтому из них взято только то, что сокращает и инструкции.

Взято:

- ketchup-video «write the one sentence the user should leave with» → Rewrite shorter
- technical-writing «Don't pre-announce», unslop 25 → No previews or recaps
- technical-writing «Cut every word that does no work», unslop 23 → Cut filler

Не взято:

- unslop 24 (одна оговорка) — в инструкциях «usually» и «only if» часто несут условие
- unslop 3, 8, 9, 30, 31 (хвосты на «-ing», «serves as», «not just X, but Y», наречия) — в трёх прогонах почти ничего не дали

- no-prose, шаг 2.1 (удалять то, что уже закреплено кодом или линтером) — структурное правило, требует читать код проекта, вернуться позже
- слепой ablation-эксперимент и перевод правил в линты из no-prose — отдельная тяжёлая механика
- правила структуры предложений (условие перед инструкцией, одна инструкция в предложении, одно имя для вещи) — не сокращают текст, вернуться позже
- Diátaxis, типографика, тире — стиль документации, а не инструкций
- остальные пункты unslop — AI-штампы закрывает stop-slop

### interrogate → reviewing-code

`skills/interrogate/SKILL.md`, проверено 2026-12-14.

Взято:

- точка входа один раз определяет скоуп и намерение изменения, ревьюеры это не повторяют
- ревьюеры получают намерение, но не рассуждения автора
- если намерение неясно, спросить пользователя

Не взято:

- одинаковый бриф «сломай это» для нескольких моделей — у нас разнообразие даёт линза, а не модель
- доказательство командой и её перезапуск — находки сопровождаемости не воспроизводятся командой
- отдельный worktree на ревьюера — ревьюеры только читают

### principle-boundary-discipline, principle-type-system-discipline → code-architecture

`skills/principle-boundary-discipline/SKILL.md`, `skills/principle-type-system-discipline/SKILL.md`, проверено 2026-12-16.

Взято в `boundaries.md`:

- бизнес-логика в чистых функциях, оболочка тонкая → правило 1, но только когда в правиле есть условие из предметной области
- проверять данные на границе, внутри доверять типам; выводить типы из схемы → правило 2
- не выпускать типы транспорта и фреймворка наружу → правило 3, но только если над данными есть логика

Взято в `error-handling.md`:

- обрабатывать ошибки на границе → правило 2: граница только переводит ошибку, сценарий выбирает поток. Остальные правила топика свои

Не взято:

- разбирать строки из базы данных
- отдельные типы для примитивов с разным смыслом, недопустимые состояния — для будущего топика о модели домена

## JuliusBrussee/caveman

### caveman-compress → writing-agent-instructions

`skills/caveman-compress/SKILL.md`, раздел «Compression Rules», коммит `c5fea1e`, проверено 2026-12-14. Пробный прогон на reviewing-code и code-reviewer сократил их на 15–16 % слов почти целиком за счёт артиклей, без слияния абзацев.

Взято:

- Keep one example where multiple examples show the same pattern → Example only when needed
- Merge redundant bullets → Merge what repeats
- Preserve EXACTLY (code, commands, paths, names) → Rewrite shorter, последнее предложение

Не взято:

- выбрасывать артикли и писать обрывками — текст читается телеграфом, а смысл местами плывёт
- скрипт, который отправляет файл провайдеру и перезаписывает оригинал — в git-репозитории откат и так есть
- Drop "you should", "remember to" — в наших скиллах таких оборотов почти нет; «make sure to» вошло в Cut filler

## mattpocock/skills

### writing-for-agents → writing-agent-instructions

`skills/productivity/writing-for-agents/SKILL.md`, коммит `665a2d0`, проверено 2026-12-14.

Взято:

- Pruning, no-ops → Delete no-ops
- Leading words → Rewrite shorter, замена пересказа одним словом
- Negation → State the target, not the ban
- Steps and completion criteria (clarity, demand) → End each step on a checkable criterion

Не взято:

- single source of truth, environment как кэш, иерархия информации, progressive disclosure, sprawl, когда делить документ — структурные правила, вернуться позже
- context pointers (правила для description) — пригодится для правила про description в AGENTS.md
- premature completion и разбиение шагов через сабагента — структурное, вернуться позже
- SKILL-MECHANICS.md (выбор между вызовом моделью и пользователем, router skills) — про устройство скиллов, а не про текст

## ponytail, версия 5.2.0

### ponytail-review → reviewing-code

`skills/ponytail-review/SKILL.md`, проверено 2026-12-14.

Взято:

- сквозная нумерация находок, чтобы пользователь мог сказать «исправь 2 и 5»
- строка `Not checked:` в конце отчёта

Не взято:

- все проверки в одном агенте без изоляции контекста

## На будущее

Ещё не изученные скиллы, в которых можно поискать вдохновение:

- garrytan/gstack
