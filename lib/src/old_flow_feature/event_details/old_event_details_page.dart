import 'dart:ui';

import 'package:components/common_widget/app_asset_image.dart';
import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_info_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/common_widget/common_drop_down.dart';
import 'package:components/common_widget/component/about_event_organisor_widget.dart';
import 'package:components/common_widget/component/event_detials_card.dart';
import 'package:components/common_widget/info_view.dart';
import 'package:components/common_widget/price_txt_widget.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/helper/clipboard_helper.dart';
import 'package:eventum_app/src/core/extension/format_price_extension.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/response_model/event_details_response_model.dart';
import 'package:eventum_app/src/core/helper/share_helper.dart';
import 'package:eventum_app/src/features/ticket_list/ticket_list_page.dart';
import 'package:eventum_app/src/old_flow_feature/accommodation/accommodation_page.dart';
import 'package:eventum_app/src/old_flow_feature/attandee_details/attendee_details_page.dart';
import 'package:eventum_app/src/old_flow_feature/checkout/checkout_page.dart';
import 'package:eventum_app/src/old_flow_feature/common_app_bar.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/old_flow_feature/model/ticket_item_model.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/shared_widget/share_widget.dart';
import 'package:eventum_app/src/utils/get_dropdown_item.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:styled_text/styled_text.dart';

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        // etc.
      };
}

class MainPage extends StatefulWidget {
  const MainPage({super.key, this.enable, this.privatePage});

  final String? enable;
  final bool? privatePage;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int appBarIndex = 0;

  int getAppBarIndex(int index) {
    return index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: CommonAppBar(
        appBar: AppBar(),
        index: appBarIndex,
        onLoginClick: (bool isLogin) {
          /* context.goNamed(AppRoute.speakerDashboardPage.name);
            return;*/
          // context.goNamed(AppRoute.createOrganizationPage.name);
          if (isLogin) {
            context.goNamed(AppRoute.dashboardPage.name);
          } else {
            context.goNamed(AppRoute.auth.name);
          }
        },
        onLeadingTap: () {
          LaunchUrlHelper.launch(Config.logoRedirectUrl);
        },
      ),
      body: GetBuilder<EventDetailsController>(builder: (controller) {
        return PageView(
          onPageChanged: (int index) {
            setState(() {
              appBarIndex = getAppBarIndex(index);
            });
          },
          controller: controller.pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            EventDetailsPage(
              enable: widget.enable,
              privatePage: widget.privatePage,
            ),
            const AttendeeDetailsPage(),
            // AccommodationPage(),
            CheckoutPage()
          ],
        );
      }),
    );
  }
}

class EventDetailsPage extends StatefulWidget {
  const EventDetailsPage({super.key, this.enable, this.privatePage});

