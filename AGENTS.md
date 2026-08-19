# AGENTS.md — Flutter Template Development Guidelines & Rules

Bu doküman, projede görev alan AI ajanları ve geliştiriciler için temel mimari standartları, kodlama kurallarını ve geliştirme iş akışlarını belirler.

---

## 1. Dosya Boyutu ve Modülerlik Standartları (Zorunlu)

- **Maksimum 250 Satır Kuralı:**
  - Üretilen dosyalar (`.g.dart`, `.freezed.dart`) hariç, projedeki hiçbir `.dart` dosyası **250 satırı geçemez**.
  - 200 satıra yaklaşan veya 250 satırı aşan dosyalar alt parçalara (sub-widgets, controller, header, views, sheet, models vb.) bölünmelidir.
- **Tek Sorumluluk İlkesi (Single Responsibility Principle):**
  - Her dosya tek bir ana widget veya tek bir mantıksal birimi barındırmalıdır. Farklı sorumluluklara sahip sınıflar ayrı dosyalara ayrılmalıdır.

---

## 2. Mimari ve Dizin Düzeni

- **Clean Architecture & Feature-Sliced Yapı:**
  - `lib/core/`: Proje genelinde kullanılan tema (`theme`), tasarım tokenları, atomik ve bileşik widget'lar (`widgets`), servisler (`services`), ağ/hata/güvenlik altyapısı (`network`, `errors`, `auth`).
  - `lib/features/<feature_name>/`: Her işlevsel modül kendi altında `data/`, `domain/`, `presentation/` (veya `controllers/`, `views/`, `widgets/`) katmanlarıyla bağımsız organize edilmelidir.
- **Merkezi Export (Barrel Files):**
  - Klasör köklerinde bulunan `index.dart` dosyaları ile kontrollü ve temiz export sağlanmalı, feature ekranları merkezi index dosyalarını import etmelidir.

---

## 3. Widget & UI/UX Kuralları

- **Design Tokens & Hardcoded Değer Yasağı:**
  - Doğrudan `Color(0xFF...)` veya keyfi sayısal boşluk/font tanımlamak yasaktır.
  - Renkler: `Theme.of(context).colors` (veya `AppColors`)
  - Boşluklar & Yarıçaplar: `Theme.of(context).spacing` (veya `AppSpacingTheme`)
  - Tipografi: `Theme.of(context).textTheme`
- **Helper Metot Yerine Bağımsız Widget Sınıfları:**
  - `Widget _buildRow()` gibi build metotları yerine `const` constructor destekleyen bağımsız `StatelessWidget` / `ConsumerWidget` sınıfları yazılmalıdır.
- **Klavye ve Ekran Duyarlılığı:**
  - Form ve metin girişi barındıran scroll edilebilir ekranlarda `AppKeyboardAwareScrollView` ve `AppKeyboardDismissOnTap` kullanılmalıdır.
- **iOS & Dokunma Standartları:**
  - Tıklanabilir alanlar minimum 44x44 pt olmalıdır.
  - Mikro etkileşimler için `AppPressable` veya temalı `InkWell` kullanılmalıdır.

---

## 4. State Management (Riverpod)

- **Riverpod Generator (`@riverpod`):**
  - Provider ve Notifier tanımlamalarında Riverpod Generator annotasyonu ve code generation kullanılmalıdır.
- **Immutable State Modelleri:**
  - Durum (state) sınıfları `freezed` annotasyonu ile immutable olarak tanımlanmalıdır.
- **İş Mantığının UI'dan Ayrılması:**
  - Widget'lar içinde doğrudan iş mantığı veya veri mutasyonu yapılmamalıdır; tüm işlemler notifier/controller üzerinden yürütülmelidir.

---

## 5. Navigasyon & Routing (GoRouter)

- **Tip Güvenli Rotalar (Type-Safe Routes):**
  - Sayfa geçişlerinde string URL veya raw path'ler yerine `@TypedGoRoute` ve `@TypedStatefulShellRoute` sınıfları (`HomeRouteData().go(context)`) kullanılmalıdır.
- **Tab State Koruması:**
  - Alt sekme (bottom navigation bar) akışları `StatefulShellRoute` ile yönetilmeli, tab değişimlerinde sayfa durumları korunmalıdır.

---

## 6. Hata Yönetimi & UI Durumları

- **Crash-Free / Fail-Safe Yaklaşımı:**
  - Ağ, ayrıştırma (parsing) veya storage hataları doğrudan crash oluşturmamalı, `Failure` nesneleri üzerinden güvenli fallback'lerle yönetilmelidir.
- **Yükleme ve Boş Durum Standartları:**
  - Veri yüklenen her ekranda `AppEmptyState`, `AppErrorState` ve `Skeleton` (veya `AppLoadingIndicator`) bileşenleri tanımlanmalıdır.

---

## 7. Lokalizasyon & Çoklu Dil (l10n)

- **Hardcoded Metin Yasağı:**
  - Kullanıcıya gösterilen hiçbir metin koda gömülü (hardcoded) yazılmamalıdır.
  - Tüm metinler `context.l10n.*` (veya `AppLocalizations`) üzerinden okunmalı, `app_en.arb` ve `app_tr.arb` dosyaları senkronize tutulmalıdır.

---

## 8. Kod Üretimi & Doğrulama İş Akışı

Herhangi bir kod ekleme veya refactoring işleminden sonra mutlaka aşağıdaki 3 adım sırasıyla çalıştırılmalı ve 0 hata ile teslim edilmelidir:

1. **Code Generation:**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
2. **Statik Kod Analizi:**
   ```bash
   flutter analyze
   ```
3. **Birim & Widget Testleri:**
   ```bash
   flutter test
   ```
