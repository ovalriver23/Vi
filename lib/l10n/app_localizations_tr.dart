// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Vi';

  @override
  String get planEmpty => 'Plan yok';

  @override
  String get planEmptyHint => 'Eklediğin görevler burada görünür.';

  @override
  String get jumpToToday => 'Bugüne git';

  @override
  String get previousWeek => 'Önceki hafta';

  @override
  String get nextWeek => 'Sonraki hafta';

  @override
  String get addTask => 'Görev ekle';

  @override
  String get newTaskTitle => 'Yeni görev';

  @override
  String get editTaskTitle => 'Görevi düzenle';

  @override
  String get taskTitleLabel => 'Başlık';

  @override
  String get taskTitleHint => 'Ne yapman gerekiyor?';

  @override
  String get taskTitleRequired => 'Göreve bir başlık ver';

  @override
  String get startTimeLabel => 'Başlangıç';

  @override
  String get endTimeLabel => 'Bitiş';

  @override
  String get clearTime => 'Temizle';

  @override
  String get endBeforeStart => 'Bitiş saati başlangıçtan sonra olmalı';

  @override
  String get save => 'Kaydet';

  @override
  String get delete => 'Sil';

  @override
  String get taskDeleted => 'Görev silindi';

  @override
  String get undo => 'Geri al';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsTooltip => 'Ayarlar';

  @override
  String get onboardingWelcomeTitle => 'Haftan, kilit ekranında';

  @override
  String get onboardingWelcomeBody =>
      'Görevlerini Vi\'ye ekle, telefonu eline aldığın an tüm haftanı gör — kendi duvar kağıdının üstüne çizili.';

  @override
  String get onboardingBackgroundTitle => 'Bir arka plan seç';

  @override
  String get onboardingBackgroundBody =>
      'Planının arkasında duracak bir fotoğraf seç. Cihazında gizli kalır; istediğin zaman Ayarlar\'dan değiştirebilirsin.';

  @override
  String get onboardingBackgroundDone => 'Arka plan seçildi';

  @override
  String get onboardingSetupTitle => 'iPhone\'da tamamla';

  @override
  String get onboardingSetupBody =>
      'iOS, görseli uygulamak için tek seferlik bir Kısayollar kurulumu ister. Şimdi ya da sonra Ayarlar → Kilit ekranını kur\'dan yapabilirsin.';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingStart => 'Başla';

  @override
  String get onboardingOpenSetup => 'Kurulum rehberini aç';

  @override
  String get privacyOpen => 'Gizlilik';

  @override
  String get privacyTitle => 'Gizlilik';

  @override
  String get privacyIntro =>
      'Vi her şeyi cihazında tutar ve hiçbir şey toplamaz.';

  @override
  String get privacyLocal =>
      'Görevlerin, ayarların ve seçtiğin arka plan bu cihazda, Vi\'nin özel deposunda kalır.';

  @override
  String get privacyNoServers =>
      'Hesap yok, sunucu yok, bulut yok, analitik veya takip yok.';

  @override
  String get privacyPhoto =>
      'Fotoğraf erişimi yalnızca sistem seçicisiyle tek bir arka plan görseli seçmek için kullanılır.';

  @override
  String get privacyDelete => 'Tüm verileri kaldırmak için uygulamayı sil.';

  @override
  String get previewTitle => 'Kilit ekranı önizlemesi';

  @override
  String get previewButton => 'Kilit ekranını önizle';

  @override
  String get backgroundSection => 'Arka plan';

  @override
  String get changeBackground => 'Arka planı değiştir';

  @override
  String get backgroundSet => 'Bir arka plan ayarlı';

  @override
  String get backgroundNotSet => 'Henüz arka plan seçilmedi';

  @override
  String get setupOpen => 'Kilit ekranını kur (iOS)';

  @override
  String get setupTitle => 'Kilit ekranı kurulumu';

  @override
  String get setupIntro =>
      'iOS, uygulamaların duvar kağıdını doğrudan değiştirmesine izin vermez. Bir kez iki kısa Kısayollar otomasyonu kur, Vi kilit ekranını güncel tutsun.';

  @override
  String get setupStep1Title => '1. Vi\'yi kapattığında';

  @override
  String get setupStep1Body =>
      'Kısayollar uygulaması → Otomasyon → Yeni → Uygulama. Vi\'yi ve \"Kapatıldığında\"yı seç. \"Get Vi wallpaper\" eylemini, ardından \"Duvar Kağıdını Ayarla\" → Kilit Ekranı ekle. \"Hemen Çalıştır\"ı aç.';

  @override
  String get setupStep2Title => '2. Her sabah';

  @override
  String get setupStep2Body =>
      'Başka bir otomasyon ekle → Günün Saati → 00:05. Aynı iki eylemi kullan: \"Get Vi wallpaper\" sonra \"Duvar Kağıdını Ayarla\" → Kilit Ekranı, \"Hemen Çalıştır\" açık. Bu, gece yarısından sonra vurgulu günü ilerletir.';

  @override
  String get setupTest => 'Test et';

  @override
  String get setupTestReady => 'Bugünün duvar kağıdı hazır.';

  @override
  String get setupTestMissing =>
      'Bugün için henüz duvar kağıdı yok. Bir arka plan seç, görev ekle, sonra tekrar dene.';

  @override
  String get setupNoBackground =>
      'Önce bir arka plan seç ki kilit ekranının bir görseli olsun.';

  @override
  String get daysShownLabel => 'Gösterilen gün';

  @override
  String get textColorLabel => 'Metin rengi';

  @override
  String get brightnessDark => 'Koyu';

  @override
  String get brightnessLight => 'Açık';

  @override
  String get brightnessAuto => 'Otomatik';

  @override
  String get cardOpacityLabel => 'Kart opaklığı';
}
