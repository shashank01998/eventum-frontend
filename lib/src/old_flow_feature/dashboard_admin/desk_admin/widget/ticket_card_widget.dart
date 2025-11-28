import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:components/theme/app_colors.dart';
import 'package:eventum_app/src/shared_widget/common_day_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TickerCardWidget extends StatelessWidget {
  final String name;
  final String location;
  final String days;
  final String dates;
  final String ticketNumber;
  final String size;

  const TickerCardWidget({
    super.key,
    required this.name,
    required this.location,
    required this.days,
    required this.dates,
    required this.ticketNumber,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      child: Card(
        color: Colors.white,
        surfaceTintColor: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Sizes.p16)),
        child: Padding(
          padding: const EdgeInsets.all(Sizes.p16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  NameLocationWidget(name: name, location: location),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const CommonDayWidget(dayCount: 2),
                      gapH4,
                      AppText(
                        '17 & 18 of SEP',
                        textStyle:
                            Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                  fontSize: 12,
                                ),
                      )
                    ],
                  ),
                ],
              ),
              gapH4,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const IconWithLabel(
                    icon: Icons.event_seat,
                    label: 'Admit',
                  ),
                  const SizedBox(width: 16),
                  IconWithLabel(
                    icon: Icons.person,
                    label: size,
                  ),
                  const SizedBox(width: 16),
                  TicketNumber(ticketNumber: ticketNumber),
                  const SizedBox(width: 16),
                  const CheckInButton(),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class NameLocationWidget extends StatelessWidget {
  final String name;
  final String location;

  const NameLocationWidget({
    Key? key,
    required this.name,
    required this.location,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          name,
          textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.txtPrimaryColor,
              ),
        ),
        AppText(
          location,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.txtSecondaryColor,
                fontSize: 12,
              ),
        ),
      ],
    );
  }
}

class AssetIconWithLabel extends StatelessWidget {
  final String icon;
  final String label;

  const AssetIconWithLabel({
    Key? key,
    required this.icon,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(icon, width: 40,height: 40,),
        AppText(
          label,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.txtSecondaryColor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class IconWithLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconWithLabel({
    Key? key,
    required this.icon,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 32),
        AppText(
          label,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.txtSecondaryColor,
                fontSize: 12,
              ),
        ),
      ],
    );
  }
}

class TicketNumber extends StatelessWidget {
  final String ticketNumber;

  const TicketNumber({
    Key? key,
    required this.ticketNumber,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AppText(
          'Ticket No:',
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.txtPrimaryColor,
                fontSize: 12,
              ),
        ),
        AppText(
          ticketNumber,
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: AppColors.txtSecondaryColor,
                fontSize: 12,
              ),
        ),
      ],
    );
  }
}

class CheckInButton extends StatelessWidget {
  const CheckInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      'Check-in',
      onPressed: () {},
      minimumSize: const Size(95, 40),
    );
  }
}
