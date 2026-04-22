---
name: mobile-ui-liquid-glass
description: >
  Mobile UI design and implementation guide for Apple Liquid Glass-inspired
  interfaces in Flutter and native iOS. Covers modal sheets, bottom sheets,
  select/model pickers, action sheets, floating composers, glass buttons,
  translucent navigation, accessibility fallbacks, performance limits, and
  ChatGPT/Claude-style AI app surfaces. Use when designing or implementing
  iOS 26-style Liquid Glass, glassmorphism, frosted controls, Cupertino-like
  mobile UI, Flutter modal/select components, or premium mobile interaction
  layers.
version: 1.0.0
allowed-tools: Read, Glob, Grep
---

# Mobile UI Liquid Glass

> Production-grade mobile UI guidance for restrained Liquid Glass surfaces:
> glass belongs to the floating interaction layer, not the content layer.

---

## Core Principle

Liquid Glass is not "make everything blurry". It is a functional, interactive
surface for navigation, controls, and temporary presentation layers.

Use glass for:

- Modal and bottom sheet shells
- Select/model picker triggers and picker surfaces
- Attachment/action sheets
- Floating chat composer shells
- Icon button groups
- Compact filters and command menus
- Navigation/tab/sidebar surfaces when content benefits from immersion

Do not use glass for:

- Long chat messages
- Dense form bodies
- Tables and data-heavy dashboards
- Every card in a scrolling list
- Nested cards inside a glass modal
- Pure decoration behind content

---

## Required Workflow

1. **Identify the interaction source**
   - What opens the surface: button, plus icon, model pill, tab, list row?
   - The opened UI should feel spatially connected to that source.

2. **Pick the correct pattern**
   - Short choice list: compact popover or bottom sheet.
   - Interruptive task: modal/bottom sheet with dimming.
   - Chat input: floating composer with one glass shell.
   - Attachment/tools: source-based action sheet.
   - Persistent navigation: native tab/toolbar style where possible.

3. **Define tokens before code**
   - Shape: capsule for compact controls, 18-24 radius for menus, 24-34 radius for sheets.
   - Material: blur + translucent fill + border highlight + shadow.
   - Motion: short spring, press scale, source-aware expansion.
   - Fallback: more opaque or solid elevated surface.

4. **Implement as reusable primitives**
   - `AppGlassSurface`
   - `AppGlassIconButton`
   - `AppGlassButtonGroup`
   - `AppGlassSheet`
   - `AppGlassSelect`
   - `FloatingComposer`

5. **Verify**
   - Light and dark mode.
   - Small phone width.
   - Keyboard-open state.
   - Long content state.
   - High contrast / reduced motion / reduced transparency fallback.

---

## AI App Pattern: ChatGPT / Claude Style

For AI/chat apps, keep the conversation content calm and readable. Put Liquid
Glass on the interface layer around the conversation.

Recommended layout:

- Main chat background: plain, not glass.
- Top controls: compact glass icon buttons or simple native navigation.
- Model selector: glass capsule opening into popover or bottom sheet.
- Prompt composer: one glass shell containing text input and action buttons.
- Attachment menu: glass action sheet from plus button.
- Voice mode: dedicated surface with glass controls.
- Settings/account: bottom sheet with glass shell and plain list rows.

Avoid:

- Glass message bubbles.
- Glass row for every chat history item.
- Strong colored glass everywhere.
- Multiple floating glass controls visible under an expanded sheet.

---

## Modal / Bottom Sheet Pattern

Use for focused tasks, settings fragments, filters, creation flows, upload flows,
or destructive confirmations.

Structure:

```text
Dimmed backdrop
└── Glass sheet shell
    ├── Compact header
    ├── Plain readable body
    └── Sticky footer actions
```

Rules:

- Use a dimming layer for interruptive tasks.
- Keep body content mostly plain inside the shell.
- Primary CTA can be prominent glass or solid brand button.
- Hide or flatten underlying floating glass controls while the sheet is open.
- Prefer medium detents for simple tasks; full height only for complex flows.

Sizing:

- Bottom sheet top radius: 28-34.
- Floating modal radius: 24-28.
- Horizontal margin: 16-20.
- Content padding: 16-20.
- Button height: 44-52.

---

## Select / Model Picker Pattern

Use for model selection, workspace/account switcher, sort/filter, language,
theme, or compact settings.

Choose:

- **Popover** for 2-8 short options.
- **Bottom sheet** for grouped, long, searchable, or described options.
- **Full screen** only when the choice is a major workflow.

Rows:

- Leading icon/avatar/model mark.
- Primary label.
- Optional secondary metadata.
- Trailing checkmark for selected item.
- Plain row backgrounds inside a single glass shell.

Behavior:

- Open from the selected-value button.
- Dismiss on selection unless multi-select.
- Preserve selected state.
- Show availability/plan state without overcrowding the row.

---

## Action Sheet / Attachment Menu Pattern

Use for plus menus, photo/file/camera choices, export/share, or contextual item
actions.

Rules:

- Source button should be circular or capsule glass.
- Menu surface should be one glass container.
- Rows should be icon + label, usually 48-56 high.
- Destructive actions should use semantic red tint only.
- On small phones, prefer a bottom sheet anchored to the safe area.
- Close on outside tap and after single-action selection.

---

## Floating Composer Pattern

Use for chat, comments, notes, quick commands, and prompt input.

Structure:

- Outer shell: one glass surface.
- Text input: readable, mostly transparent, with stable min/max height.
- Left actions: attach/tools.
- Right actions: voice/send/stop/mode.

Rules:

- Apply glass to the shell, not every internal button.
- Composer can float above keyboard or dock near bottom safe area.
- Expand smoothly as text grows.
- Use icon buttons with clear disabled, active, loading, and pressed states.
- Keep touch targets at least 44 x 44.

---

## Flutter Implementation

Flutter's built-in Cupertino widgets may not fully match native iOS 26 Liquid
Glass. Pick the implementation strategy deliberately.

### Strategy Decision

| Need                            | Recommendation                                      |
| ------------------------------- | --------------------------------------------------- |
| Best native iOS/macOS fidelity  | Use native platform-view package for small surfaces |
| Cross-platform visual parity    | Build local `BackdropFilter` glass primitives       |
| Fast prototype                  | Try a Liquid Glass package, then verify performance |
| Long scrolling lists            | Avoid platform views and repeated blur surfaces     |

Useful package categories:

- `cupertino_native_plus`: native iOS/macOS components. Good fidelity, but platform views are expensive. Use for static controls, not long lists.
- `liquid_glass_widgets`: cross-platform shader-style UI kit. Validate on target platforms.
- `cupertino_liquid_glass`: simple BackdropFilter-style frosted glass approximation.

Always wrap packages behind local app components so they can be replaced.

### AppGlassSurface Example

```dart
import 'dart:ui';
import 'package:flutter/material.dart';

class AppGlassSurface extends StatelessWidget {
  const AppGlassSurface({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.padding = const EdgeInsets.all(16),
    this.blur = 22,
    this.opacity = 0.62,
    this.enabled = true,
  });

  final Widget child;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry padding;
  final double blur;
  final double opacity;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final highContrast = MediaQuery.highContrastOf(context);
    final effectiveEnabled = enabled && !highContrast;
    final base = brightness == Brightness.dark
        ? const Color(0xFF1D1D1F)
        : const Color(0xFFFFFFFF);

    if (!effectiveEnabled) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: base.withOpacity(brightness == Brightness.dark ? 0.94 : 0.98),
          borderRadius: borderRadius,
          border: Border.all(color: Colors.white.withOpacity(0.14)),
          boxShadow: const [
            BoxShadow(blurRadius: 24, color: Color(0x26000000)),
          ],
        ),
        child: Padding(padding: padding, child: child),
      );
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: base.withOpacity(opacity),
            borderRadius: borderRadius,
            border: Border.all(
              color: brightness == Brightness.dark
                  ? Colors.white.withOpacity(0.12)
                  : Colors.white.withOpacity(0.62),
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 30,
                offset: Offset(0, 14),
                color: Color(0x26000000),
              ),
            ],
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(
                  brightness == Brightness.dark ? 0.10 : 0.34,
                ),
                Colors.white.withOpacity(0.04),
              ],
            ),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
```

### Flutter File Organization

```text
lib/
├── core/
│   └── design/
│       └── glass/
│           ├── app_glass_surface.dart
│           ├── app_glass_icon_button.dart
│           ├── app_glass_sheet.dart
│           └── app_glass_select.dart
└── features/
    └── chat/
        └── presentation/
            └── widgets/
                ├── floating_composer.dart
                └── model_picker_sheet.dart
```

Keep glass primitives independent from feature state. Feature widgets compose
them.

---

## Native iOS Mapping

SwiftUI:

```swift
Text("New chat")
    .font(.headline)
    .padding(.horizontal, 16)
    .padding(.vertical, 10)
    .glassEffect(.regular.interactive(), in: .capsule)
```

Guidelines:

- Use system sheets, menus, popovers, tab bars, and toolbars first.
- Apply `.glassEffect` to the outer control or container.
- Use `.interactive()` for touch/pointer controls.
- Use tint only for selected or semantically prominent states.
- Use `GlassEffectContainer` when related elements should merge or morph.

UIKit:

- Prefer native controls and presentations.
- Use `UIButtonConfiguration.glass()` and `.prominentGlass()` for buttons.
- Use `UIVisualEffectView` with `UIGlassEffect` for custom glass surfaces.
- Use `UIGlassContainerEffect` when multiple glass elements must render as one.

---

## Accessibility Rules

Respect:

- Reduce Transparency
- Increase Contrast
- Reduce Motion
- Dynamic Type
- Bold Text
- VoiceOver labels for icon-only buttons

Fallbacks:

- More opaque fills.
- Less blur or no blur.
- Solid outlines.
- Simpler transitions.
- Larger hit targets.
- Stable layout under large text.

Flutter hooks:

- Use `MediaQuery.highContrastOf(context)` to increase opacity or disable blur.
- Use `MediaQuery.disableAnimationsOf(context)` to soften transitions.
- Test manually for reduced transparency where platform APIs are unavailable.

---

## Performance Rules

- Clip blur regions tightly.
- Keep blur surfaces small.
- Do not put blur in every list item.
- Avoid platform views in long builders.
- Do not animate blur radius continuously; animate opacity, scale, or offset.
- Provide solid fallback for older Android/Web/low-end devices.

---

## Visual Quality Checklist

Before finishing any Liquid Glass mobile UI work, verify:

- Glass appears only on controls, navigation, or presentation surfaces.
- Main content remains readable.
- No accidental glass-on-glass stacking.
- Modal/sheet hierarchy is obvious.
- Text contrast works on light, dark, and busy backgrounds.
- Buttons do not resize on press/loading/disabled states.
- Tap targets are at least 44 x 44.
- Keyboard-open state does not overlap input.
- Dynamic Type does not clip labels.
- Reduced motion and high contrast states remain usable.
- Screens were checked on small phone width and modern iPhone width.

---

## Final Response Requirements

When using this skill, report concisely:

- Which pattern was used.
- Which files/components changed.
- Which viewports or modes were verified.
- Any platform/package limitations or fallback behavior.
