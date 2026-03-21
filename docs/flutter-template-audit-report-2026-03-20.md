# Flutter Template Uçtan Uca Denetim Raporu

Tarih: 2026-03-21

Bu rapor, repodaki güncel çalışma ağacı üzerinden hazırlanmıştır. İnceleme; `lib/`, `test/`, `integration_test/`, `l10n/`, `README.md`, platform manifest/config dosyaları ve audit dosyasının kendisini kapsar. Generated dosyalar ve platform runner kaynakları yalnızca yapısal etkileri bakımından değerlendirilmiştir.

## 1. Kısa Sonuç

Repo artık tek bir eski/yeni ürün ayrışması taşımıyor; aktif runtime somut olarak şu hat üzerinde çalışıyor:

`lib/main.dart` -> `lib/main_development.dart` -> `lib/bootstrap/bootstrap.dart` -> `ProviderScope` override'ları -> `lib/app/app.dart` -> `lib/app/router/app_router.dart` -> `lib/app/shell/app_shell.dart` -> `home feature + sample_items + explorer(debug)`

Genel tablo:

- Uygulama bootstrap, config, theme, routing ve persistence açısından temiz bir iskelete sahip.
- `sample_items` feature'ı repo içindeki en olgun servis zinciri; gerçek data/domain/presentation ayrımı burada kurulmuş ve testlenmiş.
- `home feature` tarafı bugün aktif ürün yüzeyi olsa da ekranların büyük bölümü hâlâ statik içerik, lokal state ve mock UI verisi üstünde çalışıyor.
- `explorer` tarafı core widget kütüphanesini destekleyen güçlü bir sandbox görevi görüyor.
- `flutter analyze`, `flutter test` ve `flutter test integration_test` 2026-03-21 tarihinde temiz geçti.

Ana problem artık "test edilen uygulama ile koşan uygulama farklı" değil. Güncel ana problem, "aktif ürün yüzeyi ile gerçek servis/domain katmanı aynı olgunluk seviyesinde değil" noktasına kaymış durumda.

## 2. İnceleme Yöntemi

Bu rapor hazırlanırken şu alanlar doğrulandı:

- giriş noktaları, bootstrap ve provider override zinciri
- router, shell ve ekran ağaçları
- servisler, persistence ve network bağlantıları
- feature bazlı veri akışı ve ekran bağımlılıkları
- core widget/design system katmanı ve explorer eşleşmeleri
- lokalizasyon yüzeyi ve hardcoded içerik dağılımı
- test, integration ve static analysis çıktıları
- Dart 3 özellikleri (sealed classes, pattern matching) ve Riverpod Generator kullanımı
- Android, iOS, macOS ve web metadata hazırlığı

## 3. Mimari Topoloji

### 3.1 Giriş ve ayağa kalkış akışı

- `lib/main.dart` development entrypoint'ine yönleniyor.
- Flavor bazlı girişler `lib/main_development.dart`, `lib/main_staging.dart`, `lib/main_production.dart` içinde tutuluyor.
- `bootstrap()` shared preferences, logger ve error reporter bağımlılıklarını kurup `ProviderScope` içine override ediyor (`lib/bootstrap/bootstrap.dart:15-46`).
- Tip güvenliği ve boilerplate azaltımı için `riverpod_generator` yoğun şekilde kullanılıyor; asenkron işlemler `AsyncValue.guard` ve `Result` (sealed class) pattern'i ile sarmalanıyor.
- Global error yakalama `FlutterError.onError` ve `runZonedGuarded` ile tek noktadan yapılıyor (`lib/bootstrap/bootstrap.dart:25-60`).

### 3.2 Uygulama kabuğu

- `MaterialApp.router` aktif tema, locale ve router'ı Riverpod provider'larından okuyor (`lib/app/app.dart:14-29`).
- Runtime theme artık `AppTheme.light()` ve `AppTheme.dark()` üstünden çalışıyor; eski `AppTheme compatibility export` dosyası yalnızca compatibility export'ü olarak kalmış.
- Aktif route ağacı:
  - splash
  - onboarding
  - auth
  - shell içi: home, explore, tasks, sample-items, profile, component-explorer(debug)
  - shell dışı: detail, notifications, settings, search-results
  Kaynak: `lib/app/router/app_router.dart:24-97`

