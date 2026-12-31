<div align="center">

<img src="./docs/assets/Plainext-Pure-CLI.svg" width="100%" alt="Plainext Standalone — a Rainmeter skin for Windows. No JaxCore required." />

**A text-only system monitor for your Windows desktop.**

[![Rainmeter](https://img.shields.io/badge/Rainmeter-Skin-2374AB?style=flat-square)](https://www.rainmeter.net/)
[![Windows](https://img.shields.io/badge/Windows-10%20%2F%2011-0078D4?style=flat-square)](https://www.microsoft.com/windows/)
[![License](https://img.shields.io/badge/License-view%20terms-506070?style=flat-square)](./LICENSE)

[English](#english) · [Русский](#ru) · [Releases](https://github.com/NickOwennss/Plainext-Standalone/releases) · [Original project](https://github.com/Jax-Core/Plainext)

<a href="./docs/assets/Plainext-Desktop.svg"><img src="./docs/assets/Plainext-Desktop.svg" width="100%" alt="Full desktop preview: Plainext on the right shows CPU, RAM, GPU, processes, disks, uptime, network, Recycle Bin and hardware details." /></a>

<sub>Desktop mockup with sample data. Plainext is on the right. · Макет с демонстрационными данными. Скин Plainext — справа.</sub>

</div>

<a id="english"></a>

## English

Plainext shows live system stats as a column of text. See which processes are using the most memory, check disk activity during a download, or keep just the CPU and GPU readings in a corner of your desktop.

This independent fork of [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext) keeps the original text-based design and moves configuration into the skin itself.

### What you can monitor

| Module | Readings |
| :--- | :--- |
| CPU & memory | Processor load and RAM usage |
| Graphics | GPU load and video memory usage |
| Processes | Up to six top processes by CPU, RAM or GPU usage |
| Storage | Disk space and read/write speeds |
| Network | Current download and upload speeds |
| System | CPU, GPU and motherboard information, uptime and Recycle Bin status |

### Install

> [!IMPORTANT]
> Use a **Standalone** package from [this fork’s Releases](https://github.com/NickOwennss/Plainext-Standalone/releases). **Code → Download ZIP** downloads the repository, which may contain the original JaxCore module. If no Standalone package is listed, there is no installer to download from this fork yet.

1. Install and start [Rainmeter](https://www.rainmeter.net/) on Windows 10 or 11.
2. Under **Assets**, download the Standalone `.rmskin` file. If it comes inside a ZIP, extract it first.
3. Double-click the `.rmskin` file and select **Install**.
4. If the skin does not appear, open **Manage Rainmeter → Skins**, expand `PlainextStandalone`, select the main `.ini` file and click **Load**.

<details>
<summary>Manual installation from an unpacked Standalone build</summary>

Copy the entire `PlainextStandalone` folder into your Rainmeter skins directory (normally `Documents\Rainmeter\Skins`). Check that `@Resources` is directly inside `PlainextStandalone`, not inside a second folder of the same name. In Rainmeter, click **Refresh all** and load the main skin.

</details>

### Make it yours

Open the skin’s settings panel to choose visible modules, switch between compact and full layouts, or align text to the left or right. You can also adjust the scale, font and colors, choose a 12- or 24-hour clock and replace the MS-DOS-style greeting with your own text.

<details>
<summary>Optional: CPU and GPU temperatures in builds with LibreHardwareMonitor support</summary>

Temperature readings depend on the build and the sensors available on your hardware. [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases) is not required for the basic monitor.

For builds that use its web server, start LibreHardwareMonitor and enable **Options → Remote Web Server → Run**. With the default port, open [127.0.0.1:8085/data.json](http://127.0.0.1:8085/data.json) on the same PC. Check that the response contains temperature readings for your hardware, then refresh the skin. Keep the server local; the skin does not need Internet access to read these sensors.

</details>

<a id="ru"></a>

## Русский

**Plainext Standalone** — текстовый скин для мониторинга системы на рабочем столе Windows. Можно посмотреть, какие процессы занимают больше всего памяти, проследить за записью на диск во время загрузки или оставить в углу экрана только показатели процессора и видеокарты.

Это независимый форк [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext). Он сохраняет текстовый интерфейс оригинала, но настраивается через собственную панель. **Устанавливать JaxCore не нужно.**

### Что показывает скин

| Модуль | Показатели |
| :--- | :--- |
| Процессор и память | Загрузка CPU и использование оперативной памяти |
| Видеокарта | Загрузка GPU и использование видеопамяти |
| Процессы | До шести процессов с наибольшей нагрузкой на CPU, RAM или GPU |
| Диски | Место на дисках, скорость чтения и записи |
| Сеть | Текущая скорость приёма и передачи данных |
| Система | Сведения о процессоре, видеокарте и материнской плате, время работы системы и состояние корзины |

### Установка

> [!IMPORTANT]
> Ищите сборку **Standalone** в [релизах этого форка](https://github.com/NickOwennss/Plainext-Standalone/releases). Кнопка **Code → Download ZIP** скачивает исходники репозитория, среди которых может быть оригинальный модуль JaxCore. Если сборки Standalone в релизах нет, установщик в этом форке пока не опубликован.

1. Установите и запустите [Rainmeter](https://www.rainmeter.net/) в Windows 10 или 11.
2. В разделе **Assets** скачайте файл Standalone с расширением `.rmskin`. Если он упакован в ZIP, сначала распакуйте архив.
3. Дважды щёлкните по файлу `.rmskin` и нажмите **Установить**.
4. Если скин не появился, откройте **Управление Rainmeter → Скины**, разверните `PlainextStandalone`, выберите основной файл `.ini` и нажмите **Загрузить**.

<details>
<summary>Ручная установка из распакованной сборки Standalone</summary>

Скопируйте папку `PlainextStandalone` целиком в каталог скинов Rainmeter. По умолчанию это `Документы\Rainmeter\Skins`. Проверьте, что `@Resources` находится прямо внутри `PlainextStandalone`, без второй одноимённой папки. В Rainmeter нажмите **Обновить всё** и загрузите основной скин.

</details>

### Настройка

В панели настроек скина выберите нужные модули, включите компактный режим или выровняйте текст по левому либо правому краю. Там же можно изменить масштаб, шрифт и цвета, выбрать 12- или 24-часовой формат времени и заменить приветствие в стиле MS-DOS своим текстом.

<details>
<summary>Дополнительно: температуры CPU и GPU в сборках с поддержкой LibreHardwareMonitor</summary>

Доступность температур зависит от сборки и датчиков оборудования. Для базового мониторинга [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases) не нужен.

Если сборка получает данные через веб-сервер, запустите LibreHardwareMonitor и включите **Options → Remote Web Server → Run**. При стандартном порте откройте на том же компьютере [127.0.0.1:8085/data.json](http://127.0.0.1:8085/data.json). Убедитесь, что в ответе есть показания температуры нужного устройства, затем обновите скин. Для чтения датчиков достаточно локального подключения. Открывать доступ к серверу из интернета не нужно.

</details>

---

### Credits · Авторы

Original design and skin / Оригинальный дизайн и скин — [Jax](https://github.com/EnhancedJax) · [Jax-Core/Plainext](https://github.com/Jax-Core/Plainext)  
Standalone fork / Автономная версия — [NickOwennss](https://github.com/NickOwennss)  
[License · Лицензия](./LICENSE)
