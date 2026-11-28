# 🚀 TULPAR-MFF (Mobile + Flutter + Firebase Production Template)

> [!IMPORTANT]
> **Hızlı Sürüm Yönetimi:** Uygulamanızı otomatik olarak versiyonlamak, changelog güncellemek ve GitHub'a tag basmak için şu komutu kullanın:
> `sh scripts/release.sh`

**TULPAR-MFF (Mobile + Flutter + Firebase)**; TULPAR şablon ailesinin **Firebase Authentication, Cloud Firestore, Firebase Cloud Messaging, Analytics & Crashlytics** ile tam entegre, ölçeklenebilir, test edilebilir ve kurumsal düzeyde mobil uygulama iskeletidir.

---

## 🔥 Firebase Kurulumu ve Kullanım

### 1. FlutterFire CLI ile Bağlama (Önerilen)

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Alternatif olarak `--dart-define` ile çalışma zamanı seçenekleri verilebilir (`FIREBASE_API_KEY`, `FIREBASE_APP_ID`, `FIREBASE_MESSAGING_SENDER_ID`, `FIREBASE_PROJECT_ID`, `FIREBASE_STORAGE_BUCKET`, `FIREBASE_AUTH_DOMAIN`, `FIREBASE_MEASUREMENT_ID`, `FIREBASE_IOS_BUNDLE_ID`, `VERSION_CONFIG_URL`, `ENABLE_ANALYTICS`, `ENABLE_CRASH_REPORTING`).

### 2. Firebase Emulator Suite ile Yerel Geliştirme

Projede `firebase.json` (Auth: `9099`, Firestore: `8080`, UI: `4000`) ve sahip bazlı `firestore.rules` hazır gelir:

```bash
firebase emulators:start
flutter run --flavor development -t lib/main_development.dart \
  --dart-define=USE_FIREBASE_EMULATOR=true \
  --dart-define=FIREBASE_EMULATOR_HOST=127.0.0.1
```

### 3. Altyapı Modülleri

- **Auth (`lib/core/auth/`):** `FirebaseAuthGateway` (E-posta/Şifre, Google Sign-In, Apple Sign-In), Riverpod `authUserProvider`.
- **Firestore (`lib/core/firebase/`):** `FirestoreService` (`firestoreServiceProvider`) ile kullanıcı profili ve koleksiyon işlemleri; Firebase kurulmadan önce `NoopFirestoreService` ile güvenli fallback.
- **Push & Observability:** `FirebasePushNotificationService` (FCM), `FirebaseAnalyticsService`, `FirebaseCrashlyticsErrorReporter`.

---

## 🛠 Teknoloji Yığını (Tech Stack)

Uygulama, modern Flutter ekosisteminin en güçlü ve güncel araçlarını kullanır:

- **Framework:** Flutter `3.32.4` / Dart `3.8.1`
- **Durum Yönetimi (State):** `flutter_riverpod` (v3.x) + Code Generation
- **Navigasyon:** `go_router` + `go_router_builder` (Tip güvenli rota yönetimi)
- **Kimlik Doğrulama:** `firebase_auth` + Google / Apple provider akışı
- **Push Bildirimleri:** `firebase_messaging` ile güvenli no-op fallback'li FCM katmanı
- **İzin Yönetimi:** `permission_handler` etrafında core permission abstraction
- **Ağ Katmanı:** `dio` (Interceptor, Hata eşleştirme ve API yönetimi)
- **Observability:** Firebase Crashlytics ve Firebase Analytics adapter'ları
- **Güvenli Depolama:** `flutter_secure_storage` ve `sqflite` local database abstraction
- **Veri Modelleme:** `freezed` & `json_serializable` (Immutable sınıflar)
- **Yerel Depolama:** `shared_preferences`
- **Analiz & Standartlar:** `very_good_analysis`

---

## 🏗 Mimari Yapı (Architecture)

Proje, **template-first** bir yapı izler. Amaç domain mantığını erken kilitlemek değil, yeni bir ürünün temiz bir iskeletle hızlıca başlatılmasını sağlamaktır.

### Klasör Yapısı

- **`lib/app/`**: Router, app shell ve kök `MaterialApp` konfigürasyonu.
- **`lib/bootstrap/`**: Async başlangıç, provider override ve error reporting.
- **`lib/core/`**: Her projede tekrar kullanılabilen yapı taşları; preferences, startup state, localization, theme, logging, network ve reusable services.
- **`lib/features/`**: Domain bağımsız ekranlar, demo yüzeyleri ve örnek akışlar.
- **`lib/shared/`**: Proje geneline açık bağımsız layout ve yardımcı bileşenler.

### Uygulama Akışı

- `main_*.dart` entrypoint -> `bootstrap()` -> `ProviderScope` override'ları -> `FlutterTemplateApp`
- Başlangıç akışı `splash` ekranında tamamlanır, sonra onboarding durumu kontrol edilir.
- Auth akışı Firebase Authentication user stream'i üzerinden yürür; router token değil Firebase kullanıcı varlığını izler.
- Uzak version config sağlanırsa uygulama açılışta force-update ekranına düşebilir.
- Reusable shell, bottom navigation ve typed routes ile yönetilir.
- Settings tarafı theme, locale, notification ve local reset gibi genel app state'lerini yönetir.

---

## 🎨 Tasarım Sistemi (Design System)

Proje, özelleştirilmiş ve platform duyarlı bir tasarım sistemi üzerine inşa edilmiştir:

- **Duyarlı Layout:** `lib/core/theme/app_layout.dart` altında hem iOS hem de Android cihazlar için optimize edilmiş 4 sütunlu duyarlı grid sistemi.
- **Design Tokens:** Renk paletleri, tipografi (`google_fonts`), gölgeler ve boşluklar (`app_spacing.dart`) merkezi olarak yönetilir.
- **Micro-Animations:** `flutter_animate` ile zenginleştirilmiş kullanıcı deneyimi.