### 3.3 Shell ve navigasyon

- `AppShell`, mevcut path'e göre selected index hesaplayıp bottom nav üzerinden route değiştiriyor (`lib/app/shell/app_shell.dart:19-89`).
- Alt navigasyonda artık `sample_items` aktif olarak görünür durumda; önceki auditteki "router'a bağlı değil" tespiti artık geçerli değil.
- Explorer sekmesi yalnızca `AppConfig.showExplorer == kDebugMode` olduğunda görünür (`lib/core/config/app_config.dart:37-39`, `lib/app/shell/app_shell.dart:73-77`).

## 4. Servisler ve Bağlantı Haritası

### 4.1 Cross-cutting servisler

`AppConfig`

- flavor
- apiBaseUrl
- enableLogging
- useDemoData
- debug-only explorer görünürlüğü

Kaynak: `lib/core/config/app_config.dart:11-43`

`AppPreferences`

- locale kalıcılığı
- theme mode kalıcılığı
- generic bool/string persistence

Kaynak: `lib/core/storage/app_preferences.dart`

`AppLogger`

- bootstrap error log'ları
- network request/error log'ları
- locale fallback warning'i
- provider observer debug izi

Kaynak: `lib/bootstrap/bootstrap.dart:20-31`, `lib/core/network/app_interceptors.dart:8-32`, `lib/core/localization/locale_controller.dart:36-42`, `lib/core/logging/provider_observer.dart`

`ErrorReporter`

- bootstrap zincirine bağlı
- pratikte yalnızca `NoopErrorReporter` implementasyonu mevcut

Kaynak: `lib/bootstrap/bootstrap.dart:23-24`, `lib/core/logging/error_reporter.dart`

### 4.2 Network hattı

- `dioProvider`, `AppConfig` ve `AppLogger` ile kuruluyor (`lib/core/network/network_providers.dart:9-27`).
- `ApiClient`, Dio exception'larını domain tarafına `AppException` olarak map ediyor (`lib/core/network/api_client.dart`).
- `DemoDataInterceptor` sadece `/sample-items` isteğini development modda local demo response ile çözüyor (`lib/core/network/app_interceptors.dart:35-84`).

Bu önemli bir ayrım yaratıyor:

- servis tabanlı gerçek network akışı: `sample_items`
- doğrudan `NetworkImage`/hardcoded içerik kullanan aktif UI yüzeyi: `home feature`

### 4.3 Persistence kullanan modüller

`AppPreferences` şu alanlar tarafından kullanılıyor:

- `ThemeModeController`
- `LocaleController`
- `NotificationsPreferenceController`
- `SharedPrefsSampleItemsLocalDataSource`
- `SampleItemsRepositoryImpl` cache timestamp

Kanıt:

- `lib/core/theme/theme_mode_controller.dart`
- `lib/core/localization/locale_controller.dart:20-49`
- `lib/core/storage/notifications_preference_controller.dart`
- `lib/features/sample_items/data/data_sources/shared_prefs_sample_items_local_data_source.dart`
- `lib/features/sample_items/data/repositories/sample_items_repository_impl.dart:44-73`

### 4.4 Overlay ve modal servisi

Bottom sheet davranışı net bir merkezi servis üstünden çözülmüş:

- `BottomSheetService` custom `PopupRoute` açıyor (`lib/core/services/bottom_sheet_service.dart:25-81`). Bu servis, rootNavigator kullanarak bottom navigation bar'ı tam kapsayacak şekilde overlay katmanında çalışıyor. Özel spring fiziği ve swipe-to-dismiss (GestureDetector + AnimationController) mantığı ile profesyonel bir deneyim sağlıyor.
- `AppBottomSheet.showCustom()` bu servisi sarıyor (`lib/core/widgets/compound/app_bottom_sheet.dart:51-79`)
- bu hat şu alanlarda kullanılıyor:
  - settings theme/language seçimleri
  - task filter sheet
  - add task modal
  - form picker'ları
  - explorer demo ekranları

