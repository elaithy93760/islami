import 'package:flutter/material.dart';
import 'package:islami_app_c21/model/onboarding_data_model.dart';
import '../../core/gen/assets.gen.dart';
import '../../core/theme/app_colors.dart';
import '../layout/pages/layout_view.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  static const String routeName = '/onboarding-view';

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  PageController pageController = PageController();

  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Assets.images.headerImg.image(height: 151),

            const SizedBox(height: 40),

            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: OnboardingDataModel.onboardingPages.length,

                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },

                itemBuilder: (context, index) {
                  final onboardingModel =
                      OnboardingDataModel.onboardingPages[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      spacing: 40,
                      children: [
                        Image.asset(onboardingModel.image, height: 360),

                        Text(
                          onboardingModel.title,
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            height: 1.6,
                          ),
                        ),

                        Text(
                          onboardingModel.description ?? "",
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: currentIndex != 0
                            ? () {
                                pageController.previousPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                              }
                            : null,
                        child: Text(
                          currentIndex != 0 ? "Back" : "",
                          style: textTheme.titleSmall?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        OnboardingDataModel.onboardingPages.length,
                        (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: currentIndex == index ? 18 : 7,
                            decoration: BoxDecoration(
                              color: currentIndex == index
                                  ? AppColors.primary
                                  : AppColors.primary.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed:
                            currentIndex ==
                                OnboardingDataModel.onboardingPages.length - 1
                            ? () {
                                Navigator.of(context)
                                    .pushReplacementNamed(LayoutView.routeName);
                              }
                            : () {
                                pageController.nextPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                              },
                        child: Text(
                          currentIndex ==
                                  OnboardingDataModel.onboardingPages.length - 1
                              ? "Finish"
                              : "Next",
                          style: textTheme.titleSmall?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
