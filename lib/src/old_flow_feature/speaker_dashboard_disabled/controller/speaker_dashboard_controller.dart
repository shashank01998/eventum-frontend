import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:eventum_app/src/core/api_services.dart';
import 'package:eventum_app/src/core/extension/email_extension.dart';
import 'package:eventum_app/src/core/helper/shared_pref_helper.dart';
import 'package:eventum_app/src/core/helper/snackbar_helper.dart';
import 'package:eventum_app/src/core/response_model/create_talk_response.dart';
import 'package:eventum_app/src/core/response_model/get_my_details_response_model.dart';
import 'package:eventum_app/src/core/response_model/talk_response.dart';
import 'package:eventum_app/src/old_flow_feature/speaker_dashboard/modal/talk_format.dart';
import 'package:eventum_app/src/routing/routes.dart';
import 'package:file_picker/file_picker.dart'
    show FilePicker, FilePickerResult, FileType;
import 'package:flutter/cupertino.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show Document, QuillController;
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:path/path.dart' as path;

abstract class UserType {}

class SpeakerUser extends UserType {}

class CoSpeakerUser extends UserType {}

class MyFiles {
  final Uint8List? file;
  final String fileName;
  final int fileSize;
  final TalkDocument? talkDocument;

  MyFiles(this.file, this.fileName, this.fileSize, {this.talkDocument});
}

class SpeakerDashboardController extends GetxController {
  RxBool isLoading = false.obs;
  final apiServices = Get.put(ApiServices());
  RxBool isLogin = false.obs;
  RxBool isEditable = true.obs;
  final QuillController talkDescriptionCtr = QuillController.basic();
  Rx<UserType> userType = SpeakerUser().obs;
  PhoneNumber number = PhoneNumber(isoCode: "IN", phoneNumber: '');
  static const maxSizeInBytes = 50 * 1024 * 1024; //50 MB
  static const maxSizeInBytesForImage = 10 * 1024 * 1024; //10 MB

  Rx<TalkFormat?> selectedFormat =
      TalkFormat(title: 'Lighting Talk (9 min)', coSpeakerAllowed: 0).obs;
  TextEditingController titleOfTalkCtr = TextEditingController();

  TextEditingController keyTakeaways1Ctr = TextEditingController();
  TextEditingController keyTakeaways2Ctr = TextEditingController();
  TextEditingController keyTakeaways3Ctr = TextEditingController();
  TextEditingController driveLinkCtr = TextEditingController();
  TextEditingController deckUrlCtr = TextEditingController();
  String deckFileName = '';

  RxList<MyFiles> presentationFile = <MyFiles>[].obs;
  RxList<MyFiles> websiteFile = <MyFiles>[].obs;

  DropzoneViewController? dropzoneViewController;
  DropzoneViewController? dropzoneViewWebsiteController;

  TextEditingController firstNameCtr = TextEditingController();
  TextEditingController lastNameCtr = TextEditingController();
  TextEditingController emailCtr = TextEditingController();
  TextEditingController mobileCtr = TextEditingController();
  TextEditingController genderCtr = TextEditingController();
  TextEditingController dobCtr = TextEditingController();
  TextEditingController cityCtr = TextEditingController();
  TextEditingController countryCtr = TextEditingController();
  final QuillController bioCtr = QuillController.basic();

  TextEditingController workEmailCtr = TextEditingController();
  TextEditingController designationCtr = TextEditingController();
  TextEditingController organizationCtr = TextEditingController();
  TextEditingController linkedInCtr = TextEditingController();
  TextEditingController xCtr = TextEditingController();
  TextEditingController coSpeakerCtr = TextEditingController();
  File? profileImage;

  RxString selectedTrack = ''.obs;
  RxString selectedAudience = ''.obs;

  RxString selectedExperience = ''.obs;
  RxString selectedGender = ''.obs;
  RxString selectedIndustry = ''.obs;
  RxBool tcSelected = false.obs;
  String? token;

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

  // Timeline stages
  RxString proposalStage = "3rd Jun".obs;
  RxString curationStage = "15th Jun".obs;
  RxString shortlistedStage = "23rd Jun".obs;
  RxString finalSubmissionStage = "30th Jun".obs;

  // Track current stage (0: proposal, 1: curation, 2: shortlisted, 3: final)
  RxInt currentStage = 3.obs;
  RxBool haveCoSpeaker = false.obs;

