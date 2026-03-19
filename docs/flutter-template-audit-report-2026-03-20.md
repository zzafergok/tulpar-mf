# Flutter Template Uçtan Uca Denetim Raporu

Tarih: 2026-03-20

Bu rapor, repoyu uygulama mimarisi, servis bağlantıları, ekran ağacı, tasarım sistemi, test yüzeyi ve platform konfigürasyonu açısından uçtan uca inceler. Generated ve build kaynaklı dosyalar kapsamda tutuldu, ancak yalnızca yapısal etki ve bakım riski açısından değerlendirildi.

## 1. Genel Mimari Özeti

Çalışan uygulama akışı şu zincir üzerinden kuruluyor:

`lib/main.dart` -> `lib/main_development.dart` -> `lib/bootstrap/bootstrap.dart` -> `ProviderScope` override'ları -> `lib/app/app.dart` -> `lib/app/router/app_router.dart` -> `ShellRoute + starkon ekranları`

Ana runtime gerçekleri:

- Entry-point yaklaşımı temiz. Flavor bazlı girişler `lib/main_development.dart`, `lib/main_staging.dart`, `lib/main_production.dart` içinde tutuluyor.
- Bootstrap katmanı bağımlılıkları tek yerde kuruyor: `AppConfig`, `AppPreferences`, logger ve error reporter override edilerek `ProviderScope` içine veriliyor (`lib/bootstrap/bootstrap.dart:15`).
- Uygulama, `MaterialApp.router` ile yalnızca `StarkonTheme` kullanıyor; eski `AppTheme` hattı runtime'da aktif değil (`lib/app/app.dart:19`).
- Aktif route ağacı bütünüyle `features/starkon` ekranlarına bağlı. Router içinde `sample_items` veya `lib/app/screens/dashboard_screen.dart` kullanılmıyor (`lib/app/router/app_router.dart:25`).
- Bu nedenle repo, tek bir birleşik ürün değil; aynı anda yaşayan iki ayrı uygulama izi taşıyor:
  - Aktif runtime: `lib/features/starkon/...`
  - Eski/template odaklı yüzey: `lib/app/screens/...` ve `features/sample_items/...`

## 2. Servis, Bağlantı ve Ekran Haritası

### 2.1 App bootstrap ve global servisler

- `bootstrap()` shared preferences örneğini oluşturuyor ve `SharedPreferencesAppPreferences` üzerinden kalıcı ayar katmanını besliyor (`lib/bootstrap/bootstrap.dart:18`).
- `AppConfig` flavor'a göre app adı, base URL, logging ve `useDemoData` bayrağını sağlıyor (`lib/core/config/app_config.dart`).
- `dioProvider`, `DemoDataInterceptor` ve `AppLogInterceptor` ile oluşturuluyor; gerçek backend yerine `/sample-items` isteği demo veriyle çözülebiliyor (`lib/core/network/network_providers.dart`, `lib/core/network/app_interceptors.dart`).
- `themeModeControllerProvider`, `localeControllerProvider`, `notificationsPreferenceControllerProvider` kalıcı ayar davranışını `AppPreferences` üzerinden yönetiyor (`lib/core/theme/theme_mode_controller.dart`, `lib/core/localization/locale_controller.dart`, `lib/core/storage/notifications_preference_controller.dart:9`).

### 2.2 Aktif runtime ekran akışı

Aktif router akışı:

- Splash: `RoutePaths.splash` -> `SplashScreen`
- Auth: `RoutePaths.auth` -> `AuthScreen`
- Shell içi ana yüzey:
  - `/` -> `HomeScreen`
  - `/explore` -> `ExploreScreen`
  - `/tasks` -> `TaskFeedScreen`
  - `/profile` -> `ProfileScreen`
- Shell dışı pushed ekranlar:
  - `/detail` -> `TaskDetailScreen`
  - `/notifications` -> `NotificationScreen`
  - `/settings` -> `features/starkon` `SettingsScreen`
  - `/search-results` -> `SearchResultsScreen`

Kaynak: `lib/app/router/app_router.dart:25`

