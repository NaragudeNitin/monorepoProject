import 'package:flutter/material.dart';

class FxDataTable extends StatefulWidget {
  const FxDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.headerBackgroundColor,
    this.headerTextStyle,
    this.rowBackgroundColor,
    this.alternateRowBackgroundColor,
    this.borderColor,
    this.borderWidth,
    this.cellPadding,
    this.rowHeight,
    this.headerHeight,
    this.sortable = true,
    this.onSort,
    this.onRowTap,
    this.showActionColumn = true,
    this.actionColumnTitle,
    this.onActionTap,
    this.autoResize = true,
    this.showRowDividers = false,
    this.autoTextResize = false,
    this.minTextSize = 10.0,
    this.maxTextSize = 16.0,
    this.columnColors,
    this.cellColors,
    this.colorFunction,
    this.defaultTextColor,
    this.defaultFontWeight,
    this.defaultFontSize,
    this.sortIconSize = 16.0,
    this.actionIconSize = 20.0,
    this.headerFontWeight,
    this.headerTextColor,
    this.headerIconColor,
    this.sortAscendingIcon,
    this.sortDescendingIcon,
    this.actionIcon,
  });

  /// Column definitions for the table
  final List<FxDataColumn> columns;

  /// Data rows for the table
  final List<FxDataRow> rows;

  /// Background color of the header row
  final Color? headerBackgroundColor;

  /// Text style for header text
  final TextStyle? headerTextStyle;

  /// Background color of data rows
  final Color? rowBackgroundColor;

  /// Background color for alternating rows
  final Color? alternateRowBackgroundColor;

  /// Border color for the table
  final Color? borderColor;

  /// Border width for the table
  final double? borderWidth;

  /// Padding for table cells
  final EdgeInsets? cellPadding;

  /// Height of each data row
  final double? rowHeight;

  /// Height of the header row
  final double? headerHeight;

  /// Whether columns are sortable
  final bool sortable;

  /// Callback when a column is sorted
  final Function(int columnIndex, bool ascending)? onSort;

  /// Callback when a row is tapped
  final Function(int rowIndex)? onRowTap;

  /// Whether to show the action column (three dots)
  final bool showActionColumn;

  /// Title for the action column
  final String? actionColumnTitle;

  /// Callback when action button is tapped
  final Function(int rowIndex)? onActionTap;

  /// Whether the table should auto-resize based on available space
  final bool autoResize;

  /// Whether to show dividers between rows
  final bool showRowDividers;

  /// Whether text should auto-resize based on available space
  final bool autoTextResize;

  /// Minimum text size for auto-resize
  final double minTextSize;

  /// Maximum text size for auto-resize
  final double maxTextSize;

  /// Colors for specific columns (columnIndex -> color)
  final Map<int, Color>? columnColors;

  /// Colors for specific cells (rowIndex -> columnIndex -> color)
  final Map<int, Map<int, Color>>? cellColors;

  /// Function to determine cell color based on row and column
  final Color? Function(int rowIndex, int columnIndex, String? cellText)? colorFunction;

  /// Default text color for cells
  final Color? defaultTextColor;

  /// Default font weight for cells
  final FontWeight? defaultFontWeight;

  /// Default font size for cells
  final double? defaultFontSize;

  /// Size of the sort icons in header
  final double sortIconSize;

  /// Size of the action icons in rows
  final double actionIconSize;

  /// Font weight for header text
  final FontWeight? headerFontWeight;

  /// Text color for header text
  final Color? headerTextColor;

  /// Color for header icons (sort arrows)
  final Color? headerIconColor;

  /// Custom icon for ascending sort
  final IconData? sortAscendingIcon;

  /// Custom icon for descending sort
  final IconData? sortDescendingIcon;

  /// Custom icon for action column
  final IconData? actionIcon;

  @override
  State<FxDataTable> createState() => _FxDataTableState();
}

class _FxDataTableState extends State<FxDataTable> {
  int? _sortColumnIndex;
  bool _sortAscending = true;
  double? _uniformHeaderFontSize;

