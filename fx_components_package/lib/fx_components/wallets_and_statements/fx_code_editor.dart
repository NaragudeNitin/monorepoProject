import 'package:flutter/material.dart';

class FxCodeEditor extends StatelessWidget {
  const FxCodeEditor({
    super.key,
    required this.code,
    this.language = 'javascript',
    this.fontSize = 14.0,
    this.lineHeight = 1.4,
    this.backgroundColor,
    this.textColor,
    this.lineNumberColor,
    this.lineNumberBackgroundColor,
    this.lineNumberTextStyle,
    this.codeTextStyle,
    this.padding,
    this.maxLines,
    this.showLineNumbers = true,
    this.lineNumberWidth = 60.0,
    this.borderRadius,
    this.borderColor,
    this.borderWidth,
    this.isReadOnly = true,
    this.onCodeChanged,
  });

  /// The code content to display
  final String code;

  /// Programming language for syntax highlighting
  final String language;

  /// Font size for the code text
  final double fontSize;

  /// Line height multiplier
  final double lineHeight;

  /// Background color of the editor
  final Color? backgroundColor;

  /// Default text color
  final Color? textColor;

  /// Color for line numbers
  final Color? lineNumberColor;

  /// Background color for line numbers area
  final Color? lineNumberBackgroundColor;

  /// Text style for line numbers
  final TextStyle? lineNumberTextStyle;

  /// Text style for code
  final TextStyle? codeTextStyle;

  /// Padding around the editor
  final EdgeInsets? padding;

  /// Maximum number of lines to display (null for unlimited)
  final int? maxLines;

  /// Whether to show line numbers
  final bool showLineNumbers;

  /// Width of the line number area
  final double lineNumberWidth;

  /// Border radius of the editor
  final double? borderRadius;

  /// Border color
  final Color? borderColor;

  /// Border width
  final double? borderWidth;

  /// Whether the editor is read-only
  final bool isReadOnly;

  /// Callback when code changes (only works when not read-only)
  final Function(String)? onCodeChanged;

