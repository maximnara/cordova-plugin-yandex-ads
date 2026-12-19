[Русский](MIGRATION.md) | [English](../en/MIGRATION.md) | [Документация](README.md)

# Миграция 7 → 8

Переход с Yandex Mobile Ads SDK **7.16.x** на **8.8.0** для Android и **8.8.1** для iOS.

1. Обновите Cordova CLI до 13+ и используемые платформы. Для Android нужна Cordova Android 15+, для iOS — [Cordova iOS 8.2.0](https://cordova.apache.org/announcements/2026/11/09/cordova-ios-8.2.0.html) или новее.
2. Уберите старые переопределения Kotlin, Gradle, AGP и Android SDK из `config.xml` приложения: используйте настройки платформы. Kotlin плагин подключает сам.
3. Уберите явно заданный deployment target iOS ниже **15.0** либо поднимите его до 15.0+. Для нового проекта плагин задаёт 15.0 автоматически. Режим Swift 6 не требуется.
4. Замените установленную копию плагина версией с SDK 8 и подготовьте проект:

```bash
cordova plugin remove cordova-plugin-yandex-ads
cordova plugin add /path/to/updated/cordova-plugin-yandex-ads
cordova prepare
cordova build android
cordova build ios --emulator
```

Для Android плагин автоматически добавляет Maven-репозиторий Яндекса. На iOS Xcode подключает `YandexMobileAds 8.8.1` через Swift Package Manager. Уберите дублирующие объявления Yandex Mobile Ads и AppMetrica, если вы добавляли их вручную через CocoaPods. Если после обновления в проекте остался `Podfile`, Cordova может потребовать CocoaPods 1.16+.

Удалите обращения к `YandexAds.events.banner.leftApplication`: событие и свойство удалены. Остальные основные методы и события сохранены. Promise `load*()` подтверждает запрос; перед показом дождитесь `loaded` или `failedToLoad`. Feed и InStream остаются только на Android.

Проверьте загрузку, показ, закрытие, награду и возврат из фона на устройствах. Проверьте совместимость отдельно подключённых адаптеров медиации с SDK 8. Если на iOS закреплена версия AppMetrica, обновите её до 7.x. Сверьте [идентификаторы SKAdNetwork](https://ads.yandex.com/helpcenter/ru/dev/ios/skadnetwork).

Для собственного нативного кода: официальная миграция [Android](https://ads.yandex.com/helpcenter/ru/dev/android/release/8-0-0-migration) и [iOS](https://ads.yandex.com/helpcenter/ru/dev/ios/release/8-0-0-migration).