### 2.3 Sample items veri akışı

`sample_items` feature'ı mimari olarak repo içindeki en temiz zinciri oluşturuyor:

`SampleItemsScreen` -> `sampleItemsViewStateProvider` -> `SampleItemsController` -> `Get/RefreshSampleItemsUseCase` -> `SampleItemsRepositoryImpl` -> `DioSampleItemsRemoteDataSource` + `SharedPrefsSampleItemsLocalDataSource`

Temel davranışlar:

- Controller cancel token üretip refresh ve initial load'u ayırıyor (`lib/features/sample_items/presentation/notifiers/sample_items_controller.dart:13`).
- Repository cache-first çalışıyor; cache doluysa remote'a gitmiyor, `forceRefresh` ile remote fetch'e zorlanıyor (`lib/features/sample_items/data/repositories/sample_items_repository_impl.dart:21`).
- Error handling `Failure` tipine map ediliyor; bu katman testlerle desteklenmiş durumda.

### 2.4 Settings davranışı

Aktif settings ekranı `features/starkon` altında ve gerçekten provider'lara bağlı:

- theme mode -> `themeModeControllerProvider`
- locale -> `localeControllerProvider`
- notification preference -> `notificationsPreferenceControllerProvider`

Kaynak: `lib/features/starkon/presentation/screens/settings_screen.dart:21`

Buna karşılık `lib/app/screens/settings_screen.dart` içindeki eski settings ekranı:

- router'a bağlı değil
- notification state'i yalnızca lokal `bool notificationsEnabled = true;` ile tutuyor
- kalıcı `notificationsPreferenceControllerProvider` kullanmıyor

Kaynak: `lib/app/screens/settings_screen.dart:25`, `lib/app/screens/settings_screen.dart:164`

## 3. Severity Sıralı Bulgular

### Yüksek: Runtime uygulama ile doğrulama/test yüzeyi farklı ürünleri hedefliyor

- Etkilenen alan: Router, shell, integration test, eski ekranlar
- Neden problem:
  Aktif uygulama `features/starkon` route ağacını kullanırken integration test eski shell sözleşmesini ve eski ekran metinlerini bekliyor. Test, olmayan `shell-bottom-nav`, `nav-collection`, `nav-home` key'lerini arıyor ve `Collection` ile `Modern Architecture for Serious Products` metinlerine göre ilerliyor.
- Etki/risk:
  Repo üzerinde yeşil görünen kalite algısı yanıltıcı hale geliyor; gerçek runtime davranışı regression test ile korunmuyor.
- Kanıt:
  - Aktif router yalnızca starkon ekranlarını bağlıyor: `lib/app/router/app_router.dart:25`
  - Mevcut bottom nav key üretmiyor: `lib/shared/widgets/navigation/starkon_bottom_nav.dart:17`
  - Integration test başarısız: `integration_test/app_smoke_test.dart:40`
  - Gerçek koşu sonucu: `flutter test integration_test` bu satırda `shell-bottom-nav` bulunamadığı için fail oldu
- Önerilen yön:
  Tek bir canonical uygulama akışı seçilip integration test o akışa göre baştan yazılmalı.

### Yüksek: Repo iki ayrı uygulama mimarisini birlikte taşıyor

- Etkilenen alan: `lib/app/screens`, `features/starkon`, `features/sample_items`, testler
- Neden problem:
  `lib/app/screens/dashboard_screen.dart` ve `lib/app/screens/settings_screen.dart` ayrı bir ürün dili temsil ediyor; ancak runtime router bunları kullanmıyor. Buna rağmen testler ve lokalizasyon string'leri bu eski yüzeyi hâlâ referans alıyor.
- Etki/risk:
  Bakım maliyeti yükseliyor, geliştirici hangi ekranların gerçek olduğunu anlamakta zorlanıyor, gelecekte yanlış yüzeye geliştirme yapılma ihtimali artıyor.
