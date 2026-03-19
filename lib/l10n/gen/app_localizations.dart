import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Flutter Template'**
  String get appTitle;

  /// No description provided for @overviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Architecture Overview'**
  String get overviewTitle;

  /// No description provided for @overviewMessage.
  ///
  /// In en, this message translates to:
  /// **'This template keeps app composition, core modules, and features isolated from each other.'**
  String get overviewMessage;

  /// No description provided for @overviewPrimaryCta.
  ///
  /// In en, this message translates to:
  /// **'Open sample feature'**
  String get overviewPrimaryCta;

  /// No description provided for @overviewSecondaryCta.
  ///
  /// In en, this message translates to:
  /// **'Inspect settings'**
  String get overviewSecondaryCta;

  /// No description provided for @dashboardHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Modern Architecture for Serious Products'**
  String get dashboardHeroTitle;

  /// No description provided for @dashboardHeroBody.
  ///
  /// In en, this message translates to:
  /// **'A flagship Flutter foundation engineered for scale. Built with uncompromising standards for performance, maintainability, and architectural integrity.'**
  String get dashboardHeroBody;

  /// No description provided for @dashboardHeroStatLabel.
  ///
  /// In en, this message translates to:
  /// **'System Uptime Guarantee'**
  String get dashboardHeroStatLabel;

  /// No description provided for @dashboardArchitectureSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Core Pattern'**
  String get dashboardArchitectureSectionTitle;

  /// No description provided for @dashboardRuntimeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Runtime signals'**
  String get dashboardRuntimeSectionTitle;

  /// No description provided for @dashboardAppLayerTitle.
  ///
  /// In en, this message translates to:
  /// **'App composition'**
  String get dashboardAppLayerTitle;

  /// No description provided for @dashboardAppLayerBody.
  ///
  /// In en, this message translates to:
  /// **'Bootstrap, routing, shell, and cross-cutting orchestration stay at the app edge.'**
  String get dashboardAppLayerBody;

  /// No description provided for @dashboardCoreLayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Core primitives'**
  String get dashboardCoreLayerTitle;

  /// No description provided for @dashboardCoreLayerBody.
  ///
  /// In en, this message translates to:
  /// **'Design tokens, failures, networking, storage, and logging remain reusable and vendor-neutral.'**
  String get dashboardCoreLayerBody;

  /// No description provided for @dashboardFeatureLayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Feature modules'**
  String get dashboardFeatureLayerTitle;

  /// No description provided for @dashboardFeatureLayerBody.
  ///
  /// In en, this message translates to:
  /// **'Each capability owns its data, domain, and presentation flow without leaking concern boundaries.'**
  String get dashboardFeatureLayerBody;

  /// No description provided for @dashboardQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'Quality guardrails'**
  String get dashboardQualityTitle;

  /// No description provided for @dashboardQualityBody.
  ///
  /// In en, this message translates to:
  /// **'The visual layer is more premium, but the architecture stays predictable for small and mid-sized teams.'**
  String get dashboardQualityBody;

  /// No description provided for @dashboardFeatureCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Riverpod State Management'**
  String get dashboardFeatureCardTitle;

  /// No description provided for @dashboardFeatureCardBody.
  ///
  /// In en, this message translates to:
  /// **'Compile-safe, provider-based reactive state management that works across clean presentation boundaries.'**
  String get dashboardFeatureCardBody;

  /// No description provided for @dashboardModuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Modular Design'**
  String get dashboardModuleTitle;

  /// No description provided for @dashboardModuleBody.
  ///
  /// In en, this message translates to:
  /// **'Feature-first project structure for independent development and testing.'**
  String get dashboardModuleBody;

  /// No description provided for @dashboardToolingTitle.
  ///
  /// In en, this message translates to:
  /// **'Modern Tooling'**
  String get dashboardToolingTitle;

  /// No description provided for @dashboardToolingBody.
  ///
  /// In en, this message translates to:
  /// **'Riverpod codegen, go_router, and strict analysis keep the baseline sharp.'**
  String get dashboardToolingBody;

  /// No description provided for @dashboardSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Core Safety'**
  String get dashboardSecurityTitle;

  /// No description provided for @dashboardSecurityBody.
  ///
  /// In en, this message translates to:
  /// **'Failure mapping, network abstraction, and storage boundaries keep integrations predictable.'**
  String get dashboardSecurityBody;

  /// No description provided for @dashboardPerformanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Designed for Performance'**
  String get dashboardPerformanceTitle;

  /// No description provided for @dashboardPerformanceBody.
  ///
  /// In en, this message translates to:
  /// **'Every component is tuned for clean scrolling and durable composition across mobile, desktop, and web.'**
  String get dashboardPerformanceBody;

  /// No description provided for @dashboardPerformancePointOne.
  ///
  /// In en, this message translates to:
  /// **'Zero-jank animations'**
  String get dashboardPerformancePointOne;

  /// No description provided for @dashboardPerformancePointTwo.
  ///
  /// In en, this message translates to:
  /// **'Optimized asset loading'**
  String get dashboardPerformancePointTwo;

  /// No description provided for @dashboardPerformancePointThree.
  ///
  /// In en, this message translates to:
  /// **'Native-feel interactions'**
  String get dashboardPerformancePointThree;

  /// No description provided for @dashboardFlavorChipLabel.
  ///
  /// In en, this message translates to:
  /// **'Flavor'**
  String get dashboardFlavorChipLabel;

  /// No description provided for @dashboardDemoChipLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo data'**
  String get dashboardDemoChipLabel;

  /// No description provided for @dashboardTestsChipLabel.
  ///
  /// In en, this message translates to:
  /// **'Analyze + tests ready'**
  String get dashboardTestsChipLabel;

  /// No description provided for @sampleItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sample Items'**
  String get sampleItemsTitle;

  /// No description provided for @sampleItemsDescription.
  ///
  /// In en, this message translates to:
  /// **'A generic feature demonstrating clean architecture, caching, Dio, and Riverpod.'**
  String get sampleItemsDescription;

  /// No description provided for @sampleItemsCollectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get sampleItemsCollectionTitle;

  /// No description provided for @sampleItemsCollectionEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Refined selections for the modern minimalist. Discover pieces that define architectural elegance.'**
  String get sampleItemsCollectionEyebrow;

  /// No description provided for @sampleItemsExploreLabel.
  ///
  /// In en, this message translates to:
  /// **'Explore Catalog'**
  String get sampleItemsExploreLabel;

  /// No description provided for @sampleItemsResultsLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} curated records'**
  String sampleItemsResultsLabel(int count);

  /// No description provided for @sampleItemsActionPrimary.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get sampleItemsActionPrimary;

  /// No description provided for @sampleItemsActionSecondary.
  ///
  /// In en, this message translates to:
  /// **'Read narrative'**
  String get sampleItemsActionSecondary;

  /// No description provided for @sampleItemsSuggestedLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get sampleItemsSuggestedLabel;

  /// No description provided for @sampleItemsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or category...'**
  String get sampleItemsSearchHint;

  /// No description provided for @sampleItemsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get sampleItemsEmptyTitle;

  /// No description provided for @sampleItemsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or refresh from remote data.'**
  String get sampleItemsEmptyMessage;

  /// No description provided for @sampleItemsErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Unable to load sample items'**
  String get sampleItemsErrorTitle;

  /// No description provided for @sampleItemsErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'The repository could not produce a valid result.'**
  String get sampleItemsErrorMessage;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Refine your digital experience with architectural precision. Manage your account, visual themes, and localization.'**
  String get settingsHeroBody;

  /// No description provided for @settingsAccountSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccountSectionTitle;

  /// No description provided for @settingsProfileName.
  ///
  /// In en, this message translates to:
  /// **'Julian Sterling'**
  String get settingsProfileName;

  /// No description provided for @settingsProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Premium Member since 2023'**
  String get settingsProfileSubtitle;

  /// No description provided for @settingsSecurityTitle.
  ///
  /// In en, this message translates to:
  /// **'Security & Privacy'**
  String get settingsSecurityTitle;

  /// No description provided for @settingsSecuritySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Core safety defaults remain active'**
  String get settingsSecuritySubtitle;

  /// No description provided for @settingsThemeVisionSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme & Vision'**
  String get settingsThemeVisionSectionTitle;

  /// No description provided for @settingsThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Switch between light and dark modes'**
  String get settingsThemeHint;

  /// No description provided for @settingsLocaleHint.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language'**
  String get settingsLocaleHint;

  /// No description provided for @settingsNotificationsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsSectionTitle;

  /// No description provided for @settingsNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get settingsNotificationsTitle;

  /// No description provided for @settingsNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts for curated arrivals'**
  String get settingsNotificationsSubtitle;

  /// No description provided for @settingsInformationSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get settingsInformationSectionTitle;

  /// No description provided for @settingsTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get settingsTermsTitle;

  /// No description provided for @settingsVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsVersionTitle;

  /// No description provided for @settingsLatestLabel.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get settingsLatestLabel;

  /// No description provided for @settingsResetLabel.
  ///
  /// In en, this message translates to:
  /// **'Reset local preferences'**
  String get settingsResetLabel;

  /// No description provided for @settingsRuntimeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Runtime controls'**
  String get settingsRuntimeSectionTitle;

  /// No description provided for @settingsRuntimeMessage.
  ///
  /// In en, this message translates to:
  /// **'Flavor, demo data, and logging remain app concerns so feature modules stay generic.'**
  String get settingsRuntimeMessage;

  /// No description provided for @themeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSectionTitle;

  /// No description provided for @localeSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Locale'**
  String get localeSectionTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @localeEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get localeEnglish;

  /// No description provided for @localeTurkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get localeTurkish;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @pullToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh'**
  String get pullToRefresh;

  /// No description provided for @enabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabledLabel;

  /// No description provided for @disabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabledLabel;

  /// No description provided for @flavorLabel.
  ///
  /// In en, this message translates to:
  /// **'Flavor'**
  String get flavorLabel;

  /// No description provided for @loggingLabel.
  ///
  /// In en, this message translates to:
  /// **'Logging'**
  String get loggingLabel;

  /// No description provided for @useDemoDataLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo data'**
  String get useDemoDataLabel;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
