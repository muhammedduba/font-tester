import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';

class TestFontsItalicView extends StatelessWidget {
  const TestFontsItalicView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Italic text
            AppTextLayout(
              AppStrings.italicText.tr(),
              fontWeight: FontWeight.bold,
            ),

            /// Italic Switch
            SizedBox(
              width: AppDimensions.width42,
              height: AppDimensions.height42,
              child: FittedBox(
                child: Switch(
                  value: state.isItalic,
                  onChanged: (value) {
                    context.read<TestFontsBloc>().add(
                      ToggleItalicEvent(isItalic: value),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
