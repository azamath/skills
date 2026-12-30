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

### code-review-and-quality → code-correctness

`skills/code-review-and-quality/SKILL.md`, раздел «1. Correctness», коммит `57d90c8`, проверено 2026-12-17.

Взято:

- matches the spec or task requirements → Do every requirement
- edge cases (null, empty, boundary), off-by-one → Handle edge inputs
- error paths → Define the failure path
- race conditions, state inconsistencies → Keep state consistent
- are the tests testing the right things → Assert behavior

Не взято:

- «Does it pass all tests?» — ревьюер только читает и тесты не запускает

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

### orchestration-patterns → implement

`references/orchestration-patterns.md`, паттерн 4 и антипаттерны C, D, коммит `702dac3`, проверено 2026-12-29.

Взято:

- пересказ между этапами накапливает искажения → Delegation: в `task.md` только ссылки и согласованное с пользователем, чего нет в материалах по ссылкам; архитектура и план тестов передаются файлами
- глубина оркестрации не больше одного уровня → субагентов запускает только основная сессия

Не взято:

- не автоматизировать весь цикл, этапы запускает человек — цель скилла в автономности, контроль пользователя перенесён в задачу и отчёт. Цена та же, о которой предупреждает источник: неверное направление обнаружится поздно, токенов уйдёт больше

### test-driven-development, test-engineer → planning-tests

`skills/test-driven-development/SKILL.md`, `agents/test-engineer.md`, коммит `702dac3`, проверено 2026-12-29.

Взято:

- чистая логика проверяется юнитами → Unit tests by risk
- Prove-It: тест на баг его воспроизводит → последний абзац Rules

Не взято:

- пирамида 80/15/5 и «самый низкий уровень» — начинаем со сценариев по исходам, юниты добавляются по риску
- обязательный список сценариев для каждой функции — даёт тесты там, где риска нет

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

### principle-fix-root-causes, principle-test-behavior-not-implementation → code-correctness

`skills/principle-fix-root-causes/SKILL.md`, `skills/principle-test-behavior-not-implementation/SKILL.md`, коммит `21fd23b1`, проверено 2026-12-17.

Взято:

- чинить там, где система впервые ошиблась; guard — фикс, только если состояние легитимно → Fix the cause
- чинить паттерн, а не случай → Fix every instance
- тест, который проходит при сломанном поведении, ничего не доказывает; ожидаемое значение из требования → Assert behavior

Не взято:

- воспроизвести баг и инструментировать — это отладка, а не ревью
- тест, который падает при смене внутренностей — это сопровождаемость тестов, а не корректность
- principle-prove-it-works — проверка запуском, а ревьюер только читает

### poteto-mode → implement

`skills/poteto-mode/SKILL.md`, `skills/poteto-mode/worker.md`, `skills/poteto-mode/playbooks/feature.md`, коммит `21a2ea88`, проверено 2026-12-29.

Взято:

- Never Block on the Human, Autonomy: агент идёт сам с первого этапа, открытое в задаче решает и записывает; пауза только перед необратимым или когда задачу нельзя выполнить → Write down the task, When to stop
- триггеры «ситуация → скилл», сам режим правил этапа не содержит → Stages
- проверка на реальном продукте, «inconclusive» не считается успехом → Verify
- в ответе названы сделанный выбор и причина → Decision log
- Feature, шаг 4: код пишет субагент, основная сессия ведёт и проверяет → Delegation
- «file pointers not inlined context» → Delegation: в промпте только пути
- `worker.md`: общие правила для субагентов в отдельном файле, первая строка запуска велит его прочитать → `references/decisions.md`, Delegation

Не взято:

- уточнять саму цель — её и ключевые решения задаёт задача; пробелы в требованиях закрывает планирование до запуска, для него возможны отдельные скиллы
- сценарии по типу задачи (feature, bug fix, refactoring) — этапы одни, отличия появятся из реальных ошибок
- «You own the design»: дизайн делает основная сессия — у нас архитектуру решает отдельный агент `engineering:architect`, решение пользователя
- Fresh subagents by default: исправления делает новый субагент — у нас тот же, он знает код и архитектуру, а находки даёт независимый ревьюер. Перейти на нового, если будет спорить с находками или чинить наполовину
- `worker.md`: «Add no check, gate, sign-off or review round above it» — вернуться, если субагенты снова начнут проверять лишнее
- `worker.md`: правила для вложенных агентов и оформления PR — субагентов запускает и PR открывает только основная сессия
- каталог принципов — правила лежат в скиллах этапов
- выбор моделей по ролям, `arena`, `swarm`, `interrogate` — тяжёлая механика
- babysit, автопилот, PR по умолчанию — код остаётся незакоммиченным, PR только по просьбе пользователя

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