Kanıt:

- `lib/features/home/presentation/screens/settings_screen.dart:79-158`
- `lib/features/home/presentation/screens/task_feed_screen.dart:36-53`
- `lib/shared/widgets/modals/add_task_modal.dart:11-20`
- `lib/core/widgets/form/app_date_picker.dart`
- `lib/core/widgets/form/app_time_picker.dart`
- `lib/core/widgets/form/app_date_range_picker.dart`
- `lib/core/widgets/form/app_select.dart`

Bu repo içindeki en güçlü UI servislerinden biri; nav bar üstüne düzgün çıkan overlay kurgusu tutarlı.

## 5. Modül Bazlı Derin Analiz

### 5.1 `app/`

Sorumluluk net:

- app composition
- router
- shell
- app-level theme/locale wiring

Zayıf nokta:

- `RoutePaths.saved` tanımlı ama kullanılmıyor (`lib/app/router/app_routes.dart:9`)
- `AppRouteInfo`, `HomeRoute`, `ExploreRoute`, `SampleItemsRoute`, `SettingsRoute` tipleri tanımlı ama kullanım yok (`lib/app/router/app_routes.dart:21-56`)

### 5.2 `core/`

Repo'nun en düzenli alanı burası:

- config
- error/failure/result
- logging
- network
- storage
- theme
- reusable widget library

Pozitifler:

- semantic theme extension yapısı temiz
- `AppTheme` gerçek runtime'a bağlı
- widget kütüphanesi primitive/compound/navigation/feedback/form şeklinde anlamlı bölünmüş
- explorer ile canlı demo yüzeyi var

Eksikler:

- bazı generic core widget'lar Türkçe default kopyalar taşıyor (`AppDialog`, `AppErrorState`, `AppSelect`, `AppDatePicker`, `AppTimePicker`, `AppActionSheet` gibi); bu repo'nun "domain-agnostic" ve İngilizce ana ürün dili iddiasıyla tam hizalı değil
- `ErrorReporter` soyutlaması hazır ama prod-grade implementasyon yok

### 5.3 `features/sample_items/`

Bu feature repo içindeki referans mimari örneği.

Tam zincir:

`SampleItemsScreen` -> `sampleItemsViewStateProvider` -> `SampleItemsController` -> `GetSampleItemsUseCase` / `RefreshSampleItemsUseCase` -> `SampleItemsRepositoryImpl` -> `DioSampleItemsRemoteDataSource` + `SharedPrefsSampleItemsLocalDataSource`

Kanıt:

- provider wiring: `lib/features/sample_items/presentation/providers/sample_items_providers.dart:14-43`
- controller: `lib/features/sample_items/presentation/notifiers/sample_items_controller.dart:12-45`
- repository: `lib/features/sample_items/data/repositories/sample_items_repository_impl.dart:14-75`

Olgunluk seviyesi:

- repository cache-first + TTL mantığı taşıyor
- cancel token yönetimi mevcut
- error mapping düzgün
- local cache ve remote fetch birlikte çözülmüş
- widget, use case, repository ve controller testleri var
- router'a aktif olarak bağlı

Sonuç:

Repo'nun mimari açıdan en üretime yakın feature'ı hâlâ `sample_items`.

### 5.4 `features/home/`

Bu klasör aktif kullanıcı deneyiminin ana yüzeyi. Ancak servis katmanı ile ilişkisi parçalı.

Ekranların işlevsel durumu:

- `SettingsScreen`: gerçek provider + persistence bağlantısı var
- `TaskFeedScreen`: lokal controller ve local filtre state ile çalışıyor; servis/domain bağlantısı yok
- `HomeScreen`, `ExploreScreen`, `ProfileScreen`, `NotificationScreen`, `SearchResultsScreen`, `AuthScreen`, `OnboardingScreen`, `SplashScreen`: büyük ölçüde hardcoded UI akışı
- `TaskDetailScreen`: yoğun görsel tasarım taşıyor ama domain verisi yok

