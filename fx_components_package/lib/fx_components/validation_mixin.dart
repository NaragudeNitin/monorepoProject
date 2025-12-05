import 'package:flutter/material.dart';
import 'package:fx_components/fx_components/string_extensions.dart';

/// Mixin providing common, composable Form validators.
///
/// Usage:
/// ```dart
/// class _LoginState extends State<LoginPage> with FormValidationMixin {
///   final _emailCtrl = TextEditingController();
///   final _passCtrl = TextEditingController();
///
///   @override
///   Widget build(BuildContext context) {
///     return Form(
///       child: Column(
///         children: [
///           TextFormField(
///             controller: _emailCtrl,
///             validator: compose([
///               requiredField(context),
///               email(context),
///             ]),
///           ),
///           TextFormField(
///             controller: _passCtrl,
///             obscureText: true,
///             validator: compose([
///               requiredField(context),
///               minLength(context, 8),
///               passwordStrong(context,
///                 requireUpper: true,
///                 requireLower: true,
///                 requireDigit: true,
///               ),
///             ]),
///           ),
///         ],
///       ),
///     );
///   }
/// }
/// ```
mixin FormValidationMixin {
  /// Combine multiple validators into one. Returns the first error.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(
  ///   validator: compose([
  ///     requiredField(context),
  ///     email(context),
  ///   ]),
  /// )
  /// ```
  FormFieldValidator<String> compose(
    List<FormFieldValidator<String>> validators,
  ) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }

  /// Value must not be null/empty.
  /// Falls back to key 'validation.required' if [message] not provided.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(validator: requiredField(context))
  /// ```
  FormFieldValidator<String> requiredField(
    BuildContext context, {
    String? message,
    String messageKey = 'validation.required',
  }) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return (message ?? messageKey.tr(context));
      }
      return null;
    };
  }

  /// Must match email format.
  /// Key fallback: 'validation.email'.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(validator: email(context))
  /// ```
  FormFieldValidator<String> email(
    BuildContext context, {
    String? message,
    String messageKey = 'validation.email',
  }) {
    return (value) {
      final v = value?.trim() ?? '';
      if (v.isEmpty) return null; // let required handle empties
      final ok = RegExp(
        r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
        caseSensitive: false,
      ).hasMatch(v);
      return ok ? null : (message ?? messageKey.tr(context));
    };
  }

  /// Minimum length validator.
  /// Key: 'validation.minLength' with param {min} if used.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(validator: minLength(context, 8))
  /// ```
  FormFieldValidator<String> minLength(
    BuildContext context,
    int min, {
    String? message,
    String messageKey = 'validation.minLength',
  }) {
    return (value) {
      final v = value ?? '';
      if (v.isEmpty) return null; // allow required to enforce presence
      if (v.length < min) {
        return message ?? messageKey.tr(context, params: {'min': '$min'});
      }
      return null;
    };
  }

  /// Maximum length validator.
  /// Key: 'validation.maxLength' with param {max} if used.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(validator: maxLength(context, 32))
  /// ```
  FormFieldValidator<String> maxLength(
    BuildContext context,
    int max, {
    String? message,
    String messageKey = 'validation.maxLength',
  }) {
    return (value) {
      final v = value ?? '';
      if (v.length > max) {
        return message ?? messageKey.tr(context, params: {'max': '$max'});
      }
      return null;
    };
  }

  /// Enforce length within [min, max].
  /// Key: 'validation.lengthRange' with params {min}, {max}.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(validator: lengthRange(context, 6, 12))
  /// ```
  FormFieldValidator<String> lengthRange(
    BuildContext context,
    int min,
    int max, {
    String? message,
    String messageKey = 'validation.lengthRange',
  }) {
    return (value) {
      final v = value ?? '';
      if (v.isEmpty) return null;
      if (v.length < min || v.length > max) {
        return message ??
            messageKey.tr(context, params: {'min': '$min', 'max': '$max'});
      }
      return null;
    };
  }

  /// Value must match [pattern].
  /// Key: 'validation.pattern'.
  ///
  /// Example (letters only):
  /// ```dart
  /// TextFormField(
  ///   validator: pattern(context, RegExp(r'^[A-Za-z]+$')),
  /// )
  /// ```
  FormFieldValidator<String> pattern(
    BuildContext context,
    RegExp pattern, {
    String? message,
    String messageKey = 'validation.pattern',
  }) {
    return (value) {
      final v = value ?? '';
      if (v.isEmpty) return null;
      return pattern.hasMatch(v) ? null : (message ?? messageKey.tr(context));
    };
  }

  /// Digits-only validator.
  /// Key: 'validation.numeric'.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(validator: numeric(context))
  /// ```
  FormFieldValidator<String> numeric(
    BuildContext context, {
    String? message,
    String messageKey = 'validation.numeric',
  }) {
    return (value) {
      final v = value?.trim() ?? '';
      if (v.isEmpty) return null;
      return RegExp(r'^\d+$').hasMatch(v)
          ? null
          : (message ?? messageKey.tr(context));
    };
  }

  /// Require value to be equal to [otherValue] (useful for confirm password).
  /// Key: 'validation.mustMatch' with param {field}.
  ///
  /// Example:
  /// ```dart
  /// final passCtrl = TextEditingController();
  /// final confirmCtrl = TextEditingController();
  /// TextFormField(controller: confirmCtrl,
  ///   validator: mustMatch(context, () => passCtrl.text, fieldLabel: 'Password'),
  /// )
  /// ```
  FormFieldValidator<String> mustMatch(
    BuildContext context,
    String Function() otherValue, {
    String? fieldLabel, // used in message
    String? message,
    String messageKey = 'validation.mustMatch',
  }) {
    return (value) {
      final v = value ?? '';
      if (v.isEmpty) return null;
      final ov = otherValue();
      if (v != ov) {
        return message ??
            messageKey.tr(context, params: {'field': fieldLabel ?? 'field'});
      }
      return null;
    };
  }

  /// Simple password strength checks; toggle requirements with booleans.
  /// Key: 'validation.passwordStrength'.
  ///
  /// Example:
  /// ```dart
  /// TextFormField(
  ///   obscureText: true,
  ///   validator: passwordStrong(
  ///     context,
  ///     requireUpper: true,
  ///     requireLower: true,
  ///     requireDigit: true,
  ///     requireSpecial: true,
  ///   ),
  /// )
  /// ```
  FormFieldValidator<String> passwordStrong(
    BuildContext context, {
    bool requireUpper = false,
    bool requireLower = false,
    bool requireDigit = false,
    bool requireSpecial = false,
    String? message,
    String messageKey = 'validation.passwordStrength',
  }) {
    return (value) {
      final v = value ?? '';
      if (v.isEmpty) return null;
      final conditions = <bool>[
        !requireUpper || RegExp(r'[A-Z]').hasMatch(v),
        !requireLower || RegExp(r'[a-z]').hasMatch(v),
        !requireDigit || RegExp(r'\d').hasMatch(v),
        !requireSpecial || RegExp(r'[^A-Za-z0-9]').hasMatch(v),
      ];
      final ok = conditions.every((b) => b);
      return ok ? null : (message ?? messageKey.tr(context));
    };
  }
}
