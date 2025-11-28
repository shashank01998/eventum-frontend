import 'dart:convert';

import 'package:intl/intl.dart';

/// Parses a JSON string into a list of [TalkList] objects.
List<TalkList> talkListFromJson(String str) =>
    List<TalkList>.from(json.decode(str).map((x) => TalkList.fromJson(x)));

/// Converts a list of [TalkList] objects back into a JSON string.
String talkListToJson(List<TalkList> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TalkList {
  final List<dynamic> coSpeakers;
  final int eventId;
  final String eventName;
  final String format;
  final bool? primarySpeaker;
  final String status;
  final String submissionState;
  final int talkId;
  final String title;
  final String? track;
  final int userId;
  final String talkType;
  final DateTime submissionDate;

  TalkList({
    required this.coSpeakers,
    required this.eventId,
    required this.eventName,
    required this.format,
    required this.primarySpeaker,
    required this.status,
    required this.submissionState,
    required this.talkId,
    required this.title,
    required this.track,
    required this.userId,
    required this.talkType,
    required this.submissionDate,
  });

  factory TalkList.fromJson(Map<String, dynamic> json) {
    // e.g. "Mon, 09 Jun 2025 03:22:39 GMT"
    final rawDate = json['submission_date'] as String;
    final parsedDate = DateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'")
        .parseUtc(rawDate);
    return TalkList(
      coSpeakers: List<dynamic>.from(json['co_speakers'] as List),
      eventId: json['event_id'] as int,
      eventName: json['event_name'] as String,
      format: json['format'] as String,
      primarySpeaker: json['primary_speaker'] as bool?,
      status: json['status'] as String,
      submissionState: json['submission_state'] as String,
      talkId: json['talk_id'] as int,
      title: json['title'] as String,
      track: json['track'] as String?,
      userId: json['user_id'] as int,
      talkType: json['talk_type'] as String,
      submissionDate: parsedDate,
    );
  }

  Map<String, dynamic> toJson() => {
        'co_speakers': List<dynamic>.from(coSpeakers),
        'event_id': eventId,
        'event_name': eventName,
        'format': format,
        'primary_speaker': primarySpeaker,
        'status': status,
        'submission_state': submissionState,
        'talk_id': talkId,
        'title': title,
        'track': track,
        'user_id': userId,
        'talk_type': talkType,
      };
}