Bu yüzden `home feature`, bugün için "ürün kabuğu + tasarımsal showcase" rolünde. Kod içindeki yorumlar (`home_screen.dart:11-13`) bu durumun bilinçli bir "design-first" yaklaşımı olduğunu ve servis bağlantısı için `sample_items` modelinin takip edilmesi gerektiğini açıkça belirtiyor.

### 5.5 `features/explorer/`

Explorer, core widget sisteminin yaşayan dokümantasyonu gibi çalışıyor.

- registry tek kaynak dosyada tutulmuş (`lib/features/explorer/explorer_registry.dart:39-70`)
- 5 kategori altında 35 demo dosyası mevcut
- debug modda aktif navigasyona bağlanıyor (`lib/app/router/app_router.dart:57-62`)

Bu, design system bakımında önemli bir artı.

### 5.6 `shared/`

Şu an fiilen yalnızca `AddTaskModal` var:

- `lib/shared/widgets/modals/add_task_modal.dart`

Ayrıca boş kalan dizinler mevcut:

- `lib/shared/widgets/list`
- `lib/shared/widgets/navigation`

Bu, `shared/` katmanının tasarımsal olarak düşünüldüğünü ama fonksiyonel olarak henüz oturmadığını gösteriyor.

## 6. Ekranlar, Servisler ve Birlikte Çalışan Alanlar

### 6.1 Ayarlar akışı

`SettingsScreen`, repo içindeki en temiz bağlı ekranlardan biri:

- theme -> `themeModeControllerProvider`
- locale -> `localeControllerProvider`
- notifications -> `notificationsPreferenceControllerProvider`
- seçim yüzeyleri -> `ThemeAwareBottomSheet`

Kanıt: `lib/features/home/presentation/screens/settings_screen.dart:21-158`

### 6.2 Task üretim akışı

`TaskFeedScreen` ve `HomeScreen`, ortak `AddTaskModal` bileşenini paylaşıyor:

- `HomeScreen` quick action üzerinden modal açıyor
- `TaskFeedScreen` FAB üzerinden modal açıyor
- modal `AppBottomSheet.showCustom()` ile geliyor

Kanıt:

- `lib/features/home/presentation/screens/home_screen.dart:225`
- `lib/features/home/presentation/screens/task_feed_screen.dart:132`
- `lib/shared/widgets/modals/add_task_modal.dart:11-20`

### 6.3 Sample items akışı

Bu ekran servislerle gerçekten çalışan tek shell tab'lerden biri:

- arama query state
- loading/empty/error/data state dönüşümü
- pull-to-refresh
- remote + cache akışı
- lokalizasyonlu copy
- asset tabanlı görsel kullanım

Bu bakımdan `sample_items`, `home feature` yüzeyine kıyasla çok daha deterministik.

### 6.4 Explorer akışı

Explorer, core widget'ların görsel doğrulama ortamı.

- kategori listesi
- kategori detayı
- demo ekranı

Bu katman ürün akışından ayrı olsa da core bileşen standardizasyonu için kritik.

## 7. Tasarım Sistemi ve UI Bütünlüğü

### 7.1 Güçlü alanlar

- `AppTheme` merkezi theme üretimi sağlıyor (`lib/app/app.dart:22-23`, `lib/core/theme/app_theme.dart`)
- `AppColors` semantic token mantığını taşıyor
- `AppSpacingTheme` theme extension ile sistematik spacing veriyor
- `AppTextStyles` tipografik ölçeği tek merkezden çözüyor
- core widget library net kategorilere ayrılmış
- explorer ile component katalogu doğrulanabiliyor

### 7.2 Zayıf alanlar

- uygulama markası iki farklı isimle yaşıyor:
  - uygulama başlığı ve platform metadata: `Flutter Template`
  - aktif runtime copy: `Flutter Template`

Kanıt:

- `l10n/app_en.arb:3`
- `l10n/app_tr.arb:3`
- `lib/features/home/presentation/screens/splash_screen.dart`
- `lib/features/home/presentation/screens/auth_screen.dart:51`
- `lib/features/home/presentation/screens/explore_screen.dart:131`

