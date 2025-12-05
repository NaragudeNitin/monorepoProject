import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:fx_components/fx_components/custom_button.dart';
import 'package:fx_components/fx_components/custom_container.dart';
import 'package:fx_components/fx_components/fx_chip.dart';
import 'package:fx_components/fx_components/fx_text_field.dart';
import 'package:fx_components/fx_components/textfield_prefix_icon_widget.dart';
import 'package:fx_components/fx_components/wallets_and_statements/fx_mt_dropdown.dart';
import 'package:fx_components/utils/extensions/string_extensions.dart';

/// into a read-only field and displays a floating overlay list for selection.
///
/// The widget supports custom display values, prefilled selections, optional
/// "All" selection handling, and animated overlay with fade/scale.
class FxMultiselectDropDownWidget<T> extends StatefulWidget {
  const FxMultiselectDropDownWidget({
    super.key,
    required this.dropdownListData,
    this.preFillSelectedData,
    this.customContainsCondition,
    this.customRemoveWhereCondition,
    // this.labelText,
    this.validator,
    this.hintText,
    this.hintTextStyle,
    this.valueTextStyle,
    this.prefixIcon,
    this.capitalizeText = true,
    this.displayValue,
    this.customPrefixIcon,
    this.buttonIconColor,
    // this.labelTextStyle,
    this.backGroundColor,
    this.dropdownHeight = 200,
    this.showSelected = false,
    this.selectOnTap,
    this.onChanged,
    this.showAllButton = false,
    this.icon,
    this.iconData,
    this.iconSize = 16.0,
    this.iconColor = const Color(0xFF666666),
    this.iconType,
    this.showIcon = true,
  });

  /// The available choices to render in the dropdown list.
  final List<T> dropdownListData;

  /// Preselected items that appear as already chosen.
  final List<T>? preFillSelectedData;

  /// Form validator for the visible [FxTextField].
  final String? Function(String?)? validator;

  /// Label displayed by the underlying [FxTextField].
  // final String? labelText;

  /// Hint shown when there is no value.
  final String? hintText;

  /// Optional leading icon for the field and list rows.
  final IconData? prefixIcon;

  /// Whether to capitalize values when no [displayValue] is provided.
  final bool capitalizeText;

  /// Transforms each item to its display string.
  final Function(T)? displayValue;

  /// Maximum dropdown height before scrolling.
  final double dropdownHeight;

  /// Custom widget used as prefix icon.
  final Widget? customPrefixIcon;

  /// Called when the read-only field is tapped.
  final void Function()? selectOnTap;

  /// Emits the full selected list whenever it changes.
  final void Function(List<T>)? onChanged;

  /// Custom condition to check if an item is selected.
  final bool Function(T item, List<T> selected)? customContainsCondition;

  /// Custom removal logic paired with [customContainsCondition].
  final void Function(T item, List<T> selected)? customRemoveWhereCondition;

  /// If true, show a header toggle to select/deselect all items.
  final bool showSelected;

  /// Background color for the read-only field.
  final Color? backGroundColor;

  /// Style for the label text.
  // final TextStyle? labelTextStyle;

  /// Color for icons inside list rows.
  final Color? buttonIconColor;

  /// Style for hint text.
  final TextStyle? hintTextStyle;

  /// Style for selected/value text.
  final TextStyle? valueTextStyle;

  /// If true, shows an "All" button at the top of the overlay.
  final bool? showAllButton;

  /// Custom icon widget
  final Widget? icon;

  /// IconData for built-in icons
  final IconData? iconData;

  /// Size of the icon
  final double? iconSize;

  /// Color of the icon
  final Color? iconColor;

  /// Type of icon to display from predefined types
  final FxMTDropdownIconType? iconType;

  /// Whether to show the icon
  final bool showIcon;

  @override
  State<FxMultiselectDropDownWidget<T>> createState() =>
      _FxMultiselectDropDownWidgetState<T>();
}

