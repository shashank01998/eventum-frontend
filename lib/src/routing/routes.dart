import 'package:eventum_app/src/dxs/participents/account_setup/account_setup_page.dart';
import 'package:eventum_app/src/dxs/participents/authentication/dxs_authentication.dart';
import 'package:eventum_app/src/features/create_organization/create_organization_page.dart';
import 'package:eventum_app/src/features/event_setup/create_ticket/create_ticket_page.dart';
import 'package:eventum_app/src/features/event_setup/event_create_page.dart';
import 'package:eventum_app/src/features/event_setup/profile_form_setup_page.dart';
import 'package:eventum_app/src/features/organization_dashboard/organization_dashboard_page.dart';
import 'package:eventum_app/src/features/talk_submission/presentation/screens/talk_details_screen.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/login/login_page.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/reset_password/forgot_password_page.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/reset_password/reset_password_page.dart';
import 'package:eventum_app/src/old_flow_feature/booking_cofirmation/booking_confirmation_page.dart';
import 'package:eventum_app/src/old_flow_feature/checkedin_verification/checkedin_verification_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/dashboard_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/admin_dashboard_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/create_discount_code/create_discount_code.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_admin/desk_admin_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/discount_list/discount_list_page.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/registrations/registrations_list_page.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/old_event_details_page.dart';
import 'package:eventum_app/src/old_flow_feature/personal_details_temp/personal_details_temp_page.dart';
// import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/speaker_dashboard_page.dart';
// import 'package:eventum_app/src/old_flow_feature/startup_pitch_form/startup_pitch_dashboard_page.dart';
// import 'package:eventum_app/src/old_flow_feature/startup_pitch_form/startup_pitch_form_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'auth_helper_controller.dart';

enum AppRoute {
  auth,
  signupPage,
  bookingConfirmation,
  dashboardPage,
  adminDashboardPage,
  forgotPasswordPage,
  resetPasswordPage,
  verifyEmailPage,
  discountListPage,
  createDiscountCodePage,
  registrationsListPage,
  deskAdminPage,
  speakerDashboard,
  designPitchDashboardPage,

  ///DXS pages
  dxsAuthentication,
  accountSetupPage,

  ///temp page
  personalDetailsPage,
  checkedinVerificationPage,

  ///create event page
  eventCreatePage,
  createTicketPage,
  profileFormSetupPage,
  organizationDashboardPage,
  createOrganizationPage,

  ///speaker
  talkDetailsScreen,
  startupPitchFormScreen,
}

final AuthChangeNotifier _authNotifier = Get.find<AuthChangeNotifier>();

bool _isPublicPath(String location) {
  // Exact‐match public routes:
  const exactPublic = <String>{
    '/signup',
    '/forgotPasswordPage',
    '/',
  };

  // Prefix‐match (parameterized) public routes:
  const prefixPublic = <String>[
    '/verify_account',
    '/verify_email',
    '/verify_speaker_invitation',
    '/verify_co_speaker_invitation',
    '/reset_password',
    '/set_password',
    '/generateticket',
    '/getticket',
  ];

  // 1) If it exactly matches one of the “exactPublic” routes, return true:
  if (exactPublic.contains(location)) return true;

  // 2) Otherwise, if it starts with one of the “prefixPublic” strings (and a slash),
  //    return true as well. For example, `/verify_account/abc123…`.
  for (final prefix in prefixPublic) {
    if (location.startsWith('$prefix/')) {
      return true;
    }
  }

  return false;
}

