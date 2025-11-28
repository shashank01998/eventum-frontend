// lib/models/talk_details.dart

import 'dart:convert';

TalkDetails talkDetailsModelFromJson(String str) =>
    TalkDetails.fromJson(json.decode(str) as Map<String, dynamic>);

String talkDetailsModelToJson(TalkDetails data) => json.encode(data.toJson());

class TalkDetails {
  final DateTime createdAt;
  final int createdBy;
  final String deckUrl;
  final String? description;
  final List<TalkDocument> documents;
  final String driveUrl;
  final int eventId;
  final String format;
  final String keyTakeaway1;
  final String keyTakeaway2;
  final String keyTakeaway3;
  final String keyTakeaway4;
  final User loggedInUser;
  final int primarySpeakerId;
  final List<Speaker> speakers;
  final DateTime? submissionDate;
  final String submissionState;
  final List<dynamic> submissionStatuses;
  final int talkId;
  final String targetAudience;
  final bool termsAndCondition;
  final String title;
  final String track;
  final DateTime updatedAt;
  final int? updatedBy;

  TalkDetails({
    required this.createdAt,
    required this.createdBy,
    required this.deckUrl,
    required this.description,
    required this.documents,
    required this.driveUrl,
    required this.eventId,
    required this.format,
    required this.keyTakeaway1,
    required this.keyTakeaway2,
    required this.keyTakeaway3,
    required this.keyTakeaway4,
    required this.loggedInUser,
    required this.primarySpeakerId,
    required this.speakers,
    this.submissionDate,
    required this.submissionState,
    required this.submissionStatuses,
    required this.talkId,
    required this.targetAudience,
    required this.termsAndCondition,
    required this.title,
    required this.track,
    required this.updatedAt,
    this.updatedBy,
  });

  factory TalkDetails.fromJson(Map<String, dynamic> json) => TalkDetails(
    createdAt:        DateTime.parse(json['created_at'] as String),
    createdBy:        json['created_by'] as int,
    deckUrl:          (json['deck_url'] as String?) ?? '',
    description:      json['description'] as String?,
    documents:        (json['documents'] as List? ?? [])
        .map((e) => TalkDocument.fromJson(e as Map<String, dynamic>))
        .toList(),
    driveUrl:         (json['drive_url'] as String?) ?? '',
    eventId:          json['event_id'] as int,
    format:           (json['format'] as String?) ?? '',
    keyTakeaway1:     (json['key_takeaway1'] as String?) ?? '',
    keyTakeaway2:     (json['key_takeaway2'] as String?) ?? '',
    keyTakeaway3:     (json['key_takeaway3'] as String?) ?? '',
    keyTakeaway4:     (json['key_takeaway4'] as String?) ?? '',
    loggedInUser:     User.fromJson(json['logged_in_user'] as Map<String, dynamic>),
    primarySpeakerId: json['primary_speaker_id'] as int,
    speakers:         (json['speakers'] as List? ?? [])
        .map((e) => Speaker.fromJson(e as Map<String, dynamic>))
        .toList(),
    submissionDate:  null,
    submissionState:  (json['submission_state'] as String?) ?? '',
    submissionStatuses:
    List<dynamic>.from(json['submission_statuses'] as List? ?? []),
    talkId:           json['talk_id'] as int,
    targetAudience:   (json['target_audience'] as String?) ?? '',
    termsAndCondition: json['terms_and_condition'] as bool? ?? false,
    title:            (json['title'] as String?) ?? '',
    track:            (json['track'] as String?) ?? '',
    updatedAt:        DateTime.parse(json['updated_at'] as String),
    updatedBy:        json['updated_by'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'created_at':         createdAt.toIso8601String(),
    'created_by':         createdBy,
    'deck_url':           deckUrl,
    'description':        description,
    'documents':          documents.map((e) => e.toJson()).toList(),
    'drive_url':          driveUrl,
    'event_id':           eventId,
    'format':             format,
    'key_takeaway1':      keyTakeaway1,
    'key_takeaway2':      keyTakeaway2,
    'key_takeaway3':      keyTakeaway3,
    'key_takeaway4':      keyTakeaway4,
    'logged_in_user':     loggedInUser.toJson(),
    'primary_speaker_id': primarySpeakerId,
    'speakers':           speakers.map((e) => e.toJson()).toList(),
    if (submissionDate != null)
      'submission_date': submissionDate!.toIso8601String(),
    'submission_state':   submissionState,
    'submission_statuses': submissionStatuses,
    'talk_id':            talkId,
    'target_audience':    targetAudience,
    'terms_and_condition': termsAndCondition,
    'title':              title,
    'track':              track,
    'updated_at':         updatedAt.toIso8601String(),
    'updated_by':         updatedBy,
  };
}

// Update TalkDocument and User in a similar safe-null fashion...

class TalkDocument {
  final DateTime createdAt;
  final int createdBy;
  final String fileMimeType;
  final String fileName;
  final double fileSizeMb;
  final String fileType;
  final String fileUrl;
  final String originalFileName;
  final int talkDocumentId;
  final int talkId;
  final DateTime updatedAt;
  final int? updatedBy;
  final int userId;

