import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_alert_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/core/values/enums/state_app_enum.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_reset_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

/// Upload pill, weight to assign to the next file, and reset.
class TestFontsUploadView extends StatelessWidget {
  const TestFontsUploadView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TestFontsBloc, TestFontsState>(
      listenWhen: (previous, current) {
        return current.snackBarMessage != null &&
            current.snackBarMessage != previous.snackBarMessage;
      },
      listener: (context, state) {
        if (state.snackBarMessage != null) {
          AppAlertUtils.showSnackBar(context, state.snackBarMessage!);
          context.read<TestFontsBloc>().add(ClearSnackBarEvent());
        }
      },
      buildWhen: (previous, current) {
        return previous.uploadTargetWeight != current.uploadTargetWeight ||
            previous.stateApp != current.stateApp;
      },
      builder: (context, state) {
        final loading = state.stateApp == StateAppEnum.loading;

        return Row(
          children: [
            /// Upload
            Expanded(
              child: AppSpringButtonLayout(
                onTap: loading
                    ? null
                    : () =>
                          context.read<TestFontsBloc>().add(UploadFontEvent()),
                child: AnimatedContainer(
                  duration: AppMotion.medium,
                  height: 44,
                  decoration: BoxDecoration(
                    color: loading
                        ? AppColorsTheme.clayDeep
                        : AppColorsTheme.clay,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColorsTheme.clay.withValues(alpha: 0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: AppMotion.quick,
                        child: loading
                            ? const SizedBox(
                                key: ValueKey('loading'),
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.file_upload_outlined,
                                key: ValueKey('icon'),
                                color: Colors.white,
                                size: 20,
                              ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          AppStrings.uploadFont.tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppFonts.iBMPlexSansArabic,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),

            /// Weight for the next file
            PopupMenuButton<FontWeight?>(
              tooltip: AppStrings.upload.tr(),
              position: PopupMenuPosition.under,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              color: AppColorsTheme.paperCard,
              onSelected: (weight) {
                context.read<TestFontsBloc>().add(
                  SetUploadTargetWeightEvent(uploadTargetWeight: weight),
                );
              },
              itemBuilder: (context) {
                return [
                  PopupMenuItem<FontWeight?>(
                    value: null,
                    child: Text(AppStrings.autoWithoutSelect.tr()),
                  ),
                  ...standardFontOptions().map((option) {
                    return PopupMenuItem<FontWeight?>(
                      value: option.weight,
                      child: Text(
                        option.label,
                        style: TextStyle(fontWeight: option.weight),
                      ),
                    );
                  }),
                ];
              },
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColorsTheme.paperDeep,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.uploadTargetWeight == null
                          ? AppStrings.uploadAuto.tr()
                          : '${AppStrings.upload.tr()} ${(fontWeightToSliderValue(state.uploadTargetWeight!)).round()}',
                      style: const TextStyle(
                        fontFamily: AppFonts.iBMPlexSansArabic,
                        fontSize: 13,
                        color: AppColorsTheme.inkSoft,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.expand_more_rounded,
                      size: 18,
                      color: AppColorsTheme.inkSoft,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),

            /// Reset
            const TestFontsResetView(),
          ],
        );
      },
    );
  }
}
