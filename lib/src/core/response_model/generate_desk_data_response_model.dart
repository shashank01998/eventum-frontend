// To parse this JSON data, do
//
//     final generateDeskDataResponseModel = generateDeskDataResponseModelFromJson(jsonString);

import 'dart:convert';

GenerateDeskDataResponseModel generateDeskDataResponseModelFromJson(String str) => GenerateDeskDataResponseModel.fromJson(json.decode(str));

String generateDeskDataResponseModelToJson(GenerateDeskDataResponseModel data) => json.encode(data.toJson());

class GenerateDeskDataResponseModel {
  String? message;
  AlphabetsCount? alphabetsCount;
  Deskview? deskview;
  List<Registration>? registrations;
  int? registrationsLength;
  List<int>? vipDesk;

  GenerateDeskDataResponseModel({
    this.message,
    this.alphabetsCount,
    this.deskview,
    this.registrations,
    this.registrationsLength,
    this.vipDesk,
  });

  factory GenerateDeskDataResponseModel.fromJson(Map<String, dynamic> json) => GenerateDeskDataResponseModel(
    message: json["message"],
    alphabetsCount: json["alphabets_count"] == null ? null : AlphabetsCount.fromJson(json["alphabets_count"]),
    deskview: json["deskview"] == null ? null : Deskview.fromJson(json["deskview"]),
    registrations: json["registrations"] == null ? [] : List<Registration>.from(json["registrations"]!.map((x) => Registration.fromJson(x))),
    registrationsLength: json["registrations_length"],
    vipDesk: json["vip_desk"] == null ? [] : List<int>.from(json["vip_desk"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "alphabets_count": alphabetsCount?.toJson(),
    "deskview": deskview?.toJson(),
    "registrations": registrations == null ? [] : List<dynamic>.from(registrations!.map((x) => x.toJson())),
    "registrations_length": registrationsLength,
    "vip_desk": vipDesk == null ? [] : List<dynamic>.from(vipDesk!.map((x) => x)),
  };
}

class AlphabetsCount {
  int? a;
  int? b;
  int? c;
  int? d;
  int? e;
  int? f;
  int? g;
  int? h;
  int? i;
  int? j;
  int? k;
  int? l;
  int? m;
  int? n;
  int? o;
  int? p;
  int? q;
  int? r;
  int? s;
  int? t;
  int? u;
  int? v;
  int? w;
  int? x;
  int? y;
  int? z;

  AlphabetsCount({
    this.a,
    this.b,
    this.c,
    this.d,
    this.e,
    this.f,
    this.g,
    this.h,
    this.i,
    this.j,
    this.k,
    this.l,
    this.m,
    this.n,
    this.o,
    this.p,
    this.q,
    this.r,
    this.s,
    this.t,
    this.u,
    this.v,
    this.w,
    this.x,
    this.y,
    this.z,
  });

  factory AlphabetsCount.fromJson(Map<String, dynamic> json) => AlphabetsCount(
    a: json["a"],
    b: json["b"],
    c: json["c"],
    d: json["d"],
    e: json["e"],
    f: json["f"],
    g: json["g"],
    h: json["h"],
    i: json["i"],
    j: json["j"],
    k: json["k"],
    l: json["l"],
    m: json["m"],
    n: json["n"],
    o: json["o"],
    p: json["p"],
    q: json["q"],
    r: json["r"],
    s: json["s"],
    t: json["t"],
    u: json["u"],
    v: json["v"],
    w: json["w"],
    x: json["x"],
    y: json["y"],
    z: json["z"],
  );

  Map<String, dynamic> toJson() => {
    "a": a,
    "b": b,
    "c": c,
    "d": d,
    "e": e,
    "f": f,
    "g": g,
    "h": h,
    "i": i,
    "j": j,
    "k": k,
    "l": l,
    "m": m,
    "n": n,
    "o": o,
    "p": p,
    "q": q,
    "r": r,
    "s": s,
    "t": t,
    "u": u,
    "v": v,
    "w": w,
    "x": x,
    "y": y,
    "z": z,
  };
}

class Deskview {
  Desk? desk1;
  Desk? desk2;
  Desk? desk3;

  Deskview({
    this.desk1,
    this.desk2,
    this.desk3,
  });

  factory Deskview.fromJson(Map<String, dynamic> json) => Deskview(
    desk1: json["desk1"] == null ? null : Desk.fromJson(json["desk1"]),
    desk2: json["desk2"] == null ? null : Desk.fromJson(json["desk2"]),
    desk3: json["desk3"] == null ? null : Desk.fromJson(json["desk3"]),
  );

  Map<String, dynamic> toJson() => {
    "desk1": desk1?.toJson(),
    "desk2": desk2?.toJson(),
    "desk3": desk3?.toJson(),
  };
}

class Desk {
  String? from;
  String? to;
  int? total;

  Desk({
    this.from,
    this.to,
    this.total,
  });

  factory Desk.fromJson(Map<String, dynamic> json) => Desk(
    from: json["from"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "from": from,
    "to": to,
    "total": total,
  };
}

class Registration {
  String? firstName;
  String? lastName;
  String? bookingUniqueCode;
  String? attendeeUniqueId;

  Registration({
    this.firstName,
    this.lastName,
    this.bookingUniqueCode,
    this.attendeeUniqueId,
  });

  factory Registration.fromJson(Map<String, dynamic> json) => Registration(
    firstName: json["first_name"],
    lastName: json["last_name"],
    bookingUniqueCode: json["booking_unique_code"],
    attendeeUniqueId: json["attendee_unique_id"],
  );

  Map<String, dynamic> toJson() => {
    "first_name": firstName,
    "last_name": lastName,
    "booking_unique_code": bookingUniqueCode,
    "attendee_unique_id": attendeeUniqueId,
  };
}
