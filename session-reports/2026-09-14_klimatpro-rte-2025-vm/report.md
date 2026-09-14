# Handoff: Revit-шаблон КЛИМАТ-ПРО — кандидат RTE 2025 с библиотекой VM v7 и приёмка (закрытие сессии 2026-09-14 с DANIIL-LAPTOP)

## TL;DR
- Сверили, где остановился шаблон (живой — RTE 2022/2025 КЛИМАТ-ПРО, Codex 15.08), прочитали всю работу Codex, прошли read-only гейт extractor 2025, зафиксировали пять решений владельца.
- По решению «медь VM v7 — зашить в RTE» собран и проверен кандидат `KlimatPro_2025_vm.rte` (71/71 семейство, трассировка меди целая, extractor PASS); чек-лист и интерактивный дашборд приёмки выданы владельцу.
- Осталось: ответы владельца в дашборде → при «Принято» перевести кандидат в канон 2025; при замечаниях — править и повторять гейт. Revit 2022 отложен владельцем.

## Состояние артефактов

Корень проекта: `C:\Users\Даниил\Yandex.Disk\Компьютер DANIILPC\Revit\Работа Claude` (единственный экземпляр, синк Я.Диском; git в этом корне не используется, коммитов нет и не нужно). Ядро проекта: `Claude/CLAUDE.md` → `Claude/STATUS.md` → верх `Claude/ЖУРНАЛ СЕССИЙ.md` → `Claude/FACTS.md` — всё обновлено в этой сессии.

