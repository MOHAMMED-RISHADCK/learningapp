// onboarding_view.dart (keep most of your structure)
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(
      OnboardingController(),
    ); // or better: use Get.lazyPut in controller init if needed

    return Scaffold(
      body: PageView.builder(
        controller: controller.pageController,
        itemCount: controller.onboardingPages.length,
        onPageChanged: controller.onPageChanged,
        itemBuilder: (context, index) {
          final pageData = controller.onboardingPages[index];
          return _OnboardPage(
            data: pageData,
            pageIndex: index,
            total: controller.onboardingPages.length,
            onNext: controller.nextPage,
            onSkip: controller.skip,
          );
        },
      ),
    );
  }
}

class _OnboardPage extends StatelessWidget {
  final Map<String, String> data;
  final int pageIndex;
  final int total;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const _OnboardPage({
    required this.data,
    required this.pageIndex,
    required this.total,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final double imageAreaHeight =
        size.height * 0.58; // slightly less aggressive than 0.62
    final double whiteSheetHeight =
        size.height * 0.45; // increased a bit to match overlap

    return Stack(
      alignment: Alignment.center,
      children: [
        // Teal background
        Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF05A9B5),
        ),

        // Top image (woman)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: imageAreaHeight,
          child: Padding(
            padding: const EdgeInsets.only(
              top: 60,
              bottom: 20,
            ), // more top space like screenshot
            child: Image.asset(
              data['image']!,
              fit: BoxFit.contain,
              alignment: Alignment.bottomCenter,
            ),
          ),
        ),

        // White curved bottom sheet
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: whiteSheetHeight,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(60)),
            ),
          ),
        ),

        // Circular logo overlapping sheet
        Positioned(
          bottom: whiteSheetHeight - 35,
          child: Container(
            width: 74,
            height: 74,
            decoration: const BoxDecoration(
              color: Color(0xFF05A9B5),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '✿', // or Icons.star, Icons.favorite, or your custom icon/asset
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),

        // Title + Description
        Positioned(
          bottom: 150, // adjusted to sit nicely above dots
          left: 36,
          right: 36,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                data['title']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30, // bigger like screenshot
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                data['description']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),

        // Page dots (reactive)
        Positioned(
          bottom: 110,
          child: Obx(() {
            final activeIndex =
                Get.find<OnboardingController>().pageIndex.value;
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(total, (i) {
                final isActive = i == activeIndex;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: isActive ? 12 : 8,
                  height: isActive ? 12 : 8,
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFF05A9B5)
                        : Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                );
              }),
            );
          }),
        ),

        // Next button + Skip
        Positioned(
          bottom: 40,
          left: 32,
          right: 32,
          child: Column(
            children: [
              SizedBox(
                height: 56,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF05A9B5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  onPressed: onNext,
                  child: const Text(
                    "Next",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: onSkip,
                child: const Text(
                  "Skip",
                  style: TextStyle(
                    color: Color(0xFF05A9B5),
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
