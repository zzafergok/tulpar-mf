# 🚀 Flutter Production Template (2025-2026)

> [!IMPORTANT]
> **Hızlı Sürüm Yönetimi:** Uygulamanızı otomatik olarak versiyonlamak, changelog güncellemek ve GitHub'a tag basmak için şu komutu kullanın:
> `sh scripts/release.sh`

Bu proje; 2025-2026 standartlarında, ölçeklenebilir, test edilebilir ve kurumsal düzeyde (enterprise-grade) bir mobil uygulama iskeletidir. Sektördeki en iyi pratikleri (Best Practices) barındıran bu şablon, geliştirme sürecinizi aylarca hızlandırmak için tasarlanmıştır.

---

## 🛠 Teknoloji Yığını (Tech Stack)

Uygulama, modern Flutter ekosisteminin en güçlü ve güncel araçlarını kullanır:

- **Framework:** Flutter `3.32.4` / Dart `3.8.1`
- **Durum Yönetimi (State):** `flutter_riverpod` (v3.x) + Code Generation
- **Navigasyon:** `go_router` + `go_router_builder` (Tip güvenli rota yönetimi)
- **Ağ Katmanı:** `dio` (Interceptor, Hata eşleştirme ve API yönetimi)
- **Veri Modelleme:** `freezed` & `json_serializable` (Immutable sınıflar)
- **Yerel Depolama:** `shared_preferences`
- **Hata Takibi:** `sentry_flutter`
- **Analiz & Standartlar:** `very_good_analysis`

---

## 🏗 Mimari Yapı (Architecture)

Proje, **Clean Architecture** prensiplerini **Feature-First** yaklaşımıyla uygulayarak kodun modüler ve bakımı kolay olmasını sağlar.

### Klasör Yapısı

- **`lib/app/`**: Uygulama seviyesi konfigürasyonlar (Router, Theme, App Wrapper).
- **`lib/bootstrap/`**: Uygulamanın asenkron başlatılma süreci (Sentry, Logging, vb.).
- **`lib/core/`**: Uygulamanın paylaşılan temel katmanı (Network, Theme, Auth, Utils).
- **`lib/features/`**: İş birimlerine göre ayrılmış (Feature-driven) modüller.
  - _Her feature kendi içinde `domain` ve `presentation` katmanlarına ayrılır._
- **`lib/shared/`**: Uygulama genelinde kullanılan bağımsız UI bileşenleri.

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
flutter run -t lib/main_development.dart

# Test Ortamı
flutter run -t lib/main_staging.dart

# Canlı Ortam
flutter run -t lib/main_production.dart
```

### Kod Üretimi (Code Generation)

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Sürüm Yönetimi (Release Automation)

Uygulamanızı paketlemeye hazır hale getirmek için:

```bash
sh scripts/release.sh
```

_Bu komut; Git geçmişini analiz eder, sürümü artırır, `CHANGELOG.md`'yi günceller ve GitHub'a tag basarak push eder._

---

## 🧪 Test Stratejisi

Proje, "Sıfır Hata" politikası kapsamında kapsamlı test araçları sunar:

- **Unit & Widget Tests:** İş mantığı ve UI bileşenlerinin testi.
- **Integration Tests:** Uçtan uca kullanıcı senaryoları.
- **Fakes:** `test/test_helpers/fakes.dart` altında gerçek servisleri simüle eden güvenilir test yardımcıları.

---

## 📝 İsimlendirme Standartları (Riverpod 3.x)

| Katman          | Sağlayıcı İsmi                        | Örnek                          |
| :-------------- | :------------------------------------ | :----------------------------- |
| **Data Source** | `featureNameRemoteDataSourceProvider` | `homeRemoteDataSourceProvider` |
| **Repository**  | `featureNameRepositoryProvider`       | `homeRepositoryProvider`       |
| **Use Case**    | `actionNameUseCaseProvider`           | `getDataUseCaseProvider`       |
| **Controller**  | `featureNameControllerProvider`       | `homeControllerProvider`       |

---

## 🏁 Canlıya Almadan Önce (Checklist)

1. **Application ID:** `android/app/build.gradle.kts` ve Xcode üzerinden bundle identifier'ı güncelleyin.
2. **Uygulama İsmi:** AndroidManifest, Info.plist ve web manifest dosyalarında uygulama adını ayarlayın.
3. **Sentry DSN:** Build işlemi sırasında `--dart-define=SENTRY_DSN=...` flag'ini ekleyin.
4. **API URL:** `lib/core/config/app_config.dart` içindeki bağlantı adreslerini kontrol edin.

---

_Bu şablon, sürdürülebilir mobil uygulamalar geliştirmek için bir başlangıç değil, bir standarttır._
