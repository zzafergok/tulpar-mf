import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/app_slidable_item.dart';
import '../../../../shared/widgets/modals/add_task_modal.dart';
import '../../../../shared/widgets/modals/selection_modal.dart';
import '../../../../shared/widgets/navigation/starkon_app_bar.dart';

const _bottomNavHeight = 64.0;
const _fabSize = 50.0;
const _taskChipRadius = 100.0;

class TaskFeedScreen extends StatefulWidget {
  const TaskFeedScreen({super.key});

  @override
  State<TaskFeedScreen> createState() => _TaskFeedScreenState();
}

class _TaskFeedScreenState extends State<TaskFeedScreen> {
  late final _TaskListController _controller;

  @override
  void initState() {
    super.initState();
    _controller = _TaskListController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openFilters() async {
    final nextFilters = await ThemeAwareBottomSheet.showCustom<_TaskFilterState>(
      context,
      useRootNavigator: true,
      barrierTint: Colors.black.withValues(alpha: 0.60),
      showHeader: false,
      title: 'Filters',
      contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      maxHeightFactor: 0.8,
      builder: (context) =>
          _TaskFilterBottomSheet(initialFilters: _controller.filters),
    );

    if (nextFilters != null) {
      _controller.setFilter(nextFilters);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final mediaPadding = MediaQuery.of(context).padding.bottom;
    final bottomNavInset = mediaPadding > 0 ? mediaPadding * 0.8 : spacing.s4;
    final fabBottomOffset = bottomNavInset + _bottomNavHeight + spacing.s2;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final visibleTasks = _controller.visibleTasks;

        return Scaffold(
          backgroundColor: tokens.bgPrimary,
          appBar: StarkonAppBar(
            title: Text(
              'Daily Goals',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            actions: [
              _FilterActionButton(
                hasActiveFilters: _controller.hasActiveFilters,
                onTap: _openFilters,
              ),
              IconButton(
                icon: Icon(
                  Icons.notifications_none_rounded,
                  color: tokens.accentPrimary,
                ),
                onPressed: () => context.push(RoutePaths.notifications),
              ),
            ],
          ),
          body: Stack(
            children: [
              Column(
                children: [
                  _QuickFilterSection(
                    selectedFilter: _controller.filters.quickFilter,
                    onSelected: _controller.setQuickFilter,
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      child: visibleTasks.isEmpty
                          ? _TaskEmptyState(
                              key: ValueKey(_controller.filters.animationKey),
                            )
                          : _TaskList(
                              key: ValueKey(_controller.filters.animationKey),
                              tasks: visibleTasks,
                              bottomPadding:
                                  bottomNavInset +
                                  _bottomNavHeight +
                                  _fabSize +
                                  spacing.s8,
                              onToggleComplete: _controller.toggleComplete,
                              onArchiveTask: _controller.archiveTask,
                              onDeleteTask: _controller.deleteTask,
                            ),
                    ),
                  ),
                ],
              ),
              // FAB'i Stack icinde sabitliyoruz; boylece scroll'dan etkilenmiyor
              // ve nav bar ustundeki offset'i enum davranisina birakmiyoruz.
              Positioned(
                right: spacing.s6,
                bottom: fabBottomOffset,
                child: _AddTaskFab(onTap: () => AddTaskModal.show(context)),
              ),
            ],
          ),
        );
      },
    );
  }
}

enum _TaskQuickFilter { allTasks, inProgress, completed, highPriority }

enum _TaskPriority { all, high, medium, low }

enum _TaskStatusFilter { all, notStarted, inProgress, completed }

enum _TaskWorkflowStatus { notStarted, inProgress }

enum _TaskTimeOfDayFilter { all, morning, afternoon, evening }

@immutable
class _TaskFilterState {
  const _TaskFilterState({
    this.quickFilter = _TaskQuickFilter.allTasks,
    this.priority = _TaskPriority.all,
    this.status = _TaskStatusFilter.all,
    this.timeOfDay = _TaskTimeOfDayFilter.all,
  });

  final _TaskQuickFilter quickFilter;
  final _TaskPriority priority;
  final _TaskStatusFilter status;
  final _TaskTimeOfDayFilter timeOfDay;

