<div align="center">

<img src="./docs/assets/Plainext-Pure-CLI.svg" width="100%" alt="Plainext Standalone — a Rainmeter skin for Windows. No JaxCore required." />

**A text-only system monitor for your Windows desktop.**

[![Beta 1](https://img.shields.io/badge/1.4.3.1-BETA%2001-70E000?style=flat-square)](https://github.com/NickOwennss/Plainext-Standalone/releases/tag/v1.4.3.1-beta.1)
[![Rainmeter](https://img.shields.io/badge/Rainmeter-4.5%2B-2374AB?style=flat-square)](https://www.rainmeter.net/)
[![Windows](https://img.shields.io/badge/Windows-10%20%2F%2011-0078D4?style=flat-square)](https://www.microsoft.com/windows/)
[![License](https://img.shields.io/badge/License-MIT-506070?style=flat-square)](./LICENSE)

[English](#english) · [Русский](#ru) · [Releases](https://github.com/NickOwennss/Plainext-Standalone/releases) · [Feedback / Отзывы](https://github.com/NickOwennss/Plainext-Standalone/issues/new/choose) · [Original project](https://github.com/Jax-Core/Plainext)

<a href="./docs/assets/Plainext-Desktop.svg"><img src="./docs/assets/Plainext-Desktop.svg" width="100%" alt="Full desktop preview: Plainext on the right shows CPU, RAM, GPU, processes, disks, uptime, network, Recycle Bin and hardware details." /></a>

<sub>Desktop mockup with sample data. Plainext is on the right. · Макет с демонстрационными данными. Скин Plainext — справа.</sub>

</div>

<a id="english"></a>

## English

Plainext shows live system stats as a column of text. See which processes are using the most memory, check disk activity during a download, or keep just the CPU and GPU readings in a corner of your desktop.

This independent fork of [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext) keeps the original text-based design and moves configuration into the skin itself. **No JaxCore required.**

> [!NOTE]
> [**Beta 1**](https://github.com/NickOwennss/Plainext-Standalone/releases/tag/v1.4.3.1-beta.1) is a public test build, not a stable release. The installer and skin display `1.4.3.1`. The settings panel and calendar are in Russian.

### What you can monitor

| Module | Readings |
| :--- | :--- |
| CPU & memory | CPU load, core and thread counts, RAM and page file usage |
| Graphics | GPU load and video memory usage |
| Processes | 1–16 rows per CPU, RAM or GPU section. CPU can match the physical core count, up to 16 rows. |
| Temperatures | Optional CPU and GPU readings from LibreHardwareMonitor, with separate sensor selection |
| Storage | Disk space and read/write speeds |
| Network | Current download and upload speeds |
| System | CPU, GPU and motherboard information, uptime and Recycle Bin status |

### Install Beta 1

Use Windows 10 or 11 and [Rainmeter 4.5+](https://www.rainmeter.net/). Some features run local Windows PowerShell scripts. If your organization blocks them, leave its security policies in place.

1. Start Rainmeter. If upgrading, unload the skin and settings panel, then move the existing `PlainextStandalone` folder outside `Skins` as a backup.
2. Download and install **one** package from the table below. GitHub’s **Source code** archives and **Code → Download ZIP** contain the repository, not the installation package.
3. If the skin does not appear, select **Refresh all** in Rainmeter, then **Manage → Skins → PlainextStandalone → Plainext.ini → Load**.

| Package | How to install |
| :--- | :--- |
| [Plainext-Standalone-v1.4.3.1-beta.1.rmskin](https://github.com/NickOwennss/Plainext-Standalone/releases/download/v1.4.3.1-beta.1/Plainext-Standalone-v1.4.3.1-beta.1.rmskin) | Double-click the file and select **Install**. |
| [Plainext-Standalone-v1.4.3.1-beta.1.zip](https://github.com/NickOwennss/Plainext-Standalone/releases/download/v1.4.3.1-beta.1/Plainext-Standalone-v1.4.3.1-beta.1.zip) | Extract the archive and copy only `PlainextStandalone` to your Rainmeter skins folder, normally `Documents\Rainmeter\Skins`. |

To verify your download, compare its SHA-256 hash with the entry for that file in [SHA256SUMS.txt](https://github.com/NickOwennss/Plainext-Standalone/releases/download/v1.4.3.1-beta.1/SHA256SUMS.txt).

### Make it yours

Right-click the skin and choose **Plainext · Настройки**. Choose visible modules, switch between compact and full layouts, or align text to the left or right. You can also adjust the scale, font and colors, choose a 12- or 24-hour clock and replace the MS-DOS-style greeting with your own text.

<details>
<summary>Optional: CPU and GPU temperatures</summary>

Start [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases) and check that it shows live temperatures for your hardware. Leave it running. In the skin settings, open **Температуры CPU / GPU → Обновить список**, select the sensors for your devices and click **Применить**.

The skin checks local `data.json` first, then LibreHardwareMonitor’s WMI data. If WMI is unavailable, use the web server **only if you can bind it to `127.0.0.1` or `localhost` before starting it**. Do not expose the port to the network. Check [data.json](http://127.0.0.1:8085/data.json) on the same PC and refresh the sensor list. If you change the default port, update `@Resources\LhmPort.txt` to match.

</details>

### Share your test results

[Report compatibility](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=compatibility_report.yml) even if everything works. Include the beta tag, Windows and Rainmeter versions, and your CPU and GPU models. Remove usernames, computer names and private paths from screenshots and logs before posting.

[Report a bug](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=bug_report.yml) · [Request a feature](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=feature_request.yml)

<a id="ru"></a>

## Русский

**Plainext Standalone** — текстовый скин для мониторинга системы на рабочем столе Windows. Можно посмотреть, какие процессы занимают больше всего памяти, проследить за записью на диск во время загрузки или оставить в углу экрана только показатели процессора и видеокарты.

Это независимый форк [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext). Он сохраняет текстовый интерфейс оригинала, но настраивается через собственную панель. **Устанавливать JaxCore не нужно.**

> [!NOTE]
> [**Beta 1**](https://github.com/NickOwennss/Plainext-Standalone/releases/tag/v1.4.3.1-beta.1) — публичная тестовая сборка, а не стабильный релиз. В установщике и скине указана версия `1.4.3.1`. Панель настроек и календарь — на русском языке.

### Что показывает скин

| Модуль | Показатели |
| :--- | :--- |
| Процессор и память | Загрузка CPU, число ядер и потоков, использование оперативной памяти и файла подкачки |
| Видеокарта | Загрузка GPU и использование видеопамяти |
| Процессы | От 1 до 16 строк отдельно для CPU, RAM и GPU. Для CPU можно выбрать автоматический режим по числу физических ядер, но не более 16 строк. |
| Температуры | Температуры CPU и GPU через LibreHardwareMonitor с отдельным выбором датчиков |
| Диски | Место на дисках, скорость чтения и записи |
| Сеть | Текущая скорость приёма и передачи данных |
| Система | Сведения о процессоре, видеокарте и материнской плате, время работы системы и состояние корзины |

### Установка Beta 1

Понадобятся Windows 10 или 11 и [Rainmeter 4.5+](https://www.rainmeter.net/). Некоторые функции используют локальные скрипты Windows PowerShell. Если их запуск запрещён в вашей организации, не отключайте политики безопасности.

1. Запустите Rainmeter. Если обновляете скин, выгрузите его и панель настроек. Переместите старую папку `PlainextStandalone` за пределы `Skins` в качестве резервной копии.
2. Скачайте и установите **один** из двух пакетов в таблице ниже. Архивы **Source code** и **Code → Download ZIP** содержат весь репозиторий, а не установочный пакет.
3. Если скин не появился, нажмите в Rainmeter **Обновить всё**, затем откройте **Управление → Скины → PlainextStandalone → Plainext.ini → Загрузить**.

| Пакет | Как установить |
| :--- | :--- |
| [Plainext-Standalone-v1.4.3.1-beta.1.rmskin](https://github.com/NickOwennss/Plainext-Standalone/releases/download/v1.4.3.1-beta.1/Plainext-Standalone-v1.4.3.1-beta.1.rmskin) | Дважды щёлкните по файлу и нажмите **Установить**. |
| [Plainext-Standalone-v1.4.3.1-beta.1.zip](https://github.com/NickOwennss/Plainext-Standalone/releases/download/v1.4.3.1-beta.1/Plainext-Standalone-v1.4.3.1-beta.1.zip) | Распакуйте архив и скопируйте только папку `PlainextStandalone` в каталог скинов Rainmeter, по умолчанию `Документы\Rainmeter\Skins`. |

Для проверки скачанного файла сравните его контрольную сумму SHA-256 со строкой с тем же именем в [SHA256SUMS.txt](https://github.com/NickOwennss/Plainext-Standalone/releases/download/v1.4.3.1-beta.1/SHA256SUMS.txt).

### Настройка

Нажмите правой кнопкой мыши по скину и выберите **Plainext · Настройки**. В панели можно выбрать модули, включить компактный режим или выровнять текст по левому либо правому краю. Там же можно изменить масштаб, шрифт и цвета, выбрать 12- или 24-часовой формат времени и заменить приветствие в стиле MS-DOS своим текстом.

<details>
<summary>Дополнительно: температуры CPU и GPU</summary>

Запустите [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases) и убедитесь, что он показывает текущие температуры устройств. Оставьте программу запущенной. В настройках скина откройте **Температуры CPU / GPU → Обновить список**, выберите датчики нужных устройств и нажмите **Применить**.

Скин сначала проверяет локальный `data.json`, затем обращается к WMI LibreHardwareMonitor. Если WMI недоступен, включайте веб-сервер **только если до запуска можно ограничить его адресом `127.0.0.1` или `localhost`**. Не открывайте порт для доступа из сети. Проверьте [data.json](http://127.0.0.1:8085/data.json) на том же компьютере и обновите список датчиков. Если изменили порт, укажите тот же номер в `@Resources\LhmPort.txt`.

</details>

### Как сообщить о результатах тестирования

[Отправьте отчёт о совместимости](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=compatibility_report.yml), даже если всё работает. Укажите тег сборки, версии Windows и Rainmeter, модели процессора и видеокарт. Перед публикацией скройте на скриншотах и в журналах имена пользователей, названия компьютеров и личные пути к файлам.

[Сообщить об ошибке](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=bug_report.yml) · [Предложить улучшение](https://github.com/NickOwennss/Plainext-Standalone/issues/new?template=feature_request.yml)

---

### Credits · Авторы

Original design and skin / Оригинальный дизайн и скин — [Jax](https://github.com/EnhancedJax) · [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext)  
Standalone fork / Автономная версия — [NickOwennss](https://github.com/NickOwennss)  
[License · Лицензия](./LICENSE)