  TalkDocument({
    required this.createdAt,
    required this.createdBy,
    required this.fileMimeType,
    required this.fileName,
    required this.fileSizeMb,
    required this.fileType,
    required this.fileUrl,
    required this.originalFileName,
    required this.talkDocumentId,
    required this.talkId,
    required this.updatedAt,
    this.updatedBy,
    required this.userId,
  });

  factory TalkDocument.fromJson(Map<String, dynamic> json) => TalkDocument(
    createdAt:        DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
    createdBy:        json['created_by'] as int? ?? 0,
    fileMimeType:     (json['file_mime_type'] as String?) ?? '',
    fileName:         (json['file_name'] as String?) ?? '',
    fileSizeMb:       json['file_size_mb'] is String
        ? double.tryParse(json['file_size_mb'] as String) ?? 0.0
        : (json['file_size_mb'] as num?)?.toDouble() ?? 0.0,
    fileType:         (json['file_type'] as String?) ?? '',
    fileUrl:          (json['file_url'] as String?) ?? '',
    originalFileName: (json['original_file_name'] as String?) ?? '',
    talkDocumentId:   json['talk_document_id'] as int? ?? 0,
    talkId:           json['talk_id'] as int? ?? 0,
    updatedAt:        DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now(),
    updatedBy:        json['updated_by'] as int?,
    userId:           json['user_id'] as int? ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'created_at':          createdAt.toIso8601String(),
    'created_by':          createdBy,
    'file_mime_type':      fileMimeType,
    'file_name':           fileName,
    'file_size_mb':        fileSizeMb,
    'file_type':           fileType,
    'file_url':            fileUrl,
    'original_file_name':  originalFileName,
    'talk_document_id':    talkDocumentId,
    'talk_id':             talkId,
    'updated_at':          updatedAt.toIso8601String(),
    'updated_by':          updatedBy,
    'user_id':             userId,
  };
}

class User {
  final String? address;
  final String? biography;
  final String city;
  final String country;
  final DateTime created;
  final String currentProfile;
  final DateTime? dateOfBirth;
  final String? designation;
  final String emailId;
  final String firstName;
  final int gender;
  final String industry;
  final String lastName;
  final String? linkedinUrl;
  final String orgName;
  final String phoneNumber;
  final bool resetPasswordRequired;
  final String? tShirtSize;
  final String? twitterUrl;
  final DateTime updated;
  final String? userDp;
  final int userId;
  final int? userStatus;
  final int? userType;
  final String? workEmail;
  final String? yearsOfExperience;