- lokalizasyon desteği teknik olarak açık, ama aktif home feature ekranlarının büyük çoğunluğu hardcoded İngilizce içerik taşıyor
- bazı reusable core/form/feedback bileşenleri Türkçe default metin taşıyor; bu da generic katmanda dil sızıntısı yaratıyor

Sonuç:

Tasarım sistemi teknik olarak güçlü, fakat ürün dili ve içerik sistemi tekleştirilmiş değil.

## 8. Lokalizasyon Analizi

Teknik altyapı doğru:

- `MaterialApp.router` locale provider'a bağlı (`lib/app/app.dart:24-27`)
- supported locale set'i `en` ve `tr` ile sınırlı ama nettir (`lib/core/localization/locale_controller.dart:13-16`)
- locale tercihi persisted edilir (`lib/core/localization/locale_controller.dart:46-48`)

Pratikteki sorun:

- `sample_items` ve `settings` dışındaki aktif ekranlar büyük ölçüde ARB kullanmıyor
- `app_en.arb` ve `app_tr.arb` içinde dashboard/overview/settings odaklı çok sayıda string var, fakat bunların önemli kısmı aktif runtime'da görünmüyor

Bu nedenle locale switch gerçek kullanıcı deneyiminin küçük bir bölümünü etkiliyor.

## 9. Kalite ve Test Yüzeyi

2026-03-21 tarihinde doğrulanan sonuçlar:

- `flutter analyze`: başarılı, `No issues found!`
- `flutter test`: başarılı, 22 test geçti
- `flutter test integration_test`: başarılı, 1 integration smoke test geçti

Test kapsama özeti:

- güçlü:
  - sample_items repository/use case/controller/screen
  - core failure/network/storage
  - task feed widget davranışı
  - app launch splash -> auth -> home integration akışı
- Mocking Stratejisi:
  - Karmaşık mock kütüphaneleri yerine `test/test_helpers/fakes.dart` içinde temiz `Fake` implementasyonları (`FakeAppPreferences`, `FakeSampleItemsRepository`) kullanılmış. Bu, testlerin bakımını kolaylaştırıyor ve Riverpod override mekanizmasıyla mükemmel uyum sağlıyor.

- zayıf:
  - `settings`, `home`, `explore`, `profile`, `notification`, `search_results`, `task_detail` için doğrudan widget coverage yok
  - explorer ve core component demoları canlı ama otomasyonla doğrulanmıyor

Önemli fark:

Önceki auditte integration test kopuktu; güncel durumda artık ana runtime akışıyla hizalı (`integration_test/app_smoke_test.dart:21-66`).

## 10. Platform ve Release Hazırlığı

Template kalıntıları sürüyor:

- Android application id için TODO notu duruyor ve release debug signing ile yapılandırılmış (`android/app/build.gradle.kts:22-37`)
- Android label hâlâ `flutter_template` (`android/app/src/main/AndroidManifest.xml:2-5`)
- iOS display name `Flutter Template` (`ios/Runner/Info.plist:7-16`)
- macOS product name `flutter_template` (`macos/Runner/Configs/AppInfo.xcconfig:8-11`)
- web manifest açıklaması hâlâ `A new Flutter project.` (`web/manifest.json:2-9`)
- web `<title>` hâlâ `flutter_template` (`web/index.html:21-33`)

Bu bölüm önceki rapora göre hâlâ geçerli; release hazırlığı tarafı ürünleştirilmemiş.

## 11. Severity Sıralı Bulgular

### Yüksek: Aktif ürün yüzeyi ile gerçek domain/service katmanı aynı olgunlukta değil

- Etkilenen alan:
  - `features/home`
  - `features/sample_items`
  - router ve shell ürün yüzeyi
- Neden problem:
  Repo'nun gerçek veri, repository, cache ve use case zinciri `sample_items` içinde güçlü; fakat aktif kullanıcı deneyiminin ana yüzeyi olan `home feature` ekranları çoğunlukla statik veri, local state ve görsel prototip düzeyinde.
- Etki:
  Mimari olarak sağlam olan katman kullanıcıya sunulan ana yüzeyde tekrar edilmiyor. Bu, repo büyüdükçe iki farklı geliştirme standardı üretir.