  _TaskFilterState copyWith({
    _TaskQuickFilter? quickFilter,
    _TaskPriority? priority,
    _TaskStatusFilter? status,
    _TaskTimeOfDayFilter? timeOfDay,
  }) {
    return _TaskFilterState(
      quickFilter: quickFilter ?? this.quickFilter,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      timeOfDay: timeOfDay ?? this.timeOfDay,
    );
  }

  bool get hasActiveFilters =>
      quickFilter != _TaskQuickFilter.allTasks ||
      priority != _TaskPriority.all ||
      status != _TaskStatusFilter.all ||
      timeOfDay != _TaskTimeOfDayFilter.all;

  String get animationKey =>
      '${quickFilter.name}-${priority.name}-${status.name}-${timeOfDay.name}';
}

@immutable
class _TaskItemModel {
  const _TaskItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.hour,
    required this.icon,
    required this.iconColor,
    required this.priority,
    required this.workflowStatus,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final String timeLabel;
  final int hour;
  final IconData icon;
  final Color iconColor;
  final _TaskPriority priority;
  final _TaskWorkflowStatus workflowStatus;
  final bool isCompleted;

  _TaskItemModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? timeLabel,
    int? hour,
    IconData? icon,
    Color? iconColor,
    _TaskPriority? priority,
    _TaskWorkflowStatus? workflowStatus,
    bool? isCompleted,
  }) {
    return _TaskItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      timeLabel: timeLabel ?? this.timeLabel,
      hour: hour ?? this.hour,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      priority: priority ?? this.priority,
      workflowStatus: workflowStatus ?? this.workflowStatus,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class _TaskListController extends ChangeNotifier {
  _TaskListController() : _tasks = List<_TaskItemModel>.from(_seedTasks);

  final List<_TaskItemModel> _tasks;
  _TaskFilterState _filters = const _TaskFilterState();

  _TaskFilterState get filters => _filters;

  bool get hasActiveFilters => _filters.hasActiveFilters;

  List<_TaskItemModel> get visibleTasks {
    return _tasks.where(_matchesFilter).toList(growable: false);
  }

  // Tum filtre UI'lari ayni state'i kullansin diye tek filter nesnesi tutuluyor.
  void setFilter(_TaskFilterState nextFilters) {
    _filters = nextFilters;
    notifyListeners();
  }

  // Ustteki hizli chip bar'i da ayni filter state'i icinde tutuluyor.
  void setQuickFilter(_TaskQuickFilter quickFilter) {
    _filters = _filters.copyWith(quickFilter: quickFilter);
    notifyListeners();
  }

  // Bottom sheet'teki reset davranisi butun filtreleri varsayilana donduruyor.
  void resetFilters() {
    _filters = const _TaskFilterState();
    notifyListeners();
  }

  // Kart tiklamasi ile swipe davranisinin ayni isCompleted alanina yazmasi saglaniyor.
  void toggleComplete(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) return;

    _tasks[index] = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    notifyListeners();
  }

  // Silme davranisi controller icinde merkezi olarak tutuluyor.
  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  // Arsivleme de su an listeden cikarma davranisi ile temsil ediliyor.
  void archiveTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  bool _matchesFilter(_TaskItemModel task) {
    final matchesQuickFilter = switch (_filters.quickFilter) {
      _TaskQuickFilter.allTasks => true,
      _TaskQuickFilter.inProgress =>
        !task.isCompleted &&
            task.workflowStatus == _TaskWorkflowStatus.inProgress,
      _TaskQuickFilter.completed => task.isCompleted,
      _TaskQuickFilter.highPriority => task.priority == _TaskPriority.high,
    };

    final matchesPriority = switch (_filters.priority) {
      _TaskPriority.all => true,
      _TaskPriority.high => task.priority == _TaskPriority.high,
      _TaskPriority.medium => task.priority == _TaskPriority.medium,
      _TaskPriority.low => task.priority == _TaskPriority.low,
    };

    final matchesStatus = switch (_filters.status) {
      _TaskStatusFilter.all => true,
      _TaskStatusFilter.completed => task.isCompleted,
      _TaskStatusFilter.notStarted =>
        !task.isCompleted &&
            task.workflowStatus == _TaskWorkflowStatus.notStarted,
      _TaskStatusFilter.inProgress =>
        !task.isCompleted &&
            task.workflowStatus == _TaskWorkflowStatus.inProgress,
    };

    final matchesTimeOfDay = switch (_filters.timeOfDay) {
      _TaskTimeOfDayFilter.all => true,
      _TaskTimeOfDayFilter.morning => task.hour < 12,
      _TaskTimeOfDayFilter.afternoon => task.hour >= 12 && task.hour < 17,
      _TaskTimeOfDayFilter.evening => task.hour >= 17,
    };

    return matchesQuickFilter &&
        matchesPriority &&
        matchesStatus &&
        matchesTimeOfDay;
  }

  static const _seedTasks = [
    _TaskItemModel(
      id: 'task-1',
      title: 'Finalize UI Mockups',
      subtitle: 'Design System',
      timeLabel: '10:00 AM',
      hour: 10,
      icon: Icons.auto_awesome_rounded,
      iconColor: Color(0xFF7C6FEE),
      priority: _TaskPriority.high,
      workflowStatus: _TaskWorkflowStatus.inProgress,
    ),
    _TaskItemModel(
      id: 'task-2',
      title: 'Analytics Review',
      subtitle: 'Q3 Growth Strategy',
      timeLabel: '11:30 AM',
      hour: 11,
      icon: Icons.analytics_rounded,
      iconColor: Color(0xFF22D3A5),
      priority: _TaskPriority.medium,
      workflowStatus: _TaskWorkflowStatus.inProgress,
    ),
    _TaskItemModel(
      id: 'task-3',
      title: 'Core Engine Logic',
      subtitle: 'Backend Architecture',
      timeLabel: '01:15 PM',
      hour: 13,
      icon: Icons.code_rounded,
      iconColor: Color(0xFFFFB961),
      priority: _TaskPriority.high,
      workflowStatus: _TaskWorkflowStatus.inProgress,
    ),
    _TaskItemModel(
      id: 'task-4',
      title: 'Icon Set Refresh',
      subtitle: 'Visual Identity',
      timeLabel: '02:00 PM',
      hour: 14,
      icon: Icons.brush_rounded,
      iconColor: Color(0xFF7C6FEE),
      priority: _TaskPriority.medium,
      workflowStatus: _TaskWorkflowStatus.notStarted,
    ),
    _TaskItemModel(
      id: 'task-5',
      title: 'Sync with Engineers',
      subtitle: 'Handover Session',
      timeLabel: '04:30 PM',
      hour: 16,
      icon: Icons.groups_rounded,
      iconColor: Color(0xFF22D3A5),
      priority: _TaskPriority.low,
      workflowStatus: _TaskWorkflowStatus.inProgress,
    ),
    _TaskItemModel(
      id: 'task-6',
      title: 'Review Components',
      subtitle: 'Documentation',
      timeLabel: '06:10 PM',
      hour: 18,
      icon: Icons.check_circle_rounded,
      iconColor: Color(0xFFA8A7BE),
      priority: _TaskPriority.medium,
      workflowStatus: _TaskWorkflowStatus.inProgress,
      isCompleted: true,
    ),
  ];
}

