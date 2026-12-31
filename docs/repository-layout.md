# Repository layout · Структура репозитория

[README](../README.md) · [Changelog · История изменений](../CHANGELOG.md)

| Path · Путь | Purpose · Назначение |
| --- | --- |
| [src/PlainextStandalone/](../src/PlainextStandalone/) | Standalone skin root. Copy only this folder into Rainmeter’s `Skins` directory. · Корневая папка скина. В каталог `Skins` нужно копировать только её. |
| [legacy/](../legacy/) | Original JaxCore files for reference. Do not install or package them with Standalone. · Исходные файлы JaxCore для сравнения. Не устанавливайте и не упаковывайте их вместе со Standalone. |
| [docs/assets/](assets/) | README artwork · Иллюстрации для README |
| [tools/](../tools/) | Maintainer utilities, not part of the skin · Служебные инструменты, не входят в состав скина |
| `dist/` | Local build output, ignored by Git · Локальные сборки, исключённые из Git |
| [LICENSE](../LICENSE) | Original MIT license and copyright notice · Исходная лицензия MIT и уведомление об авторских правах |

## Standalone

[Manual installation and smoke test · Ручная установка и проверка](../src/README.md)

The main configuration is `Plainext.ini`. The settings panel is `Settings/Settings.ini`. Keep `@Resources/` next to `Plainext.ini`: Rainmeter resolves `#@#` relative to the skin root.

Основной файл — `Plainext.ini`, панель настроек — `Settings/Settings.ini`. Оставьте `@Resources/` рядом с `Plainext.ini`: Rainmeter определяет путь `#@#` относительно корневой папки скина.

## Archive · Архив

The original `@Resources/`, `@Start/`, `Core/`, `Main/` and `plainextworkspace.code-workspace` are directly under `legacy/`. The [original README workflow](../legacy/.github/workflows/Dynamic-Readme.yml) is outside the repository’s active `.github/workflows/` directory. The migration is complete. Do not rerun `tools/Move-LegacySkin.ps1`; it describes an earlier layout.

Оригинальные `@Resources/`, `@Start/`, `Core/`, `Main/` и `plainextworkspace.code-workspace` находятся непосредственно в `legacy/`. [Старый сценарий генерации README](../legacy/.github/workflows/Dynamic-Readme.yml) хранится вне рабочей папки `.github/workflows/`. Перенос завершён. Не запускайте `tools/Move-LegacySkin.ps1` повторно: он рассчитан на прежнюю структуру.
