import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/response_model/registration_dashboard_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/dashboard_admin/desk_admin/widget/ticket_card_widget.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:styled_text/styled_text.dart';

class AttendeeDetailsDialog extends StatelessWidget {
  const AttendeeDetailsDialog({super.key, required this.item});

  final Registration item;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: MediaQuery.of(context).size.height * 0.92,
      //width: 500,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: const BoxDecoration(
              boxShadow: [
                BoxShadow(
                  offset: Offset(1, 1),
                  blurRadius: 4,
                  color: Colors.black12,
                )
              ],
              color: Colors.white,
            ),
            child: Row(
              children: [
                const AppText('Attendee details'),
                const Expanded(child: SizedBox.shrink()),
                AppTxtButton(
                  title: 'Edit',
                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 18,
                    color: AppColors.txtPrimaryColor,
                  ),
                  isLeftIcon: true,
                  onPressed: () {},
                  textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontSize: 13,
                        color: AppColors.txtPrimaryColor,
                      ),
                ),
                AppIconButton(
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.txtPrimaryColor,
                    size: 18,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                )
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TicketDetailsWidget(item: item),
                  gapH24,
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(Sizes.p16),
                    child: OtherDetailsWidget(
                      title: 'Personal details',
                      list: [
                        {'title': 'Email address', 'value': item.email ?? ''},
                        {
                          'title': 'Mobile number',
                          'value': item.phoneNumber ?? ''
                        },
                        {
                          'title': 'Gender',
                          'value': item.gender == 1
                              ? 'Male'
                              : item.gender == 2
                                  ? 'Female'
                                  : 'Others'
                        },
                        {'title': 'Country', 'value': item.country ?? ''},
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(Sizes.p16),
                    child: OtherDetailsWidget(
                      title: 'Professional details',
                      list: [
                        {'title': 'Organization', 'value': item.orgName ?? ''},
                        const {'title': 'Industry', 'value': 'Design'},
                        {
                          'title': 'Years of experience',
                          'value': item.yearsOfExperience ?? ''
                        },
                      ],
                    ),
                  ),
                  Visibility(
                    visible: item.billforOrganization == 'Yes',
                    child: Padding(
                      padding: const EdgeInsets.all(Sizes.p16),
                      child: OtherDetailsWidget(
                        title: 'GST details',
                        showEdit: true,
                        list: [
                          {
                            'title': 'Organization name',
                            'value': item.billOrganizationName ?? ''
                          },
                          {
                            'title': 'GST number',
                            'value': item.gStNumber ?? ''
                          },
                          {
                            'title': 'Organization address',
                            'value': item.address ?? ''
                          },
                        ],
                      ),
                    ),
                  ),
                  gapH12,
                  Align(
                    alignment: Alignment.center,
                    child: AppButton(
                      'Generate invoice and share',
                      onPressed: () {},
                      minimumSize: const Size(110, 40),
                    ),
                  ),
                  gapH64,
                  const Divider(),
                  ExpansionTile(
                    title: const AppText('Payment details'),
                    children: [
                      InvoiceDetailsWidget(
                        item: item,
                      )
                    ],
                    shape: const Border(),
                  ),
                  const Divider(),
                  gapH64,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InvoiceDetailsWidget extends StatelessWidget {
  final Registration item;

  const InvoiceDetailsWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    TextStyle? titleStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: AppColors.fuschia100,
        );
    TextStyle? rowTextStyle = Theme.of(context)
        .textTheme
        .labelLarge
        ?.copyWith(color: AppColors.txtPrimaryColor, fontSize: 12);
    /*return InkWell(onTap: (){
      LaunchUrlHelper.launch(
          '${Config.websiteUrl.replaceAll("#", "")}download/UXI_${item.ticketCode ?? ''}_TICKET.pdf.pdf');
    },child: AppText('link'));*/
    return Padding(
      padding: const EdgeInsets.all(Sizes.p16),
      child: Column(
        children: [
          const Divider(),
          gapH8,
          InvoiceRow(
            title: 'DETAILS',
            amount: 'AMOUNT',
            price: 'PRICE',
            quantity: 'QUANTITY',
            titleStyle: titleStyle,
            amountStyle: titleStyle,
            priceStyle: titleStyle,
            quantityStyle: titleStyle,
          ),
          gapH8,
          const Divider(),
          gapH12,
          InvoiceRow(
            title: item.ticketName ?? '',
            amount: '₹${item.amount}',
            price: '₹${item.amount}',
            quantity: '2',
            titleStyle: rowTextStyle,
            amountStyle: rowTextStyle,
            priceStyle: rowTextStyle,
            quantityStyle: rowTextStyle,
          ),
          gapH12,
          Visibility(
            visible: item.addOnId != null,
            child: InvoiceRow(
              title: 'Networking Dinner',
              amount: ' ₹9,598.00',
              price: ' ₹4,799.00',
              quantity: '2',
              titleStyle: rowTextStyle,
              amountStyle: rowTextStyle,
              priceStyle: rowTextStyle,
              quantityStyle: rowTextStyle,
            ),
          ),
          gapH12,
          InvoiceRow(
            title: ' Accommodation',
            amount: ' ₹9,598.00',
            price: ' ₹4,799.00',
            quantity: '2',
            titleStyle: rowTextStyle,
            amountStyle: rowTextStyle,
            priceStyle: rowTextStyle,
            quantityStyle: rowTextStyle,
          ),
          gapH12,
          Visibility(
            visible: item.couponCode != null,
            child: InvoiceRow(
              title: 'DISCOUNT (${item.couponCode})',
              amount: ' ₹9,598.00',
              price: ' ₹4,799.00',
              quantity: '2',
              titleStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.fuschia100,
                    fontSize: 12,
                  ),
              amountStyle: rowTextStyle,
              priceStyle: rowTextStyle,
              quantityStyle: rowTextStyle,
            ),
          ),
          gapH12,
          const Divider(),
          gapH12,
          RowTitleValueWidget(
            title: 'SUB TOTAL',
            value: '₹45,597.00',
            titleStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.fuschia100,
                  fontSize: 12,
                ),
            valueStyle: rowTextStyle,
          ),
          gapH12,
          const Divider(),
          gapH12,
          RowTitleValueWidget(
            title: 'IGST (18%)',
            value: '₹8,207.46',
            titleStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.fuschia100,
                  fontSize: 12,
                ),
            valueStyle: rowTextStyle,
          ),
          gapH12,
          RowTitleValueWidget(
            title: 'GATEWAY FEE',
            value: '₹2,152.17',
            titleStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.fuschia100,
                  fontSize: 12,
                ),
            valueStyle: rowTextStyle,
          ),
          gapH12,
          const Divider(),
          gapH12,
          RowTitleValueWidget(
            title: 'TOTAL AMOUNT',
            value: '₹55,956.63',
            titleStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.fuschia100,
                  fontSize: 12,
                ),
            valueStyle: rowTextStyle,
          ),
          gapH8,
        ],
      ),
    );
  }
}