  @override
  Widget build(BuildContext context) {
    final lines = code.split('\n');
    final displayLines = maxLines != null 
        ? lines.take(maxLines!).toList()
        : lines;
    
    // Get the current text direction
    final isRTL = Directionality.of(context) == TextDirection.rtl;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
        border: borderColor != null 
            ? Border.all(color: borderColor!, width: borderWidth ?? 1.0)
            : null,
      ),
      padding: padding ?? const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
        children: [
          // Line numbers
          if (showLineNumbers) ...[
            Container(
              width: lineNumberWidth,
              color: lineNumberBackgroundColor ?? Colors.grey.shade50,
              padding: isRTL 
                  ? const EdgeInsets.only(left: 12.0)
                  : const EdgeInsets.only(right: 12.0),
              child: Column(
                crossAxisAlignment: isRTL 
                    ? CrossAxisAlignment.start 
                    : CrossAxisAlignment.end,
                children: displayLines.asMap().entries.map((entry) {
                  final lineNumber = entry.key + 1;
                  return Container(
                    height: fontSize * lineHeight,
                    alignment: isRTL 
                        ? Alignment.centerLeft 
                        : Alignment.centerRight,
                    child: Text(
                      lineNumber.toString(),
                      style: lineNumberTextStyle ?? 
                        TextStyle(
                          color: lineNumberColor ?? Colors.grey.shade500,
                          fontSize: fontSize,
                          fontFamily: 'monospace',
                          height: lineHeight,
                        ),
                      textDirection: TextDirection.ltr, // Line numbers always LTR
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(width: 16.0),
          ],
          
          // Code content
          Expanded(
            child: isReadOnly 
                ? _buildReadOnlyCode(displayLines, isRTL)
                : _buildEditableCode(displayLines, isRTL),
          ),
        ],
      ),
    );
  }

  Widget _buildReadOnlyCode(List<String> lines, bool isRTL) {
    return Column(
      crossAxisAlignment: isRTL ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: lines.map((line) {
        return Container(
          height: fontSize * lineHeight,
          width: double.infinity,
          alignment: isRTL ? Alignment.centerRight : Alignment.centerLeft,
          child: RichText(
            text: _buildSyntaxHighlightedText(line),
            textDirection: TextDirection.ltr, // Code always reads LTR
          ),
        );
      }).toList(),
    );
  }

  Widget _buildEditableCode(List<String> lines, bool isRTL) {
    return TextField(
      controller: TextEditingController(text: code),
      maxLines: maxLines,
      textDirection: TextDirection.ltr, // Code always reads LTR
      textAlign: isRTL ? TextAlign.right : TextAlign.left,
      style: TextStyle(
        color: textColor ?? Colors.black87,
        fontSize: fontSize,
        fontFamily: 'monospace',
        height: lineHeight,
      ),
      onChanged: onCodeChanged,
      decoration: const InputDecoration(
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  TextSpan _buildSyntaxHighlightedText(String line) {
    final spans = <TextSpan>[];
    bool inString = false;
    String currentWord = '';
    
    for (int i = 0; i < line.length; i++) {
      final char = line[i];
      
      // Handle comments
      if (i < line.length - 1 && line.substring(i, i + 2) == '//') {
        if (currentWord.isNotEmpty) {
          spans.add(_getWordSpan(currentWord));
          currentWord = '';
        }
        spans.add(TextSpan(
          text: line.substring(i),
          style: TextStyle(
            color: Colors.green.shade600,
            fontSize: fontSize,
            fontFamily: 'monospace',
            height: lineHeight,
          ),
        ));
        break;
      }
      
      // Handle strings
      if (char == '"' || char == "'" || char == '`') {
        if (inString) {
          currentWord += char;
          spans.add(TextSpan(
            text: currentWord,
            style: TextStyle(
              color: Colors.red.shade600,
              fontSize: fontSize,
              fontFamily: 'monospace',
              height: lineHeight,
            ),
          ));
          currentWord = '';
          inString = false;
        } else {
          if (currentWord.isNotEmpty) {
            spans.add(_getWordSpan(currentWord));
            currentWord = '';
          }
          inString = true;
          currentWord = char;
        }
      } else if (inString) {
        currentWord += char;
      } else if (char == ' ' || char == '\t') {
        if (currentWord.isNotEmpty) {
          spans.add(_getWordSpan(currentWord));
          currentWord = '';
        }
        spans.add(TextSpan(
          text: char,
          style: TextStyle(
            color: textColor ?? Colors.black87,
            fontSize: fontSize,
            fontFamily: 'monospace',
            height: lineHeight,
          ),
        ));
      } else {
        currentWord += char;
      }
    }
    
    if (currentWord.isNotEmpty) {
      spans.add(_getWordSpan(currentWord));
    }
    
    return TextSpan(children: spans);
  }

  TextSpan _getWordSpan(String word) {
    Color color = textColor ?? Colors.black87;
    
    // Keywords
    if (_isKeyword(word)) {
      color = Colors.blue.shade800;
    }
    // Numbers
    else if (_isNumber(word)) {
      color = Colors.purple.shade600;
    }
    // Operators and punctuation
    else if (_isOperator(word)) {
      color = Colors.orange.shade600;
    }
    
    return TextSpan(
      text: word,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontFamily: 'monospace',
        height: lineHeight,
      ),
    );
  }

  bool _isKeyword(String word) {
    const keywords = {
      'import', 'export', 'const', 'let', 'var', 'function', 'class', 'interface',
      'type', 'enum', 'public', 'private', 'protected', 'static', 'final',
      'abstract', 'extends', 'implements', 'new', 'this', 'super', 'return',
      'if', 'else', 'for', 'while', 'do', 'switch', 'case', 'default',
      'try', 'catch', 'finally', 'throw', 'async', 'await', 'Promise',
      'true', 'false', 'null', 'undefined', 'void', 'any', 'string', 'number',
      'boolean', 'object', 'array', 'required', 'optional',
    };
    return keywords.contains(word.trim());
  }

  bool _isNumber(String word) {
    return RegExp(r'^\d+(\.\d+)?$').hasMatch(word.trim());
  }

  bool _isOperator(String word) {
    const operators = {
      '=', '==', '===', '!=', '!==', '+', '-', '*', '/', '%', '**',
      '++', '--', '+=', '-=', '*=', '/=', '%=', '&&', '||', '!',
      '&', '|', '^', '~', '<<', '>>', '>>>', '?:', '??', '?.',
      '=>', '...', ':', ';', ',', '.', '?', '{', '}', '[', ']',
      '(', ')', '<', '>', '<=', '>='
    };
    return operators.contains(word.trim());
  }
}

// Predefined styles for common use cases
extension FxCodeEditorPresets on FxCodeEditor {
  /// Dark theme code editor
  static FxCodeEditor dark({
    required String code,
    String language = 'javascript',
    double fontSize = 14.0,
    double lineHeight = 1.4,
    EdgeInsets? padding,
    int? maxLines,
    bool showLineNumbers = true,
    double lineNumberWidth = 60.0,
    double? borderRadius,
    bool isReadOnly = true,
    Function(String)? onCodeChanged,
  }) {
    return FxCodeEditor(
      code: code,
      language: language,
      fontSize: fontSize,
      lineHeight: lineHeight,
      backgroundColor: const Color(0xFF1E1E1E),
      textColor: const Color(0xFFD4D4D4),
      lineNumberColor: const Color(0xFF858585),
      lineNumberBackgroundColor: const Color(0xFF252526),
      padding: padding ?? const EdgeInsets.all(16.0),
      maxLines: maxLines,
      showLineNumbers: showLineNumbers,
      lineNumberWidth: lineNumberWidth,
      borderRadius: borderRadius ?? 8.0,
      isReadOnly: isReadOnly,
      onCodeChanged: onCodeChanged,
    );
  }

  /// Light theme code editor
  static FxCodeEditor light({
    required String code,
    String language = 'javascript',
    double fontSize = 14.0,
    double lineHeight = 1.4,
    EdgeInsets? padding,
    int? maxLines,
    bool showLineNumbers = true,
    double lineNumberWidth = 60.0,
    double? borderRadius,
    bool isReadOnly = true,
    Function(String)? onCodeChanged,
  }) {
    return FxCodeEditor(
      code: code,
      language: language,
      fontSize: fontSize,
      lineHeight: lineHeight,
      backgroundColor: Colors.white,
      textColor: Colors.black87,
      lineNumberColor: Colors.grey.shade500,
      lineNumberBackgroundColor: Colors.grey.shade50,
      borderColor: Colors.grey.shade300,
      borderWidth: 1.0,
      padding: padding ?? const EdgeInsets.all(16.0),
      maxLines: maxLines,
      showLineNumbers: showLineNumbers,
      lineNumberWidth: lineNumberWidth,
      borderRadius: borderRadius ?? 8.0,
      isReadOnly: isReadOnly,
      onCodeChanged: onCodeChanged,
    );
  }

  /// Compact code editor for small spaces
  static FxCodeEditor compact({
    required String code,
    String language = 'javascript',
    double fontSize = 12.0,
    double lineHeight = 1.2,
    EdgeInsets? padding,
    int? maxLines,
    bool showLineNumbers = true,
    double lineNumberWidth = 50.0,
    double? borderRadius,
    bool isReadOnly = true,
    Function(String)? onCodeChanged,
  }) {
    return FxCodeEditor(
      code: code,
      language: language,
      fontSize: fontSize,
      lineHeight: lineHeight,
      backgroundColor: Colors.white,
      textColor: Colors.black87,
      lineNumberColor: Colors.grey.shade500,
      lineNumberBackgroundColor: Colors.grey.shade50,
      borderColor: Colors.grey.shade300,
      borderWidth: 1.0,
      padding: padding ?? const EdgeInsets.all(12.0),
      maxLines: maxLines,
      showLineNumbers: showLineNumbers,
      lineNumberWidth: lineNumberWidth,
      borderRadius: borderRadius ?? 6.0,
      isReadOnly: isReadOnly,
      onCodeChanged: onCodeChanged,
    );
  }
}