/// State handling overlay creation, selection, and text synchronization.
class _FxMultiselectDropDownWidgetState<T>
    extends State<FxMultiselectDropDownWidget<T>>
    with SingleTickerProviderStateMixin {
  final TextEditingController textController = TextEditingController();
  List<T> selectedData = [];
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  bool _isOpen = false;
  late ScrollController _scrollController;
  late AnimationController? _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  bool _showBelow = true;
  bool allSelected = false;
  final focusNode = FocusNode();

  @override
  void initState() {
    assert(
      widget.customContainsCondition != null
          ? widget.customRemoveWhereCondition != null
          : widget.customRemoveWhereCondition == null,
      "Custom remove where function should be provided along with customContains function",
    );

    super.initState();
    //
    // if (widget.showAllButton == true) {
    //   widget.dropdownListData.insert(0, ('All' as T));
    // }

    if (widget.preFillSelectedData != null) {
      debugPrint("SELECTED DATA ${widget.preFillSelectedData}");
      selectedData = List<T>.from(widget.preFillSelectedData!);

      if (selectedData.isNotEmpty) {
        StringBuffer sb = StringBuffer();
        if (widget.displayValue != null) {
          for (T d in selectedData) {
            sb.write('${widget.displayValue!(d)},');
          }
          textController.text = sb.toString().substring(0, sb.length - 1);
        } else {
          if (widget.capitalizeText) {
            for (T d in selectedData) {
              sb.write('${d.toString().capitalize()},');
            }
            textController.text = sb.toString().substring(0, sb.length - 1);
          } else {
            sb.writeAll(selectedData, ',');
            textController.text = sb.toString().substring(0, sb.length - 1);
          }
        }
      } else {
        textController.text = '';
      }
    }

    // Initialize animation controller
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    // Define fade and scale animations
    _fadeAnimation = CurvedAnimation(
      parent: _animationController!,
      curve: Curves.easeInOut,
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController!, curve: Curves.easeInOut),
    );

    _scrollController = ScrollController();
  }

  @override
  void didUpdateWidget(covariant FxMultiselectDropDownWidget<T> oldWidget) {
    if (widget.preFillSelectedData != selectedData &&
        widget.preFillSelectedData != null) {
      selectedData = List<T>.from(widget.preFillSelectedData!);
      for (var v in selectedData) {
        log("Selected Data : ${v.toString()}");
      }

      if (selectedData.isNotEmpty) {
        StringBuffer sb = StringBuffer();
        if (widget.displayValue != null) {
          for (T d in selectedData) {
            sb.write('${widget.displayValue!(d)},');
          }
          textController.text = sb.toString().substring(0, sb.length - 1);
        } else {
          if (widget.capitalizeText) {
            for (T d in selectedData) {
              sb.write('${d.toString().capitalize()},');
            }
            textController.text = sb.toString().substring(0, sb.length - 1);
          } else {
            sb.writeAll(selectedData, ',');
            textController.text = sb.toString().substring(0, sb.length - 1);
          }
        }
      } else {
        textController.text = '';
      }
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    removeOverlay();
    textController.dispose();
    _animationController?.dispose();
    _scrollController.dispose();

    super.dispose();
  }

  void removeOverlay() {
    if (_animationController != null &&
        _animationController!.isForwardOrCompleted) {
      _animationController?.reverse().then((value) {
        _animationController?.reset();
        _overlayEntry?.remove();
        FocusManager.instance.primaryFocus?.unfocus();

        _overlayEntry = null;
        _isOpen = false;
      });
    } else {
      _overlayEntry?.remove();
      FocusManager.instance.primaryFocus?.unfocus();
      _overlayEntry = null;
      _isOpen = false;
    }
  }

  void createOverlay() {
    removeOverlay();

    focusNode.requestFocus();
    // final theme = Theme.of(context).extension<AppTextTheme>();
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);
    final navigatorBox =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final screenSize = navigatorBox.size;

    final spaceBelow = screenSize.height - offset.dy - size.height;
    final spaceAbove = offset.dy;

    const itemHeight = 52.0;
    final dropdownContentHeight = widget.dropdownListData.length * itemHeight;
    final maxDropdownHeight = widget.dropdownHeight;
    final computedDropdownHeight = dropdownContentHeight < maxDropdownHeight
        ? dropdownContentHeight
        : maxDropdownHeight;

    _showBelow =
        spaceBelow >= computedDropdownHeight || spaceBelow >= spaceAbove;

    // Start the animation
    _animationController?.forward();

    _overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: removeOverlay,
            ),
          ),
          Positioned(
            width: size.width,
            left: offset.dx,
            top: _showBelow
                ? offset.dy + size.height
                : offset.dy - computedDropdownHeight,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(0, _showBelow ? 52 : -computedDropdownHeight),
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Material(
                    // color: theme.primaryWhite,
                    // shadowColor: theme.blackShadowColor,
                    ///This color is background of dropdown
                    color: Colors.white,
                    shadowColor: Colors.grey.shade200,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        /// This is border of dropdown overlay
                        color: Colors.grey.shade400,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(16.0),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (widget.showAllButton == true)
                          GestureDetector(
                            onTap: () {
                              if (!allSelected) {
                                selectedData.clear();
                                selectedData.addAll(widget.dropdownListData);
                                setState(() {
                                  allSelected = true;
                                });
                                widget.onChanged?.call(selectedData);
                                log(selectedData.toString());
                                _overlayEntry?.markNeedsBuild();
                                _writeIntoTextField();
                              } else {
                                selectedData.clear();
                                log(selectedData.toString());
                                setState(() {
                                  allSelected = false;
                                });
                                widget.onChanged?.call(selectedData);
                                _overlayEntry?.markNeedsBuild();
                                _writeIntoTextField();
                              }
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.grey.shade400, // theme.gray5,
                                    width: 0.5,
                                  ),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  widget.customPrefixIcon ??
                                      (widget.prefixIcon != null
                                          ? Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8.0,
                                              ),
                                              child: TextFieldPrefixIconWidget(
                                                iconData: widget.prefixIcon!,
                                                bottomPadding: 0,
                                              ),
                                            )
                                          : const SizedBox()),
                                  CustomContainer(
                                    margin: const EdgeInsets.only(
                                      bottom: 2,
                                      right: 8,
                                    ),
                                    height: 14,
                                    width: 14,
                                    borderRadius: 8,
                                    customBorder: allSelected
                                        ? null
                                        : Border.all(
                                            color: Colors.grey.shade400,
                                          ),
                                    customGradient: allSelected
                                        ? const LinearGradient(
                                            colors: [
                                              Color(0xFFC91C35),
                                              Color(0xFFF95620),
                                              Color(0xFFF9DE46),
                                            ],
                                            begin: Alignment.bottomLeft,
                                            end: Alignment.topRight,
                                          )
                                        : null,
                                    child: allSelected
                                        ? const Icon(
                                            color: Colors.white,
                                            Icons
                                                .mark_as_unread /* SolarIconsOutline.unread */,
                                            size: 14,
                                          )
                                        : null,
                                  ),
                                  // const Gap(4),
                                  SizedBox(height: 4, width: 4),
                                  Expanded(
                                    child: Text(
                                      "All",
                                      // style: TextStyles.bodytextStyleRegularxs,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(16.0),
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: computedDropdownHeight,
                            ),
                            child: ListView.builder(
                              padding: EdgeInsets.zero,
                              controller: _scrollController,
                              shrinkWrap: true,
                              itemCount: widget.dropdownListData.length,
                              itemBuilder: (context, index) {
                                final item = widget.dropdownListData[index];
                                return GestureDetector(
                                  onTap: () {
                                    // if (widget.showAllButton == true) {
                                    //   if (item == 'All' &&
                                    //       !selectedData.contains('All')) {
                                    //     selectedData
                                    //         .addAll(widget.dropdownListData);
                                    //     setState(() {});
                                    //     widget.onChanged?.call(selectedData);
                                    //     _overlayEntry?.markNeedsBuild();
                                    //     _writeIntoTextField();
                                    //     return;
                                    //   } else if (item == 'All' &&
                                    //       selectedData.contains('All')) {
                                    //     selectedData.clear();
                                    //     setState(() {});
                                    //     widget.onChanged?.call(selectedData);
                                    //     _overlayEntry?.markNeedsBuild();
                                    //     _writeIntoTextField();
                                    //     return;
                                    //   }
                                    // }

                                    setState(() {
                                      if (widget.customRemoveWhereCondition !=
                                              null &&
                                          widget.customContainsCondition !=
                                              null &&
                                          widget.customContainsCondition!(
                                            item,
                                            selectedData,
                                          )) {
                                        widget.customRemoveWhereCondition!(
                                          item,
                                          selectedData,
                                        );
                                      } else if (selectedData.contains(item)) {
                                        selectedData.removeWhere(
                                          (p0) => p0 == item,
                                        );
                                      } else {
                                        selectedData.add(item);
                                      }

                                      if (selectedData.length ==
                                          widget.dropdownListData.length) {
                                        allSelected = true;
                                      } else {
                                        allSelected = false;
                                      }

                                      _writeIntoTextField();

                                      widget.onChanged?.call(selectedData);
                                      _overlayEntry?.markNeedsBuild();
                                    });
                                    //_removeOverlay();
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Colors.grey,
                                          width: 0.5,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        widget.customPrefixIcon ??
                                            (widget.prefixIcon != null
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          right: 8.0,
                                                        ),
                                                    child:
                                                        TextFieldPrefixIconWidget(
                                                          iconData: widget
                                                              .prefixIcon!,
                                                          bottomPadding: 0,
                                                        ),
                                                  )
                                                : const SizedBox()),
                                        CustomContainer(
                                          margin: const EdgeInsets.only(
                                            bottom: 2,
                                            right: 8,
                                          ),
                                          height: 14,
                                          width: 14,
                                          borderRadius: 8,
                                          customBorder:
                                              widget.customContainsCondition !=
                                                  null
                                              ? widget.customContainsCondition!(
                                                      item,
                                                      selectedData,
                                                    )
                                                    ? null
                                                    : Border.all(
                                                        color: Colors.grey.shade400,
                                                      )
                                              : selectedData.contains(item)
                                              ? null
                                              : Border.all(color: Colors.grey),
                                          customGradient:
                                              widget.customContainsCondition !=
                                                  null
                                              ? widget.customContainsCondition!(
                                                      item,
                                                      selectedData,
                                                    )
                                                    ? const LinearGradient(
                                                        colors: [
                                                          Color(0xFFC91C35),
                                                          Color(0xFFF95620),
                                                          Color(0xFFF9DE46),
                                                        ],
                                                        begin: Alignment
                                                            .bottomLeft,
                                                        end: Alignment.topRight,
                                                      )
                                                    : null
                                              : selectedData.contains(item)
                                              ? const LinearGradient(
                                                  colors: [
                                                    Color(0xFFC91C35),
                                                    Color(0xFFF95620),
                                                    Color(0xFFF9DE46),
                                                  ],
                                                  begin: Alignment.bottomLeft,
                                                  end: Alignment.topRight,
                                                )
                                              : null,
                                          child:
                                              widget.customContainsCondition !=
                                                  null
                                              ? widget.customContainsCondition!(
                                                      item,
                                                      selectedData,
                                                    )
                                                    ? const Icon(
                                                        color: Colors.white,
                                                        Icons
                                                            .mark_unread_chat_alt,
                                                        size: 14,
                                                      )
                                                    : null
                                              : selectedData.contains(item)
                                              ? const Icon(
                                                  color: Colors.white,
                                                  Icons.mark_as_unread_rounded,
                                                  size: 14,
                                                )
                                              : null,
                                        ),
                                        // const Gap(4),
                                        SizedBox(width: 4, height: 4),
                                        Expanded(
                                          child: Text(
                                            widget.displayValue != null
                                                ? widget.displayValue?.call(
                                                    item,
                                                  )
                                                : (widget.capitalizeText
                                                      ? item
                                                            .toString()
                                                            .capitalize()
                                                      : item),
                                            // style: TextStyles
                                            //     .bodytextStyleRegularxs,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),

                        SizedBox(width: 10, height: 10),
                        Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: Center(
                            child: CustomButton(
                              isFullWidth: false,
                              height: 44,
                              width: MediaQuery.sizeOf(context).width * 0.5,
                              label: 'Done',
                              // theme: AppButtonThemes.primaryButtonTheme
                              //     .copyWith(
                              //       textStyle: AppButtonThemes
                              //           .primaryButtonTheme
                              //           .textStyle
                              //           .copyWith(fontSize: 14),
                              //       textAlign: MainAxisAlignment.start,
                              //     ),
                              onPressed: () {
                                removeOverlay();
                              },
                            ),
                          ),
                        ),

                        SizedBox(width: 10, height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _isOpen = true;
  }

  _writeIntoTextField() {
    if (selectedData.isNotEmpty) {
      StringBuffer sb = StringBuffer();
      if (widget.displayValue != null) {
        for (T d in selectedData) {
          sb.write('${widget.displayValue!(d)},');
        }

        textController.text = sb.toString().substring(0, sb.length - 1);
      } else {
        if (widget.capitalizeText) {
          for (T d in selectedData) {
            sb.write('${d.toString().capitalize()},');
          }
          textController.text = sb.toString().substring(0, sb.length - 1);
        } else {
          sb.writeAll(selectedData, ",");

          textController.text = sb.toString().substring(0, sb.length - 1);
        }
      }
    } else {
      textController.text = '';
    }
  }

  void toggleOverlay() {
    if (!focusNode.hasPrimaryFocus) {
      focusNode.unfocus();
    }
    if (_isOpen) {
      removeOverlay();
    } else {
      createOverlay();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: toggleOverlay,
        child: Container(
          height: 48.0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: widget.backGroundColor ?? const Color(0xFFF7F7F7),
            border: Border.all(
              color: Colors.grey.shade400,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.prefixIcon != null) ...[
                Icon(
                  widget.prefixIcon,
                  size: 16,
                  color: const Color(0xFF666666),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Builder(
                  builder: (_) {
                    if (selectedData.isEmpty) {
                      return Text(
                        widget.hintText ?? '',
                        style:
                            widget.hintTextStyle ??
                            const TextStyle(
                              color: Color(0xFF666666),
                              fontSize: 14,
                            ),
                        overflow: TextOverflow.ellipsis,
                      );
                    }

                    if (widget.showSelected) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              selectedData.length,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: MouseRegion(
                                  child: FxChip(
                                    deleteButtonTooltipMessage: 'Remove',
                                    onDeleted: () {
                                      setState(() {
                                        selectedData.removeAt(index);
                                        _writeIntoTextField();
                                        widget.onChanged?.call(selectedData);
                                      });
                                    },
                                    labelText: selectedData[index]
                                        .toString()
                                        .capitalize(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    return Text(
                      listToString(),
                      style:
                          widget.valueTextStyle ??
                          const TextStyle(
                            color: Color(0xFF212121),
                            fontSize: 14,
                          ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              if (widget.showIcon) _buildDropdownIcon(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownIcon() {
    // If custom icon is provided, use it
    if (widget.icon != null) return widget.icon!;

    // If iconData is provided, use it with custom size/color
    if (widget.iconData != null) {
      return Icon(
        widget.iconData,
        size: widget.iconSize,
        color: widget.iconColor,
      );
    }

    // Use iconType if provided, otherwise use default
    final iconType = widget.iconType ?? FxMTDropdownIconType.chevronDown;

    switch (iconType) {
      case FxMTDropdownIconType.chevronDown:
        return Icon(
          Icons.chevron_right,
          size: widget.iconSize,
          color: widget.iconColor,
        );
      case FxMTDropdownIconType.chevronUp:
        return Icon(
          Icons.chevron_left,
          size: widget.iconSize,
          color: widget.iconColor,
        );
      case FxMTDropdownIconType.expandMore:
        return Icon(
          Icons.expand_more,
          size: widget.iconSize,
          color: widget.iconColor,
        );
      case FxMTDropdownIconType.expandLess:
        return Icon(
          Icons.expand_less,
          size: widget.iconSize,
          color: widget.iconColor,
        );
      default:
        return Icon(
          Icons.keyboard_arrow_down,
          size: widget.iconSize,
          color: widget.iconColor,
        );
    }
  }

  String listToString() {
    StringBuffer sb = StringBuffer();
    if (widget.displayValue != null) {
      for (T d in selectedData) {
        sb.write('${widget.displayValue!(d)},');
      }
    } else {
      if (widget.capitalizeText) {
        for (T d in selectedData) {
          sb.write('${d.toString().capitalize()},');
        }
      } else {
        sb.writeAll(selectedData, ",");
      }
    }

    return sb.toString();
  }
}