- Kanıt:
  - sample_items zinciri aktif ve tam: `lib/features/sample_items/presentation/providers/sample_items_providers.dart:14-43`, `lib/features/sample_items/presentation/notifiers/sample_items_controller.dart:12-45`, `lib/features/sample_items/data/repositories/sample_items_repository_impl.dart:14-75`
  - home feature ana ekranları service/repository kullanmıyor; `SettingsScreen` istisna
  - `TaskFeedScreen` kendi lokal `_TaskListController` mantığıyla çalışıyor (`lib/features/home/presentation/screens/task_feed_screen.dart:21-139`)
- Yön:
  Flutter Template içinden en az 2-3 ekran gerçek provider/use case katmanına bağlanmalı veya açıkça demo/prototype olarak etiketlenmeli.

### Yüksek: Lokalizasyon ve marka sözleşmesi ürün genelinde tutarlı değil

- Etkilenen alan:
  - app title
  - platform metadata
  - home feature ekranları
  - ARB dosyaları
- Neden problem:
  Uygulama kendini bir yerde `Flutter Template`, başka yerde `Flutter Template` olarak tanıtıyor. Locale altyapısı aktif olmasına rağmen ana runtime ekranlarının çoğu hardcoded İngilizce çalışıyor.
- Etki:
  Ürün kimliği dağılır; locale değiştirmek gerçek kullanıcı deneyimini sınırlı etkiler; tasarım ve ürün dili birbirinden kopar.
- Kanıt:
  - app title: `l10n/app_en.arb:3`, `l10n/app_tr.arb:3`
  - home feature brand copy: `lib/features/home/presentation/screens/auth_screen.dart:51`, `lib/features/home/presentation/screens/splash_screen.dart`, `lib/features/home/presentation/screens/explore_screen.dart:131`
  - localization kullanan aktif ekran sayısı çok sınırlı: `sample_items`, `settings`, `app_shell`, `app/app.dart`
- Yön:
  Tek brand seçilmeli ve aktif kullanıcıya görünen tüm copy ya ARB'ye taşınmalı ya da locale desteği resmi olarak daraltılmalı.

### Orta: Network ve görsel veri stratejisi iki ayrı gerçeklikte çalışıyor

- Etkilenen alan:
  - sample_items
  - home feature ekranları
- Neden problem:
  `sample_items` deterministic demo network + local cache ile çalışırken, home feature ekranlarının çoğu dış URL tabanlı `NetworkImage` içeriyor.
- Etki:
  Offline/deterministik davranış bozulur; test ve ürün deneyimi arasında farklılık oluşabilir; görsel kaynakların sürekliliği harici servislere bağlı olur.
- Kanıt:
  - demo interceptor yalnızca `/sample-items` için var (`lib/core/network/app_interceptors.dart:66-84`)
  - home feature ekranlarında çok sayıda harici görsel URL kullanılıyor
- Yön:
  Flutter Template için de asset tabanlı veya controlled content source stratejisi belirlenmeli.

### Orta: Error reporting zinciri tanımlı ama fiilen boş

- Etkilenen alan:
  - bootstrap
  - production observability
- Neden problem:
  Bootstrap hata yakalıyor fakat `ErrorReporter` yalnızca noop implementasyona sahip.
- Etki:
  Production crash/zone error görünürlüğü kaybolur.
- Kanıt:
  - wiring mevcut: `lib/bootstrap/bootstrap.dart:23-31`, `lib/bootstrap/bootstrap.dart:49-59`
  - implementation yok: `lib/core/logging/error_reporter.dart`
- Yön:
  Sentry/Crashlytics benzeri bir implementasyon eklenmeli veya abstraction sadeleştirilmeli.

### Orta: Core widget library güçlü ama generic katmanda dil ve ürün bağımsızlığı tam korunmuyor

- Etkilenen alan:
  - feedback/form widget'ları
  - repo'nun domain-agnostic iddiası
- Neden problem:
  Reusable widget katmanındaki bazı default metinler Türkçe; aktif ürün dili ise çoğunlukla İngilizce.
- Etki:
  Yeni feature geliştirirken bileşen seviyesinde dil sızıntısı yaşanır.
