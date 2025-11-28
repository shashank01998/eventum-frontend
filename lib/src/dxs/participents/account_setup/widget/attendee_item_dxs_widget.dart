import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_date_picket.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_icon_button.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:components/common_widget/app_txt_button.dart';
import 'package:country_picker/country_picker.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/event_details_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/event_details/controller/event_details_controller.dart';
import 'package:eventum_app/src/shared_widget/app_checkbox_styled.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class AttendeeItemDxsWidget extends StatefulWidget {
  const AttendeeItemDxsWidget({
    super.key,
    required this.title,
    this.attendeeDetails,
    required this.onSave,
  });

  final AttendeeDetails? attendeeDetails;
  final String title;
  final Function(AttendeeDetails) onSave;

  @override
  State<AttendeeItemDxsWidget> createState() => _AttendeeItemWidgetState();
}

class _AttendeeItemWidgetState extends State<AttendeeItemDxsWidget> {
  bool _isExpanded = true;
  PhoneNumber phoneNumber = PhoneNumber(isoCode: "IN",);
  final emailCtr = TextEditingController();
  final mobileNumberCtr = TextEditingController();
  final firstNameCtr = TextEditingController();
  final lastNameCtr = TextEditingController();
  final genderCtr = TextEditingController();
  final dobCtr = TextEditingController();
  final addressCtr = TextEditingController();
  final tShirtSizeCtr = TextEditingController();
  final organizationCtr = TextEditingController();
  final industryCtr = TextEditingController();
  final cityCtr = TextEditingController();
  final countryCtr = TextEditingController();
  var controller = Get.put(EventDetailsController());
  String? selectedGender,
      selectedExperience,
      selectedCountry,
      selectedTShirtSize,
      selectedIndustry;
  bool _isChecked = false, validated = false, networkingCheck = false;
  final formKey = GlobalKey<FormState>();
  List<String> industries = [
    'Student',
    'Academia',
    'Startup',
    'Design',
    'Technology and Software Development',
    'Information Technology (IT)',
    'Digital Marketing and Advertising',
    'E-commerce and Online Retail',
    'Media and Entertainment',
    'Education and E-learning',
    'Healthcare and Wellness',
    'Finance and Fintech',
    'Travel and Hospitality',
    'Automotive and Transportation',
    'Manufacturing and Industrial Design',
    'Government and Public Services',
    'Nonprofit and Social Impact',
    'Gaming and Gamification',
    'Fashion and Apparel',
    'Food and Beverage',
    'Real Estate and Property Management',
    'Sports and Fitness',
    'Consulting and Professional Services',
  ];

