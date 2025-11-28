import 'package:components/theme/app_colors.dart';
import 'package:eventum_app/src/dxs/participents/authentication/pages/create_account.dart';
import 'package:eventum_app/src/dxs/participents/authentication/pages/login.dart';
import 'package:eventum_app/src/dxs/participents/authentication/pages/register.dart';
import 'package:eventum_app/src/dxs/participents/authentication/pages/verify_email.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DxsAuthentication extends StatelessWidget {
  const DxsAuthentication({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: MainPageView(),
    );
  }
}

class MainPageView extends StatelessWidget {
  const MainPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 600,
          color: Color(0xFFF5F8FC),
          child: SvgPicture.asset('assets/dummy/dxs_participents.svg'),
        ),
        Expanded(
          child: PageView(
            children: [
              CreateAccount(),
              VerifyEmail(),
              RegisterDXSAccount(),
              LoginDXSAccount()
            ],
          ),
        )
      ],
    );
  }
}
