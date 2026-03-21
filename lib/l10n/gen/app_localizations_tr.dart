// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Flutter Template';

  @override
  String get overviewTitle => 'Mimari Genel Bakış';

  @override
  String get overviewMessage =>
      'Bu template, uygulama kompozisyonunu, core modülleri ve feature katmanlarını birbirinden ayırır.';

  @override
  String get overviewPrimaryCta => 'Örnek feature aç';

  @override
  String get overviewSecondaryCta => 'Ayarları incele';

  @override
  String get dashboardHeroTitle => 'Ciddi Ürünler İçin Modern Mimari';

  @override
  String get dashboardHeroBody =>
      'Ölçeklenebilirlik için tasarlanmış amiral gemisi bir Flutter temeli. Performans, sürdürülebilirlik ve mimari bütünlük için tavizsiz standartlarla inşa edildi.';

  @override
  String get dashboardHeroStatLabel => 'Sistem Erişilebilirlik Güvencesi';

  @override
  String get dashboardArchitectureSectionTitle => 'Core Pattern';

  @override
  String get dashboardRuntimeSectionTitle => 'Çalışma zamanı sinyalleri';

  @override
  String get dashboardAppLayerTitle => 'App kompozisyonu';

  @override
  String get dashboardAppLayerBody =>
      'Bootstrap, routing, shell ve cross-cutting orkestrasyon app katmanında kalır.';

  @override
  String get dashboardCoreLayerTitle => 'Core primitive\'ler';

  @override
  String get dashboardCoreLayerBody =>
      'Design token, failure, network, storage ve logging tekrar kullanılabilir ve vendor-neutral kalır.';

  @override
  String get dashboardFeatureLayerTitle => 'Feature modülleri';

  @override
  String get dashboardFeatureLayerBody =>
      'Her capability kendi data, domain ve presentation akışını concern sınırlarını taşırmadan sahiplenir.';

  @override
  String get dashboardQualityTitle => 'Kalite bariyerleri';

  @override
  String get dashboardQualityBody =>
      'Görsel katman daha premium hale gelirken mimari küçük ve orta ekipler için öngörülebilir kalır.';

  @override
  String get dashboardFeatureCardTitle => 'Riverpod State Management';

  @override
  String get dashboardFeatureCardBody =>
      'Clean presentation sınırları boyunca çalışan compile-safe ve provider tabanlı state yönetimi.';

  @override
  String get dashboardModuleTitle => 'Modüler Tasarım';

  @override
  String get dashboardModuleBody =>
      'Feature-first proje yapısı bağımsız geliştirme ve test akışını kolaylaştırır.';

  @override
  String get dashboardToolingTitle => 'Modern Tooling';

  @override
  String get dashboardToolingBody =>
      'Riverpod codegen, go_router ve sıkı analiz kuralları baseline\'ı keskin tutar.';

  @override
  String get dashboardSecurityTitle => 'Core Güvenliği';

  @override
  String get dashboardSecurityBody =>
      'Failure mapping, network abstraction ve storage sınırları entegrasyonları öngörülebilir kılar.';

  @override
  String get dashboardPerformanceTitle => 'Performans için Tasarlandı';

  @override
  String get dashboardPerformanceBody =>
      'Her bileşen mobil, masaüstü ve web üzerinde temiz kaydırma ve dayanıklı kompozisyon için ayarlandı.';

  @override
  String get dashboardPerformancePointOne => 'Jank üretmeyen animasyonlar';

  @override
  String get dashboardPerformancePointTwo => 'Optimize asset yükleme';

  @override
  String get dashboardPerformancePointThree =>
      'Native hissi veren etkileşimler';

  @override
  String get dashboardFlavorChipLabel => 'Ortam';

  @override
  String get dashboardDemoChipLabel => 'Demo veri';

  @override
  String get dashboardTestsChipLabel => 'Analyze + test hazır';

  @override
  String get sampleItemsTitle => 'Örnek Kayıtlar';

  @override
  String get sampleItemsDescription =>
      'Clean architecture, cache, Dio ve Riverpod akışını gösteren generic feature.';

  @override
  String get sampleItemsCollectionTitle => 'Koleksiyon';

  @override
  String get sampleItemsCollectionEyebrow =>
      'Modern minimalistler için rafine seçimler. Mimari zarafeti tanımlayan parçaları keşfedin.';

  @override
  String get sampleItemsExploreLabel => 'Kataloğu Keşfet';

  @override
  String sampleItemsResultsLabel(int count) {
    return '$count seçili kayıt';
  }

  @override
  String get sampleItemsActionPrimary => 'Detayları gör';

  @override
  String get sampleItemsActionSecondary => 'Anlatıyı oku';

  @override
  String get sampleItemsSuggestedLabel => 'Senin için önerilenler';

  @override
  String get sampleItemsSearchHint => 'İsim veya kategoriye göre ara...';

  @override
  String get sampleItemsEmptyTitle => 'Kayıt bulunamadı';

  @override
  String get sampleItemsEmptyMessage =>
      'Farklı bir arama deneyin veya uzak veriyi yenileyin.';

  @override
  String get sampleItemsErrorTitle => 'Örnek kayıtlar yüklenemedi';

  @override
  String get sampleItemsErrorMessage =>
      'Repository geçerli bir sonuç üretemedi.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsHeroBody =>
      'Dijital deneyiminizi mimari bir hassasiyetle geliştirin. Hesabınızı, görsel temalarınızı ve yerelleştirmenizi yönetin.';

  @override
  String get settingsAccountSectionTitle => 'Hesap';

  @override
  String get settingsProfileName => 'Julian Sterling';

  @override
  String get settingsProfileSubtitle => '2023\'ten beri Premium Üye';

  @override
  String get settingsSecurityTitle => 'Güvenlik ve Gizlilik';

  @override
  String get settingsSecuritySubtitle =>
      'Core güvenlik varsayılanları aktif kalır';

  @override
  String get settingsThemeVisionSectionTitle => 'Tema ve Görünüm';

  @override
  String get settingsThemeHint => 'Açık ve koyu mod arasında geçiş yapın';

  @override
  String get settingsLocaleHint => 'Tercih ettiğiniz dili seçin';

  @override
  String get settingsNotificationsSectionTitle => 'Bildirimler';

  @override
  String get settingsNotificationsTitle => 'Push Bildirimleri';

  @override
  String get settingsNotificationsSubtitle =>
      'Yeni curated kayıtları için uyarılar';

  @override
  String get settingsInformationSectionTitle => 'Bilgiler';

  @override
  String get settingsTermsTitle => 'Kullanım Şartları';

  @override
  String get settingsVersionTitle => 'Uygulama Sürümü';

  @override
  String get settingsLatestLabel => 'Güncel';

  @override
  String get settingsResetLabel => 'Yerel tercihleri sıfırla';

  @override
  String get settingsRuntimeSectionTitle => 'Çalışma zamanı kontrolleri';

  @override
  String get settingsRuntimeMessage =>
      'Ortam, demo veri ve logging ayarları app concern olarak kalır; feature modülleri generic kalır.';

  @override
  String get themeSectionTitle => 'Tema';

  @override
  String get localeSectionTitle => 'Dil';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get localeEnglish => 'İngilizce';

  @override
  String get localeTurkish => 'Türkçe';

  @override
  String get authTitle => 'Flutter Template\'e Hoş Geldiniz';

  @override
  String get authSubtitle =>
      'İlerlemenizi tüm cihazlarınızda sorunsuzca senkronize etmek için oturum açın.';

  @override
  String get authContinueWithGoogle => 'Google ile Devam Et';

  @override
  String get authContinueWithApple => 'Apple ile Devam Et';

  @override
  String get authTermsNotice =>
      'Devam ederek Hizmet Şartları ve Gizlilik Politikası\'nı kabul etmiş olursunuz';

  @override
  String get onboardingSlideOneTitle => 'Her Ayrıntıda Hassasiyet';

  @override
  String get onboardingSlideOneDescription =>
      '2026 hızına göre tasarlanmış dünya standartlarında bir arayüzü deneyimleyin.';

  @override
  String get onboardingSlideTwoTitle => 'Sıcaklık ve Teknoloji Bir Arada';

  @override
  String get onboardingSlideTwoDescription =>
      'Ekranınızda ferah nefes alan insan odaklı bir tasarım dili.';

  @override
  String get onboardingSlideThreeTitle => 'Başlamaya Hazır mısınız?';

  @override
  String get onboardingSlideThreeDescription =>
      'Ekiplerin güvenle genişletebileceği production-grade bir temel ile başlayın.';

  @override
  String get onboardingSkip => 'Geç';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingGetStarted => 'Başlayın';

  @override
  String get homeGreeting => 'Günaydın,';

  @override
  String get homeRoleLabel => 'Template Kullanıcısı';

  @override
  String get homeWeeklyReviewTitle => 'Haftalık Değerlendirme';

  @override
  String get homeWeeklyReviewSubtitle => '12 bekleyen göreviniz var';

  @override
  String get homeWeeklyReviewStat => 'VERİMLİLİK +14%';

  @override
  String get homeRecentActivityTitle => 'Son Aktiviteler';

  @override
  String get homeActivityOneTitle => 'Temel Denetimi';

  @override
  String get homeActivityOneSubtitle =>
      'Daha temiz bir başlangıç deneyimi için tekrar kullanılabilir yüzeyler rafine ediliyor.';

  @override
  String get homeActivityOneTime => '2 dk önce';

  @override
  String get homeActivityTwoTitle => 'UI Bileşen Denetimi';

  @override
  String get homeActivityTwoSubtitle =>
      'Mobil bileşenlerdeki buton radius değerleri standartlaştırılıyor.';

  @override
  String get homeActivityTwoTime => '45 dk önce';

  @override
  String get homeActivityThreeTitle => 'Veri Akışı Senkronu';

  @override
  String get homeActivityThreeSubtitle =>
      'Analitik görünümü için canlı telemetri uç noktaları hazırlanıyor.';

  @override
  String get homeActivityThreeTime => '3 sa önce';

  @override
  String get homeQuickActionsTitle => 'Hızlı İşlemler';

  @override
  String get homeQuickActionAddTask => 'Görev Ekle';

  @override
  String get homeQuickActionCalendar => 'Takvim';

  @override
  String get homeQuickActionFocus => 'Odak';

  @override
  String get homeQuickActionAnalytics => 'Analitik';

  @override
  String get homeStatsTitle => 'İstatistikleriniz';

  @override
  String get homeStatCompleted => 'TAMAMLANAN';

  @override
  String get homeStatActive => 'AKTİF';

  @override
  String get homeStatScore => 'SKOR';

  @override
  String get homePriorityTasksTitle => 'Öncelikli Görevler';

  @override
  String get homePriorityTaskOneTitle => 'Wireframe\'leri Tamamla';

  @override
  String get homePriorityTaskOneProject => 'Proje Omega';

  @override
  String get homePriorityTaskTwoTitle => 'Müşteri Sunumu';

  @override
  String get homePriorityTaskTwoProject => 'Pazarlama Ekibi';

  @override
  String get homePriorityTaskThreeTitle => 'API Katmanını Ayıkla';

  @override
  String get homePriorityTaskThreeProject => 'Core Platform';

  @override
  String get homePriorityTaskFourTitle => 'Dokümantasyonu Güncelle';

  @override
  String get homePriorityTaskFourProject => 'Devam Eden';

  @override
  String get homeViewAll => 'TÜMÜNÜ GÖR';

  @override
  String get exploreSearchHint => 'Eğitimler ve ilham içerikleri ara...';

  @override
  String get exploreEmptyTitle => 'Bu filtre için eşleşme bulunamadı';

  @override
  String get exploreEmptySubtitle =>
      'Başka bir konu deneyin veya aktif sekmeyi değiştirin.';

  @override
  String get exploreTopicAll => 'Tüm Konular';

  @override
  String get exploreTopicModernUi => 'Modern UI';

  @override
  String get exploreTopicFlutterTips => 'Flutter İpuçları';

  @override
  String get exploreTopicDesignTrends => 'Tasarım Trendleri';

  @override
  String get exploreTabActive => 'Aktif';

  @override
  String get exploreTabFinished => 'Tamamlandı';

  @override
  String get exploreTabPersonal => 'Kişisel';

  @override
  String get exploreTabWork => 'İş';

  @override
  String get exploreLiveBadge => 'CANLI';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsMarkAllRead => 'Tümünü okundu işaretle';

  @override
  String get notificationsSegmentAll => 'Tümü';

  @override
  String get notificationsSegmentUnread => 'Okunmamış';

  @override
  String get notificationsItemOneAction => ' sunumunuzu beğendi';

  @override
  String get notificationsItemOneTime => '2 DK ÖNCE';

  @override
  String get notificationsItemOneSubtext =>
      '\"Template yönü oldukça güçlü görünüyor...\"';

  @override
  String get notificationsItemTwoAction => ' sizinle yeni bir dosya paylaştı';

  @override
  String get notificationsItemTwoTime => '1 SA ÖNCE';

  @override
  String get notificationsItemTwoSubtext => 'starter_guidelines_v2.fig';

  @override
  String get notificationsItemThreeTitle => 'Güvenlik Uyarısı: ';

  @override
  String get notificationsItemThreeAction =>
      'Mac üzerinde Safari\'den yeni giriş';

  @override
  String get notificationsItemThreeTime => '4 SA ÖNCE';

  @override
  String get notificationsItemThreeSubtext =>
      'San Francisco, Amerika Birleşik Devletleri';

  @override
  String get notificationsItemFourAction => ' bir yorumda sizden bahsetti';

  @override
  String get notificationsItemFourTime => 'DÜN';

  @override
  String get notificationsItemFourSubtext =>
      '@template burada kontrastı kontrol edebilir miyiz?';

  @override
  String get notificationsEmptyTitle => 'Her şey güncel';

  @override
  String get notificationsEmptySubtitle =>
      'Gelen kutunuzu temizlediniz. Şu anda gösterilecek yeni bir bildirim yok.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get pullToRefresh => 'Yenilemek için çek';

  @override
  String get enabledLabel => 'Aktif';

  @override
  String get disabledLabel => 'Pasif';

  @override
  String get flavorLabel => 'Ortam';

  @override
  String get loggingLabel => 'Logging';

  @override
  String get useDemoDataLabel => 'Demo veri';

  @override
  String get yesLabel => 'Evet';

  @override
  String get noLabel => 'Hayır';

  @override
  String get profileTabPosts => 'Gönderiler';

  @override
  String get profileTabCompleted => 'Tamamlanan';

  @override
  String get profileTabSaved => 'Kaydedilenler';

  @override
  String get profileStatProjects => 'Projeler';

  @override
  String get profileStatTasks => 'Görevler';

  @override
  String get profileStatScore => 'Skor';

  @override
  String get profilePlaceholderHandle => '@template_ops';

  @override
  String get profilePlaceholderName => 'Template Lideri';

  @override
  String get taskDetailHeroTitle => 'Tasarım Sistemi Yenilemesi';

  @override
  String get taskDetailChipDesign => 'TASARIM';

  @override
  String get taskDetailChipUrgent => 'ACİL';

  @override
  String get taskDetailChipPriority => 'YÜKSEK ÖNCELİK';

  @override
  String get taskDetailRelatedTasks => 'İlgili Görevler';

  @override
  String get taskDetailRelatedItemsCount => '04 Öğe';

  @override
  String get taskDetailActionMarkDone => 'Tamamlandı İşaretle';

  @override
  String get taskDetailActionShare => 'Paylaşım eylemi';

  @override
  String get taskDetailActionBookmark => 'Yer imlerine kaydedildi';

  @override
  String get taskDetailActionShowLess => 'Daha az göster';

  @override
  String get taskDetailActionReadMore => 'Daha fazla oku';

  @override
  String get taskDetailFeedbackMarkedDone =>
      'Görev tamamlandı olarak işaretlendi';

  @override
  String localeControllerUnsupportedWarning(String code, String fallback) {
    return 'Desteklenmeyen dil \"$code\" bulundu. \"$fallback\" diline dönülüyor.';
  }
}
