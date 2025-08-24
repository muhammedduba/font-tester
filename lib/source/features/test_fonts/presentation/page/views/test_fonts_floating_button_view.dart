import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_text_field_simple_layout.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TestFontsFloatingButtonView extends StatelessWidget {
  const TestFontsFloatingButtonView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        return FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (BuildContext contextDialog) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: AppDimensions.paddingOrMargin32,
                    left: AppDimensions.paddingOrMargin16,
                    right: AppDimensions.paddingOrMargin16,
                    top: AppDimensions.paddingOrMargin16,
                  ),
                  child: SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: AppTextFieldSimpleLayout(
                        title: AppStrings.pleaseEnterNewText.tr(),
                        titleSize: AppDimensions.fontSize16.sp,
                        fontSize: AppDimensions.fontSize14.sp,
                        hintText: AppStrings.typeTextHere.tr(),
                        textController: state.textController,
                        suffixIconData: Icons.send,
                        onSuffixIconTap: () {
                          final text = state.textController?.text;

                          context.read<TestFontsBloc>().add(
                            ChangePreviewTextEvent(newText: text!),
                          );

                          state.textController?.clear();

                          FocusScope.of(context).unfocus();

                          context.pop();
                        },
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