final router = GoRouter(
  navigatorKey: Get.key,
  refreshListenable: _authNotifier,
  routes: [
    GoRoute(
      path: '/',
      name: '/',
      builder: (context, state) {
        return const MainPage();
      },
    ),
    GoRoute(
      path: '/close_booking',
      name: 'close_booking',
      builder: (context, state) {
        return const MainPage(
          privatePage: false,
        );
      },
    ),
    GoRoute(
      path: '/family',
      name: 'family',
      builder: (context, state) {
        return const MainPage(
          enable: 'family',
        );
      },
    ),
    GoRoute(
      path: '/auth',
      name: AppRoute.auth.name,
      builder: (context, state) => const AuthPage(),
    ),
    GoRoute(
      path: '/signup',
      name: AppRoute.signupPage.name,
      builder: (context, state) => const SignupPage(),
    ),
    GoRoute(
      path: '/verify_account/:token',
      builder: (context, state) {
        var token = state.pathParameters['token'];
        print(state.pathParameters);
        if (token == null || token.isEmpty) {
          return const AuthPage();
        }
        return AuthPage(token: token);
      },
    ),
    GoRoute(
      path: '/verify_email/:token',
      builder: (context, state) {
        var token = state.pathParameters['token'];
        print(state.pathParameters);
        if (token == null || token.isEmpty) {
          return const AuthPage();
        }
        return AuthPage(token: token);
      },
    ),
    GoRoute(
      path: '/verify_speaker_invitation/:eventId/:token',
      builder: (context, state) {
        var token = state.pathParameters['token'];
        var eventId = state.pathParameters['eventId'];
        print(state.pathParameters);
        if (token != null && eventId != null) {
          return AuthPage(
            token: token,
            eventId: eventId,
          );
        }
        if (token == null || token.isEmpty) {
          return const AuthPage();
        }
        return AuthPage(token: token);
      },
    ),
    GoRoute(
      path: '/verify_co_speaker_invitation/:talkId/:token',
      builder: (context, state) {
        var token = state.pathParameters['token'];
        var talkId = state.pathParameters['talkId'];
        print(state.pathParameters);
        if (token != null && talkId != null) {
          return AuthPage(
            token: token,
            talkId: talkId,
          );
        }
        if (token == null || token.isEmpty) {
          return const AuthPage();
        }
        return AuthPage(token: token);
      },
    ),
    GoRoute(
      path: '/forgotPasswordPage',
      name: AppRoute.forgotPasswordPage.name,
      builder: (context, state) => ForgotPasswordPage(),
    ),
    GoRoute(
      path: '/dashboardPage',
      name: AppRoute.dashboardPage.name,
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/reset_password/:token',
      name: AppRoute.resetPasswordPage.name,
      builder: (context, state) {
        var token = state.pathParameters['token'];
        print(state.pathParameters);
        if (token == null || token.isEmpty) {
          return const AuthPage();
        }
        return ResetPasswordPage(
          token: token ?? '',
        );
      },
    ),
    GoRoute(
      path: '/set_password/:token',
      //  name: AppRoute.resetPasswordPage.name,
      builder: (context, state) {
        var token = state.pathParameters['token'];
        print(state.pathParameters);
        if (token == null || token.isEmpty) {
          return const AuthPage();
        }
        return ResetPasswordPage(
          token: token ?? '',
        );
      },
    ),
    GoRoute(
      path: '/generateticket/:bookingUniqueCode',
      name: AppRoute.bookingConfirmation.name,
      builder: (context, state) {
        var bookingUniqueCode = state.pathParameters['bookingUniqueCode'];
        return BookingConfirmationPage(
          bookingUniqueCode: bookingUniqueCode ?? '',
        );
      },
    ),
    GoRoute(
      path: '/getticket/:bookingUniqueCode',
      builder: (context, state) {
        var bookingUniqueCode = state.pathParameters['bookingUniqueCode'];
        return BookingConfirmationPage(
          bookingUniqueCode: bookingUniqueCode ?? '',
        );
      },
    ),
    GoRoute(
      path: '/getticket/:bookingUniqueCode/t',
      builder: (context, state) {
        var bookingUniqueCode = state.pathParameters['bookingUniqueCode'];
        return BookingConfirmationPage(
          bookingUniqueCode: bookingUniqueCode ?? '',
        );
      },
    ),

    ///Admin dashboard pages below
    GoRoute(
      path: '/adminDashboard/create-discount',
      name: AppRoute.createDiscountCodePage.name,
      builder: (context, state) => DashboardLayout(
        setting: DashboardSetting(),
        child: const CreateDiscountCodePage(),
      ),
    ),
    GoRoute(
      path: '/adminDashboard/discount_code',
      name: AppRoute.discountListPage.name,
      builder: (context, state) => DashboardLayout(
        setting: DashboardSetting(
          title: 'Discount codes',
          icon: Icons.confirmation_num_outlined,
        ),
        child: const DiscountListPage(),
      ),
    ),
    GoRoute(
      path: '/adminDashboard/registrations',
      name: AppRoute.registrationsListPage.name,
      builder: (context, state) => DashboardLayout(
        setting: DashboardSetting(
          title: 'Registrations',
          icon: Icons.people_alt_outlined,
        ),
        child: RegistrationsListPage(),
      ),
    ),

    GoRoute(
      path: '/adminDashboard/desk_admin',
      name: AppRoute.deskAdminPage.name,
      builder: (context, state) => DeskAdminPage(),
    ),
    GoRoute(
      path: '/adminDashboard/dashboard',
      name: AppRoute.adminDashboardPage.name,
      builder: (context, state) => DashboardLayout(
        setting: DashboardSetting(
            title: 'Dashboard',
            icon: Icons.dashboard_outlined,
            showRightNav: true),
        child: const AdminDashboardPage(),
      ),
    ),

    ///DXS pages below
    ///
    GoRoute(
      path: '/dxs_authentication',
      name: AppRoute.dxsAuthentication.name,
      builder: (context, state) => const DxsAuthentication(),
    ),
    GoRoute(
      path: '/account_setup_page',
      name: AppRoute.accountSetupPage.name,
      builder: (context, state) => const AccountSetupPage(),
    ),

    ///PersonalDetailsPage temp

    GoRoute(
      path: '/personal_details/:token',
      name: AppRoute.personalDetailsPage.name,
      builder: (context, state) {
        var token = state.pathParameters['token'];
        return PersonalDetailsPage(
          token: token ?? '',
        );
      },
    ),

    ///checkin validation page
    GoRoute(
      path: '/checkin_validation',
      name: AppRoute.checkedinVerificationPage.name,
      builder: (context, state) {
        return CheckedinVerificationPage();
      },
    ),

    GoRoute(
      path: '/eventCreatePage',
      name: AppRoute.eventCreatePage.name,
      builder: (context, state) => EventCreatePage(),
    ),
    GoRoute(
      path: '/createTicketPage',
      name: AppRoute.createTicketPage.name,
      builder: (context, state) => CreateTicketPage(),
    ),
    GoRoute(
      path: '/profileFormSetupPage',
      name: AppRoute.profileFormSetupPage.name,
      builder: (context, state) => ProfileFormSetupPage(),
    ),
    GoRoute(
      path: '/organizationDashboardPage',
      name: AppRoute.organizationDashboardPage.name,
      builder: (context, state) => const OrganizationDashboardPage(),
    ),
    GoRoute(
      path: '/createOrganizationPage',
      name: AppRoute.createOrganizationPage.name,
      builder: (context, state) => const CreateOrganizationPage(),
    ),

    GoRoute(
      path: '/talkDetailsScreen',
      name: AppRoute.talkDetailsScreen.name,
      builder: (context, state) => const TalkDetailsScreen(),
    ),
    // GoRoute(
    //   path: '/startupPitchFormScreen',
    //   name: AppRoute.startupPitchFormScreen.name,
    //   builder: (context, state) => StartupPitchFormPage(),
    // ),

    // GoRoute(
    //   path: '/speakerDashboard',
    //   name: AppRoute.speakerDashboard.name,
    //   builder: (context, state) {
    //     String? talkId = state.uri.queryParameters['talk_id'];
    //     return SpeakerDashboardPage(
    //       talkId: talkId,
    //     );
    //   },
    // ),
    // GoRoute(
    //   path: '/designPitchDashboardPage',
    //   name: AppRoute.designPitchDashboardPage.name,
    //   builder: (context, state) {
    //     String? talkId = state.uri.queryParameters['talk_id'];
    //     return StartupPitchDashboardPage(
    //       talkId: talkId,
    //     );
    //   },
    // ),

  ],
  // c) Global redirect logic runs on every navigation (and whenever _authNotifier notifies):
  redirect: (BuildContext context, GoRouterState state) {
    /*  final loggedIn = _authNotifier.loggedIn;
    final loc = state.matchedLocation; // e.g. "/verify_account/abc123"
    final goingToAuth = loc == '/auth';
print('loggedIn ${loggedIn}');
print('goingToAuth ${goingToAuth}');
print('_isPublicPath ${_isPublicPath(loc)}');
    // If NOT logged in, and not already on /auth, and not a public path → send to /auth
    if (!loggedIn && !goingToAuth && !_isPublicPath(loc)) {
      return '/auth';
    }
    // If logged in and trying to go to /auth → send to home
    if (loggedIn && goingToAuth) {
      return '/';
    }
    // Otherwise, no redirect:
    return null;*/
  },
);
