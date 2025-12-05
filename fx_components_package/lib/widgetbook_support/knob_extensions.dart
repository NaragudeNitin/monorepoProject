import 'package:widgetbook/widgetbook.dart';

/// Lightweight representation of a selectable option for knob dropdowns.
class Option<T> {
  const Option({required this.label, required this.value});

  final String label;
  final T value;
}

extension LegacyOptionsKnob on KnobsBuilder {
  /// Typed options knob that supports both nullable and non-nullable T.
  /// - If any option.value is null, uses objectOrNull.dropdown and allows null.
  /// - Otherwise, uses object.dropdown and guarantees a non-null initial.
  T options<T>({
    required String label,
    required List<Option<T>> options,
    T? initial,
    String? description,
  }) {
    assert(
      options.isNotEmpty,
      'Provide at least one Option when using context.knobs.options.',
    );

    // Check if any option has a null value
    final containsNull = options.any((o) => o.value == null);

    final values = options
        .map((option) => option.value)
        .toList(growable: false);

    if (containsNull) {
      // Use nullable dropdown when null is a valid choice
      final resolvedInitial = _resolveInitialNullable(options, initial);
      final result = objectOrNull.dropdown<T>(
        label: label,
        options: values,
        initialOption: resolvedInitial,
        description: description,
        labelBuilder: (value) => _labelForValue(options, value),
      );
      // Cast is safe because T can be nullable (e.g., Color?)
      return result as T;
    } else {
      // Non-null dropdown; never pass null as initial
      final resolvedInitial = _resolveInitialNonNull(options, initial);
      return object.dropdown<T>(
        label: label,
        options: values,
        initialOption: resolvedInitial,
        description: description,
        labelBuilder: (value) => _labelForValue(options, value),
      );
    }
  }

  /// Resolves initial for non-null dropdown; never returns null.
  T _resolveInitialNonNull<T>(List<Option<T>> options, T? initial) {
    if (initial != null) {
      for (final option in options) {
        if (_matches(option.value, initial)) {
          return initial;
        }
      }
    }
    // Pick first non-null value as safe default
    for (final option in options) {
      if (option.value != null) {
        return option.value;
      }
    }
    // Fallback to first (shouldn't happen if options is non-empty)
    return options.first.value;
  }

  /// Resolves initial for nullable dropdown; may return null.
  T? _resolveInitialNullable<T>(List<Option<T>> options, T? initial) {
    if (initial != null) {
      for (final option in options) {
        if (_matches(option.value, initial)) {
          return initial;
        }
      }
    } else {
      // If initial is null and null exists among options, keep it as null
      final hasNull = options.any((o) => o.value == null);
      if (hasNull) {
        return null;
      }
    }
    // Otherwise choose first option
    return options.first.value;
  }

  String _labelForValue<T>(List<Option<T>> options, T? value) {
    if (value == null) {
      // Find the null option
      for (final option in options) {
        if (option.value == null) {
          return option.label;
        }
      }
      return 'Default';
    }
    for (final option in options) {
      if (_matches(option.value, value)) {
        return option.label;
      }
    }
    return options.first.label;
  }

  bool _matches<T>(T? a, T? b) => identical(a, b) || a == b;
}
