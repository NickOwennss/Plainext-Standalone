# Repository layout · Структура репозитория

| Path | Purpose · Назначение |
| --- | --- |
| `src/PlainextStandalone/` | Target for the standalone Rainmeter skin · Исходники автономного скина после импорта |
| `legacy/Plainext/` | Original module after migration, for reference only · Оригинальный модуль после переноса, только для сравнения |
| `docs/assets/` | README artwork · Графика для README |
| `tools/` | Maintainer utilities, not shipped with the skin · Инструменты разработчика, не входят в скин |
| `dist/` | Local output, ignored by Git · Локальные сборки, не отслеживаются Git |
| `LICENSE` | Original license · Исходная лицензия |

## Migration · Перенос

The table describes the target layout, not an installable build. Inspect the root module and `.github/workflows/` before moving files. Do not migrate a root tree containing Standalone changes as if it were the untouched upstream module.

Таблица описывает целевую структуру, а не готовую сборку. Перед переносом проверьте, что в корне лежит именно исходный модуль, а не доработанная версия Standalone. Проверьте пути и условия запуска в `.github/workflows/`, особенно автоматическую публикацию при отправке коммита.

From the repository root in PowerShell · Из корня репозитория в PowerShell:

```powershell
# Preview only · Только просмотр
./tools/Move-LegacySkin.ps1
# After checking the source and workflows · После проверки исходников и автоматизации
./tools/Move-LegacySkin.ps1 -Apply
git diff --cached --summary
```

Expect only 100% renames. The script does not commit, push, tag or publish. Keep the license and credits in place. After importing Standalone, check include paths and load the skin in Rainmeter without JaxCore. Test settings alignment, color controls and the three process row counts separately before merging.

Ожидаются только переименования со сходством 100 %. Скрипт не создаёт коммитов, не отправляет изменения на GitHub и не публикует релиз. Сохраните лицензию и авторство. После импорта Standalone проверьте пути подключаемых файлов, загрузку без JaxCore, выравнивание настроек, выбор цветов и независимое изменение числа строк для CPU, RAM и GPU.