- Kanıt:
  - Runtime settings, starkon ekranını import ediyor: `lib/app/router/app_router.dart:11`, `lib/app/router/app_router.dart:81`
  - Eski settings ekranı repoda duruyor: `lib/app/screens/settings_screen.dart:18`
  - Dashboard screen tanımlı ama route ağına bağlı değil: `lib/app/screens/dashboard_screen.dart:12`
  - Integration test eski yüzeyi hedefliyor: `integration_test/app_smoke_test.dart:45`
- Önerilen yön:
  `starkon` ürün yüzeyi kalacaksa `lib/app/screens/*` ve ona bağlı test sözleşmeleri ya kaldırılmalı ya da açıkça `legacy` olarak ayrılmalı.

### Yüksek: En sağlam feature olan `sample_items` aktif ürün akışına bağlı değil

- Etkilenen alan: Feature mimarisi, router, test stratejisi
- Neden problem:
  Repo README'si ve test yüzeyi `sample_items` feature'ını referans mimari olarak öne çıkarıyor; fakat aktif router'da bu ekran hiç yok. Sonuçta test edilen mimari ile kullanıcıya sunulan mimari farklı.
- Etki/risk:
  Clean Architecture örneği pratikte showcase olmaktan çıkıyor; yeni geliştirici repo gerçeğini yanlış okuyabilir.
- Kanıt:
  - Feature zinciri net ve mevcut: `lib/features/sample_items/presentation/providers/sample_items_providers.dart:14`, `lib/features/sample_items/presentation/notifiers/sample_items_controller.dart:13`, `lib/features/sample_items/presentation/screens/sample_items_screen.dart:21`
  - Widget ve notifier testleri mevcut: `test/features/sample_items/presentation/notifiers/sample_items_controller_test.dart:15`, `test/features/sample_items/presentation/screens/sample_items_screen_test.dart:12`
  - Aktif route ağacında sample items route'u yok: `lib/app/router/app_router.dart:25`
- Önerilen yön:
  Bu feature ya aktif navigasyona taşınmalı ya da açıkça "template example only" olarak ürün yüzeyinden ayrılmalı.

### Orta: Settings davranışı iki farklı state modeline bölünmüş

- Etkilenen alan: Settings ekranları, preference persistence
- Neden problem:
  Aktif `features/starkon` settings ekranı provider tabanlı ve persistent davranırken eski `lib/app/screens/settings_screen.dart` lokal state kullanıyor ve notification ayarını depolamıyor.
- Etki/risk:
  Aynı iş kuralı iki farklı şekilde temsil ediliyor; ileride yanlış ekran tekrar route'a bağlanırsa ayar tutarsızlığı oluşur.
- Kanıt:
  - Persistent notification ayarı: `lib/core/storage/notifications_preference_controller.dart:9`
  - Aktif kullanım: `lib/features/starkon/presentation/screens/settings_screen.dart:23`
  - Eski lokal state: `lib/app/screens/settings_screen.dart:25`, `lib/app/screens/settings_screen.dart:164`
- Önerilen yön:
  Settings için tek public davranış yüzeyi bırakılmalı.

### Orta: Starkon ekranlarının büyük bölümü domain/state entegrasyonu olmayan statik prototip düzeyinde

- Etkilenen alan: `features/starkon/presentation/screens/*`
- Neden problem:
  Çoğu starkon ekranı güçlü görsel kompozisyon içeriyor ama gerçek repository/use case/provider akışına bağlanmıyor. Örnekler: `HomeScreen`, `ExploreScreen`, `TaskFeedScreen`, `ProfileScreen`, `NotificationScreen`, `SearchResultsScreen`.
- Etki/risk:
  Uygulama demodan öteye taşınırken ekranların yeniden yazılması gerekir; mevcut UI katmanı domain modeliyle birlikte evrilmiyor.
- Kanıt:
  - Settings hariç starkon ekranlarında provider kullanımı çok sınırlı
  - Router aktif olarak bu ekranlara yönleniyor: `lib/app/router/app_router.dart:25`
  - `TaskFeedScreen`, `ExploreScreen`, `ProfileScreen` içindeki veri listeleri sabit içeriklerden kuruluyor
