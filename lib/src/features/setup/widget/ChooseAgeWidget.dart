import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppColors.dart';

class AgePickerWidget extends StatefulWidget {
  final int initialAge;
  final ValueChanged<int> onChanged;

  const AgePickerWidget({
    super.key,
    required this.initialAge,
    required this.onChanged,
  });

  @override
  State<AgePickerWidget> createState() => _AgePickerWidgetState();
}

class _AgePickerWidgetState extends State<AgePickerWidget> {
  late Color color;
  late double size;
  late FixedExtentScrollController controller;

  @override
  void initState() {
    super.initState();

    controller = FixedExtentScrollController(
      initialItem: widget.initialAge - 1,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onChanged(widget.initialAge);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 90,
            width: double.infinity,
            color: AppColors.instance.purpleAccent,
          ),

          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 55,
            child: Container(
              width: 2,
              height: 110,
              color: AppColors.instance.white,
            ),
          ),

          Positioned(
            right: MediaQuery.of(context).size.width / 2 - 55,
            child: Container(
              width: 2,
              height: 110,
              color: AppColors.instance.white,
            ),
          ),

          RotatedBox(
            quarterTurns: 3,
            child: ListWheelScrollView.useDelegate(
              useMagnifier: true,
              magnification: 1.3,
              controller: controller,
              physics: const FixedExtentScrollPhysics(),
              itemExtent: 90,
              diameterRatio: 15,
              perspective: 0.003,
              squeeze: 1,
              onSelectedItemChanged: (index) {
                widget.onChanged(index + 1);
              },
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 100,
                builder: (context, index) {
                  final age = index + 1;
                  return RotatedBox(
                    quarterTurns: 1,
                    child: Center(
                      child: AnimatedBuilder(
                        animation: controller,
                        builder: (context, child) {
                          double scale = 1;
                          if (controller.hasClients) {
                            final selected = controller.hasClients
                                ? controller.selectedItem
                                : widget.initialAge - 1;

                            final diff = (selected - index).abs();

                            if (diff == 0) {
                              color = AppColors.instance.white;
                              size = 40;
                              scale = 1;
                            } else if (diff == 1) {
                              color = AppColors.instance.shadeblack;
                              size = 35;
                              scale = 0.9;
                            } else if (diff == 2) {
                              color = AppColors.instance.shadeblack.withValues(
                                alpha: 0.5,
                              );
                              size = 30;
                              scale = 0.8;
                            } else {
                              color = AppColors.instance.shadeblack.withAlpha(
                                20,
                              );
                              size = 25;
                              scale = 0.7;
                            }
                          }

                          return Transform.scale(
                            scale: scale,
                            child: Text(
                              "$age",
                              style: GoogleFonts.workSans(
                                color: color,
                                fontSize: size,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
