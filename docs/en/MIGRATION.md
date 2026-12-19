[Русский](../ru/MIGRATION.md) | [English](MIGRATION.md) | [Documentation](README.md)

# Migration 7 → 8 version

Upgrade Yandex Mobile Ads SDK from **7.16.x** to **8.8.0** on Android and **8.8.1** on iOS.

1. Update to Cordova CLI 13+ and the platforms you use. Android requires Cordova Android 15+. For iOS, upgrade to [Cordova iOS 8.2.0](https://cordova.apache.org/announcements/2026/11/09/cordova-ios-8.2.0.html) or later.
2. Remove old Kotlin, Gradle, AGP, and Android SDK overrides from the application's `config.xml`; use the platform defaults. The plugin enables Kotlin automatically.
3. Remove any explicit iOS deployment target below **15.0**, or raise it to 15.0+. The plugin supplies 15.0 for a new project. Swift 6 language mode is not required.
4. Replace the installed plugin with the SDK 8 version and prepare the project:

```bash
cordova plugin remove cordova-plugin-yandex-ads
cordova plugin add /path/to/updated/cordova-plugin-yandex-ads
cordova prepare
cordova build android
cordova build ios --emulator
```

The plugin adds the Yandex Maven repository on Android. On iOS, Xcode resolves `YandexMobileAds 8.8.1` via Swift Package Manager. Remove any duplicate manual pod declarations for Yandex Mobile Ads and AppMetrica. Cordova may still require CocoaPods 1.16+ when a `Podfile` exists after an upgrade.

Remove references to `YandexAds.events.banner.leftApplication`; the event and property were deleted. Other main methods and events are retained. A `load*()` promise acknowledges the request; wait for `loaded` or `failedToLoad` before showing an ad. Feed and InStream remain Android-only.

Check ad loading, display, dismissal, rewards, and background/foreground transitions on devices. Check any separate mediation adapters for SDK 8 compatibility. If you pin AppMetrica on iOS, update it to 7.x. Review [SKAdNetwork identifiers](https://ads.yandex.com/helpcenter/en/dev/ios/skadnetwork).

Custom native code: official migration guides for [Android](https://ads.yandex.com/helpcenter/en/dev/android/release/8-0-0-migration) and [iOS](https://ads.yandex.com/helpcenter/en/dev/ios/release/8-0-0-migration).