---

## 🚀 Komutlar & Kullanım

### Ortam Bazlı Çalıştırma

Uygulamayı doğrudan `main.dart` üzerinden çalıştırmayın. Her zaman ilgili ortamı (flavor) belirtin:

```bash
# Geliştirme Ortamı
flutter run --flavor development -t lib/main_development.dart

# Test Ortamı
flutter run --flavor staging -t lib/main_staging.dart

# Canlı Ortam
flutter run --flavor production -t lib/main_production.dart
```

Ortam değişkenleri `--dart-define` ile override edilebilir:

```bash
flutter run --flavor development -t lib/main_development.dart \
  --dart-define=API_BASE_URL=https://dev.example.com
```

### Kod Üretimi (Code Generation) & Makefile

```bash
make bootstrap   # pub get + build_runner
make codegen     # dart run build_runner build --delete-conflicting-outputs
make quality     # codegen + format + analyze + test
```

Yeni feature iskeleti üretmek için `sh scripts/new_feature.sh <feature_name>` script'ini kullanabilirsiniz.

### Sürüm Yönetimi (Release Automation)

Uygulamanızı paketlemeye hazır hale getirmek için:

```bash
sh scripts/release.sh
```

_Bu komut; Git geçmişini analiz eder, sürümü artırır, `CHANGELOG.md`'yi günceller ve GitHub'a tag basarak push eder. Varsayılan olarak işlemden önce onay ister._

Önizleme almak veya CI içinde onaysız çalıştırmak için:

```bash
sh scripts/release.sh --dry-run
sh scripts/release.sh --yes
```

### CI Kalite Kapıları

GitHub Actions workflow'u `.github/workflows/flutter-ci.yml` altında yer alır.
Pull request ve ana branch push'larında şu kontroller çalışır:

```bash
dart run build_runner build --delete-conflicting-outputs
dart format --set-exit-if-changed lib test integration_test
flutter analyze
flutter test --coverage
flutter build apk --debug --flavor development -t lib/main_development.dart
flutter build web --release -t lib/main_production.dart
```

### İzinler ve Push Bildirimleri

Permission ve push notification katmanları `lib/core/permissions` ve
`lib/core/notifications` altında platform plugin'lerini feature kodundan izole
eder. Detaylı kullanım için `docs/permissions-and-notifications.md` dosyasına
bakın.

---

## 🧪 Test Stratejisi

Proje, "Sıfır Hata" politikası kapsamında kapsamlı test araçları sunar:

- **Unit & Widget Tests:** İş mantığı ve UI bileşenlerinin testi.
- **Integration Tests:** Uçtan uca kullanıcı senaryoları.
- **Fakes:** `test/test_helpers/fakes.dart` altında gerçek servisleri simüle eden güvenilir test yardımcıları.

---

## 📝 İsimlendirme Standartları (Riverpod 3.x)

| Alan           | Sağlayıcı örneği                            | Not                                       |
| :------------- | :------------------------------------------ | :---------------------------------------- |
| Startup / gate | `appStartupControllerProvider`              | Splash ve redirect akışını yönetir        |
| Onboarding     | `onboardingCompletionControllerProvider`    | İlk kullanım durumunu saklar              |
| Theme          | `themeModeControllerProvider`               | ThemeMode'u preferences ile senkron tutar |
| Locale         | `localeControllerProvider`                  | Locale seçimini ve kalıcılığı yönetir     |
| Notifications  | `notificationsPreferenceControllerProvider` | Basit app preference örneği               |

---

## 🏁 Canlıya Almadan Önce (Checklist)

1. **Application ID:** `android/app/build.gradle.kts` ve Xcode üzerinden bundle identifier'ı güncelleyin.
2. **Uygulama İsmi:** AndroidManifest, Info.plist ve web manifest dosyalarında uygulama adını ayarlayın.
3. **API URL:** Eğer bu template'e backend ekleyecekseniz `lib/core/config/app_config.dart` içindeki adresleri güncelleyin.
4. **Version Config URL:** Zorunlu güncelleme kullanacaksanız `lib/core/config/app_config.dart` içindeki `versionConfigUrl` alanını doldurun.
5. **Firebase Auth:** Google/Apple girişlerini kullanmadan önce `flutterfire configure` çalıştırın, platform config dosyalarını ekleyin ve Firebase Console üzerinde Google ile Apple provider'larını aktif edin.

---

## 🚀 CLI Kullanımı ve Sürümleme (Roadmap)

Bu şablon doğrudan klonlanabileceği gibi **`create-tulpar` CLI** üzerinden tekli proje veya full-stack kombinasyon (Backend + Web + Mobil) olarak da başlatılabilir:

```bash
npx create-tulpar my-app --template tulpar-mff
```

- **Mevcut Durum:** CLI şu aşamada doğrudan `main` dalının en güncel halini çeker.
- **Planlanan Geliştirme (Tag Bazlı Sürümleme):** İleriki geliştirme aşamasında tüm `tulpar-*` repolarında Git tag/release bazlı sürümleme (`v1.0.0` vb.) devreye alınacak; CLI üzerinden belirli bir sürüm etiketine sabitleme desteği eklenecektir.

---

## 📄 Lisans

Bu proje [MIT Lisansı](LICENSE) altında lisanslanmıştır. Ticari veya kişisel tüm projelerinizde serbestçe kullanabilir, değiştirebilir ve dağıtabilirsiniz.

---

_Bu şablon, sürdürülebilir mobil uygulamalar geliştirmek için bir başlangıç değil, bir standarttır._