class InvoiceRow extends StatelessWidget {
  final String title;
  final String price;
  final String quantity;
  final String amount;

  final TextStyle? titleStyle, priceStyle, quantityStyle, amountStyle;

  const InvoiceRow({
    super.key,
    required this.title,
    required this.price,
    required this.quantity,
    required this.amount,
    this.titleStyle,
    this.priceStyle,
    this.quantityStyle,
    this.amountStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: AppText(
            title,
            textStyle: titleStyle,
          ),
        ),
        gapW4,
        Expanded(
          flex: 2,
          child: Center(
            child: AppText(
              price,
              textStyle: priceStyle,
            ),
          ),
        ),
        gapW8,
        Expanded(
          flex: 2,
          child: Center(
            child: AppText(
              quantity,
              textStyle: quantityStyle,
            ),
          ),
        ),
        gapW8,
        Expanded(
          flex: 2,
          child: AppText(
            amount,
            textStyle: amountStyle,
          ),
        ),
      ],
    );
  }
}

class TicketDetailsWidget extends StatelessWidget {
  final Registration item;

  const TicketDetailsWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Sizes.p16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleValueWidget(
                    title: 'Booking Id',
                    value: item.bookingUniqueCode ?? '',
                  ),
                  gapH16,
                  TitleValueWidget(
                    title: 'Participant',
                    value: '${item.firstName ?? ''} ${item.lastName ?? ''}',
                  ),
                ],
              )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  QrImageView(
                    data:
                        '${Config.websiteUrl}/generateticket/${item.ticketCode ?? ''}',
                    size: 65.0,
                    backgroundColor: Colors.white,
                  ),
                  gapH4,
                  TitleValueWidget(
                    title: 'Ticket No:',
                    value: item.ticketCode ?? '',
                    crossAxisAlignment: CrossAxisAlignment.center,
                  ),
                ],
              )
            ],
          ),
          gapH32,
          Row(
            children: [
              AssetIconWithLabel(
                icon: 'assets/icons/networking_dinner.png',
                label: item.addOnId != null ? 'Admit' : 'N/A',
              ),
              gapW32,
              AssetIconWithLabel(
                icon: 'assets/icons/tshirt.png',
                label: item.tShirtSize ?? 'N/A',
              ),
              gapW32,
              /*AssetIconWithLabel(
                icon: 'assets/icons/bed.png',
                label: 'Single',
              ),*/
              const Expanded(child: SizedBox.shrink()),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonDayWidget(
                      dayCount: getDaysToShow(
                    item.startDate ?? DateTime.now(),
                    item.endDate ?? DateTime.now(),
                  )),
                  AppText(item.eventDates ?? '')
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  int getDaysToShow(DateTime start, DateTime end) {
    return _daysBetweenDates(start, end);
  }

  int _daysBetweenDates(DateTime startDate, DateTime endDate) {
    // Calculate the difference between the two dates
    Duration difference = endDate.difference(startDate);
    // Return the number of days (absolute value)
    return difference.inDays + 1;
  }
}

class OtherDetailsWidget extends StatelessWidget {
  final String title;
  final List<Map<String, String>> list;
  final bool showEdit;

  const OtherDetailsWidget({
    super.key,
    required this.title,
    required this.list,
    this.showEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText(
              title,
              textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.txtPrimaryColor,
                  ),
            ),
            gapW8,
            Visibility(
              visible: showEdit,
              child: AppTxtButton(
                title: 'Edit',
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: AppColors.txtPrimaryColor,
                ),
                isLeftIcon: true,
                minimumSize: const Size(90, 30),
                onPressed: () {},
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
            ),
          ],
        ),
        gapH12,
        ListView.separated(
          shrinkWrap: true,
          physics: const ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            return RowTitleValueWidget(
              title: list[index]['title'] ?? '',
              value: list[index]['value'] ?? '',
            );
          },
          separatorBuilder: (_, __) => gapH12,
          itemCount: list.length,
        ),
      ],
    );
  }
}

class RowTitleValueWidget extends StatelessWidget {
  final String title;
  final String value;
  final TextStyle? titleStyle;
  final TextStyle? valueStyle;

  const RowTitleValueWidget({
    super.key,
    required this.title,
    required this.value,
    this.titleStyle,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText(
          title,
          textStyle: titleStyle ??
              Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: AppColors.txtSecondaryColor, fontSize: 12),
        ),
        AppText(
          value,
          textStyle: valueStyle ??
              Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.txtSecondaryColor,
                  ),
        ),
      ],
    );
  }
}

class TitleValueWidget extends StatelessWidget {
  final String title;
  final String value;
  final CrossAxisAlignment crossAxisAlignment;

  const TitleValueWidget({
    Key? key,
    required this.title,
    required this.value,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        AppText(
          title,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        gapH4,
        AppText(
          value,
          textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
      ],
    );
  }
}