  User({
    this.address,
    this.biography,
    required this.city,
    required this.country,
    required this.created,
    required this.currentProfile,
    this.dateOfBirth,
    this.designation,
    required this.emailId,
    required this.firstName,
    required this.gender,
    required this.industry,
    required this.lastName,
    this.linkedinUrl,
    required this.orgName,
    required this.phoneNumber,
    required this.resetPasswordRequired,
    this.tShirtSize,
    this.twitterUrl,
    required this.updated,
    this.userDp,
    required this.userId,
    this.userStatus,
    this.userType,
    this.workEmail,
    this.yearsOfExperience,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    address:               json['address'] as String?,
    biography:             json['biography'] as String?,
    city:                  (json['city'] as String?) ?? '',
    country:               (json['country'] as String?) ?? '',
    created:               DateTime.tryParse(json['created'] as String? ?? '') ?? DateTime.now(),
    currentProfile:        (json['current_profile'] as String?) ?? '',
    dateOfBirth:           json['date_of_birth'] != null
        ? DateTime.tryParse(json['date_of_birth'] as String)
        : null,
    designation:           json['designation'] as String?,
    emailId:               (json['email_id'] as String?) ?? '',
    firstName:             (json['first_name'] as String?) ?? '',
    gender:                json['gender'] as int? ?? 0,
    industry:              (json['industry'] as String?) ?? '',
    lastName:              (json['last_name'] as String?) ?? '',
    linkedinUrl:           json['linkedin_url'] as String?,
    orgName:               (json['org_name'] as String?) ?? '',
    phoneNumber:           (json['phone_number'] as String?) ?? '',
    resetPasswordRequired: json['reset_password_required'] as bool? ?? false,
    tShirtSize:            json['tShirtSize'] as String?,
    twitterUrl:            json['twitter_url'] as String?,
    updated:               DateTime.tryParse(json['updated'] as String? ?? '') ?? DateTime.now(),
    userDp:                json['user_dp'] as String?,
    userId:                json['user_id'] as int? ?? 0,
    userStatus:            json['user_status'] as int?,
    userType:              json['user_type'] as int?,
    workEmail:             json['work_email'] as String?,
    yearsOfExperience:     json['years_of_experience'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'address':                 address,
    'biography':               biography,
    'city':                    city,
    'country':                 country,
    'created':                 created.toIso8601String(),
    'current_profile':         currentProfile,
    'date_of_birth':           dateOfBirth?.toIso8601String(),
    'designation':             designation,
    'email_id':                emailId,
    'first_name':              firstName,
    'gender':                  gender,
    'industry':                industry,
    'last_name':               lastName,
    'linkedin_url':            linkedinUrl,
    'org_name':                orgName,
    'phone_number':            phoneNumber,
    'reset_password_required': resetPasswordRequired,
    'tShirtSize':              tShirtSize,
    'twitter_url':             twitterUrl,
    'updated':                 updated.toIso8601String(),
    'user_dp':                 userDp,
    'user_id':                 userId,
    'user_status':             userStatus,
    'user_type':               userType,
    'work_email':              workEmail,
    'years_of_experience':     yearsOfExperience,
  };
}

enum SpeakerRole { primarySpeaker, coSpeaker }

extension SpeakerRoleParsing on String {
  SpeakerRole toSpeakerRole() {
    final key = toLowerCase().trim();
    if (key == 'primary' || key == 'primaryspeaker') {
      return SpeakerRole.primarySpeaker;
    } else if (key == 'co-speaker' || key == 'cospeaker') {
      return SpeakerRole.coSpeaker;
    }
    throw ArgumentError('Unknown SpeakerRole: "$this"');
  }
}

class Speaker {
  final SpeakerRole role;
  final String? status;
  final DateTime? invitedAt;
  final DateTime? respondedAt;
  final int? talkCoSpeakerId;
  final User user;

  Speaker({
    required this.role,
    this.status,
    this.invitedAt,
    this.respondedAt,
    this.talkCoSpeakerId,
    required this.user,
  });

  factory Speaker.fromJson(Map<String, dynamic> json) => Speaker(
    role:            (json['role'] as String).toSpeakerRole(),
    status:          json['status'] as String?,
    invitedAt:       json['invited_at'] != null
        ? DateTime.tryParse(json['invited_at'] as String)
        : null,
    respondedAt:     json['responded_at'] != null
        ? DateTime.tryParse(json['responded_at'] as String)
        : null,
    talkCoSpeakerId: json['talk_co_speaker_id'] as int?,
    user:            User.fromJson(json['user'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'role':                role.toString().split('.').last,
    if (status != null) 'status': status,
    if (invitedAt != null) 'invited_at':   invitedAt!.toIso8601String(),
    if (respondedAt != null) 'responded_at': respondedAt!.toIso8601String(),
    if (talkCoSpeakerId != null) 'talk_co_speaker_id': talkCoSpeakerId,
    'user':                user.toJson(),
  };
}
