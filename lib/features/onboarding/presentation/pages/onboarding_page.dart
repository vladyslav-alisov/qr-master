import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/core/constants/app_spacing.dart';
import 'package:qr_master/core/widgets/app_primary_button.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:qr_master/features/onboarding/presentation/controllers/onboarding_controller.dart';
import 'package:qr_master/features/onboarding/presentation/widgets/onboarding_illustration.dart';
import 'package:qr_master/features/onboarding/presentation/widgets/onboarding_page_content.dart';
import 'package:qr_master/l10n/app_localizations.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  List<OnboardingPageContent> _getPages(AppLocalizations l10n) => [
    OnboardingPageContent(
      heading: l10n.onboarding1Heading,
      title: l10n.onboarding1Title,
      imageAssetPath: 'assets/images/onboarding/onboarding_image_1.png',
      heroMaxHeight: 320,
    ),
    OnboardingPageContent(
      heading: l10n.onboarding2Heading,
      title: l10n.onboarding2Title,
      description: l10n.onboarding2Description,
      imageAssetPath: 'assets/images/onboarding/onboarding_image_2.png',
      heroMaxHeight: 290,
    ),
    OnboardingPageContent(
      heading: l10n.onboarding3Heading,
      title: l10n.onboarding3Title,
      description: l10n.onboarding3Description,
      imageAssetPath: 'assets/images/onboarding/onboarding_image_3.png',
      heroMaxHeight: 270,
    ),
    OnboardingPageContent(
      heading: l10n.onboarding4Heading,
      title: l10n.onboarding4Title,
      description: l10n.onboarding4Description,
      imageAssetPath: 'assets/images/onboarding/onboarding_image_4.png',
      heroMaxHeight: 290,
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _handlePrimaryAction(int totalPages) async {
    if (_currentPage < totalPages - 1) {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    await ref.read(onboardingControllerProvider.notifier).completeOnboarding();

    if (!mounted) {
      return;
    }

    final completionState = ref.read(onboardingControllerProvider);

    if (completionState.hasError) {
      return;
    }

    await _continueAfterOnboarding();
  }

  Future<void> _handleSkip() async {
    await ref.read(onboardingControllerProvider.notifier).completeOnboarding();

    if (!mounted) {
      return;
    }

    final completionState = ref.read(onboardingControllerProvider);

    if (completionState.hasError) {
      // If there's an error saving the onboarding state, we still want to let the user proceed
      // but maybe they'll see onboarding again. For now, just continue.
    }

    await _continueAfterOnboarding();
  }

  Future<void> _continueAfterOnboarding() async {
    final hasPremiumAccess = await ref.read(subscriptionStatusProvider.future);

    if (!mounted) {
      return;
    }

    if (!hasPremiumAccess) {
      await context.pushNamed(AppRoute.paywall.name);
      ref.invalidate(subscriptionStatusProvider);
    }

    if (!mounted) {
      return;
    }

    context.goNamed(AppRoute.home.name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pages = _getPages(l10n);

    ref.listen<AsyncValue<void>>(onboardingControllerProvider, (prev, next) {
      next.whenOrNull(
        error: (error, stackTrace) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(error.toString())));
        },
      );
    });

    final isSaving = ref.watch(onboardingControllerProvider).isLoading;
    final isLastPage = _currentPage == pages.length - 1;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth >= 600 ? 40.0 : 20.0;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;

          return DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFEAF6FF),
                  AppColors.surface,
                  AppColors.surface,
                ],
                stops: [0, 0.46, 1],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Column(
                  children: [
                    const SizedBox(height: 28),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: pages.length,
                        onPageChanged: (index) =>
                            setState(() => _currentPage = index),
                        itemBuilder: (context, index) {
                          final page = pages[index];

                          if (isWide) {
                            return Row(
                              children: [
                                Expanded(
                                  child: _OnboardingHero(
                                    page: page,
                                    index: index,
                                    isWide: true,
                                  ),
                                ),
                                Expanded(
                                  child: _OnboardingTextSection(
                                    page: page,
                                    isWide: true,
                                  ),
                                ),
                              ],
                            );
                          }

                          return Column(
                            children: [
                              _OnboardingHero(
                                page: page,
                                index: index,
                                isWide: false,
                              ),
                              Expanded(
                                child: _OnboardingTextSection(page: page),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                      child: Column(
                        children: [
                          SmoothPageIndicator(
                            controller: _pageController,
                            count: pages.length,
                            effect: const ExpandingDotsEffect(
                              dotHeight: 8,
                              dotWidth: 8,
                              spacing: 8,
                              expansionFactor: 2.2,
                              dotColor: Color(0xFFD3D7DE),
                              activeDotColor: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          AppPrimaryButton(
                            label: isLastPage ? l10n.getStarted : l10n.next,
                            onPressed: isSaving
                                ? null
                                : () => _handlePrimaryAction(pages.length),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          TextButton(
                            onPressed: isSaving ? null : _handleSkip,
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.textSecondary,
                              textStyle: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w500),
                            ),
                            child: Text(l10n.skip),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _OnboardingHero extends StatelessWidget {
  const _OnboardingHero({
    required this.page,
    required this.index,
    required this.isWide,
  });

  final OnboardingPageContent page;
  final int index;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final imageAssetPath = page.imageAssetPath;

    return Column(
      children: [
        SizedBox(height: isWide ? AppSpacing.xl : 18),
        Text(
          page.heading,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontSize: 29,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.8,
          ),
        ),
        SizedBox(height: isWide ? 24 : 20),
        if (imageAssetPath != null)
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isWide ? 420 : 340,
              maxHeight: page.heroMaxHeight ?? (isWide ? 360 : 320),
            ),
            child: Image.asset(imageAssetPath, fit: BoxFit.contain),
          )
        else
          SizedBox(
            height: isWide ? 340 : 290,
            child: Center(child: OnboardingIllustration(index: index)),
          ),
      ],
    );
  }
}

class _OnboardingTextSection extends StatelessWidget {
  const _OnboardingTextSection({required this.page, this.isWide = false});

  final OnboardingPageContent page;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: isWide ? AppSpacing.xxl : 26),
        Text(
          page.title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 23,
            height: 1.18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        if (page.description != null) ...[
          const SizedBox(height: 14),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isWide ? 12 : 8),
            child: Text(
              page.description!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 16,
                height: 1.35,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
