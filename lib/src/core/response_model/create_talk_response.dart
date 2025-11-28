// talk_response_model.dart

import 'dart:convert';

TalkResponse talkResponseModelFromJson(String str) => TalkResponse.fromJson(json.decode(str));


class TalkResponse {
  TalkResponse({
    required this.code,
    required this.message,
    required this.status,
    required this.data,
  });

  final int code;
  final String message;
  final bool status;
  final TalkData data;

  factory TalkResponse.fromJson(Map<String, dynamic> json) => TalkResponse(
    code: json['code'] as int,
    message: json['message'] as String,
    status: json['status'] as bool,
    data: TalkData.fromJson(json['data'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'code': code,
    'message': message,
    'status': status,
  };
}

class TalkData {
  TalkData({
    required this.talkId,
  });


  final int talkId;


  factory TalkData.fromJson(Map<String, dynamic> json) => TalkData(
    talkId: json['talk_id'] as int,
  );

}