class _FilterActionButton extends StatelessWidget {
  const _FilterActionButton({
    required this.hasActiveFilters,
    required this.onTap,
  });

  final bool hasActiveFilters;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).tokens;

    return IconButton(
      onPressed: onTap,
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(Icons.filter_list_rounded, color: tokens.accentPrimary),
          if (hasActiveFilters)
            Positioned(
              top: 2,
              right: -1,
              child: Container(
                key: const Key('task-filter-badge'),
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: tokens.borderAccent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _AddTaskFab extends StatefulWidget {
  const _AddTaskFab({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_AddTaskFab> createState() => _AddTaskFabState();
}

class _AddTaskFabState extends State<_AddTaskFab> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    if (_isPressed == value) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final shadowColor = theme.brightness == Brightness.dark
        ? tokens.borderAccent.withValues(alpha: 0.40)
        : tokens.borderAccent.withValues(alpha: 0.28);

    return AnimatedScale(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      scale: _isPressed ? 0.93 : 1,
      child: GestureDetector(
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: widget.onTap,
        child: Container(
          width: _fabSize,
          height: _fabSize,
          decoration: BoxDecoration(
            color: tokens.borderAccent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}

class _QuickFilterSection extends StatelessWidget {
  const _QuickFilterSection({
    required this.selectedFilter,
    required this.onSelected,
  });

  final _TaskQuickFilter selectedFilter;
  final ValueChanged<_TaskQuickFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return SizedBox(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.s6,
          vertical: spacing.s3,
        ),
        children: [
          _FilterChip(
            label: 'All Tasks',
            isSelected: selectedFilter == _TaskQuickFilter.allTasks,
            onTap: () => onSelected(_TaskQuickFilter.allTasks),
          ),
          SizedBox(width: spacing.s2),
          _FilterChip(
            label: 'In Progress',
            isSelected: selectedFilter == _TaskQuickFilter.inProgress,
            onTap: () => onSelected(_TaskQuickFilter.inProgress),
          ),
          SizedBox(width: spacing.s2),
          _FilterChip(
            label: 'Completed',
            isSelected: selectedFilter == _TaskQuickFilter.completed,
            onTap: () => onSelected(_TaskQuickFilter.completed),
          ),
          SizedBox(width: spacing.s2),
          _FilterChip(
            label: 'High Priority',
            isSelected: selectedFilter == _TaskQuickFilter.highPriority,
            onTap: () => onSelected(_TaskQuickFilter.highPriority),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.showCheckIcon = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showCheckIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        hoverColor: Colors.transparent,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        borderRadius: BorderRadius.circular(_taskChipRadius),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          height: 34,
          padding: EdgeInsets.symmetric(horizontal: spacing.s4),
          decoration: BoxDecoration(
            color: isSelected
                ? tokens.taskFilterChipSelectedBackground
                : tokens.taskFilterChipUnselectedBackground,
            borderRadius: BorderRadius.circular(_taskChipRadius),
            border: Border.all(
              color: isSelected
                  ? tokens.taskFilterChipSelectedBorder
                  : tokens.taskFilterChipUnselectedBorder,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            switchInCurve: Curves.easeInOut,
            switchOutCurve: Curves.easeInOut,
            child: Row(
              key: ValueKey('$label-$isSelected-$showCheckIcon'),
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showCheckIcon && isSelected) ...[
                  Icon(
                    Icons.check_rounded,
                    size: 12,
                    color: tokens.taskFilterChipSelectedText,
                  ),
                  SizedBox(width: spacing.s2 - 2),
                ],
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isSelected
                        ? tokens.taskFilterChipSelectedText
                        : tokens.taskFilterChipUnselectedText,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TaskList extends StatelessWidget {
  const _TaskList({
    required this.tasks,
    required this.bottomPadding,
    required this.onToggleComplete,
    required this.onArchiveTask,
    required this.onDeleteTask,
    super.key,
  });

  final List<_TaskItemModel> tasks;
  final double bottomPadding;
  final ValueChanged<String> onToggleComplete;
  final ValueChanged<String> onArchiveTask;
  final ValueChanged<String> onDeleteTask;

  @override
  Widget build(BuildContext context) {
    return SlidableAutoCloseBehavior(
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(16, 12, 16, bottomPadding),
        itemCount: tasks.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final task = tasks[index];
          return AppSlidableItem(
            key: ValueKey(task.id),
            groupTag: 'daily-goals-list',
            startActions: [
              AppSlidableActionSpec(
                backgroundColor: task.isCompleted
                    ? Theme.of(context).tokens.borderAccent
                    : Theme.of(context).tokens.semanticSuccess,
                icon: task.isCompleted
                    ? Icons.undo_rounded
                    : Icons.check_rounded,
                label: task.isCompleted ? 'Undo' : 'Done',
                onPressed: () => onToggleComplete(task.id),
              ),
            ],
            endActions: [
              AppSlidableActionSpec(
                backgroundColor: Theme.of(
                  context,
                ).tokens.taskSwipeArchiveBackground,
                icon: Icons.archive_outlined,
                label: 'Archive',
                removeOnPress: true,
                onPressed: () => onArchiveTask(task.id),
              ),
              AppSlidableActionSpec(
                backgroundColor: Theme.of(
                  context,
                ).tokens.taskSwipeDeleteBackground,
                icon: Icons.delete_outline_rounded,
                label: 'Delete',
                removeOnPress: true,
                onPressed: () => onDeleteTask(task.id),
              ),
            ],
            child: _TaskCard(
              task: task,
              onTap: () => onToggleComplete(task.id),
            ),
          );
        },
      ),
    );
  }
}

class _TaskCard extends StatefulWidget {
  const _TaskCard({required this.task, required this.onTap});

  final _TaskItemModel task;
  final VoidCallback onTap;

  @override
  State<_TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<_TaskCard> {
  bool _isPressed = false;

  // Kart tiklamasinda kisa bir pulse verip tamamlandi durumunu degistiriyoruz.
  Future<void> _handleTap() async {
    setState(() => _isPressed = true);
    await Future<void>.delayed(const Duration(milliseconds: 80));
    if (mounted) {
      setState(() => _isPressed = false);
    }
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final isDark = theme.brightness == Brightness.dark;
    final isCompleted = widget.task.isCompleted;
    final defaultCardColor = isDark
        ? tokens.taskFilterSheetBackground
        : tokens.surfaceDefault;
    final cardColor = isCompleted
        ? (isDark ? const Color(0xFF16151F) : const Color(0xFFF0EEE9))
        : defaultCardColor;
    final titleColor = isCompleted
        ? (isDark ? const Color(0xFF4A4960) : const Color(0xFFA8A7BE))
        : tokens.textPrimary;
    final subtitleColor = isCompleted
        ? (isDark ? const Color(0xFF4A4960) : const Color(0xFFBEBCCC))
        : tokens.textSecondary;

    return AnimatedScale(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      scale: _isPressed ? 0.99 : 1,
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          // Kartin shape property'si yerine duz Container rengi kullaniyoruz;
          // tum radius sahipligi distaki ClipRRect'te kalinca seam bozulmuyor.
          decoration: BoxDecoration(
            color: cardColor,
            border: Border.all(
              color: tokens.borderDefault,
            ),
          ),
          child: Row(
            children: [
              AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: isCompleted ? 0.5 : 1,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? tokens.textTertiary.withValues(alpha: 0.10)
                            : widget.task.iconColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Icon(
                      isCompleted
                          ? Icons.check_circle_rounded
                          : widget.task.icon,
                      color: isCompleted
                          ? tokens.semanticSuccess
                          : widget.task.iconColor,
                      size: 18,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      style:
                          theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            height: 1.1,
                            color: titleColor,
                            decoration: isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: titleColor,
                          ) ??
                          TextStyle(color: titleColor),
                      child: Text(
                        widget.task.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 2),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      style:
                          theme.textTheme.bodyMedium?.copyWith(
                            color: subtitleColor,
                            fontSize: 12,
                            height: 1.1,
                          ) ??
                          TextStyle(color: subtitleColor),
                      child: Text(
                        widget.task.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: isCompleted
                    ? Text(
                        'Done',
                        key: const ValueKey('done-label'),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: tokens.semanticSuccess,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      )
                    : Text(
                        widget.task.timeLabel,
                        key: ValueKey(widget.task.timeLabel),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: tokens.textTertiary,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskEmptyState extends StatelessWidget {
  const _TaskEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.s6),
        child: Container(
          padding: EdgeInsets.all(spacing.s6),
          decoration: BoxDecoration(
            color: tokens.surfaceDefault,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(
              color: tokens.borderDefault.withValues(alpha: 0.6),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.filter_alt_off_rounded,
                color: tokens.textTertiary,
                size: 28,
              ),
              SizedBox(height: spacing.s3),
              Text(
                'No tasks match these filters',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: spacing.s2),
              Text(
                'Try another combination or reset the filters.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskFilterBottomSheet extends StatefulWidget {
  const _TaskFilterBottomSheet({required this.initialFilters});

  final _TaskFilterState initialFilters;

  @override
  State<_TaskFilterBottomSheet> createState() => _TaskFilterBottomSheetState();
}

class _TaskFilterBottomSheetState extends State<_TaskFilterBottomSheet> {
  late _TaskFilterState _draftFilters;

  @override
  void initState() {
    super.initState();
    _draftFilters = widget.initialFilters;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BottomSheetSection(
            title: 'PRIORITY',
            isFirst: true,
            child: _FilterWrapGroup(
              children: [
                _FilterChip(
                  label: 'All Priorities',
                  isSelected: _draftFilters.priority == _TaskPriority.all,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: _TaskPriority.all,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'High',
                  isSelected: _draftFilters.priority == _TaskPriority.high,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: _TaskPriority.high,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'Medium',
                  isSelected: _draftFilters.priority == _TaskPriority.medium,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: _TaskPriority.medium,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'Low',
                  isSelected: _draftFilters.priority == _TaskPriority.low,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        priority: _TaskPriority.low,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          _BottomSheetSection(
            title: 'STATUS',
            child: _FilterWrapGroup(
              children: [
                _FilterChip(
                  label: 'All',
                  isSelected: _draftFilters.status == _TaskStatusFilter.all,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: _TaskStatusFilter.all,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'Not Started',
                  isSelected:
                      _draftFilters.status == _TaskStatusFilter.notStarted,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: _TaskStatusFilter.notStarted,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'In Progress',
                  isSelected:
                      _draftFilters.status == _TaskStatusFilter.inProgress,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: _TaskStatusFilter.inProgress,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'Completed',
                  isSelected:
                      _draftFilters.status == _TaskStatusFilter.completed,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        status: _TaskStatusFilter.completed,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          _BottomSheetSection(
            title: 'TIME OF DAY',
            child: _FilterWrapGroup(
              children: [
                _FilterChip(
                  label: 'Morning',
                  isSelected:
                      _draftFilters.timeOfDay == _TaskTimeOfDayFilter.morning,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        timeOfDay: _TaskTimeOfDayFilter.morning,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'Afternoon',
                  isSelected:
                      _draftFilters.timeOfDay ==
                      _TaskTimeOfDayFilter.afternoon,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        timeOfDay: _TaskTimeOfDayFilter.afternoon,
                      );
                    });
                  },
                ),
                _FilterChip(
                  label: 'Evening',
                  isSelected:
                      _draftFilters.timeOfDay == _TaskTimeOfDayFilter.evening,
                  showCheckIcon: true,
                  onTap: () {
                    setState(() {
                      _draftFilters = _draftFilters.copyWith(
                        timeOfDay: _TaskTimeOfDayFilter.evening,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.s5),
          Row(
            children: [
              Flexible(
                flex: 3,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop(const _TaskFilterState());
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: tokens.taskFilterChipUnselectedBorder,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Reset',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: tokens.taskFilterChipUnselectedText,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 7,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop(_draftFilters);
                  },
                  iconAlignment: IconAlignment.end,
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.borderAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    shadowColor: tokens.borderAccent.withValues(alpha: 0.38),
                    elevation: 0,
                  ),
                  icon: const Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: Colors.white,
                  ),
                  label: Text(
                    'Apply Filters',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterWrapGroup extends StatelessWidget {
  const _FilterWrapGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    // Wrap kullanimi, filtre seceneklerini tam satir liste gibi uzatmak yerine
    // icerik genisligine gore akitiyor; boylece sheet daha kisa ve daha okunur kaliyor.
    return Wrap(spacing: 8, runSpacing: 8, children: children);
  }
}

class _BottomSheetSection extends StatelessWidget {
  const _BottomSheetSection({
    required this.title,
    required this.child,
    this.isFirst = false,
  });

  final String title;
  final Widget child;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: isFirst ? 0 : 20),
        Text(
          title,
          style: theme.textTheme.labelSmall?.copyWith(
            color: tokens.textTertiary,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}