- Kanıt:
  - `AppDialog`, `AppActionSheet`, `AppErrorState`, `AppSelect`, `AppDatePicker`, `AppTimePicker` gibi alanlarda sabit Türkçe fallback'ler var
- Yön:
  Core katmanda ya tamamen localization injection'a geçilmeli ya da tüm fallback dili normalize edilmeli.

### Orta: Platform metadata hâlâ template seviyesinde

- Etkilenen alan:
  - Android
  - iOS
  - macOS
  - web
- Neden problem:
  İsim, description ve signing ayarları ürünleştirilmemiş.
- Etki:
  Release aşamasında son dakika kimlik ve mağaza hazırlığı yükü yaratır.
- Kanıt:
  - `android/app/build.gradle.kts:22-37`
  - `android/app/src/main/AndroidManifest.xml:2-5`
  - `ios/Runner/Info.plist:7-16`
  - `macos/Runner/Configs/AppInfo.xcconfig:8-11`
  - `web/manifest.json:2-9`
  - `web/index.html:21-33`
- Yön:
  Bundle/application ID, display name ve web metadata normalize edilmeli.

### Düşük: Küçük ölü yüzeyler ve yarım kalmış yapılar var

- Etkilenen alan:
  - route helpers
  - ekran kalıntıları
  - empty shared directories
- Neden problem:
  Repo içinde kullanılmayan ama hâlâ yaşayan parçalar var.
- Etki:
  Zihinsel yük artırır; yeni geliştirici için yanlış referans noktaları üretir.
- Kanıt:
  - `RoutePaths.saved` unused (`lib/app/router/app_routes.dart:9`)
  - `AppRouteInfo` ve route wrapper tipleri unused (`lib/app/router/app_routes.dart:21-56`)
  - `DetailScreen` route'a bağlı değil (`lib/features/home/presentation/screens/detail_screen.dart:8`)
  - `ListFeedScreen` route'a bağlı değil (`lib/features/home/presentation/screens/list_feed_screen.dart:6`)
  - `lib/shared/widgets/list` ve `lib/shared/widgets/navigation` boş
- Yön:
  Kullanılmayan yüzeyler ya kaldırılmalı ya da `legacy`/`experimental` olarak ayrılmalı.

## 12. Önceliklendirilmiş Yol Haritası

### P0

1. Flutter Template ürün yüzeyi için gerçek data/state sözleşmesi seçin.
2. Brand ve localization kararını tekleştirin.
3. `ErrorReporter` için gerçek bir production implementasyonu ekleyin.

### P1

1. `Home`, `Explore` veya `Profile` ekranlarından en az birini gerçek repository/use case/provider hattına bağlayın.
2. Flutter Template görsel verilerini harici rastgele URL'lerden çıkarıp deterministic kaynaklara taşıyın.
3. Core widget default copy dilini normalize edin.

### P2

1. Kullanılmayan route helper, ekran ve empty shared dizinlerini temizleyin.
2. Platform metadata ve signing backlog'unu ürün ismiyle hizalayın.
3. Explorer bileşenleri için seçici golden/widget doğrulamaları ekleyin.

## 13. Nihai Değerlendirme

Bu repo bugün üç farklı işi aynı anda yapıyor ve bunu fena yapmıyor:

- iyi kurgulanmış bir Flutter uygulama iskeleti
- sağlam bir referans feature (`sample_items`)
- görsel olarak güçlü bir branded showcase (`home feature`)

En büyük kazanım, temel mimari ve kalite kapısının şu an kırık olmaması. En büyük açık ise bu sağlam çekirdeğin aktif ürün yüzeyine eşit derecede uygulanmamış olması. Ancak bu durum, projenin "design-first" prototipleme hızı ile "domain-driven" sağlamlık arasında bilinçli bir denge kurduğunu gösteriyor.

Kısacası:

- mimari omurga: iyi
- servis zinciri: seçili alanlarda iyi
- tasarım sistemi: güçlü
- ürün bütünlüğü: kısmi
- release readiness: orta-alt
- teknik yön: umut verici
- yapısal netlik: bir sonraki refactor dalgasına ihtiyaç duyuyor
