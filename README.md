<div align="center">

<img src="assets/infinity-x-logo.png" width="96" height="96" alt="Project Infinity X Logo"/>

# Project Infinity X 17 · nubia Z60 Ultra

**Неофициальная сборка Project Infinity X v4.3 (Android 17) для nubia Z60 Ultra (`NX721J` / `cerro`).**

Скрипт воспроизводимой сборки, 13 выверенных на живом устройстве правок дерева, патчи и готовые OTA-релизы.

![Version](https://img.shields.io/badge/Infinity%20X-v4.3-0EA5E9?style=flat-square)
![Android](https://img.shields.io/badge/Android-17%20(SDK%2037)-283852?style=flat-square)
![Security Patch](https://img.shields.io/badge/Security%20Patch-2026--12--01-191D24?style=flat-square)
![Device](https://img.shields.io/badge/Device-nubia%20Z60%20Ultra%20(cerro)-283852?style=flat-square)
![Variant](https://img.shields.io/badge/Variant-GAPPS%20%C2%B7%20UNOFFICIAL-191D24?style=flat-square)

**Русский** · [English](README.en.md)

[Скачать релиз](../../releases/latest) · [Что нового в 4.3](#что-нового-в-v43) · [Установка](#установка) · [Что исправлено](#что-исправлено) · [Сборка](#сборка-из-исходников)

</div>

---

> [!WARNING]
> Сборка **неофициальная** и не поддерживается командой Project Infinity X. Перед установкой сделайте резервную копию важных данных; ответственность за прошивку устройства лежит на вас.

### Сводка актуального релиза

| Параметр | Значение |
| :--- | :--- |
| **Версия** | `Project_Infinity-X-4.3-cerro-10.12.2026` |
| **Android** | 17 (`CP2A.260605.016`), SDK 37 |
| **Патч безопасности** | `2026-12-01` (декабрь 2026) |
| **Вариант** | `GAPPS` · `UNOFFICIAL` · `userdebug` |
| **Деревья устройства** | `nukisystems` + `Evolution-X-Devices` (ветка `cnb`) |
| **Мейнтейнер** | `sasha_paramonov` |

---

## Что нового в v4.3

### Изменения Project Infinity X 4.3 (upstream)

- **Система и безопасность:**
  - База обновлена до **Project Infinity X v4.3**, влит декабрьский патч безопасности Android (**2026-12-01**).
  - Возвращена поддержка Bluetooth-кодека **LHDC** для совместимых устройств.
  - Нажатие на дату в заголовке шторки теперь открывает «Календарь».
  - Исправлен баг с плиткой NFC для второстепенных пользователей.
  - Исправлен «розовый экран» в ряде игр (включая *Free Fire Max*) и улучшена игровая совместимость.
- **Интерфейс и приложения:**
  - «Звонилка» (Dialer), «Сообщения» и «Обновление системы» (Updater) переведены на современный **Material Compose (MD3)**, обновлены иконки контактов и диалогов.
  - На экране вызова добавлены настройки вида аватара и расположения имени контакта.
  - Обновлён интерфейс приложения «Погода» — добавлена поддержка индекса качества воздуха (**AQI**).
  - Увеличен запас максимальной яркости экрана.
- **Плавность, дисплей и автономность:**
  - Улучшена работа частоты обновления экрана (плавнее переходы и ниже расход в простое).
  - Ускорена и сглажена анимация разблокировки подэкранным сканером (UDFPS) при выключенном экране.
  - Плееры с активным воспроизведением больше не выгружаются агрессивным standby-режимом.
- **Блокировка приложений и жесты:**
  - Исправлена настройка таймаута App Lock, добавлена возможность защитить само приложение «Настройки».
  - Исправлено мерцание уведомлений на экране ввода PIN/пароля.
  - Расширены жесты навигации (свайп тремя пальцами, встряхивание, быстрое касание) + запуск произвольных приложений по жесту.
  - В записи экрана можно отключить 3-секундный обратный отсчёт; исправлены «зависшие» элементы интерфейса после частичного скриншота, а также мелкие баги с регулировкой яркости по статусбару и залипающим размытием уведомлений на рабочем столе.

### Изменения в сборке и инструментарии

- **`build-infinity-cerro.sh` готов к инкрементальным обновлениям:**
  - Умная проверка свободного места (`60 ГБ`, когда `.repo` и `out/` уже на диске, вместо `280 ГБ` с нуля).
  - Автоматический сброс отслеживаемых локальных правок перед `repo sync` и их повторное идемпотентное применение после синка.
  - Автоматический `m installclean` (`INSTALLCLEAN=auto`) при смене версии ROM (`4.2 → 4.3`) — в образ не попадают удалённые пакеты (например, убранный из манифеста 4.3 `AppLocker`), при этом кэш Soong/Ninja и `ccache` полностью сохраняются.
- **Добавлен помощник [`flash-ota.sh`](flash-ota.sh):** одна команда склеивает части, сверяет `SHA256SUMS` и запускает `adb sideload`.
- Все 13 правок дерева (codec2 ABI `288`, Dolby Atmos, UDC-точка, часы по центру, фикс SystemUI, SELinux/Treble и др.) проверены и работают на 4.3.

---

## Установка

> [!TIP]
> **Обновляетесь с Project Infinity X 4.2 → 4.3?** Вайп `/data` **не нужен** — это полный A/B OTA-пакет с `payload.bin`, он ставится в неактивный слот и не трогает приложения, настройки и файлы. Просто прошейте архив через `adb sideload`.

### Что нужно заранее

- Разблокированный загрузчик.
- Recovery с поддержкой `adb sideload` полного OTA-пакета (штатный recovery из этого же релиза, OrangeFox или TWRP под `cerro`).
- `adb` и `fastboot` на ПК (`platform-tools` от Google).

Вайп `/data` нужен только при переходе с **другой** прошивки (не Infinity X) или если после грязной установки система ведёт себя странно — см. [«Грязная прошивка»](#грязная-прошивка-чего-ждать).

### Быстрый способ (Linux / macOS)

Скачайте обе части пакета (`.part-00`, `.part-01`) и `SHA256SUMS` из [последнего релиза](../../releases/latest) в одну папку, затем выполните:

```bash
bash flash-ota.sh
```

Скрипт сам склеит архив, проверит контрольные суммы `SHA256SUMS`, запросит подтверждение, переведёт телефон в `sideload-auto-reboot` и прошьёт OTA. Если нужно только склеить и проверить файл без прошивки: `bash flash-ota.sh --rejoin-only`.

### Вручную: Шаг 1 — Скачать и склеить

Пакет разрезан на две части, так как GitHub ограничивает размер файла 2 ГиБ. Скачайте **обе** части и `SHA256SUMS` из [релиза](../../releases/latest) в один каталог.

**Linux / macOS:**

```bash
cat Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip.part-* \
  > Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip
sha256sum -c SHA256SUMS
```

**Windows (PowerShell):**

```powershell
cmd /c copy /b Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip.part-00 ^
  + Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip.part-01 ^
  Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip
Get-FileHash Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip -Algorithm SHA256
```

Ожидаемый `SHA-256` склеенного архива:

```text
7cc676440914d3d7f5d0feeb00fce6fed33af70b671152a7d6789d91dc9fe5ad
```

> [!NOTE]
> Проверка суммы обязательна: на битом или недокачанном архиве `adb sideload` выдаст `E: footer is wrong` или оборвётся на 47%.

### Вручную: Шаг 2 — Прошить

```bash
adb reboot sideload-auto-reboot
adb sideload Project_Infinity-X-4.3-cerro-10.12.2026-GAPPS-UNOFFICIAL.zip
```

- Суффикс `-auto-reboot` переводит recovery сразу в режим приёма и сам перезагружает телефон после завершения. Если устройство вышло в меню recovery — выберите **Apply update → Apply from ADB** и повторите `adb sideload`.
- Установка занимает **3–6 минут**. Пауза на **47%** в консоли `adb` — норма (идёт распаковка `payload.bin`).
- Первая загрузка после обновления занимает **3–7 минут** (оптимизация приложений).

<details>
<summary><b>Root (KernelSU / Magisk), штатный Recovery и откат A/B</b></summary>

#### Если нужен root

OTA перезаписывает `init_boot` в целевом слоте, поэтому патч KernelSU / ReSuKiSU / Magisk при обновлении слетает — это штатно.

Порядок действий: **сначала** прошейте OTA и загрузитесь в систему, и **только потом** пропатчите `init_boot.img` **именно от этой сборки** (лежит в релизе):

```bash
adb reboot bootloader
fastboot flash init_boot init_boot_patched.img
fastboot reboot
```

> Патч `init_boot.img` от другой версии сборки приведёт к циклической перезагрузке.

#### Штатный Recovery

В релизе лежит `recovery.img` от этой же сборки — пригодится, если текущий recovery не умеет `adb sideload` или нужно вернуть штатный после OrangeFox / TWRP:

```bash
adb reboot bootloader
fastboot flash recovery recovery.img
fastboot reboot recovery
```

Раздел слот-суффиксный: при необходимости проверьте активный слот через `adb shell getprop ro.boot.slot_suffix` и прошейте явно (`recovery_a` или `recovery_b`).

#### Откат на предыдущий слот

Устройство A/B: предыдущая система остаётся в соседнем слоте до следующей прошивки. Вернуться можно из fastboot:

```bash
fastboot --set-active=other
fastboot reboot
```

</details>

---

## Статус функций

| Компонент | Статус | Примечание |
| :--- | :---: | :--- |
| Звонки, SIM, 4G/5G, Wi-Fi, Bluetooth (вкл. LHDC), NFC | Работает | — |
| Камеры и подэкранная фронталка (UDC) | Работает | Чёрная точка над UDC реализована с нуля |
| Подэкранный сканер отпечатка (UDFPS) | Работает | Улучшена анимация в v4.3 |
| Звук и Dolby Atmos | Работает | Починены sepolicy, VINTF и матрица совместимости |
| Жестовая навигация, датчики, GApps / Play-сервисы | Работает | — |
| Сертификация Google Play | Вручную | Как на любом кастоме: регистрация на `google.com/android/uncertified` |
| ViPER4Android | Недоступно | Нативная часть требует закрытый модуль `libviperaidl`; мёртвая ссылка убрана |

---

## Что исправлено

Дерево устройства существовало, но под Android 17 не собиралось и не работало. Все 13 правок найдены на живом устройстве по логам, дизассемблеру, дампам окон и скриншотам. Первые пять нужны для самой сборки, остальные чинят работу системы:

| # | Проблема | Решение |
| :---: | :--- | :--- |
| 1 | Дерево жёстко требует `NubiaParts`, которого нет ни в одном манифесте | проект добавлен в local manifest |
| 2 | Блобы codec2 выделяют 272 байта под класс размером 288 → порча кучи | патч immediate у `movz` в трёх блобах |
| 3 | Новые публичные типы SELinux без compat-мэппинга → ошибка сборки | добавлен `202504.ignore.cil` |
| 4 | Treble labeling на A17: домен приложений объявлен в vendor-политике | домен перенесён в платформенную политику |
| 5 | Нет продукта `infinity_cerro` | генерируется из `lineage_cerro` |
| 6 | SystemUI падал в цикле при создании навигационной панели | ограниченный повтор вместо фатального исключения |
| 7 | Часы статусбара не центрируются, иконки наезжают на них | часы вынесены в собственный контейнер |
| 8 | Поля «О телефоне» пустые | свойства перенесены в `product.prop` |
| 9 | Dolby Atmos не запускается | sepolicy + манифест VINTF + матрица совместимости |
| 10 | Нет чёрной точки над подэкранной фронталкой | реализована с нуля в `NubiaPartsHelper` |
| 11 | `nubia_parts` не видит Trust-сервис | добавлено правило sepolicy |
| 12 | Подсистема Wi-Fi-геолокации пишет отладочный лог круглосуточно | уровень понижен до предупреждений |
| 13 | Конфиг звука ссылается на несуществующую библиотеку ViPER | ссылка убрана |

<details>
<summary><b>Подробно: почему каждая правка сделана именно так</b></summary>

### 1. NubiaParts — обязательная зависимость

`device/nubia/sm8650-common/common.mk:409` подключает приложение жёстким `inherit-product`, а не `inherit-product-if-exists`. В манифестах ни Project Infinity X, ни Evolution X этого проекта нет, в `lineage.dependencies` дерева он тоже не упомянут. Без него `lunch` обрывается на `packages/apps/NubiaParts/config.mk does not exist`.

Берём `Evolution-X-Devices/packages_apps_NubiaParts` ветки `cnb`: у nukisystems ветки под Android 17 нет вовсе.

### 2. ABI codec2: 272 → 288 байт

В дереве лежит ловушка мейнтейнера — `c2_store_abi_check` с `static_assert(sizeof(ComponentStore) == 272)`. На Android 17 класс вырос до **288**.

Поднять число в assert было нельзя. Блобы QTI зовут `operator new` с размером, зашитым в их собственной сборке, а `ComponentStore` виртуально наследует `RefBase` — счётчик ссылок лежит в хвосте объекта. При выросшем классе запись в него уходит за границу выделенной памяти: это порча кучи в сервисе codec2, то есть отвалившееся видео и падения записи, а не честная ошибка сборки.

Настоящий размер снят компилятором, без сборки: взята готовая команда clang из `out/siso_failed_commands.sh`, ей подсунут зонд с неопределённым шаблоном — `ShowSize<sizeof(T)> x;` — и clang напечатал число в тексте ошибки.

Патчится immediate у `movz w0` перед `bl operator new`:

```text
mov w0, #264 = 00 21 80 52   (сток)
mov w0, #272 = 00 22 80 52   (патч дерева под Android 16)
mov w0, #288 = 00 24 80 52   (нужное)
```

В трёх файлах: `vendor.qti.media.c2@1.0-service`, `vendor.qti.media.c2audio@1.0-service` и — отдельной находкой — в `vendor.dolby.media.c2@1.0-service` из дерева Dolby, где лежал стоковый вариант с 264. То же число правится в `extract-files.py`, чтобы переизвлечение блобов с телефона давало правильный патч.

Не путать с `280` в `c2.dolby.store.so`: это размер их собственного класса `DolbyC2Store`, видно по вызову конструктора сразу после выделения. Его трогать нельзя.

### 3. Compat-мэппинг SELinux

NubiaParts объявляет в публичной политике свои типы `sysfs_fan` и `sysfs_gamekey`. Каждый новый публичный тип обязан быть в compat-мэппинге старшего API level, иначе `treble_sepolicy_tests` считает это поломкой совместимости vendor-политики.

В дереве есть только `private/compat/202404/202404.ignore.cil` — под Android 16. На Android 17 `PlatformSepolicyVersion = 202604`, старший compat-уровень — **202504**, и файла под него нет.

### 4. Treble labeling

С `BOARD_API_LEVEL >= 202604` включается новая проверка: платформенные приложения обязаны иметь `coredomain`-тип, а `coredomain` нельзя объявлять в vendor-политике. Приложения NubiaParts ставятся в `system_ext/priv-app`, то есть платформенные, а домен `nubia_parts` дерево объявляет в `sepolicy/vendor`.

Разложено по образцу `system_app` из AOSP: тип в `public`, атрибуты и правила в `private`, а в `vendor` остаётся только доступ к vendor-типам — vendor-политика видит лишь публичные типы платформы.

Попутно убрано правило `sysfs_leds:file`: из `coredomain` туда нельзя (neverallow в `coredomain.te`, исключения — только init, apexd, ueventd, vold и system_app). Оно и не нужно — конкретные узлы переразмечены в `genfs_contexts` в `sysfs_fan` и `sysfs_gamekey`.

### 6. SystemUI умирал при создании навигационной панели

В dropbox — 78 записей за секунду, в логе загрузки — 125 падений:

```text
BadTokenException: Unable to add window -- another window of type 2019
                   already exists           (2019 = TYPE_NAVIGATION_BAR)
  at NavigationBar.onInit
  at NavigationBarControllerImpl.createNavigationBar
  at CommandQueueInitializer.start
```

Исключение уходило наверх и роняло `KeyguardService`, а с ним весь SystemUI; тот перезапускался, снова натыкался на чужое окно и падал опять. Отсюда долгая загрузка со сломанным интерфейсом — белое системное меню питания рисует `system_server`, пока SystemUI мёртв, — и смерть при любой правке настроек навигации.

Окно принадлежит **лончеру**: на телефоне в режиме жестов Launcher3 всегда создаёт `Taskbar` типа `TYPE_NAVIGATION_BAR`. Так задумано, и SystemUI в этой схеме должен уступать окно, отдавая обязанности `TaskbarDelegate`.

Сделано две вещи: проверка, что панель для дисплея уже создана, и — главное — замена фатального исключения на ограниченный повтор. Чужое окно исчезает, как только систему покидает его владелец.

> **Грабли на будущее.** Флаг `com.android.wm.shell.enable_taskbar_on_phones` выключать **нельзя**, как бы ни хотелось. Он и есть та самая передача обязанностей. Если его выключить, SystemUI полезет создавать своё окно и навигации не будет вовсе.

### 7. Часы статусбара по центру

При выборе центрального положения часы прижимались к левому краю, а иконки уведомлений рисовались поверх цифр.

`@id/clock_center` лежал в `@id/centered_area` — горизонтальном `LinearLayout` с `gravity="center"`, — а `StatusBarRoot.kt` добавляет в этот же контейнер `ComposeView` для popup-чипов шириной `MATCH_PARENT`. Ребёнок на всю ширину съедает свободное место, распределять под `gravity` становится нечего.

Часы вынесены в собственный контейнер `@id/clock_center_area`; `centered_area` оставлен на месте пустым — он нужен и `StatusBarRoot.kt` (там `requireViewById`), и `PhoneStatusBarView`.

### 8. Свойства «О телефоне»

Дважды не сработало, прежде чем получилось.

Через `vendor.prop` — нельзя: свойства с vendor-партиции init выставляет в контексте `vendor_init`, которому не разрешён тип `default_prop`, и они молча остаются пустыми:

```text
avc: denied { set } for property=ro.product.marketname
     scontext=u:r:vendor_init:s0 tcontext=u:object_r:default_prop:s0
```

Через `PRODUCT_PRODUCT_PROPERTIES` — тоже: это список make, он разбивается по пробелам, и значения обрезались до первого слова (`nubia` вместо `nubia Z60 Ultra`).

Работает файл `product.prop`: его строки попадают в `product/etc/build.prop` как есть.

### 9. Dolby Atmos

Три слоя, и не хватало всех трёх.

**sepolicy.** Сервис `dms-hal-2-0` падал каждые 5 секунд с отказами на `vendor_audio_prop` — это тип из QTI-политики, в дереве Dolby о нём не знают. Закрывается одним `set_prop`.

**Объявление HAL в VINTF.** Дальше сервис выходил с кодом 1 уже молча:

```text
hwservicemanager: getTransport: Cannot find entry
  vendor.dolby.hardware.dms@2.0::IDms/default
  in either framework or device VINTF manifest
```

Манифест кладётся туда, куда дерево устройства уже смотрит само — `BoardConfigCommon.mk` содержит `-include hardware/dolby/configs/vintf/config.mk`, а в ветке `cnb` этого каталога нет. Через `PRODUCT_COPY_FILES` положить нельзя: сборка отвечает «VINTF metadata found in PRODUCT_COPY_FILES».

**Матрица совместимости.** Одного манифеста мало — `check_vintf` требует, чтобы HAL был разрешён в матрице, иначе сборка падает на «instances are in the device manifest but not specified in framework compatibility matrix».

Побочный эффект починки виден в расходе батареи: пока сервис падал, init каждые 5 секунд выставлял `sys.init.updatable_crashing=1` и запускал `flags_health_check`, а приложение Dolby падало следом — в логе набегало по три с половиной тысячи падений.

Выбор ветки `cnb`, а не `cnb-aidl`, не на вкус: манифест устройства объявляет HIDL-аудио (`android.hardware.audio.effect @7.0::IEffectsFactory`), и имена библиотек в `audio_effects.xml` — `libswdap.so`, `libdlbvol.so`, `libswgamedap.so` — ровно из `cnb`; в `cnb-aidl` они называются иначе.

### 10. Чёрная точка под фронтальной камерой

У cerro фронтальная камера под матрицей. Пока над ней светятся пиксели, сенсор снимает через них, и стоковая прошивка на время работы фронталки гасит этот участок.

В дереве под это была оставлена **пустая заготовка**: `CameraHelper` детектил фронтальную камеру в `onCameraAvailable`/`onCameraUnavailable`, и обе ветки были пустые, а broadcast, который вообще включает callback, никто не посылал.

Реализовано в `NubiaPartsHelper`: `Application` с `android:persistent`, системное окно-оверлей с чёрным овалом. Три неочевидные детали:

- окно помечается `setTrustedOverlay()`, иначе точка выходит полупрозрачной — `TYPE_SYSTEM_OVERLAY` попадает под `isSystemAlertWindowType()`, и `DisplayPolicy` принудительно опускает alpha до `mMaximumObscuringOpacityForTouch` (0.8) у недоверенного окна с `FLAG_NOT_TOUCHABLE`. Одного `INTERNAL_SYSTEM_WINDOW` мало;
- решение о показе принимает единая функция, а не обработчик изменения дисплея: иначе смена частоты обновления посреди затухания возвращала точку в полную видимость, и она висела навсегда — ровно это случалось при записи кружков в мессенджере;
- поворот экрана пересчитывается в ту кромку, где физически оказалась камера.

Геометрия по умолчанию выверена на устройстве: 72 × 71 px, отступ 3 вправо и 18 вниз, анимация мягким масштабированием 260 мс. Всё правится на лету, без пересборки:

```bash
adb shell settings put secure udc_dot_offset_y 20
adb shell settings put secure udc_dot_anim_ms 350
adb shell settings put secure udc_dot_enabled 0
```

### 12. Отладочный лог Wi-Fi-геолокации

`lowi.conf` приезжает со стока с `LOWI_LOG_LEVEL = 4` — это `EL_DEBUG` по легенде в самом файле. В релизной прошивке подсистема круглосуточно пишет отладочный поток: 2624 строки за одно окно лога, то есть работа процессора и записи logd без всякой пользы. Поставлено 2 — предупреждения и ошибки остаются.

Для сравнения: `DEBUG_LEVEL` в `gps.conf` уже минимальный, там крутить нечего, а у драйвера wlan конфига с уровнем логирования в блобах нет, и гадать не стали.

</details>

---

## Грязная прошивка: чего ждать

Если вы ставите эту сборку поверх **другой** прошивки Android 17 без вайпа, часть «багов» будет не от неё — в `/data` живут настройки, которые новая система читает по-своему:

| Симптом | Причина | Лечение без перепрошивки |
| :--- | :--- | :--- |
| Нет навигации и жеста «назад» совсем | `force_show_navbar` = 0 от прошлой ROM | `adb shell content insert --uri content://lineagesettings/system --bind name:s:force_show_navbar --bind value:s:1` и перезагрузка |
| Жест «назад» пропал, остальное работает | включён таскбар | выключить таскбар в настройках навигации |
| Приложение падает каждые 10 секунд | остаток прошлой ROM в `/data/app` | удалить его |
| Странная тема, не те иконки | `theme_customization_overlay_packages` ссылается на несуществующие оверлеи | очистить значение |

`force_show_navbar` читает `DisplayPolicy.updateSettings()`, и значение живёт в `/data` — перезапуска SystemUI мало, нужна перезагрузка.

---

## Деревья и ревизии

Ревизии, на которых собран релиз **v4.3**:

| Проект | Путь | Ветка | Коммит |
| :--- | :--- | :---: | :---: |
| [`manifest`](https://github.com/ProjectInfinity-X/manifest) | `.repo/manifests` | [`17`](https://github.com/ProjectInfinity-X/manifest/tree/17) | [`c42471d`](https://github.com/ProjectInfinity-X/manifest/commit/c42471d) |
| [`android_device_nubia_cerro`](https://github.com/nukisystems/android_device_nubia_cerro) | `device/nubia/cerro` | [`cnb`](https://github.com/nukisystems/android_device_nubia_cerro/tree/cnb) | [`a6f0c88`](https://github.com/nukisystems/android_device_nubia_cerro/commit/a6f0c88) |
| [`android_device_nubia_sm8650-common`](https://github.com/nukisystems/android_device_nubia_sm8650-common) | `device/nubia/sm8650-common` | [`cnb`](https://github.com/nukisystems/android_device_nubia_sm8650-common/tree/cnb) | [`011ffef`](https://github.com/nukisystems/android_device_nubia_sm8650-common/commit/011ffef) |
| [`proprietary_vendor_nubia_cerro`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_cerro) | `vendor/nubia/cerro` | [`cnb`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_cerro/-/tree/cnb) | [`c28dcb4`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_cerro/-/commit/c28dcb4) |
| [`proprietary_vendor_nubia_sm8650-common`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_sm8650-common) | `vendor/nubia/sm8650-common` | [`cnb`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_sm8650-common/-/tree/cnb) | [`9bc8a04`](https://gitlab.com/nukisystems/proprietary_vendor_nubia_sm8650-common/-/commit/9bc8a04) |
| [`packages_apps_NubiaParts`](https://github.com/Evolution-X-Devices/packages_apps_NubiaParts) | `packages/apps/NubiaParts` | [`cnb`](https://github.com/Evolution-X-Devices/packages_apps_NubiaParts/tree/cnb) | [`09b3a58`](https://github.com/Evolution-X-Devices/packages_apps_NubiaParts/commit/09b3a58) |
| [`hardware_dolby`](https://github.com/Evolution-X-Devices/hardware_dolby) | `hardware/dolby` | [`cnb`](https://github.com/Evolution-X-Devices/hardware_dolby/tree/cnb) | [`8b67465`](https://github.com/Evolution-X-Devices/hardware_dolby/commit/8b67465) |
| [`kernel_nubia_sm8650`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650) | `kernel/nubia/sm8650` | [`cnb`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650/tree/cnb) | [`ce0a3f0`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650/commit/ce0a3f0) |
| [`kernel_nubia_sm8650-devicetrees`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-devicetrees) | `kernel/nubia/sm8650-devicetrees` | [`cnb`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-devicetrees/tree/cnb) | [`2047747`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-devicetrees/commit/2047747) |
| [`kernel_nubia_sm8650-modules`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-modules) | `kernel/nubia/sm8650-modules` | [`cnb`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-modules/tree/cnb) | [`4efca25`](https://github.com/Evolution-X-Devices/kernel_nubia_sm8650-modules/commit/4efca25) |

Ветка `cnb` — это Cinnamon Bun, кодовое имя Android 17 (для Android 16 ветка называется `bka` — Baklava).

---

## Патчи

В каталоге [`patches/`](patches/) лежат готовые диффы против указанных выше коммитов:

| Файл | Дерево | Что внутри |
| :--- | :--- | :--- |
| `0001-device_nubia_cerro.patch` | `device/nubia/cerro` | продукт `infinity_cerro`, `product.prop` со свойствами «О телефоне», подключение в BoardConfig |
| `0002-device_nubia_sm8650-common.patch` | `device/nubia/sm8650-common` | размер `ComponentStore` в ABI-проверках и `extract-files.py`, резервные размеры разделов, мёртвая ссылка на ViPER |
| `0003-packages_apps_NubiaParts.patch` | `packages/apps/NubiaParts` | перенос домена в платформенную политику, compat-мэппинг 202504, доступ к Trust-сервису, чёрная точка UDC |
| `0004-hardware_dolby.patch` | `hardware/dolby` | sepolicy на `vendor_audio_prop`, манифест VINTF и матрица совместимости |
| `0005-frameworks_base_SystemUI.patch` | `frameworks/base` | повтор вместо падения при создании навигационной панели, контейнер центральных часов |
| `0006-proprietary_vendor_nubia_sm8650-common.patch` | `vendor/nubia/sm8650-common` | уровень лога LOWI |

Применение из корня соответствующего дерева:

```bash
cd device/nubia/cerro && git apply /путь/к/patches/0001-device_nubia_cerro.patch
```

> **Патч блобов codec2 в диффы не входит:** это изменение 4 байт в трёх проприетарных бинарниках, перераспространять их здесь нельзя. Скрипт сборки делает это сам, идемпотентно (шаг 5 в [`build-infinity-cerro.sh`](build-infinity-cerro.sh)).

---

## Сборка из исходников

```bash
bash build-infinity-cerro.sh
```

Скрипт делает всё сам: сбрасывает предыдущие правки перед обновлением, запускает `repo init`/`sync` ветки `17`, создаёт `.repo/local_manifests/cerro.xml`, идемпотентно применяет все 13 правок, при смене версии делает `m installclean` (сохраняя кэш Soong/Ninja и `ccache`) и собирает `m bacon`.

Полезные переопределения:

```bash
NO_SYNC=1        bash build-infinity-cerro.sh   # пересборка без синка
SYNC_ONLY=1      bash build-infinity-cerro.sh   # только исходники
INSTALLCLEAN=0   bash build-infinity-cerro.sh   # пропустить installclean
WIPE_OUT=1       bash build-infinity-cerro.sh   # снести out/ целиком
WITH_GAPPS=false bash build-infinity-cerro.sh   # собрать VANILLA без GApps
VARIANT=user     bash build-infinity-cerro.sh   # user-сборка (по умолчанию userdebug)
BUILD_THREADS=10 bash build-infinity-cerro.sh   # меньше потоков при нехватке RAM
```

Для сборки с нуля требуется ~300 ГБ свободного места (исходники ~145 ГБ + `out/` ~155 ГБ), для инкрементального обновления — от 60 ГБ. Скрипт автоматически заходит в distrobox-контейнер `rom` и держит `systemd-inhibit`, чтобы машина не уснула.

---

## Лицензии

Скрипты сборки (`build-infinity-cerro.sh`, `flash-ota.sh`) и код чёрной точки (`UdcDot.java`) — [Apache-2.0](LICENSE).

Деревья устройства, ядро, `hardware/dolby` и vendor-блобы принадлежат их авторам (nukisystems, Evolution-X-Devices, Qualcomm, nubia) и здесь не дублируются — в таблице выше указаны точные ревизии.