  // Theme details
  RxString themeTitle = "Design - A Way of Life Entrepreneurship".obs;
  RxString themeDescription =
      "This year, we focus on inspiring and enabling the design community towards design-driven entrepreneurship. As the industry evolves, we aim to empower designers to think beyond traditional roles—embracing leadership, innovation, and business."
          .obs;
  TalkDetails? talkDetails;
  String? talkId;
  GetMyDetailsModel? getMyDetails;
  String welcomeTxt = '';

  @override
  void onInit() async {
    super.onInit();
  //  checkLoginStatus();
    // In a real implementation, we would fetch the speaker's data
    // For now, we'll simulate being at the proposal stage
    currentStage.value = 3;
    token = await SharedPrefHelper().getData(SharedPrefHelper.token);
    getLoginUserDetails();
  }

  void getLoginUserDetails() async {
    isLoading(true);
    getMyDetails = await apiServices.getMyDetails(token ?? '');
    firstNameCtr.text = getMyDetails?.firstName ?? '';
    welcomeTxt = '${getMyDetails?.firstName ?? ''}!';
    emailCtr.text = getMyDetails?.emailId ?? '';
    if (talkId?.isNotEmpty ?? false) {
      getTalkDetails();
    }
    isLoading(false);
    update();
  }

  void checkLoginStatus() async {
    try {
      isLoading(true);
      String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);
      if (token == null || token.isEmpty) {
        isLogin(false);
        router.goNamed(AppRoute.auth.name);
        SnackBarHelper().showSnackBar('Please login.');
      } else {
        isLogin(true);
        // Here you would fetch speaker-specific data from the API
      }
    } catch (e) {
      SnackBarHelper().showSnackBar('Something went wrong. Please try again.');
    } finally {
      isLoading(false);
    }
  }

  void deleteTalkDocument(String documentId) async {
    bool result = await apiServices.deleteTalkDocument(documentId);
    if (result) {
      SnackBarHelper().showSnackBar('Deleted.');
      getTalkDetails();
    }
  }

  // Method to update talk details - would be implemented to connect to API
  void updateTalkDetails(Map<String, dynamic> talkDetails) {
    // API call to update talk details would go here
    SnackBarHelper().showSnackBar('Talk details updated successfully.');
  }

  // Method to invite co-speakers - would be implemented to connect to API
  void inviteCoSpeakers(List<String> emails) {
    // API call to invite co-speakers would go here
    SnackBarHelper().showSnackBar('Co-speakers invited successfully.');
  }

  int _currentWordCount(String plain) {
    if (plain.isEmpty) return 0;
    return plain.split(RegExp(r'\s+')).length;
  }

  void createTalk(String submissionAction) async {
    if (talkDescriptionCtr.document.toString().isEmpty) {
      SnackBarHelper().showSnackBar('Please enter talk description.');
      return;
    }
    if (_currentWordCount(talkDescriptionCtr.document.toPlainText().trim()) >
        150) {
      SnackBarHelper().showSnackBar('Talk description have 150 word limit.');
      return;
    }
    if (bioCtr.document.toString().isEmpty) {
      SnackBarHelper().showSnackBar('Please enter you bio.');
      return;
    }
    if (_currentWordCount(bioCtr.document.toPlainText().trim()) > 100) {
      SnackBarHelper().showSnackBar('Bio have 100 word limit.');
      return;
    }
    if (websiteFile.isEmpty) {
      SnackBarHelper().showSnackBar('Upload profile.');
      return;
    }
    if (presentationFile.isNotEmpty) {
      SnackBarHelper().showSnackBar('Upload presentation file.');
      return;
    }
    if (talkId != null) {
      isLoading(true);
      Map talkData = {
        'track': selectedTrack.value,
        'format': selectedFormat.value?.title ?? '',
        'title': titleOfTalkCtr.text.trim(),
        'target_audience': selectedAudience.value,
        'description':
            jsonEncode(talkDescriptionCtr.document.toDelta().toJson()),
        'key_takeaway1': keyTakeaways1Ctr.text.trim(),
        'key_takeaway2': keyTakeaways2Ctr.text.trim(),
        'key_takeaway3': keyTakeaways3Ctr.text.trim(),
        'drive_url': driveLinkCtr.text.trim(),
        'deck_url': deckUrlCtr.text.trim(),
        'terms_and_condition': tcSelected.value,
        'submission_action': submissionAction,
        'user': {
          'first_name': firstNameCtr.text.trim(),
          'last_name': lastNameCtr.text.trim(),
          'email_id': emailCtr.text.trim(),
          'phone_number': mobileCtr.text.trim(),
          'gender': selectedGender.value == "Male"
              ? "1"
              : selectedGender.value == "Female"
                  ? "2"
                  : "3",
          'date_of_birth':
              dobCtr.text.trim().isEmpty ? null : dobCtr.text.trim(),
          //,'2025-01-20' dobCtr.text.trim(),
          'city': cityCtr.text.trim(),
          'country': countryCtr.text.trim(),
          'biography': jsonEncode(bioCtr.document.toDelta().toJson()),
          'work_email': workEmailCtr.text.trim(),
          //'current_profile': '',
          'org_name': organizationCtr.text.trim(),
          'industry': selectedIndustry.value.trim(),
          'years_of_experience': selectedExperience.value.trim(),
          'linkedin_url': linkedInCtr.text.trim(),
          'twitter_url': xCtr.text.trim(),
          'designation': designationCtr.text.trim(),
        },
        'co_speaker_email_id': coSpeakerCtr.text.trim().isNotEmpty
            ? [coSpeakerCtr.text.trim()]
            : [],
      };
      bool success = await apiServices.updateTalkDetails(
          talkDetails?.talkId.toString() ?? '',
          jsonEncode(talkData),
          <MyFiles>[].obs,
          <MyFiles>[].obs);
      isLoading(false);
      if (success) {
        isEditable.value = false;
        SnackBarHelper().showSnackBar('Talk updated successfully.');
      } else {
        SnackBarHelper().showSnackBar('Something went wrong, Try later.');
      }
    } else {
      if (deckUrlCtr.text.trim().isEmpty && presentationFile == null) {
        SnackBarHelper().showSnackBar('Select presentation file.');
        return;
      }
      Map talkData = {
        'track': selectedTrack.value,
        'format': selectedFormat.value?.title ?? '',
        'title': titleOfTalkCtr.text.trim(),
        'target_audience': selectedAudience.value,
        'description':
            jsonEncode(talkDescriptionCtr.document.toDelta().toJson()),
        'key_takeaway1': keyTakeaways1Ctr.text.trim(),
        'key_takeaway2': keyTakeaways2Ctr.text.trim(),
        'key_takeaway3': keyTakeaways3Ctr.text.trim(),
        'drive_url': driveLinkCtr.text.trim(),
        'deck_url': deckUrlCtr.text.trim(),
        'terms_and_condition': tcSelected.value,
        'submission_action': submissionAction,
        'user': {
          'first_name': firstNameCtr.text.trim(),
          'last_name': lastNameCtr.text.trim(),
          'email_id': emailCtr.text.trim(),
          'phone_number': mobileCtr.text.trim(),
          'gender': selectedGender.value == "Male"
              ? "1"
              : selectedGender.value == "Female"
                  ? "2"
                  : "3",
          'date_of_birth':
              dobCtr.text.trim().isEmpty ? null : dobCtr.text.trim(),
          //,'2025-01-20' dobCtr.text.trim(),
          'city': cityCtr.text.trim(),
          'country': countryCtr.text.trim(),
          'biography': jsonEncode(bioCtr.document.toDelta().toJson()),
          'work_email': workEmailCtr.text.trim(),
          //'current_profile': '',
          'org_name': organizationCtr.text.trim(),
          'industry': selectedIndustry.value.trim(),
          'years_of_experience': selectedExperience.value.trim(),
          'linkedin_url': linkedInCtr.text.trim(),
          'twitter_url': xCtr.text.trim(),
          'designation': designationCtr.text.trim(),
        },
        'co_speaker_email_id': coSpeakerCtr.text.trim().isNotEmpty
            ? [coSpeakerCtr.text.trim()]
            : [],
      };
      isLoading(true);
      try {
        TalkResponse response = await apiServices.createTalk(
            '3', jsonEncode(talkData), presentationFile, websiteFile);
        if (response.status) {
          talkId = response.data.talkId.toString();
          isEditable.value = false;
          SnackBarHelper().showSnackBar('Talk created successfully.');
        } else {
          SnackBarHelper().showSnackBar('Something went wrong, Try later.');
        }
      } catch (e) {
        SnackBarHelper().showSnackBar('Something went wrong, Try later.');
        print(e);
      }
      isLoading(false);
      if (talkId?.isNotEmpty ?? false) {
        getTalkDetails();
      }
    }
  }

  String getGenderString(int value) {
    switch (value) {
      case 1:
        return 'Male';
      case 2:
        return 'Female';
      case 3:
        return 'Other';
      default:
        return '';
    }
  }

  void getTalkDetails() async {
    isLoading(true);
    isEditable.value = true;
    String? token = await SharedPrefHelper().getData(SharedPrefHelper.token);

    try {
      talkDetails = await apiServices.getTalkDetails(talkId ?? '');
      if (talkDetails?.createdBy != 0) {
        isEditable.value = false;
        setData(getMyDetails);
      }
    } on UnauthenticatedException {
      // we already redirected to login
    } on ApiException catch (err) {
      // handle other API errors
    } catch (err) {
      // handle network or unexpected errors
    }
    isLoading(false);
  }

  void pickFilePresentation() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowedExtensions: ['pdf', 'pptx', 'ppt'],
      type: FileType.custom,
    );

    if (result != null) {
      final fileSize = result.files.single.size; // size in bytes
      if (fileSize > maxSizeInBytes) {
        // show your error (or use SnackBarHelper)
        SnackBarHelper().showSnackBar(
            'File too large: ${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB. Max is 50 MB.');
        return;
      }
      MyFiles file = MyFiles(result.files.single.bytes,
          result.files.single.name, result.files.single.bytes?.length ?? 0);
      presentationFile.add(file);
    } else {
      // User canceled the picker
    }
  }

  void pickFileWebsite() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null) {
      final fileSize = result.files.single.size; // size in bytes
      if (fileSize > maxSizeInBytesForImage) {
        // show your error (or use SnackBarHelper)
        SnackBarHelper().showSnackBar(
            'File too large: ${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB. Max is 10 MB.');
        return;
      }
      MyFiles file = MyFiles(result.files.single.bytes,
          result.files.single.name, result.files.single.bytes?.length ?? 0);
      websiteFile.add(file);
      update();
      print('image added');
    } else {
      // User canceled the picker
    }
  }

  /// Validation method below ---->
  String? validateTrack(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select track.';
    }
    return null;
  }

  String? validateFormat(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select format.';
    }
    return null;
  }

  String? validateAudience(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select audience.';
    }
    return null;
  }

  String? validateTalkTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter talk title.';
    }
    return null;
  }

  String? validateTalkDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter talk description.';
    }
    return null;
  }

  String? validateTakeaways(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter key takeaways.';
    }
    return null;
  }

  String? validateBio(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter bio.';
    }
    return null;
  }

  String? validateDesignation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter designation.';
    }
    return null;
  }

  String? validateOrganization(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter organization name.';
    }
    return null;
  }

  String? validateDriveLink(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter drive link.';
    }
    return null;
  }

  String? validateDeckLink(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter deck url.';
    }
    return null;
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

  String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter mobile number.';
    }
    return null;
  }

  String? validateTShirtSize(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select T-Shirt size.';
    }
    return null;
  }

  String? validateExperience(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select Years of experience.';
    }
    return null;
  }

  String? validateGender(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select gender.';
    }
    return null;
  }

  String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please select date.';
    }
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter address.';
    }
    return null;
  }

  void setData(GetMyDetailsModel? loginUserDetails) {
    TalkFormat? talkFormat = talkFormats
        .firstWhereOrNull((value) => value.title == talkDetails?.format);
    if (talkFormat != null) {
      selectedFormat.value = talkFormat;
    }

    titleOfTalkCtr.text = talkDetails?.title ?? '';
    keyTakeaways1Ctr.text = talkDetails?.keyTakeaway1 ?? '';
    keyTakeaways2Ctr.text = talkDetails?.keyTakeaway2 ?? '';
    keyTakeaways3Ctr.text = talkDetails?.keyTakeaway3 ?? '';
    driveLinkCtr.text = talkDetails?.driveUrl ?? '';
    deckUrlCtr.text = talkDetails?.deckUrl ?? '';
    deckFileName = talkDetails?.documents
            .firstWhereOrNull((value) => value.fileType == 'presentation')
            ?.fileName ??
        '';
    try {
      talkDescriptionCtr.document =
          Document.fromJson(jsonDecode(talkDetails?.description ?? ''));
    } catch (e) {
      print(e);
    }

    try {
      ///TODO: need to update this data according to login speaker
      bioCtr.document = Document.fromJson(
          jsonDecode(talkDetails?.loggedInUser.biography ?? ''));
    } catch (e) {
      print(e);
    }

    /*RxList<MyFiles> presentationFile = <MyFiles>[].obs;
    RxList<MyFiles> websiteFile = <MyFiles>[].obs;*/
    try {
      User? primaryUser;
      if (talkDetails?.loggedInUser.userId == talkDetails?.primarySpeakerId) {
        userType.value = SpeakerUser();
        primaryUser = talkDetails?.speakers
            .firstWhereOrNull(
                (value) => value.role.name == SpeakerRole.primarySpeaker.name)
            ?.user;
      } else {
        userType.value = CoSpeakerUser();
        /*primaryUser = talkDetails?.speakers
            .firstWhereOrNull((value) => value.role == 'primary')
            ?.user;*/
      }

      if (primaryUser != null) {
        firstNameCtr.text = primaryUser.firstName.isEmpty
            ? loginUserDetails?.firstName ?? ''
            : primaryUser.firstName;
        lastNameCtr.text = primaryUser.lastName;
        emailCtr.text = primaryUser.emailId.isNotEmpty
            ? primaryUser.emailId
            : loginUserDetails?.emailId ?? '';
        mobileCtr.text = primaryUser.phoneNumber;
        number = PhoneNumber(phoneNumber: primaryUser.phoneNumber);

        selectedGender.value = switch (primaryUser.gender) {
          1 => 'Male',
          2 => 'Female',
          3 => 'Other',
          _ => '',
        };
        // dobCtr.text = primaryUser.dateOfBirth;
        cityCtr.text = primaryUser.city;
        countryCtr.text = primaryUser.country;

        //final QuillController bioCtr = QuillController.basic();

        workEmailCtr.text = primaryUser.workEmail ?? '';
        designationCtr.text = primaryUser.designation ?? '';
        organizationCtr.text = primaryUser.orgName ?? '';
        selectedIndustry.value = primaryUser.industry;
        selectedExperience.value = primaryUser.yearsOfExperience ?? '';
        linkedInCtr.text = primaryUser.linkedinUrl ?? '';
        xCtr.text = primaryUser.twitterUrl ?? '';
      }
      selectedTrack.value = talkDetails?.track ?? '';
      selectedAudience.value = talkDetails?.targetAudience ?? '';

      tcSelected.value = true;

      websiteFile.clear();
      List<TalkDocument>? docs = talkDetails?.documents
          .where((value) => value.fileType == 'profile')
          .toList();
      if (docs != null) {
        for (int i = 0; i < docs.length; i++) {
          websiteFile.add(MyFiles(
              null, docs[i].fileName, docs[i].fileSizeMb.toInt(),
              talkDocument: docs[i]));
        }
      }
      update();
    } catch (e) {
      print(e);
    }
  }

  bool shouldTalkDetailsEditable() {
    return (userType.value is SpeakerUser) && isEditable.value;
  }

  void sentCoSpeakerInvite(String email) async {
    bool result =
        await apiServices.inviteSpeaker(talkId ?? '', token ?? '', email);
    if (result) {
      SnackBarHelper().showSnackBar('Invitation sent.');
      getTalkDetails();
    }
  }

  void resendCoSpeakerInvitation(String userId) async {
    bool result =
        await apiServices.resendCoSpeakerInvitation(talkId ?? '', userId);
    if (result) {
      SnackBarHelper().showSnackBar('Invitation sent.');
      getTalkDetails();
    }
  }

  void removeCoSpeaker(String userId) async {
    bool result = await apiServices.deleteTalkCoSpeaker(userId);
    if (result) {
      SnackBarHelper().showSnackBar('Invitation sent.');
      getTalkDetails();
    }
  }

  @override
  void dispose() {
    // Dispose Quill editors
    talkDescriptionCtr.dispose();
    bioCtr.dispose();

    // Dispose TextEditingControllers
    titleOfTalkCtr.dispose();
    keyTakeaways1Ctr.dispose();
    keyTakeaways2Ctr.dispose();
    keyTakeaways3Ctr.dispose();
    driveLinkCtr.dispose();
    deckUrlCtr.dispose();

    firstNameCtr.dispose();
    lastNameCtr.dispose();
    emailCtr.dispose();
    mobileCtr.dispose();
    genderCtr.dispose();
    dobCtr.dispose();
    cityCtr.dispose();
    countryCtr.dispose();

    workEmailCtr.dispose();
    designationCtr.dispose();
    organizationCtr.dispose();
    linkedInCtr.dispose();
    xCtr.dispose();
    coSpeakerCtr.dispose();
    super.dispose();
  }
}
