import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/logo_app_bar.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/login/controller/auth_controller.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/login/widget/login_widget.dart';
import 'package:eventum_app/src/old_flow_feature/authentication/login/widget/signup_widget.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard/dashboard_page.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({
    super.key,
    this.token,
    this.talkId,
    this.eventId,
  });

  final String? talkId, eventId;
  final String? token;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    authController.verifyEmail(widget.token);
    authController.verifyCoSpeakerInvitation(widget.token, widget.talkId);
    authController.verifySpeakerInvitation(widget.token, widget.eventId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(Sizes.p16),
          child: InkWell(
            onTap: () {
              LaunchUrlHelper.launch(Config.dashboardEventWebsiteRedirect);
            },
            child: SvgPicture.asset(
              'assets/eventum_logo.svg',
            ),
          ),
        ),
        leadingWidth: 200,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
      ),
      body: Row(
        children: [
          Expanded(
              child: Container(
            height: 800,
            margin: EdgeInsets.all(40),
            decoration: BoxDecoration(
                color: Color(0xffF9F3FD),
                borderRadius: BorderRadius.circular(21)),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(
                        'Welcome back!',
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: AppColors.primaryColor),
                      ),
                      gapH32,
                      SvgPicture.asset(
                        'assets/icons/login_1.svg',
                        height: 315,
                      ),
                      gapH32,
                      AppText(
                        'Where ideas, people and\ncommunities come together.',
                        textStyle:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w400,
                                ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
          gapW64,
          Expanded(
            // width: 600,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Obx(() => LoginWidget(
                        onLogin: (email, password) async {
                          await authController.login(email, password);
                        },
                        onForgotPassword: () {
                          context.goNamed(AppRoute.forgotPasswordPage.name);
                        },
                        showLoading: authController.isLoading.value,
                      )),
                ),
              ],
            ),
          ),
        ],
      ), /*CustomScrollView(
        slivers: [
          Column(
            children: [
              CenterBox(),
            */ /*  gapH12, // Spacer
              BottomContent(),*/ /*
            ],
          ),
        ],
      )*/
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key, this.token});

  final String? token;

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    authController.verifyEmail(widget.token);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(Sizes.p16),
          child: InkWell(
            onTap: () {
              LaunchUrlHelper.launch(Config.dashboardEventWebsiteRedirect);
            },
            child: SvgPicture.asset(
              'assets/eventum_logo.svg',
            ),
          ),
        ),
        leadingWidth: 200,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
      ),
      body: Row(
        children: [
          Expanded(
              child: Container(
            height: 800,
            margin: EdgeInsets.all(40),
            decoration: BoxDecoration(
                color: Color(0xffF9F3FD),
                borderRadius: BorderRadius.circular(21)),
            child: Stack(
              children: [
                Positioned(
                    left: 20,
                    top: 20,
                    child: SvgPicture.asset(
                      'assets/icons/first_login.svg',
                      height: 40,
                    )),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(
                        'Welcome back!',
                        textStyle: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: AppColors.primaryColor),
                      ),
                      gapH32,
                      SvgPicture.asset(
                        'assets/icons/signup.svg',
                        height: 315,
                      ),
                      gapH32,
                      AppText(
                        'Where ideas, people and communities come together.',
                        textStyle:
                            Theme.of(context).textTheme.titleSmall?.copyWith(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w400,
                                ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                    bottom: 50,
                    right: 10,
                    child: SvgPicture.asset(
                      'assets/icons/third_login.svg',
                      height: 125,
                    )),
              ],
            ),
          )),
          Expanded(
            //width: 600,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Obx(
                      () => SignupWidget(
                        onSignup: (firstName, lastName, email, password) async {
                          bool result = await authController.signup(
                              firstName, lastName, email, password);
                          if (result) {
                            context.goNamed(AppRoute.auth.name);
                          }
                        },
                        showLoading: authController.isLoading.value,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ), /*CustomScrollView(
        slivers: [
          Column(
            children: [
              CenterBox(),
            */ /*  gapH12, // Spacer
              BottomContent(),*/ /*
            ],
          ),
        ],
      )*/
    );
  }
}

class CenterBox extends StatefulWidget {
  const CenterBox({super.key});

  @override
  State<CenterBox> createState() => _CenterBoxState();
}

class _CenterBoxState extends State<CenterBox>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    _tabController = TabController(vsync: this, length: 2);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    return GetBuilder<AuthController>(builder: (controller) {
      return Row(
        children: [
          Expanded(
              child: Container(
                  height: 600,
                  color: Color(0xffFFF0F0),
                  child: Column(
                    children: [
                      SvgPicture.asset('assets/icons/first_login.svg'),
                      SvgPicture.asset('assets/icons/main_login.svg'),
                      SvgPicture.asset('assets/icons/third_login.svg'),
                    ],
                  ))),
          AppContainer(
            width: 600,
            showShadow: false,
            padding: const EdgeInsets.all(20.0),
            /*child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TabBar(
                  controller: _tabController,
                  tabs: const [
                    Tab(text: 'Login'),
                    Tab(text: 'New user'),
                  ],
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 450),
                  // Constrain the height
                  child: TabBarView(
                    controller: _tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      SingleChildScrollView(
                        child: Obx(() => LoginWidget(
                              onLogin: (email, password) async {
                                await authController.login(email, password);
                              },
                              onForgotPassword: () {
                                context
                                    .goNamed(AppRoute.forgotPasswordPage.name);
                              },
                              showLoading: authController.isLoading.value,
                            )),
                      ),
                      SingleChildScrollView(
                        child: Obx(
                          () => SignupWidget(
                            onSignup:
                                (firstName, lastName, email, password) async {
                              bool result = await authController.signup(
                                  firstName, lastName, email, password);
                              if (result) {
                                _tabController?.animateTo(0);
                              }
                            },
                            showLoading: authController.isLoading.value,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),*/
            child: SingleChildScrollView(
              child: Obx(() => LoginWidget(
                    onLogin: (email, password) async {
                      await authController.login(email, password);
                    },
                    onForgotPassword: () {
                      context.goNamed(AppRoute.forgotPasswordPage.name);
                    },
                    showLoading: authController.isLoading.value,
                  )),
            ),
          ),
        ],
      );
    });
  }
}

class BottomContent extends StatelessWidget {
  const BottomContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      // color: Colors.blueAccent,
      // height: 200,
      child: Column(
        children: [
          AppText(
            'Powered by',
            textStyle: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: AppColors.txtSecondaryColor, fontSize: 10),
          ),
          gapH4,
          Image.asset(
            'assets/icons/umo_logo_bottom.png',
            height: 30,
            width: 100,
          ),
        ],
      ),
    );
  }
}