  void _sortColumn(int columnIndex) {
    if (!widget.sortable) return;

    setState(() {
      if (_sortColumnIndex == columnIndex) {
        _sortAscending = !_sortAscending;
      } else {
        _sortColumnIndex = columnIndex;
        _sortAscending = true;
      }
    });

    widget.onSort?.call(columnIndex, _sortAscending);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        
        return Container(
          width: widget.autoResize ? availableWidth : null,
          decoration: BoxDecoration(
            border: Border.all(
              color: widget.borderColor ?? Colors.grey.shade300,
              width: widget.borderWidth ?? 1.0,
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            children: [
          // Header row
          Container(
            height: widget.headerHeight ?? 48.0,
            decoration: BoxDecoration(
              color: widget.headerBackgroundColor ?? Colors.grey.shade50,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8.0),
                topRight: Radius.circular(8.0),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Calculate uniform header font size if auto-resize is enabled
                if (widget.autoTextResize && _uniformHeaderFontSize == null) {
                  _calculateUniformHeaderSize(constraints.maxWidth, constraints.maxHeight);
                }
                
                return Row(
                  children: [
                    ...widget.columns.asMap().entries.map((entry) {
                      final index = entry.key;
                      final column = entry.value;
                      final isSorted = _sortColumnIndex == index;
                      
                      return Expanded(
                        flex: column.flex ?? 1,
                        child: GestureDetector(
                          onTap: widget.sortable ? () => _sortColumn(index) : null,
                          child: Container(
                            padding: widget.cellPadding ?? const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              border: Border(
                                right: BorderSide(
                                  color: widget.borderColor ?? Colors.grey.shade300,
                                  width: 0.5,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _buildHeaderCellContent(column),
                                ),
                                if (widget.sortable && column.sortable != false)
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        widget.sortAscendingIcon ?? Icons.keyboard_arrow_up,
                                        size: widget.sortIconSize,
                                        color: isSorted && _sortAscending 
                                            ? (widget.headerIconColor ?? Colors.blue.shade600)
                                            : Colors.grey.shade400,
                                      ),
                                      Icon(
                                        widget.sortDescendingIcon ?? Icons.keyboard_arrow_down,
                                        size: widget.sortIconSize,
                                        color: isSorted && !_sortAscending 
                                            ? (widget.headerIconColor ?? Colors.blue.shade600)
                                            : Colors.grey.shade400,
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                
                    // Action column header
                    if (widget.showActionColumn)
                      Container(
                        width: 60,
                        padding: widget.cellPadding ?? const EdgeInsets.all(12.0),
                        child: Text(
                          widget.actionColumnTitle ?? '',
                          style: widget.headerTextStyle ?? 
                            TextStyle(
                              fontWeight: widget.headerFontWeight ?? FontWeight.w600,
                              color: widget.headerTextColor ?? Colors.grey.shade800,
                              fontSize: _uniformHeaderFontSize ?? widget.defaultFontSize ?? 14.0,
                            ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          
          // Data rows
          ...widget.rows.asMap().entries.map((entry) {
            final index = entry.key;
            final row = entry.value;
            final isEven = index % 2 == 0;
            
            return GestureDetector(
              onTap: () => widget.onRowTap?.call(index),
              child: Container(
                height: widget.rowHeight ?? 56.0,
                decoration: BoxDecoration(
                  color: isEven 
                      ? (widget.rowBackgroundColor ?? Colors.white)
                      : (widget.alternateRowBackgroundColor ?? Colors.grey.shade50),
                  border: widget.showRowDividers ? Border(
                    bottom: BorderSide(
                      color: widget.borderColor ?? Colors.grey.shade300,
                      width: 0.5,
                    ),
                  ) : null,
                ),
                child: Row(
                  children: [
                    ...row.cells.asMap().entries.map((cellEntry) {
                      final cellIndex = cellEntry.key;
                      final cell = cellEntry.value;
                      final column = widget.columns[cellIndex];
                      
                      return Expanded(
                        flex: column.flex ?? 1,
                        child: Container(
                          padding: widget.cellPadding ?? const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            border: Border(
                              right: BorderSide(
                                color: widget.borderColor ?? Colors.grey.shade300,
                                width: 0.5,
                              ),
                            ),
                          ),
                          child: _buildCellContent(index, cellIndex, cell),
                        ),
                      );
                    }).toList(),
                    
                    // Action column
                    if (widget.showActionColumn)
                      Container(
                        width: 60,
                        padding: widget.cellPadding ?? const EdgeInsets.all(12.0),
                        child: GestureDetector(
                          onTap: () => widget.onActionTap?.call(index),
                          child: Icon(
                            widget.actionIcon ?? Icons.more_vert,
                            color: widget.headerIconColor ?? Colors.grey.shade600,
                            size: widget.actionIconSize,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }).toList(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeaderCellContent(FxDataColumn column) {
    final defaultHeaderStyle = widget.headerTextStyle ?? 
      TextStyle(
        fontWeight: widget.headerFontWeight ?? FontWeight.w600,
        color: widget.headerTextColor ?? Colors.grey.shade800,
        fontSize: _uniformHeaderFontSize ?? widget.defaultFontSize ?? 14.0,
      );

    return Text(
      column.label,
      style: defaultHeaderStyle,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }

  Widget _buildCellContent(int rowIndex, int columnIndex, FxDataCell cell) {
    if (cell.child != null) {
      return cell.child!;
    }

    final cellText = cell.text ?? '';
    final cellColor = _getCellColor(rowIndex, columnIndex, cellText);
    final textStyle = _buildCellTextStyle(cell, cellColor);

    if (widget.autoTextResize) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final textSize = _calculateOptimalTextSize(
            cellText,
            constraints.maxWidth,
            constraints.maxHeight,
          );
          
          return Text(
            cellText,
            style: textStyle.copyWith(fontSize: textSize),
            textAlign: cell.alignment ?? TextAlign.left,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          );
        },
      );
    }

    return Text(
      cellText,
      style: textStyle,
      textAlign: cell.alignment ?? TextAlign.left,
      overflow: TextOverflow.ellipsis,
    );
  }

  Color _getCellColor(int rowIndex, int columnIndex, String cellText) {
    // Priority: colorFunction > cellColors > columnColors > default
    if (widget.colorFunction != null) {
      final functionColor = widget.colorFunction!(rowIndex, columnIndex, cellText);
      if (functionColor != null) return functionColor;
    }

    if (widget.cellColors != null && 
        widget.cellColors![rowIndex] != null && 
        widget.cellColors![rowIndex]![columnIndex] != null) {
      return widget.cellColors![rowIndex]![columnIndex]!;
    }

    if (widget.columnColors != null && widget.columnColors![columnIndex] != null) {
      return widget.columnColors![columnIndex]!;
    }

    return widget.defaultTextColor ?? Colors.black87;
  }

  TextStyle _buildCellTextStyle(FxDataCell cell, Color textColor) {
    return (cell.textStyle ?? TextStyle(
      color: textColor,
      fontSize: widget.defaultFontSize ?? 14.0,
      fontWeight: widget.defaultFontWeight ?? FontWeight.w400,
    )).copyWith(
      color: textColor,
      fontSize: widget.defaultFontSize ?? cell.textStyle?.fontSize ?? 14.0,
      fontWeight: widget.defaultFontWeight ?? cell.textStyle?.fontWeight ?? FontWeight.w400,
    );
  }

  void _calculateUniformHeaderSize(double availableWidth, double availableHeight) {
    if (!widget.autoTextResize) return;
    
    // Find the longest header text
    String longestHeader = '';
    for (final column in widget.columns) {
      if (column.label.length > longestHeader.length) {
        longestHeader = column.label;
      }
    }
    
    // Add action column title if it exists
    if (widget.showActionColumn && 
        widget.actionColumnTitle != null && 
        widget.actionColumnTitle!.length > longestHeader.length) {
      longestHeader = widget.actionColumnTitle!;
    }
    
    // Calculate uniform size based on the longest header
    final columnCount = widget.columns.length + (widget.showActionColumn ? 1 : 0);
    final averageColumnWidth = availableWidth / columnCount;
    
    // Reserve space for sort icons (if sortable)
    final sortableColumns = widget.columns.where((col) => col.sortable != false).length;
    final iconSpace = sortableColumns * widget.sortIconSize * 1.5; // Icon width + padding
    final availableTextWidth = averageColumnWidth - (iconSpace / columnCount);
    
    final defaultSize = widget.defaultFontSize ?? 14.0;
    final minSize = widget.minTextSize;
    final maxSize = widget.maxTextSize;
    
    // Calculate optimal size for the longest header
    final charWidth = defaultSize * 0.6;
    final maxCharsPerLine = (availableTextWidth / charWidth).floor();
    
    if (longestHeader.length <= maxCharsPerLine) {
      // All headers fit, use default size with some scaling
      final scale = (availableTextWidth / (longestHeader.length * charWidth)).clamp(0.8, 1.2);
      _uniformHeaderFontSize = (defaultSize * scale).clamp(minSize, maxSize);
    } else {
      // Need to reduce size
      final reductionFactor = maxCharsPerLine / longestHeader.length;
      _uniformHeaderFontSize = (defaultSize * reductionFactor).clamp(minSize, maxSize);
    }
  }

  double _calculateOptimalTextSize(String text, double availableWidth, double availableHeight) {
    if (text.isEmpty) return widget.defaultFontSize ?? 14.0;

    final defaultSize = widget.defaultFontSize ?? 14.0;
    final minSize = widget.minTextSize;
    final maxSize = widget.maxTextSize;

    // Calculate approximate character width (varies by font, this is a rough estimate)
    final charWidth = defaultSize * 0.6; // Approximate character width
    final lineHeight = defaultSize * 1.4; // Approximate line height
    
    // Calculate how many characters can fit in the available width
    final maxCharsPerLine = (availableWidth / charWidth).floor();
    
    // Calculate how many lines the text would take
    final lines = (text.length / maxCharsPerLine).ceil();
    
    // Calculate how many lines can fit in available height
    final maxLines = (availableHeight / lineHeight).floor();
    
    if (lines <= maxLines) {
      // Text fits, but we might still want to scale based on available space
      final widthScale = availableWidth / (text.length * charWidth);
      final scale = widthScale.clamp(0.7, 1.2); // Allow some scaling
      
      return (defaultSize * scale).clamp(minSize, maxSize);
    } else {
      // Text doesn't fit, reduce font size
      final reductionFactor = (maxLines / lines).clamp(0.5, 1.0);
      final newSize = defaultSize * reductionFactor;
      return newSize.clamp(minSize, maxSize);
    }
  }
}

// Column definition
class FxDataColumn {
  const FxDataColumn({
    required this.label,
    this.flex,
    this.sortable,
    this.alignment,
  });

  /// Label for the column header
  final String label;

  /// Flex value for column width (1 = equal width)
  final int? flex;

  /// Whether this column is sortable
  final bool? sortable;

  /// Default alignment for cells in this column
  final TextAlign? alignment;
}

// Row definition
class FxDataRow {
  const FxDataRow({
    required this.cells,
  });

  /// Cells in this row
  final List<FxDataCell> cells;
}

// Cell definition
class FxDataCell {
  const FxDataCell({
    this.text,
    this.child,
    this.textStyle,
    this.alignment,
  });

  /// Text content of the cell
  final String? text;

  /// Custom widget for the cell
  final Widget? child;

  /// Text style for the cell
  final TextStyle? textStyle;

  /// Text alignment for the cell
  final TextAlign? alignment;
}

// Status pill widget for colored status indicators
class FxStatusPill extends StatelessWidget {
  const FxStatusPill({
    super.key,
    required this.text,
    required this.status,
    this.textStyle,
    this.padding,
    this.borderRadius,
  });

  /// Text to display in the pill
  final String text;

  /// Status type for color coding
  final FxStatusType status;

  /// Custom text style
  final TextStyle? textStyle;

  /// Padding inside the pill
  final EdgeInsets? padding;

  /// Border radius of the pill
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;

    switch (status) {
      case FxStatusType.success:
        backgroundColor = Colors.green.shade100;
        textColor = Colors.green.shade700;
        break;
      case FxStatusType.warning:
        backgroundColor = Colors.orange.shade100;
        textColor = Colors.orange.shade700;
        break;
      case FxStatusType.error:
        backgroundColor = Colors.red.shade100;
        textColor = Colors.red.shade700;
        break;
      case FxStatusType.info:
        backgroundColor = Colors.blue.shade100;
        textColor = Colors.blue.shade700;
        break;
      case FxStatusType.neutral:
        backgroundColor = Colors.grey.shade100;
        textColor = Colors.grey.shade700;
        break;
    }

    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
      ),
      child: Text(
        text,
        style: textStyle ?? 
          TextStyle(
            color: textColor,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
      ),
    );
  }
}

enum FxStatusType {
  success,
  warning,
  error,
  info,
  neutral,
}

// Date and time cell widget
class FxDateTimeCell extends StatelessWidget {
  const FxDateTimeCell({
    super.key,
    required this.date,
    required this.time,
    this.dateStyle,
    this.timeStyle,
  });

  /// Date string (e.g., "Feb 12, 2025")
  final String date;

  /// Time string (e.g., "12:10:39")
  final String time;

  /// Style for the date text
  final TextStyle? dateStyle;

  /// Style for the time text
  final TextStyle? timeStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          date,
          style: dateStyle ?? 
            TextStyle(
              color: Colors.grey.shade800,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
        ),
        Text(
          time,
          style: timeStyle ?? 
            TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
        ),
      ],
    );
  }
}

// Currency amount cell widget
class FxAmountCell extends StatelessWidget {
  const FxAmountCell({
    super.key,
    required this.amount,
    required this.type,
    this.textStyle,
  });

  /// Amount string (e.g., "$3200.00")
  final String amount;

  /// Transaction type for color coding
  final FxTransactionType type;

  /// Custom text style
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    Color textColor;

    switch (type) {
      case FxTransactionType.withdrawal:
        textColor = Colors.red.shade600;
        break;
      case FxTransactionType.refund:
        textColor = Colors.green.shade600;
        break;
      case FxTransactionType.deposit:
        textColor = Colors.blue.shade600;
        break;
      case FxTransactionType.neutral:
        textColor = Colors.grey.shade800;
        break;
    }

    return Text(
      amount,
      style: textStyle ?? 
        TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      textAlign: TextAlign.right,
    );
  }
}

enum FxTransactionType {
  withdrawal,
  refund,
  deposit,
  neutral,
}
