# Plainext Standalone · 1.4.3.1

[Skin files · Файлы скина](PlainextStandalone/) · [Repository layout · Структура репозитория](../docs/repository-layout.md)

## Manual installation and smoke test

Use Windows 10/11 and Rainmeter 4.5 or later. JaxCore is not required.

1. Unload the skin and settings panel. If you already have `PlainextStandalone`, move it outside `Skins` as a backup. Do not overwrite it.
2. Copy the entire `PlainextStandalone` folder from `src` into your Rainmeter skins directory. Check for `Skins\PlainextStandalone\Plainext.ini` and `Skins\PlainextStandalone\@Resources\`.
3. Select **Refresh all** in Rainmeter, then load `PlainextStandalone\Plainext.ini`. Open the settings panel (`Settings\Settings.ini`).
4. Change the number of CPU rows, refresh the skin and check that the setting persists. Check Rainmeter’s log for missing includes and Lua errors. Test temperatures separately if LibreHardwareMonitor is available.

To roll back, unload both configurations, remove the test copy, restore the backup and refresh Rainmeter.

## Ручная установка и проверка

Требуются Windows 10/11 и Rainmeter 4.5 или новее. JaxCore не нужен.

1. Выгрузите скин и панель настроек. Если `PlainextStandalone` уже установлен, перенесите его папку за пределы `Skins` как резервную копию. Не копируйте новые файлы поверх старых.
2. Скопируйте папку `PlainextStandalone` целиком из `src` в каталог скинов Rainmeter. Проверьте пути `Skins\PlainextStandalone\Plainext.ini` и `Skins\PlainextStandalone\@Resources\`.
3. В Rainmeter нажмите **Обновить всё**, загрузите `PlainextStandalone\Plainext.ini` и откройте панель настроек (`Settings\Settings.ini`).
4. Измените число строк CPU, обновите скин и проверьте, сохранилась ли настройка. Посмотрите, нет ли в журнале Rainmeter ошибок подключения файлов и Lua. Если установлен LibreHardwareMonitor, отдельно проверьте температуры.

Для отката выгрузите обе конфигурации, уберите тестовую копию, верните резервную и обновите Rainmeter.

[Подробности об обновлении и настройке датчиков](PlainextStandalone/@Resources/README-RU.txt)