Ключевые файлы (относительно корня):
- `work/2026-09-14_vm-copper-library-rte/out/KlimatPro_2025_vm.rte` — кандидат, 27 914 240 байт, SHA-256 `C12EC8C9B449504AD09E310C67298C956BDE8206144B6B0976C4C295B34F7288`. Статус: `candidate_owner_review_pending` (`KlimatPro_Revit/templates/revit/build-manifest.json` → `candidates[0]`). Канон 2025 пока прежний: `KlimatPro_Revit/templates/revit/2025/КЛИМАТ-ПРО_ОВиК_2025.rte`, SHA-256 `A48EF8DA…3916B0`.
- `work/2026-09-14_vm-copper-library-rte/out/` — доказательства: `embed-result_r4_pass.json`, `template-contract-2025-vm.json` (извлечение v0.2.0, 16 МБ), `compare-candidate.txt`, `inventory-2025-vm.txt`, `expected_families.txt`.
- `KlimatPro_Revit/tools/template_library/` — инструмент `embed_vm_library.py` + README + tests (4/4); адаптеры запуска через Routes в `work/2026-09-14_vm-copper-library-rte/` (`revit_routes.py`, `run_embed_via_routes.py`, `run_extractor_active_via_routes.py`).
- `docs/2026-09-14_чек-лист-просмотра-RTE-2025-VM.md` — чек-лист владельцу (23 пункта, аудит пройден после 5 исправлений).
- Дашборд-артефакт: https://claude.ai/code/artifact/3270ae14-95e7-404e-9a41-c432fad5ce5e (исходник `work/2026-09-14_vm-copper-library-rte/dashboard/rte-2025-review.html`, capability `db`). Ответы владельца — коллекция `checks` (док на пункт: `status` accepted|remark, `note`, `updated_at`) и документ `verdict/main`. На момент закрытия сессии ответов нет (обе выборки пустые).
- Отчёты сессий проекта: `Claude/session-reports/2026-09-11_template-contract-gate-2025/report.md` (точка продолжения + полная картина работы Codex) и `Claude/session-reports/2026-09-14_vm-copper-library-rte/report.md` (сборка кандидата, прогоны 1–4, гейт, чек-лист, дашборд, handoff по 2022).
- Стейдж на ноутбуке: `C:\rvt_stage\klimatpro_vm_library\` (копии RTE r1–r4, `vm_v7_source.rvt`, `alt_source.rte` = KP215, `fallback/`, `out/`). Можно удалить после замены канона.
- Revit 2025 на ноутбуке был запущен мной; в нём открыт кандидат (документ `KlimatPro_2025_vm`). Закрывать можно без сохранения — файл уже записан.

Решения владельца, записанные в `Claude/FACTS.md`:
- Р27 (14.09): приёмка пилотов позже; Samsung ×3 и медный отвод приняты в работе (`owner_live_acceptance` в `KlimatPro_Revit/library/index.json`, статус оставлен `machine_accepted` — контракт валидатора требует каталог и flex-отчёт для `ready`); «Тверь СОБЛ» согласована; зонты v9.1 не работают (старая методика), не переделывать; медь VM v7 — в RTE; «Золотой сазан» закрыт.
- Р28 (14.09): Revit 2022 отложен, «пока хватит 2025»; паритет 2022↔2025 для замены канона 2025 не требуется.

## Открытые вопросы
- Ответы владельца в дашборде (21 пункт + итог). Ключевые три: галочка «считать в спеке», окраска VM-систем фильтрами ADSK (могут быть настроены на ADSK-системы Х3/Х4/Х5, а не VM — тогда решение о перенастройке фильтров), автосборка медных фитингов.
- Вопросы-развилки внутри дашборда: оставить ли рядом три ADSK-системы кондиционирования и три VM; нужна ли постоянная таблица дозаправки в RTE; что делать с `VM_НБ_Сплит` (в 2025 при редактировании даёт «Зависимости не выполняются», в проекте работает, как в KP215); удалить ли наследие ADSK (импосты витража, системная панель, СШПЭ/ПП-фитинги); ставить ли плагин КЛИМАТ-ПРО на ноутбук.
- Замена канона при «Принято»: скопировать кандидат в `KlimatPro_Revit/templates/revit/2025/`, прежний канон — в `Revit шаблон наш/Прошлые версии/` с датой; обновить `build-manifest.json` (outputs[2025]: sha256/size/build_result/audit_path, `candidates[0].status`), `contracts/live-gates.json` (extractor-2025 evidence на новое извлечение; `template-build-parity.json` останется на старой паре — 2022 отложен, отразить в контракте/STATE), `_meta/STATE.md`, `_meta/ROADMAP.md` R1, `Claude/STATUS.md`, `Claude/FACTS.md` §6, журнал; прогнать `validate_product.py` (ожидаемо `ok=true`) и pytest (82).
- Дальше по `KlimatPro_Revit/_meta/STATE.md`: live-гейты плагина (DXF-блоки, проёмы, подключения оборудования, Claude Code MCP) требуют установленного расширения; наполнение пилота «Шагал 265» и приёмка пилотов — по готовности владельца.

## Ловушки этой сессии (не переоткрывать)
- Канал в Revit на ноутбуке: MCP-обёртка Revit-Connector может не подняться; работает прямой `POST http://127.0.0.1:48884/revit_mcp/execute_code/` (хелпер `revit_routes.py`: код-файл ASCII, пути кириллицей через токены `__NAME__` → `\u`-эскейпы). `execute_code` работает без активного документа; `UIApplication` = `pyrevit.HOST_APP.uiapp`; целевую копию активировать `OpenAndActivateDocument`; активный документ из API не закрывается.
- pyRevit CLI runner (`pyrevit run`) на ноутбуке не работает: Revit 2025.1 в журнальном режиме падает на лицензии (`Adlsdk Error:(20)`) до загрузки add-in.
- `FamilyDocument.LoadFamily(target)` нельзя при открытой Transaction в целевом документе (открытая TransactionGroup допустима). `EditFamily` семейства с невыполнимыми зависимостями показывает модальное окно даже при подписке на `FailuresProcessing` — нужен человек у экрана («Отмена»).
- Библиотека VM v7: RVT на Я.Диске пересохранён в 2025; папка `Семейства/` — 72 RFA формата 2019 (имена без префикса `VM_Медь_`, карта переименований `Revit шаблон наш/Прошлые версии/_plan_rename.txt`).
- Я.Диск отдаёт RFA плейсхолдерами: CPython `open().read()` → `OSError 22`, pytest виснет без вывода; прогрев `[IO.File]::ReadAllBytes`.
- Bash-heredoc в этом окружении схлопывает `\\` → `\`: код с бэкслэшами писать файлом через Write, не heredoc'ом.
- Валидатор `validate_product.py` намеренно требует 15 gate_id, которых нет в `live-gates.json` (fail-closed Codex), `technical_core_ready=false` — это норма до прогона harness'ов.

## Промпт для нового чата

> Привет. Это продолжение сессии «Revit-шаблон КЛИМАТ-ПРО: кандидат RTE 2025 с библиотекой VM v7» с DANIIL-LAPTOP. Рабочая папка: `C:\Users\Даниил\Yandex.Disk\Компьютер DANIILPC\Revit\Работа Claude`.
>
> Что было сделано:
> - Собран и проверен кандидат `work/2026-09-14_vm-copper-library-rte/out/KlimatPro_2025_vm.rte` (SHA-256 `C12EC8C9…7288`): медь VM v7 зашита в RTE 2025 (71/71 семейство, routing_broken=0, extractor v0.2.0 PASS). Канон 2025 пока прежний; кандидат ждёт приёмки владельцем.
> - Владельцу выданы чек-лист `docs/2026-09-14_чек-лист-просмотра-RTE-2025-VM.md` и дашборд https://claude.ai/code/artifact/3270ae14-95e7-404e-9a41-c432fad5ce5e (ответы — в db артефакта: коллекция `checks`, документ `verdict/main`).
> - Решения владельца записаны в `Claude/FACTS.md` Р27–Р28: Revit 2022 отложен, «Золотой сазан» и зонты закрыты, Samsung и отвод приняты в работе.
>
> Что нужно сделать:
> 1. Прочитать ядро проекта: `Claude/CLAUDE.md` → `Claude/STATUS.md` → две верхние записи `Claude/ЖУРНАЛ СЕССИЙ.md` → `Claude/FACTS.md` (§2 Р27–Р28, §6).
> 2. Снять ответы владельца из дашборда (Artifact read_db по URL выше: `checks` и `verdict/main`). Если ответов нет — спросить владельца, смотрел ли он кандидат.
> 3. При итоге «Принято» — перевести кандидат в канон 2025 по списку из раздела «Открытые вопросы» отчёта handoff (копия в `templates/revit/2025/`, старый канон в «Прошлые версии», `build-manifest.json`, `live-gates.json`, `_meta/STATE.md`, `_meta/ROADMAP.md`, STATUS/FACTS/журнал, затем `validate_product.py` и pytest). При замечаниях — разобрать по пунктам, править инструментом `KlimatPro_Revit/tools/template_library/embed_vm_library.py` через Routes (адаптеры в `work/2026-09-14_vm-copper-library-rte/`), повторить гейт экстрактора.
> 4. Дальше — следующий шаг из `KlimatPro_Revit/_meta/STATE.md`.
>
> Контекст лежит в:
> - `~/.claude/session-reports/2026-09-14_klimatpro-rte-2025-vm/report.md` (этот handoff, включая ловушки канала Revit на ноутбуке)
> - `Claude/session-reports/2026-09-14_vm-copper-library-rte/report.md` и `Claude/session-reports/2026-09-11_template-contract-gate-2025/report.md`
>
> Перед началом прочитай текущие проектные инструкции и материальный статус. Agents и skills выбирай по нативным описаниям. Работа в Revit — только на изолированных копиях, с хэшами до/после и записью в журнал; артефакты с числами — через auditor перед выдачей.
