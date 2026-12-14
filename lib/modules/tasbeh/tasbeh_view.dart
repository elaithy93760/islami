import 'package:flutter/material.dart';
import '../../core/gen/assets.gen.dart';
import '../../core/theme/app_colors.dart';

class TasbehView extends StatefulWidget {
  const TasbehView({super.key});

  @override
  State<TasbehView> createState() => _TasbehViewState();
}

class _TasbehViewState extends State<TasbehView> {
  int counter = 0;
  double turn = 1 / 30;

  int currentTasbeehIndex = 0;

  List<String> tasbeehList = ["سبحان الله", "الحمد لله", "الله أكبر"];
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/tasbeh_Background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Assets.images.headerImg.image(height: 151),
                Text(
                  "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                  textAlign: TextAlign.center,
                  style: textTheme.displaySmall?.copyWith(
                    color: AppColors.white,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: double.infinity,
                      height: 467,
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            top: 0,
                            child: Image.asset(
                              'assets/images/sebhaHeader.png',
                              height: 86,
                              fit: BoxFit.contain,
                            ),
                          ),
                          Positioned(
                            top: 50,
                            left: 0,
                            right: 0,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  turn += 1 / 30;

                                  if (counter < 33) {
                                    counter++;
                                  } else {
                                    counter = 0;

                                    currentTasbeehIndex++;

                                    if (currentTasbeehIndex ==
                                        tasbeehList.length) {
                                      currentTasbeehIndex = 0;
                                    }
                                  }
                                });
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  AnimatedRotation(
                                    turns: turn,
                                    duration: const Duration(milliseconds: 300),
                                    child: Image.asset(
                                      'assets/images/SebhaBody.png',
                                      height: 381,
                                      fit: BoxFit.contain,
                                    ),
                                  ),

                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        tasbeehList[currentTasbeehIndex],
                                        textAlign: TextAlign.center,
                                        style: textTheme.displaySmall?.copyWith(
                                          color: AppColors.white,
                                        ),
                                      ),

                                      const SizedBox(height: 20),

                                      Text(
                                        counter.toString(),
                                        style: textTheme.displaySmall?.copyWith(
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
