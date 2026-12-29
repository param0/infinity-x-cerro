<a href="https://param0.github.io/infinity-x-cerro/?lang=ru"><img src="assets/banner.jpg" width="100%" alt="Project Infinity X 17 для nubia Z60 Ultra"></a>

# Project Infinity X 17 для nubia Z60 Ultra

Неофициальная сборка Project Infinity X v4.3 (Android 17, патч безопасности 2026-12-01, GApps в комплекте) для nubia Z60 Ultra (NX721J / cerro) с 13 выверенными правками дерева и автоустановщиком в браузере.

**[Скачать релиз](../../releases/latest)** &nbsp;·&nbsp; **[Прошить прямо из браузера](https://param0.github.io/infinity-x-cerro/flash/)** &nbsp;·&nbsp; **[Попробовать установщик в браузере](https://param0.github.io/infinity-x-cerro/?lang=ru#install)** &nbsp;·&nbsp; [Страница проекта](https://param0.github.io/infinity-x-cerro/?lang=ru) &nbsp;·&nbsp; [In English](README.md)

## Что работает

<a href="https://param0.github.io/infinity-x-cerro/?lang=ru#works"><picture><source media="(prefers-color-scheme: dark)" srcset="assets/status-ru-dark.svg"><img src="assets/status-ru-light.svg" width="100%" alt="Project Infinity X 17 для nubia Z60 Ultra"></picture></a>

Яркая плитка работает, с рамкой — частично, серая — пока нет. На [странице проекта](https://param0.github.io/infinity-x-cerro/?lang=ru#works) плитки можно нажимать, а ниже те же подробности списком:

<details>
<summary><b>Подробный список возможностей</b></summary>
<br>

- **Android 17**. База Android 17 (SDK 37), декабрьский патч безопасности 2026-12-01, GApps уже внутри.
- **Экран 120 Гц**. Плавная герцовка, повышенный запас яркости, быстрая анимация UDFPS и точное смещение UDC-точки.
- **Dolby Atmos**. Встроенный Dolby Atmos, чистые стереодинамики и возвращённый Bluetooth-кодек LHDC.
- **Камеры**. Все объективы и аппаратные кодеки видео (исправлен ABI codec2 288).
- **Wi-Fi 7, 5G, BT**. Wi-Fi 7, 5G/LTE, VoLTE, Bluetooth и исправленный NFC.
- **Material 3 UI**. Обновлённые MD3 Dialer/Messages/Updater, NubiaParts, App Lock и расширенные жесты.
- **A/B OTA**. Обновление 4.2 → 4.3 ставится в неактивный слот без потери приложений и файлов.
- **Сборка с нуля**. Воспроизводимый скрипт build-infinity-cerro.sh со всеми патчами и комментариями.

</details>

## Установка через браузер (Windows / Linux / macOS)

Есть два способа, оба с проверкой контрольной суммы:

- **[Из браузера](https://param0.github.io/infinity-x-cerro/flash/)**: Chrome, Edge или Opera, программы ставить не нужно. Телефон в ADB Sideload, подходят части `part-*` или уже склеенный архив. Скачивает файлы сам браузер по кнопкам на странице.
- **Автоустановщик на компьютере** ниже: сам скачивает релиз, `adb` и `fastboot`, склеивает части. Принимает и ваши файлы.

Больше не нужно вручную склеивать part-00 и part-01 или сверять SHA-256: автоустановщик в браузере сам скачает части, соберёт архив, проверит сумму и запустит adb sideload.

1. Скачайте [архив репозитория](https://github.com/param0/infinity-x-cerro/archive/refs/heads/main.zip) и распакуйте его целиком.
2. Запустите `install.cmd` в Windows (Python и `adb`/`fastboot` скачаются сами, если их нет), `./install.sh` в Linux или `install.command` в macOS.
3. Откроется мастер в браузере: он найдёт телефон, сам скачает последний релиз, проверит контрольные суммы и проведёт установку по шагам.

1. **Подготовьте телефон.** Разблокируйте загрузчик. Если ставите поверх другой прошивки, сохраните важные файлы заранее.
2. **Запустите автоустановщик.** Распакуйте архив и откройте <code>install.cmd</code> (Windows), <code>./install.sh</code> (Linux) или <code>install.command</code> (macOS).
3. **Дождитесь завершения sideload.** Установщик сам скачает <code>part-00</code> и <code>part-01</code>, склеит их, сверит SHA-256 и прошьёт телефон.

<details>
<summary><b>Запуск из командной строки (без браузера)</b></summary>
<br>

```sh
./install.sh --console
```

Все параметры покажет `./install.sh --help`.

</details>

<details>
<summary><b>Сборка из исходников и ручная прошивка</b></summary>
<br>

Сборка из исходников:

```bash
bash build-infinity-cerro.sh
```

Быстрый консольный скрипт без браузера: `bash flash-ota.sh` (или `./install.sh --console`). Все 13 правок дерева и патчи лежат в `build-infinity-cerro.sh` и `patches/`.

</details>

## Частые вопросы

<details>
<summary><b>Нужен ли Format Data при обновлении с 4.2 на 4.3?</b></summary>
<br>

Нет! Это полный A/B OTA-пакет — при обновлении с Infinity X данные сохраняются. Format Data нужен только при переходе с другой прошивки.

</details>

<details>
<summary><b>Почему архив в релизе разбит на part-00 и part-01?</b></summary>
<br>

Из-за лимита GitHub 2 ГБ на файл. Автоустановщик скачивает и склеивает их автоматически, вручную ничего делать не нужно.

</details>

<details>
<summary><b>Как собрать прошивку самому?</b></summary>
<br>

Запустите <code>bash build-infinity-cerro.sh</code> (нужно ~280 ГБ с нуля или ~60 ГБ для инкрементальной пересборки).

</details>

---

Другие проекты для nubia Z60 Ultra (`cerro`): [Windows 11](https://github.com/param0/Nubia-Z60-Ultra-Windows) · [Arch Linux ARM](https://github.com/param0/Nubia-Z60-Ultra-ArchLinuxARM) · [UEFI Boot Menu](https://github.com/param0/Nubia-Z60-Ultra-UEFI) · [uwuAOSP 17](https://github.com/param0/uwuaosp-cerro) · [AERA Recovery](https://github.com/param0/aera-cerro-build)
