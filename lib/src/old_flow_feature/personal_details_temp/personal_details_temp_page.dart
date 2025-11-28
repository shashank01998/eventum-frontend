import 'dart:convert';

import 'package:components/common_widget/app_button.dart';
import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_drop_down_field.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/common_widget/app_text_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:eventum_app/src/config/config.dart';
import 'package:eventum_app/src/constant/app_sizes.dart';
import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/core/helper/launch_url_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/get_my_details_response_model.dart';
import 'package:eventum_app/src/old_flow_feature/common_app_bar.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:eventum_app/src/shared_widget/app_checkbox_styled.dart';
import 'package:eventum_app/src/shared_widget/common_loader.dart';
import 'package:eventum_app/src/utils/responsive.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';

class PersonalDetailsPage extends StatefulWidget {
  const PersonalDetailsPage({super.key, required this.token});

  final String token;

  @override
  State<PersonalDetailsPage> createState() => _PersonalDetailsPageState();
}

class _PersonalDetailsPageState extends State<PersonalDetailsPage> {
  GetMyDetailsModel? getMyDetails;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getData(widget.token);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgGreyColor,
      appBar: CommonAppBar(
        appBar: AppBar(),
        index: 0,
        showIndicator: false,
        onLoginClick: (bool isLogin) {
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
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.all(Sizes.p16),
            child: SizedBox(
              width: 600,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    'ATTENDEE DETAILS',
                    textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.txtSecondaryColor,
                        ),
                  ),
                  gapH12,
                  Visibility(
                    visible: !isLoading,
                    replacement: const Center(child: CommonLoader()),
                    child: AttendeeItemWidget(
                      title: 'Personal details',
                      email: getMyDetails?.emailId ?? '',
                      firstName: getMyDetails?.firstName ?? '',
                      onSave: (Map<String, dynamic> data) {
                        saveData(data);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void saveData(Map<String, dynamic> data) async {
    final apiServices = Get.put(ApiServices());
    setState(() {
      isLoading = true;
    });
    String result =
        await apiServices.updateAttendeeDetails(jsonEncode(data), widget.token);
    setState(() {
      isLoading = false;
    });
    if (result.contains('200')) {
      context.pushReplacementNamed(AppRoute.auth.name);
      SnackBarHelper().showSnackBar('All details updated.');
    } else {
      SnackBarHelper()
          .showSnackBar('Something went wrong, Contact support please.');
    }
  }

  void getData(String token) async {
    final apiServices = Get.put(ApiServices());
    setState(() {
      isLoading = true;
    });
    getMyDetails = await apiServices.getMyDetails(token);
    setState(() {
      isLoading = false;
    });
  }
}

class AttendeeItemWidget extends StatefulWidget {
  const AttendeeItemWidget({
    super.key,
    required this.title,
    required this.onSave,
    required this.email,
    required this.firstName,
  });

  final String email, firstName;
  final String title;
  final Function(Map<String, dynamic>) onSave;

  @override
  State<AttendeeItemWidget> createState() => _AttendeeItemWidgetState();
}

class _AttendeeItemWidgetState extends State<AttendeeItemWidget> {
  bool _isExpanded = true;
  String phoneNumber = '';
  final emailCtr = TextEditingController();
  final firstNameCtr = TextEditingController();
  final lastNameCtr = TextEditingController();
  final tShirtSizeCtr = TextEditingController();
  final cityCtr = TextEditingController();
  final countryCtr = TextEditingController();

  String? selectedCountry, selectedTShirtSize;
  bool _isChecked = false, validated = false;
  final formKey = GlobalKey<FormState>();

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
      child: ExpansionTile(
        initiallyExpanded: _isExpanded,
        title: Row(
          children: [
            AppContainer(
              bgColor: AppColors.bgGreyColor,
              padding: EdgeInsets.zero,
              showShadow: false,
              width: 30,
              height: 30,
              child: Visibility(
                visible: !validated,
                replacement: const Icon(
                  Icons.check,
                  color: AppColors.successColor,
                  size: 20,
                ),
                child: const Icon(
                  Icons.person_outline,
                  color: AppColors.activeColor,
                  size: 20,
                ),
              ),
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
              horizontal: isDesktop ? Sizes.p24 : Sizes.p12,
              vertical: Sizes.p16,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'First name',
                          hintText: 'Enter name',
                          enabled: false,
                          controller: firstNameCtr,
                          validator: (value) => validateFirstName(value),
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
                      Expanded(
                        child: AppTextFormField(
                          labelText: 'Last name',
                          hintText: 'Enter name',
                          controller: lastNameCtr,
                          validator: (value) => validateLastName(value),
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
                          labelText: 'Email address',
                          hintText: 'your@email.com',
                          controller: emailCtr,
                          enabled: false,
                          validator: (value) => validateEmail(value),
                        ),
                      ),
                      isDesktop ? gapW16 : gapW12,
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
                          validator: (value) => validateTShirtSize(value),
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
                          validator: (value) => validateCity(value),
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
                          suffixIcon: const Padding(
                            padding: EdgeInsets.only(right: Sizes.p16),
                            child: Icon(
                              Icons.arrow_drop_down,
                              size: 25,
                            ),
                          ),
                          hintText: 'Select',
                          controller: countryCtr,
                          validator: (value) => validateCountry(value),
                        ),
                      ),
                    ],
                  ),
                  gapH24,
                  AppCheckBoxStyled(
                    title:
                        'This data that is collected will be used by the organiser to plan and manage the event for which you registered, as well as email you relevant details about the event. By placing this order I also agree to the organiser\'s <link href="https://2024.ux-india.org/terms/">terms & conditions</link>.',
                    onChanged: (value) {
                      isChecked = value ?? false;
                    },
                    value: isChecked,
                    tags: {
                      'link': StyledTextActionTag(
                        (String? text, Map<String?, String?> attrs) {
                          print(attrs);
                          final String? link = attrs['href'];
                          print(link);
                          LaunchUrlHelper.launch(link ?? '');
                        },
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              decoration: TextDecoration.underline,
                              color: AppColors.primaryColor,
                            ),
                      ),
                    },
                  ),
                  gapH24,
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
                      AppButton(
                        'Save',
                        // shape: ,
                        onPressed: () => validate(),
                        textStyle:
                            Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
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
    );
  }

  void validate() {
    if (formKey.currentState?.validate() ?? false) {
      if (isChecked) {
        widget.onSave({
          /* 'email': emailCtr.text.trim(),
          'first_name': firstNameCtr.text.trim(),*/
          'last_name': lastNameCtr.text.trim(),
          'city': cityCtr.text.trim(),
          'country': countryCtr.text.trim(),
          'tShirt': selectedTShirtSize,
        });
      } else {
        SnackBarHelper().showSnackBar('Please accept the terms & condition.');
      }
    }
  }

  void setData() {
    emailCtr.text = widget.email;
    firstNameCtr.text = widget.firstName;
    setState(() {});
  }

  String? validateFirstName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter first name.';
    } else if (value.length < 3) {
      return 'Invalid name.';
    }
    return null;
  }

  String? validateLastName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter last name.';
    } else if (value.length < 3) {
      return 'Invalid name.';
    }
    return null;
  }

  String? validateCity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter City.';
    } else if (value.length < 2) {
      return 'Invalid city name.';
    }
    return null;
  }

  String? validateCountry(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select country.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter email.';
    } else if (!value.isValidEmail()) {
      return 'Enter valid email.';
    }
    return null;
  }

  String? validateTShirtSize(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select T-Shirt size.';
    }
    return null;
  }
}
