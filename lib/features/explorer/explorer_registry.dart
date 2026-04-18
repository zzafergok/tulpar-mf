import 'package:flutter/material.dart';

import 'demos/app_action_sheet_demo.dart';
import 'demos/app_alert_demo.dart';
import 'demos/app_app_bar_demo.dart';
import 'demos/app_avatar_demo.dart';
import 'demos/app_badge_demo.dart';
import 'demos/app_bottom_nav_bar_demo.dart';
import 'demos/app_bottom_sheet_demo.dart';
import 'demos/app_button_demo.dart';
import 'demos/app_button_group_demo.dart';
import 'demos/app_card_demo.dart';
import 'demos/app_checkbox_demo.dart';
import 'demos/app_checkbox_group_demo.dart';
import 'demos/app_chip_demo.dart';
import 'demos/app_date_picker_demo.dart';
import 'demos/app_date_range_picker_demo.dart';
import 'demos/app_dialog_demo.dart';
import 'demos/app_divider_demo.dart';
import 'demos/app_empty_state_demo.dart';
import 'demos/app_error_state_demo.dart';
import 'demos/app_fab_demo.dart';
import 'demos/app_list_tile_demo.dart';
import 'demos/app_loading_indicator_demo.dart';
import 'demos/app_modal_demo.dart';
import 'demos/app_radio_demo.dart';
import 'demos/app_radio_group_demo.dart';
import 'demos/app_select_demo.dart';
import 'demos/app_skeleton_demo.dart';
import 'demos/app_slide_action_demo.dart';
import 'demos/app_slider_demo.dart';
import 'demos/app_snackbar_demo.dart';
import 'demos/app_switch_demo.dart';
import 'demos/app_tab_bar_demo.dart';
import 'demos/app_text_field_demo.dart';
import 'demos/app_theme_wrapper_demo.dart';
import 'demos/app_time_picker_demo.dart';
import 'demos/foundation_app_flow_demo.dart';
import 'demos/foundation_error_demo.dart';
import 'demos/foundation_pager_demo.dart';

/// Explorer içindeki kategori ve demo eşleşmelerinin tek kaynak dosyasıdır.
///
/// Yeni bir core widget eklendiğinde yalnızca demo dosyası ve bu registry
/// güncellenir. Explorer shell ve kategori ekranları veriyi buradan okur.
class ComponentEntry {
  const ComponentEntry({
    required this.name,
    required this.description,
    required this.icon,
    required this.demoBuilder,
  });

  final String name;
  final String description;
  final IconData icon;
  final WidgetBuilder demoBuilder;
}

/// Explorer kategori meta bilgisini tutar.
class ExplorerCategory {
  const ExplorerCategory({
    required this.name,
    required this.icon,
    required this.components,
  });

  final String name;
  final IconData icon;
  final List<ComponentEntry> components;
}

