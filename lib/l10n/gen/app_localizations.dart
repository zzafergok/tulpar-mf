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

  /// No description provided for @authTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Flutter Template'**
  String get authTitle;

  /// No description provided for @authSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your progress across all your devices seamlessly.'**
  String get authSubtitle;

  /// No description provided for @authContinueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authContinueWithGoogle;

  /// No description provided for @authContinueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get authContinueWithApple;

  /// No description provided for @authTermsNotice.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our Terms of Service and Privacy Policy'**
  String get authTermsNotice;

  /// No description provided for @onboardingSlideOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Precision in Every Detail'**
  String get onboardingSlideOneTitle;

  /// No description provided for @onboardingSlideOneDescription.
  ///
  /// In en, this message translates to:
  /// **'Experience a world-class interface designed for the speed of 2026.'**
  String get onboardingSlideOneDescription;

  /// No description provided for @onboardingSlideTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Warmth Meets Technology'**
  String get onboardingSlideTwoTitle;

  /// No description provided for @onboardingSlideTwoDescription.
  ///
  /// In en, this message translates to:
  /// **'A human-centric design language that breathes freely on your screen.'**
  String get onboardingSlideTwoDescription;

  /// No description provided for @onboardingSlideThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to Begin?'**
  String get onboardingSlideThreeTitle;

  /// No description provided for @onboardingSlideThreeDescription.
  ///
  /// In en, this message translates to:
  /// **'Start with a production-grade foundation that teams can extend with confidence.'**
  String get onboardingSlideThreeDescription;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning,'**
  String get homeGreeting;

  /// No description provided for @homeRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Template User'**
  String get homeRoleLabel;

  /// No description provided for @homeWeeklyReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Review'**
  String get homeWeeklyReviewTitle;

  /// No description provided for @homeWeeklyReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You have 12 pending tasks'**
  String get homeWeeklyReviewSubtitle;

  /// No description provided for @homeWeeklyReviewStat.
  ///
  /// In en, this message translates to:
  /// **'EFFICIENCY +14%'**
  String get homeWeeklyReviewStat;

  /// No description provided for @homeRecentActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get homeRecentActivityTitle;

  /// No description provided for @homeActivityOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Foundation Audit'**
  String get homeActivityOneTitle;

  /// No description provided for @homeActivityOneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Refining reusable surfaces for a cleaner starter experience.'**
  String get homeActivityOneSubtitle;

  /// No description provided for @homeActivityOneTime.
  ///
  /// In en, this message translates to:
  /// **'2m ago'**
  String get homeActivityOneTime;

  /// No description provided for @homeActivityTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'UI Components Audit'**
  String get homeActivityTwoTitle;

  /// No description provided for @homeActivityTwoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Standardizing button radiuses across mobile components.'**
  String get homeActivityTwoSubtitle;

  /// No description provided for @homeActivityTwoTime.
  ///
  /// In en, this message translates to:
  /// **'45m ago'**
  String get homeActivityTwoTime;

  /// No description provided for @homeActivityThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Pulse Sync'**
  String get homeActivityThreeTitle;

  /// No description provided for @homeActivityThreeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Establishing live telemetry endpoints for the analytics view.'**
  String get homeActivityThreeSubtitle;

  /// No description provided for @homeActivityThreeTime.
  ///
  /// In en, this message translates to:
  /// **'3h ago'**
  String get homeActivityThreeTime;

  /// No description provided for @homeQuickActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get homeQuickActionsTitle;

  /// No description provided for @homeQuickActionAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get homeQuickActionAddTask;

  /// No description provided for @homeQuickActionCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get homeQuickActionCalendar;

  /// No description provided for @homeQuickActionFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get homeQuickActionFocus;

  /// No description provided for @homeQuickActionAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get homeQuickActionAnalytics;

  /// No description provided for @homeStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Stats'**
  String get homeStatsTitle;

  /// No description provided for @homeStatCompleted.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get homeStatCompleted;

  /// No description provided for @homeStatActive.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get homeStatActive;

  /// No description provided for @homeStatScore.
  ///
  /// In en, this message translates to:
  /// **'SCORE'**
  String get homeStatScore;

  /// No description provided for @homePriorityTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Priority Tasks'**
  String get homePriorityTasksTitle;

  /// No description provided for @homePriorityTaskOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Finalize Wireframes'**
  String get homePriorityTaskOneTitle;

  /// No description provided for @homePriorityTaskOneProject.
  ///
  /// In en, this message translates to:
  /// **'Project Omega'**
  String get homePriorityTaskOneProject;

  /// No description provided for @homePriorityTaskTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Client Presentation'**
  String get homePriorityTaskTwoTitle;

  /// No description provided for @homePriorityTaskTwoProject.
  ///
  /// In en, this message translates to:
  /// **'Marketing Team'**
  String get homePriorityTaskTwoProject;

  /// No description provided for @homePriorityTaskThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Debug API Layer'**
  String get homePriorityTaskThreeTitle;

  /// No description provided for @homePriorityTaskThreeProject.
  ///
  /// In en, this message translates to:
  /// **'Core Platform'**
  String get homePriorityTaskThreeProject;

  /// No description provided for @homePriorityTaskFourTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Documentation'**
  String get homePriorityTaskFourTitle;

  /// No description provided for @homePriorityTaskFourProject.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get homePriorityTaskFourProject;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'VIEW ALL'**
  String get homeViewAll;

  /// No description provided for @exploreSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tutorials & inspiration...'**
  String get exploreSearchHint;

  /// No description provided for @exploreEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matches for this filter'**
  String get exploreEmptyTitle;

  /// No description provided for @exploreEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try another topic or switch the active tab.'**
  String get exploreEmptySubtitle;

  /// No description provided for @exploreTopicAll.
  ///
  /// In en, this message translates to:
  /// **'All Topics'**
  String get exploreTopicAll;

  /// No description provided for @exploreTopicModernUi.
  ///
  /// In en, this message translates to:
  /// **'Modern UI'**
  String get exploreTopicModernUi;

  /// No description provided for @exploreTopicFlutterTips.
  ///
  /// In en, this message translates to:
  /// **'Flutter Tips'**
  String get exploreTopicFlutterTips;

  /// No description provided for @exploreTopicDesignTrends.
  ///
  /// In en, this message translates to:
  /// **'Design Trends'**
  String get exploreTopicDesignTrends;

  /// No description provided for @exploreTabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get exploreTabActive;

  /// No description provided for @exploreTabFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get exploreTabFinished;

  /// No description provided for @exploreTabPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get exploreTabPersonal;

  /// No description provided for @exploreTabWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get exploreTabWork;

  /// No description provided for @exploreLiveBadge.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get exploreLiveBadge;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsSegmentAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsSegmentAll;

  /// No description provided for @notificationsSegmentUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationsSegmentUnread;

  /// No description provided for @notificationsItemOneAction.
  ///
  /// In en, this message translates to:
  /// **' liked your presentation'**
  String get notificationsItemOneAction;

  /// No description provided for @notificationsItemOneTime.
  ///
  /// In en, this message translates to:
  /// **'2M AGO'**
  String get notificationsItemOneTime;

  /// No description provided for @notificationsItemOneSubtext.
  ///
  /// In en, this message translates to:
  /// **'\"The template direction is looking strong...\"'**
  String get notificationsItemOneSubtext;

  /// No description provided for @notificationsItemTwoAction.
  ///
  /// In en, this message translates to:
  /// **' shared a new file with you'**
  String get notificationsItemTwoAction;

  /// No description provided for @notificationsItemTwoTime.
  ///
  /// In en, this message translates to:
  /// **'1H AGO'**
  String get notificationsItemTwoTime;

  /// No description provided for @notificationsItemTwoSubtext.
  ///
  /// In en, this message translates to:
  /// **'starter_guidelines_v2.fig'**
  String get notificationsItemTwoSubtext;

  /// No description provided for @notificationsItemThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Alert: '**
  String get notificationsItemThreeTitle;

  /// No description provided for @notificationsItemThreeAction.
  ///
  /// In en, this message translates to:
  /// **'New login from Safari on Mac'**
  String get notificationsItemThreeAction;

  /// No description provided for @notificationsItemThreeTime.
  ///
  /// In en, this message translates to:
  /// **'4H AGO'**
  String get notificationsItemThreeTime;

  /// No description provided for @notificationsItemThreeSubtext.
  ///
  /// In en, this message translates to:
  /// **'San Francisco, United States'**
  String get notificationsItemThreeSubtext;

  /// No description provided for @notificationsItemFourAction.
  ///
  /// In en, this message translates to:
  /// **' mentioned you in a comment'**
  String get notificationsItemFourAction;

  /// No description provided for @notificationsItemFourTime.
  ///
  /// In en, this message translates to:
  /// **'YESTERDAY'**
  String get notificationsItemFourTime;

  /// No description provided for @notificationsItemFourSubtext.
  ///
  /// In en, this message translates to:
  /// **'@template can we check the contrast here?'**
  String get notificationsItemFourSubtext;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve cleared your inbox. No new notifications to display at this time.'**
  String get notificationsEmptySubtitle;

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

  /// No description provided for @profileTabPosts.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get profileTabPosts;

  /// No description provided for @profileTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get profileTabCompleted;

  /// No description provided for @profileTabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get profileTabSaved;

  /// No description provided for @profileStatProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get profileStatProjects;

  /// No description provided for @profileStatTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get profileStatTasks;

  /// No description provided for @profileStatScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get profileStatScore;

  /// No description provided for @profilePlaceholderHandle.
  ///
  /// In en, this message translates to:
  /// **'@template_ops'**
  String get profilePlaceholderHandle;

  /// No description provided for @profilePlaceholderName.
  ///
  /// In en, this message translates to:
  /// **'Template Lead'**
  String get profilePlaceholderName;

  /// No description provided for @taskDetailHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Design System Overhaul'**
  String get taskDetailHeroTitle;

  /// No description provided for @taskDetailChipDesign.
  ///
  /// In en, this message translates to:
  /// **'DESIGN'**
  String get taskDetailChipDesign;

  /// No description provided for @taskDetailChipUrgent.
  ///
  /// In en, this message translates to:
  /// **'URGENT'**
  String get taskDetailChipUrgent;

  /// No description provided for @taskDetailChipPriority.
  ///
  /// In en, this message translates to:
  /// **'HIGH PRIORITY'**
  String get taskDetailChipPriority;

  /// No description provided for @taskDetailRelatedTasks.
  ///
  /// In en, this message translates to:
  /// **'Related Tasks'**
  String get taskDetailRelatedTasks;

  /// No description provided for @taskDetailRelatedItemsCount.
  ///
  /// In en, this message translates to:
  /// **'04 Items'**
  String get taskDetailRelatedItemsCount;

  /// No description provided for @taskDetailActionMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as Done'**
  String get taskDetailActionMarkDone;

  /// No description provided for @taskDetailActionShare.
  ///
  /// In en, this message translates to:
  /// **'Share action'**
  String get taskDetailActionShare;

  /// No description provided for @taskDetailActionBookmark.
  ///
  /// In en, this message translates to:
  /// **'Saved to bookmarks'**
  String get taskDetailActionBookmark;

  /// No description provided for @taskDetailActionShowLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get taskDetailActionShowLess;

  /// No description provided for @taskDetailActionReadMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get taskDetailActionReadMore;

  /// No description provided for @taskDetailFeedbackMarkedDone.
  ///
  /// In en, this message translates to:
  /// **'Task marked as done'**
  String get taskDetailFeedbackMarkedDone;

  /// No description provided for @localeControllerUnsupportedWarning.
  ///
  /// In en, this message translates to:
  /// **'Unsupported locale \"{code}\" found. Falling back to \"{fallback}\".'**
  String localeControllerUnsupportedWarning(String code, String fallback);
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
