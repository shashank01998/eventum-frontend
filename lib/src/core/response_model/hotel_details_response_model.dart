// To parse this JSON data, do
//
//     final hotelDetailsResponseModel = hotelDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

HotelDetailsResponseModel hotelDetailsResponseModelFromJson(String str) =>
    HotelDetailsResponseModel.fromJson(json.decode(str));

String hotelDetailsResponseModelToJson(HotelDetailsResponseModel data) =>
    json.encode(data.toJson());

class HotelDetailsResponseModel {
  List<EventHotel>? eventHotels;
  String? message;
  bool? status;
  int? code;

  HotelDetailsResponseModel({
    this.eventHotels,
    this.message,
    this.status,
    this.code,
  });

  factory HotelDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      HotelDetailsResponseModel(
        eventHotels: json["event_hotels"] == null
            ? []
            : List<EventHotel>.from(
                json["event_hotels"]!.map((x) => EventHotel.fromJson(x))),
        message: json["message"],
        status: json["status"],
        code: json["code"],
      );

  Map<String, dynamic> toJson() => {
        "event_hotels": eventHotels == null
            ? []
            : List<dynamic>.from(eventHotels!.map((x) => x.toJson())),
        "message": message,
        "status": status,
        "code": code,
      };
}

class EventHotel {
  int? eventHotelId;
  String? eventHotelName;
  String? eventHotelAddress;
  int? currentRoomCount;
  List<Room>? rooms;

  EventHotel({
    this.eventHotelId,
    this.eventHotelName,
    this.eventHotelAddress,
    this.currentRoomCount,
    this.rooms,
  });

  factory EventHotel.fromJson(Map<String, dynamic> json) => EventHotel(
        eventHotelId: json["event_hotel_id"],
        eventHotelName: json["event_hotel_name"],
        eventHotelAddress: json["event_hotel_address"],
        currentRoomCount: json["current_room_count"],
        rooms: json["rooms"] == null
            ? []
            : List<Room>.from(json["rooms"]!.map((x) => Room.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "event_hotel_id": eventHotelId,
        "event_hotel_name": eventHotelName,
        "event_hotel_address": eventHotelAddress,
        "current_room_count": currentRoomCount,
        "rooms": rooms == null
            ? []
            : List<dynamic>.from(rooms!.map((x) => x.toJson())),
      };
}

class Room {
  int? roomType;
  int? status;
  int? gst;
  int? serviceCharge;
  int? pricePerNight;

  Room({
    this.roomType,
    this.status,
    this.gst,
    this.serviceCharge,
    this.pricePerNight,
  });

  factory Room.fromJson(Map<String, dynamic> json) => Room(
        roomType: json["room_type"],
        status: json["status"],
        gst: json["gst"],
        serviceCharge: json["service_charge"],
        pricePerNight: json["price_per_night"],
      );

  Map<String, dynamic> toJson() => {
        "room_type": roomType,
        "status": status,
        "gst": gst,
        "service_charge": serviceCharge,
        "price_per_night": pricePerNight,
      };
}