final List<ExplorerCategory> explorerRegistry = List.unmodifiable([
  ExplorerCategory(
    name: 'Primitive',
    icon: Icons.category_outlined,
    components: [
      ComponentEntry(
        name: 'AppButton',
        description: 'Buton varyantlarını ve loading durumlarını gösterir.',
        icon: Icons.smart_button_outlined,
        demoBuilder: (_) => const AppButtonDemo(),
      ),
      ComponentEntry(
        name: 'AppButtonGroup',
        description: 'Tekli-çoklu seçim ve yapışık-ayrık düzeni gösterir.',
        icon: Icons.view_week_outlined,
        demoBuilder: (_) => const AppButtonGroupDemo(),
      ),
      ComponentEntry(
        name: 'AppTextField',
        description: 'Form girişleri ve hata durumlarını sergiler.',
        icon: Icons.text_fields_rounded,
        demoBuilder: (_) => const AppTextFieldDemo(),
      ),
      ComponentEntry(
        name: 'AppChip',
        description: 'Filtre ve tag seçim yüzeylerini gösterir.',
        icon: Icons.sell_outlined,
        demoBuilder: (_) => const AppChipDemo(),
      ),
      ComponentEntry(
        name: 'AppAvatar',
        description: 'Görsel, initials ve online dot kullanımını sunar.',
        icon: Icons.account_circle_outlined,
        demoBuilder: (_) => const AppAvatarDemo(),
      ),
      ComponentEntry(
        name: 'AppBadge',
        description: 'Sayısal, label ve dot badge varyantlarını gösterir.',
        icon: Icons.notifications_active_outlined,
        demoBuilder: (_) => const AppBadgeDemo(),
      ),
      ComponentEntry(
        name: 'AppDivider',
        description: 'Inset ve tam genişlik divider kullanımlarını gösterir.',
        icon: Icons.horizontal_rule_rounded,
        demoBuilder: (_) => const AppDividerDemo(),
      ),
    ],
  ),
  ExplorerCategory(
    name: 'Compound',
    icon: Icons.dashboard_outlined,
    components: [
      ComponentEntry(
        name: 'AppCard',
        description:
            'Kart yüzeyleri, press animasyonu ve media görünümünü sunar.',
        icon: Icons.crop_3_2_outlined,
        demoBuilder: (_) => const AppCardDemo(),
      ),
      ComponentEntry(
        name: 'AppListTile',
        description: 'Liste satırı kompozisyonlarını gösterir.',
        icon: Icons.view_list_outlined,
        demoBuilder: (_) => const AppListTileDemo(),
      ),
      ComponentEntry(
        name: 'AppBottomSheet',
        description: 'Özel bottom sheet overlay davranışını test eder.',
        icon: Icons.vertical_align_top_rounded,
        demoBuilder: (_) => const AppBottomSheetDemo(),
      ),
      ComponentEntry(
        name: 'AppEmptyState',
        description: 'Boş veri yüzeyi ve CTA kullanımını gösterir.',
        icon: Icons.inbox_outlined,
        demoBuilder: (_) => const AppEmptyStateDemo(),
      ),
      ComponentEntry(
        name: 'AppSkeletonLoader',
        description: 'Skeleton alt bileşenlerini ve geçişi gösterir.',
        icon: Icons.auto_awesome_motion_outlined,
        demoBuilder: (_) => const AppSkeletonDemo(),
      ),
      ComponentEntry(
        name: 'AppSlideAction',
        description: 'Swipe ile aksiyon açan satırları test eder.',
        icon: Icons.swipe_left_alt_rounded,
        demoBuilder: (_) => const AppSlideActionDemo(),
      ),
      ComponentEntry(
        name: 'AppSnackbar',
        description: 'Overlay snackbar varyantlarını gösterir.',
        icon: Icons.sms_outlined,
        demoBuilder: (_) => const AppSnackbarDemo(),
      ),
    ],
  ),
  ExplorerCategory(
    name: 'Navigation',
    icon: Icons.alt_route_rounded,
    components: [
      ComponentEntry(
        name: 'AppBottomNavBar',
        description: 'Alt navigasyonun preview varyantlarını gösterir.',
        icon: Icons.space_dashboard_outlined,
        demoBuilder: (_) => const AppBottomNavBarDemo(),
      ),
      ComponentEntry(
        name: 'AppAppBar',
        description: 'Standart, large title ve aksiyonlu üst çubukları sunar.',
        icon: Icons.web_asset_outlined,
        demoBuilder: (_) => const AppAppBarDemo(),
      ),
      ComponentEntry(
        name: 'AppFAB',
        description:
            'Floating action button standart ve extended kullanımını gösterir.',
        icon: Icons.add_circle_outline_rounded,
        demoBuilder: (_) => const AppFabDemo(),
      ),
      ComponentEntry(
        name: 'AppTabBar',
        description: 'Underline ve pill tab varyantlarını test eder.',
        icon: Icons.table_rows_rounded,
        demoBuilder: (_) => const AppTabBarDemo(),
      ),
    ],
  ),
  ExplorerCategory(
    name: 'Feedback',
    icon: Icons.campaign_outlined,
    components: [
      ComponentEntry(
        name: 'AppLoadingIndicator',
        description:
            'Loading indicator boyutlarını ve fullscreen overlayi gösterir.',
        icon: Icons.hourglass_top_rounded,
        demoBuilder: (_) => const AppLoadingIndicatorDemo(),
      ),
      ComponentEntry(
        name: 'AppErrorState',
        description: 'Retry aksiyonlu hata yüzeyini test eder.',
        icon: Icons.error_outline_rounded,
        demoBuilder: (_) => const AppErrorStateDemo(),
      ),
      ComponentEntry(
        name: 'AppDialog',
        description:
            'Confirm, alert ve destructive dialog akışlarını gösterir.',
        icon: Icons.chat_bubble_outline_rounded,
        demoBuilder: (_) => const AppDialogDemo(),
      ),
      ComponentEntry(
        name: 'AppAlert',
        description: 'Inline alert banner varyantlarını karşılaştırır.',
        icon: Icons.notification_important_outlined,
        demoBuilder: (_) => const AppAlertDemo(),
      ),
      ComponentEntry(
        name: 'AppModal',
        description: 'Merkezde açılan karar modallarını test eder.',
        icon: Icons.crop_square_rounded,
        demoBuilder: (_) => const AppModalDemo(),
      ),
      ComponentEntry(
        name: 'AppActionSheet',
        description:
            'Bağlamsal aksiyon listesi bottom sheet kullanımını gösterir.',
        icon: Icons.more_horiz_rounded,
        demoBuilder: (_) => const AppActionSheetDemo(),
      ),
      ComponentEntry(
        name: 'AppThemeWrapper',
        description: 'Canlı tema geçişini ve token tutarlılığını doğrular.',
        icon: Icons.palette_outlined,
        demoBuilder: (_) => const AppThemeWrapperDemo(),
      ),
    ],
  ),
  ExplorerCategory(
    name: 'Form',
    icon: Icons.fact_check_outlined,
    components: [
      ComponentEntry(
        name: 'AppDatePicker',
        description: 'Bottom sheet takvim ile tek tarih seçimini gösterir.',
        icon: Icons.calendar_month_outlined,
        demoBuilder: (_) => const AppDatePickerDemo(),
      ),
      ComponentEntry(
        name: 'AppTimePicker',
        description: 'Wheel picker ile saat seçim akışını sunar.',
        icon: Icons.schedule_rounded,
        demoBuilder: (_) => const AppTimePickerDemo(),
      ),
      ComponentEntry(
        name: 'AppDateRangePicker',
        description: 'Tarih aralığı ve köprü highlight kullanımını gösterir.',
        icon: Icons.date_range_outlined,
        demoBuilder: (_) => const AppDateRangePickerDemo(),
      ),
      ComponentEntry(
        name: 'AppSelect',
        description: 'Bottom sheet tabanlı tekli seçim alanını gösterir.',
        icon: Icons.arrow_drop_down_circle_outlined,
        demoBuilder: (_) => const AppSelectDemo(),
      ),
      ComponentEntry(
        name: 'AppSwitch',
        description: 'Temalı toggle switch kullanımını listelerde gösterir.',
        icon: Icons.toggle_on_outlined,
        demoBuilder: (_) => const AppSwitchDemo(),
      ),
      ComponentEntry(
        name: 'AppRadio',
        description: 'Tekil radio atomunu izole biçimde gösterir.',
        icon: Icons.radio_button_checked_outlined,
        demoBuilder: (_) => const AppRadioDemo(),
      ),
      ComponentEntry(
        name: 'AppRadioGroup',
        description: 'Radio grup yön ve seçim davranışını gösterir.',
        icon: Icons.rule_folder_outlined,
        demoBuilder: (_) => const AppRadioGroupDemo(),
      ),
      ComponentEntry(
        name: 'AppCheckbox',
        description: 'Tekil checkbox ve tristate durumunu gösterir.',
        icon: Icons.check_box_outline_blank_rounded,
        demoBuilder: (_) => const AppCheckboxDemo(),
      ),
      ComponentEntry(
        name: 'AppCheckboxGroup',
        description: 'Select all destekli çoklu seçim grubunu gösterir.',
        icon: Icons.checklist_rounded,
        demoBuilder: (_) => const AppCheckboxGroupDemo(),
      ),
      ComponentEntry(
        name: 'AppSlider',
        description: 'Tekli ve range slider kullanımını gösterir.',
        icon: Icons.tune_rounded,
        demoBuilder: (_) => const AppSliderDemo(),
      ),
    ],
  ),
  ExplorerCategory(
    name: 'Foundation',
    icon: Icons.layers_outlined,
    components: [
      ComponentEntry(
        name: 'App Flow',
        description:
            'Startup state, onboarding completion ve redirect mekanizmasını sunar.',
        icon: Icons.layers_outlined,
        demoBuilder: (_) => const FoundationAppFlowDemo(),
      ),
      ComponentEntry(
        name: 'Pagination',
        description:
            'PaginatedController ile sonsuz kaydırma akışını gösterir.',
        icon: Icons.list_alt_rounded,
        demoBuilder: (_) => const FoundationPagerDemo(),
      ),
      ComponentEntry(
        name: 'Global Error',
        description:
            'Sistem genelindeki hataların merkezi yakalanışını sergiler.',
        icon: Icons.bug_report_outlined,
        demoBuilder: (_) => const FoundationErrorDemo(),
      ),
    ],
  ),
]);