- Önerilen yön:
  Önce 1-2 ekran seçilip gerçek use case/provider entegrasyonu yapılmalı; diğerleri prototip olarak etiketlenmeli.

### Orta: Tasarım sistemi iki farklı UI dili arasında bölünmüş

- Etkilenen alan: theme, widget library, screen composition
- Neden problem:
  Runtime yalnızca `StarkonTheme` ile çalışıyor (`lib/app/app.dart:22`), ancak repo içinde `core/theme/app_theme.dart`, `AppTypography`, `AppSpacing`, `AppSectionCard`, `BentoCard`, `GlassContainer`, `GlowEffect` gibi eski/template bileşenleri ve starkon atomic bileşenleri birlikte yaşıyor. Bu da tekil bir design system yerine hibrit bir yapı oluşturuyor.
- Etki/risk:
  Yeni ekran geliştirmelerinde hangi component setinin standart olduğu belirsizleşiyor.
- Kanıt:
  - Runtime theme: `lib/app/app.dart:22`
  - Starkon token sistemi: `lib/core/theme/design_tokens.dart`
  - Eski/template odaklı ekranlar `BentoCard`, `AppSectionCard`, `GlowEffect` kullanıyor: `lib/app/screens/dashboard_screen.dart:20`, `lib/app/screens/settings_screen.dart:45`
  - Aktif starkon yüzeyi ayrı atomic bileşenler kullanıyor: `lib/features/starkon/presentation/screens/settings_screen.dart:9`
- Önerilen yön:
  Tek design system public API'si tanımlanmalı; legacy widget seti ya taşınmalı ya kaldırılmalı.

### Orta: Platform metadata ve release hazırlığı template varsayımlarında kalmış

- Etkilenen alan: Android, iOS, macOS, web
- Neden problem:
  Paket adı, display name, manifest açıklamaları ve signing notları büyük ölçüde template/default seviyesinde. Bu repo "production-grade" olarak konumlandırılsa da platform yüzeyi ürünleştirilmemiş.
- Etki/risk:
  Yayına hazırlıkta son dakika kimlik, isimlendirme ve signing işleri birikir; platformlar arası marka tutarlılığı bozulur.
- Kanıt:
  - Android `TODO` application id ve debug signing: `android/app/build.gradle.kts:23`, `android/app/build.gradle.kts:35`
  - Android label hâlâ `flutter_template`: `android/app/src/main/AndroidManifest.xml:3`
  - iOS display name `Flutter Template`: `ios/Runner/Info.plist:7`
  - macOS product name `flutter_template`: `macos/Runner/Configs/AppInfo.xcconfig:8`
  - Web açıklaması `A new Flutter project.`: `web/manifest.json:8`, `web/index.html:21`
- Önerilen yön:
  Platform metadata tek kaynak üzerinden normalize edilmeli; en azından isim, bundle/application ID ve release signing backlog'a alınmalı.

### Düşük: Route ve yardımcı sözleşmelerde küçük ölü parçalar var

- Etkilenen alan: route helpers, sabitler
- Neden problem:
  `RoutePaths.saved` tanımlı ama router'da kullanılmıyor. `HomeRoute`, `ExploreRoute`, `SettingsRoute` yardımcıları yalnızca kısmi kullanım görüyor. Bu tek başına kritik değil, ama repo içindeki "yarım taşınmış" hissiyle aynı deseni destekliyor.
- Etki/risk:
  Küçük de olsa zihinsel yük ve yanlış yönlendirme yaratıyor.
- Kanıt:
  - Kullanılmayan sabit: `lib/app/router/app_routes.dart:7`
  - Helper tanımları: `lib/app/router/app_routes.dart:28`
- Önerilen yön:
  Aktif router sözleşmesi dışındaki route yardımcıları temizlenmeli.

## 4. Tasarım Sistemi ve UI Bütünlüğü Değerlendirmesi

Pozitif taraflar:

- `StarkonColors` ve `StarkonSpacing` ile semantic token mantığı kurulmuş.
- `StarkonTheme` light/dark üretimi tek noktada toplanmış.
- `features/starkon` içinde görsel dil tutarlı; özellikle surface, accent ve spacing kullanımında belirgin bir sistem var.

Zayıf taraflar:

- Design system tek kamu yüzeyi halinde tanımlanmamış; `core/widgets`, `shared/widgets`, `shared/widgets/atomic_components`, `shared/widgets/navigation`, `app/screens` ve `features/starkon` arasında güçlü bir sınır yok.
- Bazı ekranlarda string ve içerik lokalizasyona bağlanırken, bazılarında sabit İngilizce metinler kullanılıyor. Bu da locale desteğini ekran bazında parçalı hale getiriyor.
- `flutter analyze` çıktısındaki 47 issue'nin büyük kısmı starkon atomic/shared widget katmanında; bu da sistemin görsel olarak güçlü ama kalite kuralları açısından henüz sıkılaştırılmadığını gösteriyor.

Sonuç:

Tasarım yönü kuvvetli, fakat tasarım sistemi mimarisi henüz tekleştirilmemiş. Görsel bütünlük var, kod-bazlı tasarım sistemi bütünlüğü tam değil.

## 5. Test ve Kalite Özeti

Doğrulama sonuçları:

- `flutter test`: başarılı
  - 10 test geçti
  - Özellikle `sample_items`, `failure_mapper`, `dio_exception_mapper`, `app_preferences` alanları kapsanıyor
- `flutter analyze`: başarısız değil, ama 47 info üretiyor
  - Büyük kısmı stil/lint ve parametre düzeni ihlalleri
  - Ana yoğunluk `shared/widgets/atomic_components/*`, `shared/widgets/navigation/*`, `features/starkon/presentation/screens/*`
- `flutter test integration_test`: başarısız
  - Fail noktası: `integration_test/app_smoke_test.dart:40`
  - Sebep: test mevcut shell'de bulunmayan `shell-bottom-nav` key'ini bekliyor

Test stratejisi değerlendirmesi:

- Güçlü alan:
  `sample_items` feature'ı mimari katmanlarıyla birlikte test edilmiş.
- Zayıf alan:
  Aktif runtime yüzeyi olan starkon akışı için widget/integration coverage çok zayıf.
- Kritik sonuç:
  Test edilen uygulama ile koşan uygulama aynı şey değil.

## 6. Önceliklendirilmiş Refactor Önerileri

### P0

1. Tek canonical ürün yüzeyini seçin.
   - `starkon` kalacaksa `lib/app/screens/*` ve eski test varsayımlarını temizleyin.
2. Integration test'i aktif router ve mevcut bottom nav sözleşmesine göre yeniden yazın.
3. `sample_items` feature'ının rolünü netleştirin.
   - Ya aktif route'a alın
   - Ya da template/example olarak ayrı konumlandırın

### P1

1. Settings davranışını tek ekran ve tek state modeli etrafında birleştirin.
2. Design system için tek public component seti tanımlayın.
3. Starkon ekranlarından en az 1-2 tanesini gerçek domain/provider akışına bağlayın.

### P2

1. Platform metadata ve kimlikleri ürünle uyumlu hale getirin.
2. `flutter analyze` info setini azaltıp kalite kapısını sıkılaştırın.
3. Kullanılmayan route sabitleri ve legacy yardımcıları temizleyin.

## 7. Sonuç

Repo teknik olarak derli toplu bir temel sunuyor; özellikle bootstrap, Riverpod override modeli ve `sample_items` feature zinciri iyi tasarlanmış. Ancak bugün itibarıyla ana yapısal problem, tek bir ürün mimarisi yerine üç ayrı niyetin aynı repoda iç içe yaşaması:

- aktif starkon runtime
- temiz ama bağlı olmayan sample feature
- eski/template odaklı app screens ve test sözleşmesi

Bu ayrım çözülmeden repo "production-grade template" olarak güçlü bir başlangıç olsa da "tekil ve tutarlı uygulama mimarisi" seviyesine ulaşmış sayılmaz.
