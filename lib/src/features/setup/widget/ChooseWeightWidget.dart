import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppColors.dart';

class WeightPicker extends StatefulWidget {
  final double initialWeight;
  final ValueChanged<int> onChanged;

  const WeightPicker({
    super.key,
    required this.initialWeight,
    required this.onChanged,
  });

  @override
  State<WeightPicker> createState() => _WeightPickerState();
}

class _WeightPickerState extends State<WeightPicker> {
  late ScrollController controller;
  late int weight;

  @override
  void initState() {
    super.initState();

    weight = widget.initialWeight.toInt();

    controller = ScrollController(initialScrollOffset: (weight - 30) * 20);

    controller.addListener(() {
      final newWeight = (30 + controller.offset / 20).round().clamp(30, 150);

      if (newWeight != weight) {
        setState(() {
          weight = newWeight;
        });

        widget.onChanged(weight);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 35),
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.instance.golden,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Spacer(),
                    Text(
                      'KG',
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        color: AppColors.instance.shadeblack,
                      ),
                    ),
                    Spacer(),
                    VerticalDivider(
                      color: AppColors.instance.shadeblack,
                      indent: 10,
                      endIndent: 10,
                      thickness: 3,
                    ),
                    Spacer(),
                    Text(
                      'LB',
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                        color: AppColors.instance.shadeblack,
                      ),
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 50),
        SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              topNumber(weight - 2, false),
              topNumber(weight - 1, false),
              topNumber(weight, true),
              topNumber(weight + 1, false),
              topNumber(weight + 2, false),
            ],
          ),
        ),
        Container(
          height: 90,
          color: Color(0xffC8B4FF),
          child: ListView.builder(
            controller: controller,
            scrollDirection: Axis.horizontal,
            itemCount: 3000,
            itemBuilder: (context, index) {
              final isMajor = index % 5 == 0;
              return SizedBox(
                width: 20,
                child: Center(
                  child: Container(
                    width: 2,
                    height: isMajor ? 40 : 20,
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 15),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '   $weight',
                style: GoogleFonts.workSans(
                  fontSize: 64,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              TextSpan(
                text: ' Kg',
                style: GoogleFonts.workSans(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget topNumber(int value, bool selected) {
    return Text(
      '$value',
      style: GoogleFonts.workSans(
        fontSize: selected ? 40 : 20,
        fontWeight: FontWeight.w700,
        color: selected ? AppColors.instance.white : AppColors.instance.white54,
      ),
    );
  }
}