  List<String> countries = [
    'Afghanistan',
    'Albania',
    'Algeria',
    'Andorra',
    'Angola',
    'Antigua & Deps',
    'Argentina',
    'Armenia',
    'Australia',
    'Austria',
    'Azerbaijan',
    'Bahamas',
    'Bahrain',
    'Bangladesh',
    'Barbados',
    'Belarus',
    'Belgium',
    'Belize',
    'Benin',
    'Bhutan',
    'Bolivia',
    'Bosnia Herzegovina',
    'Botswana',
    'Brazil',
    'Brunei',
    'Bulgaria',
    'Burkina',
    'Burundi',
    'Cambodia',
    'Cameroon',
    'Canada',
    'Cape Verde',
    'Central African Rep',
    'Chad',
    'Chile',
    'China',
    'Colombia',
    'Comoros',
    'Congo',
    'Congo {Democratic Rep}',
    'Costa Rica',
    'Croatia',
    'Cuba',
    'Cyprus',
    'Czech Republic',
    'Denmark',
    'Djibouti',
    'Dominica',
    'Dominican Republic',
    'East Timor',
    'Ecuador',
    'Egypt',
    'El Salvador',
    'Equatorial Guinea',
    'Eritrea',
    'Estonia',
    'Eswatini',
    'Ethiopia',
    'Fiji',
    'Finland',
    'France',
    'Gabon',
    'Gambia',
    'Georgia',
    'Germany',
    'Ghana',
    'Greece',
    'Grenada',
    'Guatemala',
    'Guinea',
    'Guinea-Bissau',
    'Guyana',
    'Haiti',
    'Honduras',
    'Hungary',
    'Iceland',
    'India',
    'Indonesia',
    'Iran',
    'Iraq',
    'Ireland {Republic}',
    'Israel',
    'Italy',
    'Ivory Coast',
    'Jamaica',
    'Japan',
    'Jordan',
    'Kazakhstan',
    'Kenya',
    'Kiribati',
    'Korea North',
    'Korea South',
    'Kosovo',
    'Kuwait',
    'Kyrgyzstan',
    'Laos',
    'Latvia',
    'Lebanon',
    'Lesotho',
    'Liberia',
    'Libya',
    'Liechtenstein',
    'Lithuania',
    'Luxembourg',
    'Macedonia',
    'Madagascar',
    'Malawi',
    'Malaysia',
    'Maldives',
    'Mali',
    'Malta',
    'Marshall Islands',
    'Mauritania',
    'Mauritius',
    'Mexico',
    'Micronesia',
    'Moldova',
    'Monaco',
    'Mongolia',
    'Montenegro',
    'Morocco',
    'Mozambique',
    'Myanmar',
    'Namibia',
    'Nauru',
    'Nepal',
    'Netherlands',
    'New Zealand',
    'Nicaragua',
    'Niger',
    'Nigeria',
    'Norway',
    'Oman',
    'Pakistan',
    'Palau',
    'Palestine',
    'Panama',
    'Papua New Guinea',
    'Paraguay',
    'Peru',
    'Philippines',
    'Poland',
    'Portugal',
    'Qatar',
    'Romania',
    'Russian Federation',
    'Rwanda',
    'St Kitts & Nevis',
    'St Lucia',
    'Saint Vincent & the Grenadines',
    'Samoa',
    'San Marino',
    'Sao Tome & Principe',
    'Saudi Arabia',
    'Senegal',
    'Serbia',
    'Seychelles',
    'Sierra Leone',
    'Singapore',
    'Slovakia',
    'Slovenia',
    'Solomon Islands',
    'Somalia',
    'South Africa',
    'South Sudan',
    'Spain',
    'Sri Lanka',
    'Sudan',
    'Suriname',
    'Sweden',
    'Switzerland',
    'Syria',
    'Taiwan',
    'Tajikistan',
    'Tanzania',
    'Thailand',
    'Togo',
    'Tonga',
    'Trinidad & Tobago',
    'Tunisia',
    'Turkey',
    'Turkmenistan',
    'Tuvalu',
    'Uganda',
    'Ukraine',
    'United Arab Emirates',
    'United Kingdom',
    'United States',
    'Uruguay',
    'Uzbekistan',
    'Vanuatu',
    'Vatican City',
    'Venezuela',
    'Vietnam',
    'Yemen',
    'Zambia',
    'Zimbabwe',
  ];

  final expansionController = ExpansionTileController();

  bool get isChecked => _isChecked;

  set isChecked(bool value) {
    setState(() {
      _isChecked = value;
    });
  }