### code-review → code-correctness

`skills/engineering/code-review/SKILL.md`, ось Spec, коммит `61703f8`, проверено 2026-12-17.

Взято:

- missing or partial requirements, цитировать строку спеки → Do every requirement
- implemented but looks wrong → Do it the way the task says
- behaviour that wasn't asked for (scope creep) → Add nothing unasked

Не взято:

- поиск спеки в трекере, `docs/`, `specs/` — материал собирает reviewing-code на шаге Gather
- ось Standards и базовый набор запахов Фаулера — это сопровождаемость и архитектура

### implement, implement-spec, tdd → implement

`skills/engineering/implement/SKILL.md`, `skills/engineering/implement-spec/SKILL.md`, `skills/engineering/tdd/SKILL.md`, коммит `558baad`, проверено 2026-12-29.

Взято:

- короткий скилл, который только связывает другие; запускает его пользователь → устройство скилла
- проверки, затем ревью и исправления → Verify, Review
- implement-spec: context pointers, заметки субагента в папке вне репозитория → Delegation, папка запуска

Не взято:

- красный тест раньше кода — не подходит рефакторингу и вёрстке; ожидаемые значения и так заданы до кода. Вернуться, если тесты перестанут ловить ошибки
- согласовывать места тестирования с пользователем — это остановка посреди работы
- коммит в текущую ветку до ревью — коммитит пользователь
- implement-spec: находки ревью исправляет новый субагент — у нас тот же, причина в записи о poteto-mode
- implement-spec: граф тикетов, worktree и субагент на каждый тикет — один запуск берёт одну задачу
- словарь `codebase-design` (seam, depth, adapter) — форму задаёт code-architecture
- антипаттерны тестов из tdd — они о том, как писать тест, а не что тестировать; вернуться позже

### to-spec, tdd, codebase-design → planning-tests

`skills/engineering/to-spec/SKILL.md`, `skills/engineering/tdd/SKILL.md` и `mocking.md`, `skills/engineering/codebase-design/SKILL.md` и `DEEPENING.md`, коммит `558baad`, проверено 2026-12-29.

Взято:

- to-spec: тестировать на самом высоком шве, лучше на существующем → Scenarios first
- mocking: моки только на границах системы → Scenarios first
- codebase-design: если к логике не подобраться через интерфейс, модуль не той формы → Unit tests by risk; в `implement` план тестов называет логику, выносит её этап Code
- tdd: ожидаемое значение из независимого источника → Plan

Не взято:

- «the ideal number is one»: тестировать только на верхнем шве — вариации данных проверяются юнитами, решение пользователя
- согласование швов с пользователем — план составляется и в автономном цикле
- категории зависимостей, replace don't layer из DEEPENING — сверх минимума, вернуться, если понадобится

### tdd, codebase-design → code-architecture

`skills/engineering/tdd/mocking.md`, `skills/engineering/codebase-design/SKILL.md` и `DEEPENING.md`, коммит `558baad`, проверено 2026-12-30.

Взято в `boundaries.md`, правило 5:

- внешняя зависимость передаётся снаружи, а не создаётся внутри → подмена в одной точке, но можно и конфигурацией, например base URL
- время и случайность — тоже граница → передаются в бизнес-правила аргументами
- один адаптер — шов мнимый, два — настоящий → интерфейс только при двух настоящих реализациях

Не взято:

- тестовый адаптер считается вторым — иначе интерфейс появится у каждого внешнего сервиса
- порт и адаптер для своих сервисов за сетью — достаточно той же единой точки входа
- отдельная функция на каждую внешнюю операцию вместо общего fetch — сверх минимума, вернуться, если подмена в тестах обрастёт условиями

## ponytail, версия 5.2.0

### ponytail-review → reviewing-code

`skills/ponytail-review/SKILL.md`, проверено 2026-12-14.

Взято:

- сквозная нумерация находок, чтобы пользователь мог сказать «исправь 2 и 5»
- строка `Not checked:` в конце отчёта

Не взято:

- все проверки в одном агенте без изоляции контекста

### ponytail-review → code-correctness

`skills/ponytail-review/SKILL.md`, разделы «Bug», «Risk», «Scale», «Missing test», версия 5.4.0, коммит `c018488`, проверено 2026-12-17.

Взято:

- каждой находке нужен конкретный случай «этот вход ведёт к этому неверному результату»
- empty, zero, last item, rounding, time zones → Handle edge inputs
- значения чуть ниже и чуть выше каждой границы, сверенные с правилом кода, а не только с примерами задачи → Handle edge inputs
- caller broken by the change, grep every caller → Keep callers working
- fix applied in one caller while the shared function stays broken → Fix every instance
- writes in the wrong order, no transaction → Define the failure path
- check-then-write races → Keep state consistent
- risky new logic (branch, parser, money, security, data writes, bug fix) без теста → Test what can break

Не взято:

- безопасность, нагрузка, скорость, lean — отдельные линзы, а не корректность задачи
- оценка ожидаемой нагрузки из README и деплоя — то же

### ponytail-task-to-pr → implement

`skills/ponytail-task-to-pr/SKILL.md`, шаг 4a, коммит `c018488`, проверено 2026-12-29.

Взято:

- готовый промпт субагента, в котором заполняются только пропуски → Delegation, свой промпт у Architecture и у Code

Не взято:

- до 10 раундов ревью с публикацией находок в PR — у нас один раунд, PR только по просьбе
- новый ревьюер на каждый раунд — раунд один, независимость даёт reviewing-code

### ponytail → planning-tests

`skills/ponytail/SKILL.md`, `skills/ponytail-review/SKILL.md`, раздел «Missing test», коммит `c018488`, проверено 2026-12-29.

Взято:

- тест нужен рискованной логике: ветвление, парсер, деньги, безопасность, запись данных → Unit tests by risk

Не взято:

- «one good test, not coverage» — на рискованную логику по случаю на ветку и сторону границы, как в code-correctness

## garrytan/gstack, версия 1.112.1.0

### test-audit, plan-eng-review → planning-tests

`test-audit/SKILL.md`, раздел «Test value bar», `plan-eng-review/SKILL.md`, коммит `9b779b2be`, проверено 2026-12-29.

Взято:

- какая поломка роняет тест и почему её не ловят существующие → Each test catches its own breakage

Не взято:

- карточка ценности на каждый тест, каталог слабых тестов, удаление старых тестов — тяжёлая механика
- plan-eng-review: список того, что план забыл (старые данные, сбой на полпути, параллельные процессы) — сверх минимума, часть ловит code-correctness на ревью

### review → code-correctness

`review/checklist.md`, `review/sections/plan-completion.md`, `review/sections/edge-case-audit.md`, `review/specialists/state-machines.md`, коммит `8c75edb19`, проверено 2026-12-17.

Взято:

- Completeness Gaps (фича на 80–90 %), plan-completion «code that handles a deliverable is not the deliverable» → Do every requirement
- plan-completion CHANGED (та же цель другим способом засчитывается) → Do every requirement
- unintended guard-clause broadening → Add nothing unasked
- sentinel & edge types (`None`/`null`/`undefined` против falsy) → Handle edge inputs
- call-ordering invariants (side effects и хуки при раннем возврате и исключении) → Define the failure path
- Enum & Value Completeness, loosened acceptance → Handle every new value
- state-machines: виды на общей ветке выглядят покрытыми, когда покрыт один → Test what can break
- Gate Integrity (удалённый, пропущенный или ослабленный тест, порог, снапшот) → Keep gates honest

Не взято:

- SQL, LLM Output Trust Boundary, Shell Injection, XSS — безопасность, отдельная линза
- N+1, async/sync, производительность фронтенда — производительность, отдельная линза
- Time Window Safety — покрыто «time zones» в Handle edge inputs
- матрица вид × действие с JSON-записями и проверкой скриптом — тяжёлая механика под их инструменты
- автоисправление очевидных находок, второй ревью через Codex, шкала серьёзности — ревьюер только сообщает и сам задаёт формат
- проверка файлов в соседних репозиториях и запуск валидаторов из plan-completion — ревьюер только читает этот репозиторий
