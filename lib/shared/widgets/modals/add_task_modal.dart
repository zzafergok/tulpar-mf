import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

class AddTaskModal extends StatelessWidget {
  const AddTaskModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddTaskModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 40,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Drag Handle
          const SizedBox(height: 12),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: tokens.borderStrong.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Add New Task',
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: tokens.bgPrimary.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 18, color: tokens.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24, 16, 24, spacing.s8 + bottomInset),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Input
                  _buildLabel(tokens, 'TASK TITLE'),
                  const SizedBox(height: 8),
                  _buildInput(tokens, hintText: 'What needs to be done?'),
                  
                  const SizedBox(height: 24),
                  
                  // Description Input
                  _buildLabel(tokens, 'DESCRIPTION'),
                  const SizedBox(height: 8),
                  _buildInput(tokens, hintText: 'Add more details...', isMultiline: true),
                  
                  const SizedBox(height: 32),
                  
                  // Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildChip(context, icon: Icons.calendar_today_outlined, label: 'Set Due Date', color: tokens.accentPrimary),
                        const SizedBox(width: 12),
                        _buildChip(context, icon: Icons.flag_outlined, label: 'Priority', color: const Color(0xFF41E4C0)),
                        const SizedBox(width: 12),
                        _buildChip(context, icon: Icons.label_outline, label: 'Label', color: const Color(0xFFFFB961)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Sticky Bottom Action
          Container(
            padding: EdgeInsets.fromLTRB(24, 16, 24, 32 + bottomInset),
            decoration: BoxDecoration(
              color: tokens.bgSecondary,
              border: Border(top: BorderSide(color: tokens.borderDefault.withValues(alpha: 0.3))),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: tokens.accentPrimary,
                  foregroundColor: tokens.bgPrimary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_task, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      'Create Task',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: tokens.bgPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(StarkonColors tokens, String text) {
    return Text(
      text,
      style: TextStyle(
        color: tokens.accentPrimary.withValues(alpha: 0.7),
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: 2,
      ),
    );
  }

  Widget _buildInput(StarkonColors tokens, {required String hintText, bool isMultiline = false}) {
    return Container(
      decoration: BoxDecoration(
        color: tokens.bgPrimary.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        maxLines: isMultiline ? 4 : 1,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: tokens.textTertiary.withValues(alpha: 0.5), fontSize: 15),
          contentPadding: const EdgeInsets.all(16),
          border: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: tokens.accentPrimary.withValues(alpha: 0.3)),
          ),
        ),
        style: const TextStyle(fontSize: 15),
      ),
    );
  }

  Widget _buildChip(BuildContext context, {required IconData icon, required String label, required Color color}) {
    final tokens = Theme.of(context).tokens;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: tokens.bgPrimary.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              fontFamily: 'GeistMono',
            ),
          ),
        ],
      ),
    );
  }
}
