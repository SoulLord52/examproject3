import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppColors.dart';

class HeightPickerWidget extends StatefulWidget {
  final double initialHeight;
  final ValueChanged<int> onChanged;

  const HeightPickerWidget({
    super.key,
    required this.initialHeight,
    required this.onChanged,
  });

  @override
  State<HeightPickerWidget> createState() => _HeightPickerWidgetState();
}

class _HeightPickerWidgetState extends State<HeightPickerWidget> {
  late FixedExtentScrollController controller;
  late int selectedHeight;

  @override
  void initState() {
    super.initState();

    selectedHeight = widget.initialHeight.toInt().clamp(140, 220);

    controller = FixedExtentScrollController(initialItem: selectedHeight - 140);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final pickerHeight = constraints.maxHeight.isFinite
            ? (constraints.maxHeight - 88).clamp(180.0, 300.0)
            : 260.0;
        final itemExtent = (pickerHeight / 6).clamp(42.0, 55.0);
        final valueFontSize = pickerHeight < 220 ? 48.0 : 64.0;

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$selectedHeight',
                    style: GoogleFonts.workSans(
                      fontSize: valueFontSize,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  TextSpan(
                    text: ' Cm',
                    style: GoogleFonts.workSans(
                      fontSize: valueFontSize * 0.44,
                      color: Colors.white70,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: pickerHeight,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    child: ListWheelScrollView.useDelegate(
                      controller: controller,
                      itemExtent: itemExtent,
                      diameterRatio: 100,
                      perspective: 0.001,
                      physics: const FixedExtentScrollPhysics(),
                      onSelectedItemChanged: (index) {
                        setState(() {
                          selectedHeight = index + 140;
                        });

                        widget.onChanged(selectedHeight);
                      },
                      childDelegate: ListWheelChildBuilderDelegate(
                        childCount: 81,
                        builder: (context, index) {
                          final value = index + 140;

                          final diff = (selectedHeight - value).abs();

                          return Center(
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 150),
                              style: GoogleFonts.workSans(
                                fontSize: diff == 0
                                    ? 40
                                    : diff == 1
                                    ? 35
                                    : diff == 2
                                    ? 30
                                    : 25,
                                fontWeight: FontWeight.w700,
                                color: diff == 0
                                    ? Colors.white
                                    : diff == 1
                                    ? Colors.white70
                                    : diff == 2
                                    ? Colors.white54
                                    : Colors.white38,
                              ),
                              child: Text('$value'),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerRight,
                    children: [
                      Container(
                        width: 90,
                        height: pickerHeight,
                        decoration: BoxDecoration(
                          color: AppColors.instance.purpleAccent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              15,
                              (index) => Container(
                                width: index == 7
                                    ? 56
                                    : index == 2
                                    ? 36
                                    : index == 4
                                    ? 46
                                    : index == 10
                                    ? 46
                                    : index == 12
                                    ? 36
                                    : 24,
                                height: 2,
                                color: index == 7
                                    ? AppColors.instance.golden
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
