import 'dart:ui';

import 'package:eventum_app/src/core/helper/org_context_helper.dart';
import 'package:eventum_app/src/core/locator.dart';
import 'package:eventum_app/src/core/navigation_controller.dart';
import 'package:eventum_app/src/core/response_model/organization_model.dart';
import 'package:eventum_app/src/features/profile/profile_page.dart';
import 'package:eventum_app/src/old_flow_feature/accommodation/accommodation_page.dart';
import 'package:eventum_app/src/old_flow_feature/booking_cofirmation/booking_confirmation_page.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/old_event_details_page.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_quill/flutter_quill.dart' show FlutterQuillLocalizations;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // final orgHelper = locator<OrgContextHelper>();
    
    return ScreenUtilInit(
      designSize: const Size(1440, 2037),
      minTextAdapt: true,
      child: ValueListenableBuilder(
        // Listen to organization context changes
        valueListenable: OrgContextHelper.orgContextNotifier,
        builder: (context, orgContext, child) {
          // Build theme based on current organization
          final theme = orgContext != null
              ? getOrgTheme(context, orgContext as Organization)
              : getAppTheme(context);

          return GetMaterialApp.router(
            debugShowCheckedModeBanner: false,
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              dragDevices: {
                PointerDeviceKind.mouse,
                PointerDeviceKind.touch,
                PointerDeviceKind.stylus,
                PointerDeviceKind.unknown,
              },
            ),
            title: (orgContext as Organization?)?.name ?? 'UXINDIA25',
            theme: theme,
            routeInformationParser: router.routeInformationParser,
            routerDelegate: router.routerDelegate,
            routeInformationProvider: router.routeInformationProvider,
            localizationsDelegates: const [
              // FlutterQuillLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}