  final String? enable;
  final bool? privatePage;

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  final List<EventDetailItem> items = [
    EventDetailItem(
        text: 'UMO Design Foundation',
        icon: const Icon(
          Icons.perm_contact_cal_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: 'www.umo.design',
        icon: const Icon(
          Icons.open_in_new_outlined,
          size: Sizes.p20,
        )),
  ];

  final List<EventDetailItem> confExpItems = [
    EventDetailItem(
        text: 'UiSER Innovations Pvt Ltd',
        icon: const Icon(
          Icons.perm_contact_cal_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: 'www.uiser.com',
        icon: const Icon(
          Icons.open_in_new_outlined,
          size: Sizes.p20,
          color: AppColors.primaryColor,
        ),
        onTap: () {
          LaunchUrlHelper.launch('https://www.uiser.com');
        }),
  ];

  final List<TicketItemModel> ticketList = [
    TicketItemModel(
        title: 'Super Early: All-Access Pass- 2 for 1',
        dayText:
            'You’ll get two UXINDIA 2025 tickets for the price of one, so you can bring a friend for free.\n18th, 19th and 20th of SEP',
        dayCount: 3,
        description: 'Grand conference, Keynotes, Talks and Workshops',
        price: '₹19,998',
        discount: '+ ₹3600',
        discountPercentage: '(18% GST)',
        finalDiscount: '58% off discount',
        finalPrice: '₹47996',
        extraInfo: ''),
    TicketItemModel(
      title: 'DXS Student Pass - Team of 3 to 5',
      dayText:
          'DXS participants get discounted  UXINDIA 2025 tickets for ₹5,499 each. How to participate in DXS24?\n17th and 18th of SEP',
      dayCount: 2,
      description: 'Workshops, Academic summit, Grand conference and Expo',
      price: '₹16,497',
      discount: '+ ₹2969',
      discountPercentage: '(18% GST)',
      extraInfo: '',
      finalDiscount: '31% off discount',
      finalPrice: '₹23997',
    ),
    TicketItemModel(
      title: 'Student Pass',
      dayText: '17th and 18th of SEP',
      dayCount: 2,
      description: 'Workshops, Academic summit, Grand conference and Expo',
      price: '₹7,999',
      discount: '+ ₹1440',
      discountPercentage: '(18% GST)',
      extraInfo: '',
      finalDiscount: '',
      finalPrice: '',
    ),
  ];

  final List<EventDetailItem> eventDetailsItems = [
    EventDetailItem(
        text: '18 - 20 SEP,  2025',
        icon: const Icon(
          Icons.calendar_today_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: '8.00 AM- 6.00 PM (IST)',
        icon: const Icon(
          Icons.access_time_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: 'Trident Hotel, Hyderabad, India',
        icon: const Icon(
          Icons.location_on_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: 'uxindia@umo.design',
        icon: const Icon(
          Icons.email_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: '+91-8096204373',
        icon: const Icon(
          Icons.phone_enabled_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        )),
    EventDetailItem(
        text: '2025.UX-INDIA.ORG',
        icon: const Icon(
          Icons.open_in_new_outlined,
          size: Sizes.p20,
        )),
  ];

  bool isDesktop = true;

  final eventDetailsController = Get.find<EventDetailsController>();

  @override
  void initState() {
    eventDetailsController.privatePage = widget.privatePage ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      body: GetBuilder<EventDetailsController>(builder: (getXController) {
        if (getXController.isLoading) {
          return const Center(child: CommonLoader());
        } else {
          return isDesktop
              ? ScrollConfiguration(
                  behavior: MyCustomScrollBehavior(),
                  child: ListView(
                    primary: true,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(Sizes.p16),
                        child: Center(
                          child: SizedBox(
                            width: 1200,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Container(
                                        clipBehavior: Clip.antiAlias,
                                        decoration: ShapeDecoration(
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        Sizes.p8))),
                                        // height: 240.sp,
                                        child: image(context),
                                      ),
                                      gapH24,
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: Sizes.p8,
                                          vertical: Sizes.p8,
                                        ),
                                        child: AppText(
                                          'SELECT YOUR TICKET',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                  color: AppColors
                                                      .txtSecondaryColor),
                                        ),
                                      ),
                                      gapH8,
                                      InfoView(
                                        leadingIcon: const Icon(
                                          Icons.info_outline,
                                          color: Colors.white,
                                          size: Sizes.p20,
                                        ),
                                        titleTxt: AppText(
                                          'Attention: To issue an invoice for your organization, please have your GST details ready.',
                                          textStyle: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'Roboto'),
                                        ),
                                        // trailing: const Icon(
                                        //   Icons.close,
                                        //   color: Colors.white,
                                        // ),
                                        bgColor: AppColors.infoIconColor,
                                      ),
                                      gapH24,
                                      about(),
                                      gapH24,
                                      aboutTxt(context),
                                      gapH48,
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 400,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: Sizes.p16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        eventInfo(context),
                                        gapH16,
                                        eventOrganisor(context),
                                        gapH16,
                                        conferenceExpBy(context),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              : ListView(
                  primary: true,
                  children: [
                    gapH16,
                    Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: Sizes.p16),
                        clipBehavior: Clip.antiAlias,
                        decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(Sizes.p8))),
                        //  height: 240.sp,
                        child: image(context)),
                    gapH16,
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Sizes.p8,
                              vertical: Sizes.p8,
                            ),
                            child: AppText(
                              'SELECT YOUR TICKET',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                      color: AppColors.txtSecondaryColor),
                            ),
                          ),
                          gapH8,
                          InfoView(
                            leadingIcon: const Icon(
                              Icons.info_outline,
                              color: Colors.white,
                              size: Sizes.p20,
                            ),
                            titleTxt: AppText(
                              'Attention: To issue an invoice for your organization, please have your GST details ready.',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Roboto'),
                            ),
                            // trailing: const Icon(
                            //   Icons.close,
                            //   color: Colors.white,
                            // ),
                            bgColor: AppColors.infoIconColor,
                          ),
                          gapH24,
                          about(),
                          gapH24,
                          eventInfo(context),
                          gapH16,
                          eventOrganisor(context),
                          gapH16,
                          conferenceExpBy(context),
                          gapH16,
                          aboutTxt(context),
                          gapH48,
                        ],
                      ),
                    ),
                  ],
                );
        }
      }),
    );
  }

  Widget image(BuildContext context) {
    return Stack(
      children: [
        AppAssetImage(
          name: Responsive.isMobile(context)
              ? 'assets/dummy/banner_mobile.png'
              : Responsive.isTablet(context)
                  ? 'assets/dummy/banner_tablet.png'
                  : 'assets/dummy/banner_desktop.png',
          boxFit: BoxFit.fill,
          width: double.maxFinite,
          //height: double.maxFinite,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            onTap: () => _shareDialog(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Sizes.p12, vertical: Sizes.p12),
              child: SvgPicture.asset('assets/icons/share.svg'),
            ),
          ),
        ),
      ],
    );
  }

  Widget eventInfo(BuildContext context) {
    DateTime startDateTime = eventDetailsController
            .eventDetailsResponseModel?.eventInfo.startDatetime ??
        DateTime.now();
    DateTime endDateTime = eventDetailsController
            .eventDetailsResponseModel?.eventInfo.endDatetime ??
        DateTime.now();
    String startEndStr =
        "${startDateTime.day} - ${endDateTime.day} ${DateFormat('MMM, yyyy').format(endDateTime)}";
    eventDetailsItems[0] = EventDetailItem(
        text: startEndStr,
        icon: const Icon(
          Icons.calendar_today_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        ));

    eventDetailsItems[3] = EventDetailItem(
        text: eventDetailsController
                .eventDetailsResponseModel?.eventInfo.contactEmail ??
            '',
        icon: const Icon(
          Icons.email_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        ));
    eventDetailsItems[4] = EventDetailItem(
        text: eventDetailsController
                .eventDetailsResponseModel?.eventInfo.contactNumber ??
            '',
        icon: const Icon(
          Icons.phone_enabled_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        ));
    eventDetailsItems[5] = EventDetailItem(
        text: eventDetailsController
                .eventDetailsResponseModel?.eventInfo.eventCustomUrl ??
            '',
        icon: const Icon(
          Icons.open_in_new_outlined,
          size: Sizes.p20,
          color: AppColors.primaryColor,
        ),
        onTap: () {
          LaunchUrlHelper.launch(
              'https://${eventDetailsController.eventDetailsResponseModel?.eventInfo.eventCustomUrl ?? ''}');
        });
    return EventDetailsCard(
      items: eventDetailsItems,
      title: eventDetailsController
              .eventDetailsResponseModel?.eventInfo.eventName ??
          'Event Details',
      onRegisterPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const TicketListPage()),
      ),
    );
  }

  Widget eventOrganisor(BuildContext context) {
    items[0] = EventDetailItem(
        text: eventDetailsController
                .eventDetailsResponseModel?.eventInfo.organizedBy ??
            '',
        icon: const Icon(
          Icons.perm_contact_cal_outlined,
          color: AppColors.txtSecondaryColor,
          size: Sizes.p20,
        ));
    items[1] = EventDetailItem(
        text: eventDetailsController
                .eventDetailsResponseModel?.eventInfo.eventWebsite ??
            '',
        icon: const Icon(
          Icons.open_in_new_outlined,
          size: Sizes.p20,
          color: AppColors.primaryColor,
        ),
        onTap: () {
          LaunchUrlHelper.launch(
              'https://${eventDetailsController.eventDetailsResponseModel?.eventInfo.eventCustomUrl ?? ''}');
        });
    return AboutEventOrganisorWidget(
      title: 'ORGANISED BY',
      items: items,
    );
  }

  Widget conferenceExpBy(BuildContext context) {
    return AboutEventOrganisorWidget(
      title: 'CONFERENCE EXPERIENCE BY',
      items: confExpItems,
    );
  }

  Widget about() {
    return ListView.separated(
      itemBuilder: (context, index) {
        Ticket? ticket = eventDetailsController
            .eventDetailsResponseModel?.eventPackageTickets[0].tickets[index];
        return item(
          context,
          ticket!,
          () {
            eventDetailsController.moveToNextPage(
                selectedTicket: ticket,
                addOns: eventDetailsController
                    .eventDetailsResponseModel?.eventPackageTickets[0].addOns);
          },
          (int dropdownValue) {
            eventDetailsController
                .eventDetailsResponseModel
                ?.eventPackageTickets[0]
                .tickets[index]
                .selectedTicketCount = dropdownValue;
            eventDetailsController.update();
          },
        );
      },
      separatorBuilder: (_, __) {
        Ticket? ticket = eventDetailsController
            .eventDetailsResponseModel?.eventPackageTickets[0].tickets[__];
        if (widget.enable?.isNotEmpty ?? false) {
          if (ticket!.ticketId != 32) {
            return const SizedBox.shrink();
          }
        } else {
          if (ticket!.ticketId == 32) {
            return const SizedBox.shrink();
          }
        }
        return gapH24;
      },
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      itemCount: eventDetailsController.eventDetailsResponseModel
              ?.eventPackageTickets[0].tickets.length ??
          0,
    );
  }

  Widget aboutTxt(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: Sizes.p8, vertical: Sizes.p8),
          child: AppText(
            'EVENT INFORMATION',
            textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.txtSecondaryColor,
                ),
          ),
        ),
        gapH8,
        const AppInfoContainer(
          title: 'About this event',
          description:
              'In 2025,UXINDIA will celebrate it\'s 21st year, completing it\'s transition from a design conference to a movement where visionaries, disruptors, and pioneers unite to explore the transformative power of design in business, technology, and society.\nThis year marks a milestone as we celebrate 25 years of UMO Design, the force behind UXINDIA. And with it, we embrace a bold new era- one where design and entrepreneurship converge to drive innovation, impact, and sustainable success.\n Under the theme “Design - A Way of Life | Entrepreneurship”, UXINDIA 2025 ignites the spark of Designpreneurship - empowering designers to think beyond aesthetics and embrace the mindset of creators, innovators, and changemakers. As AI reshapes industries and experiences evolve, this gathering will inspire attendees to build, disrupt, and redefine the future of design-led businesses.\n This is a call to action for designers, entrepreneurs, technologists, and thought leaders. A space where ideas take flight, collaborations are forged, and the next generation of design-driven businesses is born.\n',
        ),
        gapH8,
        venueTxt(context),
      ],
    );
  }

  Widget venueTxt(BuildContext context) {
    return AppContainer(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: AppText(
                  'Venue',
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
              ),
              AppTxtButton(
                title: 'Get directions',
                onPressed: () {
                  LaunchUrlHelper.launch('https://maps.app.goo.gl/wyiHzT4VwKHN7ftH6');
                },
                isRightIcon: true,
                icon: Icon(Icons.location_on),
                minimumSize: Size(100, 32),
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(Sizes.p8)
                ),
              ),
            ],
          ),
          Divider(),
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: Sizes.p16, vertical: Sizes.p8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'Trident Hotel Hyderabad',
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.txtSecondaryColor,
                      ),
                ),
                gapH8,
                AppText(
                  'Survey No.64, Hitech City Main Rd, near Cyber Towers, Jubilee Enclave, HITEC City, Hyderabad, Telangana 500081',
                  textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.txtSecondaryColor,
                      ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget item(BuildContext context, Ticket ticket, Function()? onProceed,
      Function(int dorpdownValue) updateDropdown) {
    if (widget.enable?.isNotEmpty ?? false) {
      if (ticket.ticketId != 32) {
        return const SizedBox.shrink();
      }
    } else {
      if (ticket.ticketId == 32) {
        return const SizedBox.shrink();
      }
    }

    return AppContainer(
      padding: const EdgeInsets.all(Sizes.p16),
      showShadow: false,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      ticket.ticketName,
                      textStyle:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.txtPrimaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                    ),
                    gapH8,
                    StyledText(
                      text: ticket.ticketDescription.replaceAll(
                          'How to participate in DXS24?',
                          '<link href="https://dxs.umo.design/register/">How to participate in DXS24?</link>'),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.txtPrimaryColor,
                          ),
                      tags: {
                        'link': StyledTextActionTag(
                          (String? text, Map<String?, String?> attrs) {
                            print(attrs);
                            final String? link = attrs['href'];
                            print(link);
                            LaunchUrlHelper.launch(link ?? '');
                          },
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    decoration: TextDecoration.underline,
                                    decorationColor: AppColors.errorColor,
                                    color: AppColors.errorColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                      },
                    ),
                    gapH4,
                    AppText(
                      ticket.subDescription,
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.infoColor,
                              ),
                    ),
                  ],
                ),
              ),
              CommonDayWidget(
                dayCount: eventDetailsController.getDaysToShow(ticket: ticket),
              )
            ],
          ),
          gapH24,
          Visibility(
            visible: isDesktop,
            replacement: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    gapW4,
                    Visibility(
                      visible: (!eventDetailsController.isSold(ticket)),
                      replacement: const SizedBox.shrink(),
                      child: PriceTxtWidget(
                        price: eventDetailsController
                            .getPriceToShow(ticket)
                            .formatPrice(),
                        abbr:
                            '+ ${eventDetailsController.getGstToShow(ticket).formatPrice()} (${ticket.gst}% GST)',
                      ),
                    ),
                    const Expanded(child: SizedBox.shrink()),
                    Visibility(
                      visible: (!eventDetailsController.isSold(ticket)),
                      child: CommonDropDownWidget(
                        items: ticket.dropDownValues.getDropDownItem(context),
                        value: ticket.selectedTicketCount,
                        onChanged: (int? value) {
                          if (value != null) {
                            updateDropdown(value);
                          }
                        },
                      ),
                    ),
                    gapW4,
                  ],
                ),
                gapH12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Visibility(
                      visible: ticket.discount != 0 &&
                          !eventDetailsController.isSold(ticket),
                      replacement: const SizedBox.shrink(),
                      child: Row(
                        children: [
                          AppText(
                            eventDetailsController
                                .getActualPriceToShow(ticket)
                                .formatPrice(),
                            textStyle: const TextStyle(
                                decoration: TextDecoration.lineThrough,
                                fontSize: 10,
                                fontWeight: FontWeight.w500),
                          ),
                          gapW8,
                          AppText(
                            '${eventDetailsController.getDiscountPercentageToShow(ticket).round()}% off discount',
                            textStyle: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: AppColors.success2Color),
                          ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: AppButton(
                        eventDetailsController.isSold(ticket)
                            ? 'Sold Out'
                            : 'Proceed',
                        onPressed: eventDetailsController.isSold(ticket)
                            ? null
                            : onProceed,
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: (!eventDetailsController.isSold(ticket) &&
                      ((ticket.ticketName.contains('Super Early') ||
                          (ticket.ticketName.contains('Early Bird')) ||
                          (ticket.ticketName.contains('FLASH SALE'))))),
                  child: Row(
                    children: [
                      TimeRemainingWidget(validTill: ticket.validTill),
                      gapW16,
                    ],
                  ),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Visibility(
                      visible: (!eventDetailsController.isSold(ticket)),
                      child: PriceTxtWidget(
                        price: eventDetailsController
                            .getPriceToShow(ticket)
                            .formatPrice(),
                        abbr:
                            '+ ${eventDetailsController.getGstToShow(ticket).formatPrice()} (${ticket.gst}% GST)',
                      ),
                    ),
                    const Expanded(child: SizedBox.shrink()),
                    Visibility(
                      visible: ((!eventDetailsController.isSold(ticket) &&
                          (ticket.ticketName.contains('Super Early') ||
                              ticket.ticketName.contains('Early Bird') ||
                              (ticket.ticketName.contains('FLASH SALE'))))),
                      child: Row(
                        children: [
                          TimeRemainingWidget(validTill: ticket.validTill),
                          gapW16,
                        ],
                      ),
                    ),
                    Visibility(
                      visible: (!eventDetailsController.isSold(ticket)),
                      child: CommonDropDownWidget<int>(
                        items: ticket.dropDownValues.getDropDownItem(context),
                        value: ticket.selectedTicketCount,
                        onChanged: (int? value) {
                          if (value != null) {
                            updateDropdown(value);
                          }
                        },
                      ),
                    ),
                    gapW16,
                    AppButton(
                      eventDetailsController.isSold(ticket)
                          ? 'Sold Out'
                          : 'Proceed',
                      onPressed: eventDetailsController.isSold(ticket)
                          ? null
                          : onProceed,
                    )
                  ],
                ),
                Visibility(
                  visible: ticket.discount != 0 &&
                      !eventDetailsController.isSold(ticket),
                  child: Row(
                    children: [
                      AppText(
                        eventDetailsController
                            .getActualPriceToShow(ticket)
                            .formatPrice(),
                        textStyle: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            fontSize: 10,
                            fontWeight: FontWeight.w500),
                      ),
                      gapW8,
                      AppText(
                        '${eventDetailsController.getDiscountPercentageToShow(ticket).round()}% off discount',
                        textStyle: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.success2Color),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  void _shareDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Sizes.p16),
            ),
            clipBehavior: Clip.antiAlias,
            backgroundColor: Colors.white,
            child: Container(
              width: 420,
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: Sizes.p16, vertical: Sizes.p8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: AppText(
                            'Share this event on',
                            textStyle: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(color: AppColors.txtPrimaryColor),
                          ),
                        ),
                        AppIconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  gapH16,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      gapW16,
                      ShareWidget(
                        assetName: 'assets/icons/linkdin.svg',
                        onTap: () {
                          ShareHelper().shareOnLinkedIn();
                        },
                      ),
                      gapW16,
                      ShareWidget(
                        assetName: 'assets/icons/twitter.svg',
                        onTap: () {
                          ShareHelper().shareOnTwitter();
                        },
                      ),
                      gapW16,
                      ShareWidget(
                        assetName: 'assets/icons/facebook.svg',
                        onTap: () {
                          ShareHelper().shareOnFacebook();
                        },
                      ),
                      /*gapW16,
                      ShareWidget(assetName: 'assets/icons/youtube.svg'),
                      gapW16,
                      ShareWidget(assetName: 'assets/icons/flickr.svg'),*/
                      gapW16,
                    ],
                  ),
                  gapH24,
                  Padding(
                    padding: const EdgeInsets.all(Sizes.p16),
                    child: AppTextField(
                      hintText: 'hintText',
                      labelText: 'Copy link',
                      controller: TextEditingController(
                        text: 'https://uxi25.goeventum.com/',
                      ),
                      suffixIcon: AppIconButton(
                        onPressed: () {
                          ClipboardHelper.copy('https://uxi25.goeventum.com/');
                        },
                        icon: const Icon(
                          Icons.content_copy_outlined,
                          color: AppColors.greyIconColor,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}

class TimeRemainingWidget extends StatelessWidget {
  final DateTime validTill;

  const TimeRemainingWidget({super.key, required this.validTill});

  String formatTimeRemaining(DateTime validTill) {
    print(validTill);
    final now = DateTime.now();
    final timeDiff = validTill.difference(now);
    print(timeDiff);
    if (timeDiff.inMinutes < 60) {
      return 'Closing in${timeDiff.inMinutes} minutes';
    } else if (timeDiff.inHours < 2) {
      return 'Closing in ${timeDiff.inHours} hour';
    }
    if (timeDiff.inHours <= 49) {
      return 'Closing in ${timeDiff.inHours} hours';
    } else if (timeDiff.inDays <= 3) {
      // return '';
      return 'Closing in ${timeDiff.inDays} days';
    } else {
      return '';
      return 'Closing on ${DateFormat('dd MMM, yyyy').format(validTill)}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppText(
      formatTimeRemaining(validTill),
      textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w400, color: AppColors.deepOrangeColor),
    );
  }
}
