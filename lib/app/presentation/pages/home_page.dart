import 'package:finance_app/app/presentation/controller/home_controller.dart';
import 'package:finance_app/core/config/base/base_view.dart';
import 'package:finance_app/core/config/base/context_ext.dart';
import 'package:finance_app/core/utils/styles/color_pallete.dart';
import 'package:finance_app/core/utils/styles/text_style_ext.dart';
import 'package:flutter/material.dart';

class HomePage extends BasePage<HomeController> {
  const HomePage({super.key, required super.pageController});

  @override
  Widget build(BuildContext context) {
    return BaseViewBuilder<HomeController>(
      controller: pageController,
      builder: (context, controller) {
        return Scaffold(
          backgroundColor: primaryColor,
          appBar: AppBar(
            backgroundColor: primaryColor,
            title: Text(
              'Dashboard',
              style: context.textStyles.large.bold.withColor(accentColor),
            ),
          ),
          body: ListView(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 15 * controller.scaleWidth,
                  horizontal: 25 * controller.scaleWidth,
                ),
                margin: EdgeInsets.symmetric(
                  horizontal: 10 * controller.scaleWidth,
                ),
                decoration: BoxDecoration(
                  color: secondColor,
                  border: Border.all(color: accentColor),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Balance',
                      style: context.textStyles.medium.withColor(netralColor),
                    ),
                    Text(
                      'Rp 55.0000',
                      style: context.textStyles.large.bold.withColor(
                        netralColor,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                    child: Text(
                      'Income',
                      style: context.textStyles.medium.bold.withColor(
                        secondColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