  @override
  void initState() {
    setData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = Responsive.isDesktop(context);
    return AppContainer(
      padding: EdgeInsets.zero,
      showShadow: false,
      bgColor: const Color(0xFFF6F6F7),
      child: ExpansionTile(
        controller: expansionController,
        initiallyExpanded: _isExpanded,
        title: Row(
          children: [
            AppContainer(
              bgColor: AppColors.bgGreyColor,
              padding: EdgeInsets.zero,
              showShadow: false,
              width: 82,
              height: 72,
              child: Image.asset('assets/dummy/guy_in_a_sweatshirt.png'),
            ),
            gapW12,
            Expanded(
              child: AppText(
                widget.title,
                textStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.txtPrimaryColor,
                    ),
              ),
            ),
          ],
        ),
        trailing: AnimatedRotation(
          turns: _isExpanded ? .5 : 0,
          duration: const Duration(milliseconds: 300),
          child: const Icon(
            Icons.arrow_drop_down,
            color: AppColors.activeColor,
          ),
        ),
        tilePadding: const EdgeInsets.symmetric(
          horizontal: Sizes.p16,
          vertical: 0,
        ),
        onExpansionChanged: (value) {
          setState(() {
            _isExpanded = value;
          });
        },
        shape: const Border(),
        children: [
          const Divider(),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? Sizes.p8 : Sizes.p8,
              vertical: Sizes.p8,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: Sizes.p12,
                        bottom: Sizes.p16,
                      ),
                      child: AppText(
                        'Personal details',
                        textStyle:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Email address',
                          hintText: 'your@email.com',
                          controller: emailCtr,
                          validator: (value) => controller.validateEmail(value),
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      Expanded(
                          child: InternationalPhoneNumberInput(
                        onInputChanged: (PhoneNumber number) {
                          print(number.phoneNumber);
                          phoneNumber = number;
                        },
                        onInputValidated: (bool value) {
                          print(value);
                        },
                        selectorConfig: const SelectorConfig(
                            selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                            showFlags: false,
                            leadingPadding: 0,
                            trailingSpace: false,
                            setSelectorButtonAsPrefixIcon: true),
                        textFieldController: mobileNumberCtr,
                        textStyle: Theme.of(context).textTheme.bodySmall,
                        ignoreBlank: false,
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        selectorTextStyle:
                            Theme.of(context).textTheme.bodySmall,
                        formatInput: true,
                        initialValue: phoneNumber,
                        keyboardType: const TextInputType.numberWithOptions(
                            signed: true, decimal: true),
                        // inputBorder: OutlineInputBorder(),
                        onSaved: (PhoneNumber number) {
                          print('On Saved: $number');
                        },
                        inputBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              width: 10,
                              color: Colors.red,
                            ),
                            borderRadius: BorderRadius.circular(Sizes.p8)),
                        inputDecoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  width: 0.01,
                                  color: AppColors.borderColor,
                                ),
                                borderRadius: BorderRadius.circular(Sizes.p8)),
                            hintText: '000-000-0000',
                            labelText: 'Mobile number',
                            hintStyle: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.txtSecondaryColor,
                                ),
                            labelStyle:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.txtSecondaryColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                            isDense: true,
                            floatingLabelBehavior:
                                FloatingLabelBehavior.always),
                      )
                          /*AppTextFormField(
                          labelText: 'Mobile number',
                          hintText: '000-000-0000',
                          controller: mobileNumberCtr,
                          keyboardType: TextInputType.phone,
                          // autocorrect: false,
                          inputFormatters: [
                            PhoneInputFormatter(
                              defaultCountryCode: 'IN',
                            )
                            // MaskedInputFormater('(###) ###-####')
                          ],
                          validator: (value) =>
                              controller.validatePhoneNumber(value),
                        ),*/
                          ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'First name',
                          hintText: 'Enter name',
                          controller: firstNameCtr,
                          validator: (value) =>
                              controller.validateFirstName(value),
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Last name',
                          hintText: 'Enter name',
                          controller: lastNameCtr,
                          validator: (value) =>
                              controller.validateLastName(value),
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppDropdownInput<String>(
                          labelText: 'Gender',
                          hintText: 'Gender',
                          getLabel: (value) => value,
                          value: selectedGender,
                          onChanged: (String? value) {
                            setState(() {
                              selectedGender = value ?? '';
                            });
                          },
                          validator: (value) =>
                              controller.validateGender(value),
                          options: const ['Male', 'Female', 'Other'],
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      Expanded(
                        child: AppDatePicker(
                          labelText: 'Date of birth (Optional)',
                          hintText: 'DD/MM/YYYY',
                          controller: dobCtr,
                          firstDate: DateTime.now().subtract(
                            const Duration(days: 36500),
                          ),
                          lastDate: DateTime.now(),
                          // validator: (value) => controller.validateDate(value),
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'City',
                          hintText: 'Enter city',
                          controller: cityCtr,
                          validator: (value) => controller.validateCity(value),
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Country',
                          readOnly: true,
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              onSelect: (onSelectedCountry) {
                                countryCtr.text = onSelectedCountry.name;
                              },
                              showPhoneCode: false,
                            );
                          },
                          hintText: 'Select',
                          controller: countryCtr,
                          validator: (value) =>
                              controller.validateCountry(value),
                        ),
                      ),
                      // Expanded(
                      //   child: AppDropdownInput<String>(
                      //     labelText: 'Country',
                      //     hintText: 'Select',
                      //     getLabel: (value) => value,
                      //     value: selectedCountry,
                      //     onChanged: (String? value) {
                      //       setState(() {
                      //         selectedCountry = value ?? '';
                      //       });
                      //     },
                      //     validator: (value) =>
                      //         controller.validateCountry(value),
                      //     options: countries,
                      //   ),
                      // ),
                    ],
                  ),
                  gapH24,
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdownInput<String>(
                          labelText: 'T-Shirt Size',
                          hintText: 'Select',
                          getLabel: (value) => value,
                          value: selectedTShirtSize,
                          onChanged: (String? value) {
                            setState(() {
                              selectedTShirtSize = value ?? '';
                            });
                          },
                          validator: (value) =>
                              controller.validateTShirtSize(value),
                          options: const [
                            'XS',
                            'S',
                            'M',
                            'L',
                            'XL',
                            'XXL',
                            'XXXL'
                          ],
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      const Expanded(
                        child: SizedBox.shrink(),
                      )
                    ],
                  ),
                  gapH24,
                  Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: Sizes.p12,
                        bottom: Sizes.p16,
                      ),
                      child: AppText(
                        'Professional details',
                        textStyle:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ),
                  ),
                  AppTextFormField(
                    labelText: 'Organization',
                    hintText: 'Enter here',
                    controller: organizationCtr,
                    validator: (value) =>
                        controller.validateOrganization(value),
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppDropdownInput<String>(
                          labelText: 'Industry (Optional)',
                          hintText: 'Select',
                          getLabel: (value) => value,
                          value: selectedIndustry,
                          onChanged: (String? value) {
                            setState(() {
                              selectedIndustry = value ?? '';
                            });
                          },
                          options: industries,
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      Expanded(
                        child: AppDropdownInput<String>(
                          labelText: 'Years of experience',
                          hintText: 'Select',
                          getLabel: (value) => value,
                          value: selectedExperience,
                          onChanged: (String? value) {
                            setState(() {
                              selectedExperience = value ?? '';
                            });
                          },
                          validator: (value) =>
                              controller.validateExperience(value),
                          options: const [
                            'Student',
                            '0-2',
                            '3-5',
                            '5-10',
                            '10-15',
                            '15-20',
                            '20 and above'
                          ],
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  AppContainer(
                    showShadow: false,
                    child: Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(200),
                            color: const Color(0xFFAFECEE),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Image.asset(
                              'assets/dummy/guy_in_a_sweatshirt.png'),
                        ),
                        gapW16,
                        AppButton(
                          'Add photo',
                          onPressed: () {},
                          backgroundColor: AppColors.txtDisabledColor,
                          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppColors.txtPrimaryColor
                          ),
                        ),
                        gapW16,
                        AppIconButton(
                          icon: const Icon(
                            Icons.info_outline,
                            color: AppColors.secondaryColor,
                          ),
                          onPressed: () {},
                        )
                      ],
                    ),
                  ),
                  gapH24,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Switch(
                        value: false,
                        onChanged: (value) {},
                      ),
                      AppText(
                        'I am the primary contact for the team',
                        textStyle:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ],
                  ),
                  gapH24,
                  // const Divider(),
                  //  gapH24,
                  // Align(
                  //   alignment: Alignment.topLeft,
                  //   child: Padding(
                  //     padding: const EdgeInsets.only(
                  //       left: Sizes.p12,
                  //       bottom: Sizes.p16,
                  //     ),
                  //     child: AppText(
                  //       'You might also like',
                  //       textStyle:
                  //           Theme.of(context).textTheme.bodyLarge?.copyWith(
                  //                 color: AppColors.txtPrimaryColor,
                  //               ),
                  //     ),
                  //   ),
                  // ),
                  //gapH24,
                  networkDinnerBox(context),
                  gapH24,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      /*  AppTxtButton(
                        title: 'Remove',
                        onPressed: () {},
                        isRightIcon: true,
                        icon: const Icon(
                          Icons.remove_circle_outline_outlined,
                          color: AppColors.errorColor,
                          size: Sizes.p20,
                        ),
                        textStyle: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.errorColor),
                      ),*/
                      AppTxtButton(
                        title: 'Save',
                        onPressed: () => validate(),
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.txtPrimaryColor,
                                ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    ).paddingOnly(bottom: Sizes.p24);
  }

  Widget networkDinnerBox(BuildContext context) {
    return Container();
    // return Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     AppContainer(
    //       showShadow: false,
    //       padding: EdgeInsets.zero,
    //       child: Column(
    //         children: [
    //           Row(
    //             crossAxisAlignment: CrossAxisAlignment.start,
    //             children: [
    //               Checkbox(
    //                 value: networkingCheck,
    //                 onChanged: (value) {
    //                   setState(() {
    //                     networkingCheck = value ?? false;
    //                   });
    //                 },
    //               ),
    //               gapW8,
    //               Expanded(
    //                   child: Column(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: [
    //                   AppText(
    //                     'Networking dinner',
    //                     textStyle:
    //                         Theme.of(context).textTheme.bodySmall?.copyWith(
    //                               color: AppColors.txtPrimaryColor,
    //                             ),
    //                   ),
    //                   gapH4,
    //                   AppText(
    //                     'Gain access to an exclusive dinner party dedicated for networking on the 18th of SEP.',
    //                     textStyle:
    //                         Theme.of(context).textTheme.bodySmall?.copyWith(
    //                               color: AppColors.txtSecondaryColor,
    //                             ),
    //                   ),
    //                   gapH8,
    //                   const PriceTxtWidget(
    //                     price: '₹4,799',
    //                     abbr: ' +₹ 864 (18% GST)',
    //                   ),
    //                 ],
    //               )),
    //               gapW12,
    //               const AppContainer(
    //                 padding: EdgeInsets.zero,
    //                 child: Center(
    //                     child: Icon(
    //                   Icons.dining_outlined,
    //                   size: 20,
    //                 )),
    //                 height: 40,
    //                 width: 40,
    //                 bgColor: AppColors.dayBgGreyColor,
    //                 showShadow: false,
    //               ),
    //             ],
    //           ),
    //           gapH12,
    //         ],
    //       ),
    //     ),
    //   ],
    // );
  }

  void validate() {
    if (formKey.currentState?.validate() ?? false) {
      if (isChecked) {
        widget.onSave(AttendeeDetails(
          emailCtr.text.trim(),
          phoneNumber,
          firstNameCtr.text.trim(),
          lastNameCtr.text.trim(),
          selectedGender ?? '',
          dobCtr.text.trim(),
          addressCtr.text.trim(),
          selectedTShirtSize ?? '',
          organizationCtr.text.trim(),
          selectedIndustry ?? '',
          isChecked,
          selectedExperience ?? '',
          true,
          networkingCheck,
          cityCtr.text.trim(),
          countryCtr.text.trim(),
          [],
        ));
        setState(() {
          expansionController.collapse();
          _isExpanded = false;
          validated = true;
        });
      } else {
        SnackBarHelper().showSnackBar('Please accept the terms & condition.');
      }
    }
  }

  void setData() {
    phoneNumber = widget.attendeeDetails?.mobileNumber??PhoneNumber(isoCode: "IN",);
    emailCtr.text = widget.attendeeDetails?.email ?? '';
    //mobileNumberCtr.text = widget.attendeeDetails?.mobileNumber ?? '';
    firstNameCtr.text = widget.attendeeDetails?.firstName ?? '';
    lastNameCtr.text = widget.attendeeDetails?.lastName ?? '';
    selectedGender = widget.attendeeDetails?.gender;
    dobCtr.text = widget.attendeeDetails?.dob ?? '';
    addressCtr.text = widget.attendeeDetails?.address ?? '';
    selectedTShirtSize = widget.attendeeDetails?.tShirtSize;
    selectedExperience = widget.attendeeDetails?.yearsOfExperience;
    organizationCtr.text = widget.attendeeDetails?.organization ?? '';
    industryCtr.text = widget.attendeeDetails?.industry ?? '';
    validated = widget.attendeeDetails?.validated ?? false;
    networkingCheck = widget.attendeeDetails?.networkingCheck ?? false;
    countryCtr.text = widget.attendeeDetails?.country ?? '';
    cityCtr.text = widget.attendeeDetails?.city ?? '';
    selectedIndustry = (widget.attendeeDetails?.industry.isEmpty ?? true)
        ? null
        : widget.attendeeDetails?.industry;
    isChecked = widget.attendeeDetails?.checkMark ?? false;

    setState(() {});
  }
}
