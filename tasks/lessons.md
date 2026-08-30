# Proje Öğrenimleri ve Dersler (Lessons Learned)

Bu dosya, kullanıcı geri bildirimleri, mimari denetimler ve geliştirme sürecinde edinilen tecrübelerin kaydıdır. Her oturumda ve geliştirmede bu kurallar göz önünde bulundurulmalıdır.

---

## 1. Mimari ve Dosya Boyutu Standartları

- **250 Satır Kuralı:** Üretilen dosyalar (`.g.dart`, `.freezed.dart`) hariç hiçbir `.dart` dosyası **250 satırı geçemez**. 200 satıra yaklaşan dosyalar derhal alt widget'lara veya ilgili alt katmanlara parçalanmalıdır.
- **Helper Metot Yasağı:** `Widget _buildRow()` veya `Widget _buildItem()` gibi build metotları yerine `const` constructor destekleyen bağımsız `StatelessWidget` / `ConsumerWidget` sınıfları yazılmalıdır.
- **Merkezi Export (Barrel Files):** Her mantıksal klasörün (`core/auth`, `core/network`, `core/theme`, `core/widgets/primitive`, `core/widgets/form`, `features/*` vb.) kökünde `index.dart` dosyası bulunmalı, dışa aktarımlar kontrollü yapılmalıdır.
- **Tek Sorumluluk İlkesi (SRP):** Provider, state, model, gateway ve controller sınıfları tek bir dosyaya yığılmamalı; her biri kendi dosyasında barındırılmalıdır.

---

## 2. Tasarım ve Core Bileşen Kullanımı

- **Design Token & Hardcoded Değer Yasağı:** Doğrudan `Color(0xFF...)` veya keyfi sayısal boşluk tanımlanamaz; `Theme.of(context).colors` (`AppColors`), `Theme.of(context).spacing` ve `textTheme` kullanılmalıdır.
- **Özelleştirilmiş Girdi & Form Mimarisi:**
  - `AppTextField` temel çatısı altında `AppEmailField`, `AppNumberField`, `AppPasswordField` (dahili göz ikonu gizle/göster desteği), `AppTextareaField` ve `AppSearchField` bileşenleri yer alır.
  - Form validasyonları `FormValidators` saf fonksiyonları (`required`, `email`, `number`, `min`, `max`, `minLength`, `match`, `compose`) üzerinden işletilmelidir.
  - Flutter'ın yerel Form/FormState sistemiyle tam uyumlu `AppTextFormField` ve tüm atomları etiketleyen `AppFormFieldWrapper` (zorunlu `*` işareti, helper text ve hata metni) kullanılmalıdır.
- **Modern UI Bileşenleri:** Modal ve alt sayfalarda `AppBottomSheetShell`, `AppModal`, `AppActionSheet` kullanılmalıdır.
- **Demo ve Alt Ekran İskeleti (ExplorerDemoScaffold):** Component Explorer ve alt demo ekranları çıplak `SingleChildScrollView` veya `Scaffold` yerine `ExplorerDemoScaffold` kullanmalıdır. Bu bileşen; standart geri butonu (`arrowLeft`), başlık, tema değiştirici ve alt navigasyon çubuğu boşluğunu otomatik sağlayarak taşmaları engeller.
- **Sliver ve Scrollable Kuralları:** `CustomScrollView.slivers` içerisine `SizedBox`, `Padding`, `Container` gibi `RenderBox` widget'ları doğrudan konulamaz; daima `SliverToBoxAdapter` veya `SliverPadding` ile sarmalanmalıdır.
- **UI Durumları (State Handling):** Her ekranda loading (`AppSkeletonLoader`, `AppLoadingIndicator`), empty (`AppEmptyState`) ve error (`AppErrorState`) durumları eksiksiz uygulanmalıdır.
- **Klavye & Form Duyarlılığı:** Form ekranlarında `AppKeyboardAwareScrollView` ve `AppKeyboardDismissOnTap` kullanılmalıdır.

---

## 3. Güvenlik, Kimlik Doğrulama & Mağaza Kuralları

- **Hesap Silme (Account Deletion):** Apple ve Google Store yönergeleri gereği kullanıcının hesabını ve tüm ilişkili verilerini uygulama içinden tamamen silebileceği güvenli akış (`deleteAccount`) ve onay diyaloğu sunulmalıdır.
- **İzin Açıklama (Rationale UI):** Sistem izin diyaloğu öncesinde kullanıcıya iznin neden gerektiği modal/sheet ile açıklanmalıdır.
- **Gizli Bilgiler:** API anahtarları ve secret'lar asla koda gömülemez (`String.fromEnvironment` ile yönetilir). Hassas token'lar `FlutterSecureStorage` üzerinde saklanmalıdır.

---

## 4. Tip Güvenliği & State Yönetimi

- **Riverpod & Freezed:** Provider ve Notifier tanımlamalarında `@riverpod` Riverpod Generator, state modellerinde `@freezed` kullanılmalıdır.
- **Tip Güvenli Rotalar (Type-Safe Routes):** Rota geçişlerinde raw string URL yerine `@TypedGoRoute` ve `@TypedStatefulShellRoute` sınıfları kullanılmalıdır.
- **Loglama Hijyeni:** Production kodunda doğrudan `print` veya `debugPrint` kullanımı yasaktır; `AppLogger` (`appLoggerProvider`) kullanılmalıdır.

---

## 5. Doğrulama ve Test Kalite Kapısı (Quality Gate)

Herhangi bir kod değişikliğinden sonra mutlaka aşağıdaki adımlar sırasıyla çalıştırılmalı ve **0 hata** ile tamamlanmalıdır:

1. `dart run build_runner build --delete-conflicting-outputs`
2. `dart format --set-exit-if-changed lib test integration_test`
3. `flutter analyze`
4. `flutter test`
