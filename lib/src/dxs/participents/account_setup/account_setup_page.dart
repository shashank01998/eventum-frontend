import 'package:components/theme/app_colors.dart';
import 'package:eventum_app/src/dxs/participents/account_setup/pages/add_participents_dxs.dart';
import 'package:eventum_app/src/dxs/participents/account_setup/pages/participations_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AccountSetupPage extends StatelessWidget {
  const AccountSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: AccountSetupMainPage(),
    );
  }
}

class AccountSetupMainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 600,
          color: Color(0xFFF5F8FC),
          child: SvgPicture.asset('assets/dummy/dxs_auth.svg'),
        ),
        Expanded(
          child: PageView(
            children: [
              ParticipantsDetails(),
              AddParticipentsDxs()
            ],
          ),
        )
      ],
    );
  }
}
