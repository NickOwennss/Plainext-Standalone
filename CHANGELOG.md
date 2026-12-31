# Plainext Standalone · Changelog / История изменений

[English](#english) · [Русский](#ru) · [README](README.md) · [Releases](https://github.com/NickOwennss/Plainext-Standalone/releases) · [Feedback / Отзывы](https://github.com/NickOwennss/Plainext-Standalone/issues/new/choose)

<a id="english"></a>

## English

### 1.4.3.1 — Beta 1 · 2026-12-31

[Download `v1.4.3.1-beta.1`](https://github.com/NickOwennss/Plainext-Standalone/releases/tag/v1.4.3.1-beta.1), the first public beta of Plainext Standalone. The skin version remains `1.4.3.1`.

**What changed since 1.4.3**

- The skin can now read CPU and GPU temperatures from LibreHardwareMonitor’s local `data.json` endpoint, with WMI as a fallback. This adds an option for systems where the WMI namespace is missing.
- The web server port is configurable (default: `8085`). If you use the server, bind it to the local computer only. See the [setup guide](README.md#english).
- **Upgrading:** back up `PlainextStandalone` outside the Rainmeter `Skins` directory. Replace the old folder rather than merging files, then select the temperature sensors again.

**Repository and testing**

- Imported the existing [Standalone skin](src/PlainextStandalone/) without changing its behavior or version. Preserved the original JaxCore module, workspace and README workflow in [legacy/](legacy/), where the workflow no longer runs.
- Documented the [repository layout](docs/repository-layout.md), [manual installation and testing](src/README.md). Updated the Pure CLI README for Beta 1.
- Added bilingual issue forms that apply `bug`, `enhancement` or `compatibility` automatically. [Compatibility reports](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=compatibility_report.yml) are welcome even when everything works.

### Earlier development builds

These entries describe development milestones, not separate public GitHub releases. For current setup instructions, use the [README](README.md#english).

| Build | Changes |
| :--- | :--- |
| **1.4.3** | Replaced experimental AMD-specific temperature collection with LibreHardwareMonitor via WMI. Added automatic and manual selection of separate CPU and GPU sensors. |
| **1.4.2** | Moved separators below the process lists. Revised GPU polling through AMD ADL and tried reading CPU temperatures from AMD Adrenalin CSV logs. |
| **1.4.1** | Changed row controls to refresh the main skin without reloading the settings panel. Added experimental GPU temperature readings via AMD ADL. |
| **1.4** | Added optional temperatures via LibreHardwareMonitor. Made CPU, RAM and GPU lists independently adjustable from 1 to 16 rows. Automatic CPU mode follows the physical core count, up to 16. |
| **1.3.1** | Adjusted the separator between CPU and RAM, panel margins and clickable areas for the three color controls. |
| **1.3** | Reworked the multiline prefix editor, added color previews and opacity controls, and replaced numeric font weights with a bold toggle. Revised GPU memory formatting. |
| **1.2** | Added CPU rows based on physical cores, a RAM and page file summary, a prefix editor and a 10 ms minimum refresh interval with 5 ms steps. Matched GPU memory counters to process IDs. |
| **1.1** | Reworked the clock, Windows build information, drive details and spacing. Moved hardware details to the bottom and added a GPU memory column. |
| **1.0** | Adapted [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext) to run in Rainmeter without JaxCore. Added a built-in Russian settings panel for modules, drives and appearance. |

---

<a id="ru"></a>

## Русский

### 1.4.3.1 — Beta 1 · 2026-12-31

[Скачать `v1.4.3.1-beta.1`](https://github.com/NickOwennss/Plainext-Standalone/releases/tag/v1.4.3.1-beta.1) — первую публичную бета-версию Plainext Standalone. Версия самого скина остаётся `1.4.3.1`.

**Что изменилось по сравнению с 1.4.3**

- Скин теперь получает температуры CPU и GPU из локального `data.json` LibreHardwareMonitor. Резервный источник — WMI. Новый способ позволяет читать показания и на компьютерах, где нет пространства имён WMI для LibreHardwareMonitor.
- Порт веб-сервера можно изменить. По умолчанию используется `8085`. Если включаете сервер, ограничьте доступ локальным компьютером. Подробнее — в [инструкции по настройке](README.md#ru).
- **При обновлении** сохраните копию `PlainextStandalone` за пределами каталога `Skins` Rainmeter. Замените старую папку целиком, не объединяя файлы, и заново выберите датчики температуры.

**Репозиторий и тестирование**

- Перенесли [исходники Standalone](src/PlainextStandalone/) без изменения версии и поведения скина. Оригинальный модуль JaxCore, файл рабочей области и сценарий генерации README сохранили в [legacy/](legacy/). Из этого каталога GitHub Actions сценарий не запускает.
- Описали [структуру репозитория](docs/repository-layout.md), [ручную установку и проверку](src/README.md). Обновили README в стиле Pure CLI для Beta 1.
- Добавили двуязычные формы обращений с автоматическими метками `bug`, `enhancement` и `compatibility`. [Отчёт о совместимости](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=compatibility_report.yml) полезен, даже если всё работает.

### Предыдущие сборки

Ниже описаны этапы разработки, а не отдельные публичные релизы на GitHub. Актуальные инструкции по настройке приведены в [README](README.md#ru).

| Сборка | Изменения |
| :--- | :--- |
| **1.4.3** | Вместо экспериментальных способов получения температур для AMD перешли на LibreHardwareMonitor через WMI. Добавили автоматический и ручной выбор отдельных датчиков CPU и GPU. |
| **1.4.2** | Перенесли разделители под списки процессов. Изменили опрос GPU через AMD ADL и добавили экспериментальное чтение температуры CPU из CSV-журналов AMD Adrenalin. |
| **1.4.1** | При смене числа строк обновляется основной скин без перезагрузки панели настроек. Добавили экспериментальное чтение температуры GPU через AMD ADL. |
| **1.4** | Добавили мониторинг температур через LibreHardwareMonitor и раздельную настройку списков CPU, RAM и GPU от 1 до 16 строк. В автоматическом режиме число строк CPU соответствует числу физических ядер, но не превышает 16. |
| **1.3.1** | Поправили разделитель между CPU и RAM, поля панели настроек и области нажатия трёх кнопок выбора цвета. |
| **1.3** | Переработали редактор многострочного префикса, добавили предпросмотр цвета и настройку прозрачности. Заменили числовой выбор начертания переключателем «Жирный шрифт». Изменили формат отображения памяти GPU. |
| **1.2** | Добавили подбор числа строк CPU по физическим ядрам, сводку по ОЗУ и файлу подкачки, редактор префикса и настройку периода обновления от 10 мс с шагом 5 мс. Связали счётчики памяти GPU с идентификаторами процессов. |
| **1.1** | Переработали часы, вывод номера сборки Windows, сведения о дисках и отступы. Перенесли информацию об оборудовании вниз и добавили столбец памяти GPU. |
| **1.0** | Адаптировали [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext) для работы в Rainmeter без JaxCore. Добавили встроенную панель на русском языке для настройки модулей, дисков и оформления. |
