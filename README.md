# Project Lavanda

Custom One UI ROM for Samsung Galaxy devices, fork of [UN1CA](https://github.com/salvogiangri/UN1CA) by [salvogiangri](https://github.com/salvogiangri).

This is not an official UN1CA build.

**Changes over UN1CA**
- Rebased to Galaxy S23 FE (One UI 8.5) firmware
- Galaxy A14, A13 and A12s (Exynos 850) support
- More performance optimizations
- App lock
- Clear captured blur toggle
- Animation speed option
- Optimize apps option
- Quick panel brightness and volume sliders respond to taps
- macOS and GitHub Actions builds
- Spoof Apps
- More Play Integrity Fix options

**Join / Follow**
- Telegram: https://t.me/a14stuffs

# Features
### Core features:
- Based on Galaxy S23 FE (One UI 8.5) firmware
- EROFS powered
- Galaxy S25 sounds included
- Galaxy AI support
  - Browsing assist*
  - Call assist
  - Drawing assist
  - Interpreter
  - Note assist*
  - Photo assist
  - Transcript assist*
  - Writing assist
- High end animations
- Native/live blur support
- Picture remaster support
- Object, shadow and reflection eraser support
- Image clipper support
- Multi user support
- Debloated from useless system services/additional apps
- Dual Messenger available for all apps
- Dolby Atmos support on the speaker
- Outdoor mode support
- Auto PIN confirm with 4 digits
- [BluetoothLibraryPatcher](https://github.com/3arthur6/BluetoothLibraryPatcher) integrated
- [KnoxPatch](https://github.com/salvogiangri/KnoxPatch) integrated
- Extra CSC features enabled (Call recording, Hiya, Network speed in status bar, AltZLife, Power off lock)

\* Requires Samsung Internet, Samsung Notes or Voice Recorder from the Galaxy Store

### Additional features:
- Native/live blur toggle
- Clear captured blur toggle
- Animation speed option
- Optimize apps option
- App lock
- One UI Home animations option
- Vulkan renderer toggle
- Key attestation spoof ([TrickyStore](https://github.com/5ec1cff/TrickyStore)) options*
- Play Integrity Fix integrated
- Spoof Apps
- Hide developer status toggle
- Allow app downgrade toggle
- Allow installing apps with old targetSdk toggle
- Disable ASKS toggle
- Allow secure screenshot toggle
- Screenshot/screen recording detection toggle
- Unlimited backup storage on Google Photos
- Games FPS unlock toggle
- Reboot to Recovery, Download and Fastboot options

\* Requires a valid keybox

# Licensing
This project is licensed under the terms of the [GNU General Public License v3.0](LICENSE). The base project and external dependencies might be distributed under a different license, such as:
- [UN1CA](https://github.com/salvogiangri/UN1CA), licensed under the [GNU General Public License v3.0](https://github.com/salvogiangri/UN1CA/blob/sixteen/LICENSE)
- [android-tools](https://github.com/nmeum/android-tools), licensed under the [Apache License 2.0](https://github.com/nmeum/android-tools/blob/master/LICENSE)
- [apktool](https://github.com/iBotPeaches/Apktool), licensed under the [Apache License 2.0](https://github.com/iBotPeaches/Apktool/blob/master/LICENSE.md)
- [erofs-utils](https://github.com/sekaiacg/erofs-utils/), dual license ([GPL-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/GPL-2.0), [Apache-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/Apache-2.0))
- [img2sdat](https://github.com/xpirt/img2sdat), licensed under the [MIT License](https://github.com/xpirt/img2sdat/blob/master/LICENSE)
- [platform_system_core](https://android.googlesource.com/platform/system/core/) and [platform_system_extras](https://android.googlesource.com/platform/system/extras/) (macOS versions of mkbootfs, img2simg, lpmake, lpdump, lpunpack and fec), licensed under the [Apache License 2.0](https://source.android.com/docs/setup/about/licenses)
- [platform_build](https://android.googlesource.com/platform/build/) (ext4_utils, f2fs_utils, signapk), licensed under the [Apache License 2.0](https://source.android.com/docs/setup/about/licenses)

# Project Lavanda Credits
- **[el0xren](https://github.com/el0xren)** for the [Dolby Atmos speaker floating feature](https://github.com/el0xren/Samsung_Additional_Features/tree/floatingfeature)
- **[osm0sis](https://github.com/osm0sis)** for the Pixel Canary lookup in [PlayIntegrityFork](https://github.com/osm0sis/PlayIntegrityFork) used to update the default fingerprint and to fetch it from Settings
- **[Dakkshesh](https://github.com/beakthoven)** for [TrickyStoreOSS](https://github.com/beakthoven/TrickyStoreOSS) leaf-certificate attestation patching concepts
- **[Neoteric OS](https://github.com/Neoteric-OS/android_frameworks_base)** (**[HELLBOY017](https://github.com/HELLBOY017)** and **[Akash Srivastava](https://github.com/akash07-k)**) for the framework `KeyboxImitationHooks` and `StaticFieldWriter` (`sun.misc.Unsafe`) implementations
- **[Yazdan Irfan](https://github.com/YazdanIrfan/UN1CA-fork)** for the `PlayIntegrityHooks` setup/provisioning and `UserHandle.getAppId` improvements
- **[Dai-doz](https://github.com/Dai-doz/ProjectDozG-Tools)** for the One UI 8.5 `KeyboxImitationHooks`, `PlayIntegrityHooks`, `prophide` and Spoof Apps implementations and multidex rebalancing
- **[RandomPush](https://github.com/RandomPush/samsung_b7s_dump)** for the Galaxy Z Flip7 firmware dump the object capture libraries come from
- **[rsuntk](https://github.com/rsuntk)** for the [HiggsBoson kernel](https://github.com/rsuntk/android_kernel_samsung_exynos850-5.10) and the [A12s 5.10 vendor](https://github.com/rsuntk/a12s-510_vendor)
- **[JingMatrix](https://github.com/JingMatrix/TEESimulator)** for the single-algorithm keybox fallback behaviour in TEESimulator
- **[魚 (fishcoooo)](https://x.com/fishcoooo)** for the [banner art](https://x.com/fishcoooo/status/1465823269596983296)

# UN1CA Credits
A special thanks goes to the following for their invaluable contributions in no particular order:
- **[salvogiangri](https://github.com/salvogiangri)** and all contributors and translators of [UN1CA](https://github.com/salvogiangri/UN1CA)
- **[ShaDisNX255](https://github.com/ShaDisNX255)** for his help, time and for his [NcX ROM](https://github.com/ShaDisNX255/NcX_Stock) which inspired this project
- **[DavidArsene](https://github.com/DavidArsene)** for his help and time
- **[paulowesll](https://github.com/paulowesll)** for his help and support
- **[Simon1511](https://github.com/Simon1511)** for his support and some of the device-specific patches
- **[ananjaser1211](https://github.com/ananjaser1211)** for troubleshooting and his time
- **[Fede2782](https://github.com/Fede2782)** for his contributions and help with Exynos/MTK support
- **[iDrinkCoffee](https://github.com/iDrinkCoffee-TG)** and **[RisenID](https://github.com/RisenID)** for their support
- **[LineageOS Team](https://www.lineageos.org/)** for their original [OTA updater implementation](https://github.com/LineageOS/android_packages_apps_Updater)
- *All the UN1CA project forks, contributors, testers and users ❤️*
