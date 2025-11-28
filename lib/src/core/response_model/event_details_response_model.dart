// To parse this JSON data, do
//
//     final eventDetailsResponseModel = eventDetailsResponseModelFromJson(jsonString);

import 'dart:collection';
import 'dart:convert';

import 'package:intl_phone_number_input/intl_phone_number_input.dart';

EventDetailsResponseModel eventDetailsResponseModelFromJson(String str) =>
    EventDetailsResponseModel.fromJson(json.decode(str));

String eventDetailsResponseModelToJson(EventDetailsResponseModel data) =>
    json.encode(data.toJson());

class EventDetailsResponseModel {
  EventInfo eventInfo;
  List<EventPackage> eventPackages;
  List<EventPackageSchedule> eventPackageSchedules;
  List<EventPackageTicket> eventPackageTickets;
  String message;
  int status;

  EventDetailsResponseModel({
    required this.eventInfo,
    required this.eventPackages,
    required this.eventPackageSchedules,
    required this.eventPackageTickets,
    required this.message,
    required this.status,
  });

  factory EventDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      EventDetailsResponseModel(
        eventInfo: EventInfo.fromJson(json["event_info"]),
        eventPackages: List<EventPackage>.from(
            json["event_packages"].map((x) => EventPackage.fromJson(x))),
        eventPackageSchedules: List<EventPackageSchedule>.from(
            json["event_package_schedules"]
                .map((x) => EventPackageSchedule.fromJson(x))),
        eventPackageTickets: List<EventPackageTicket>.from(
            json["event_package_tickets"]
                .map((x) => EventPackageTicket.fromJson(x))),
        message: json["message"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "event_info": eventInfo.toJson(),
        "event_packages":
            List<dynamic>.from(eventPackages.map((x) => x.toJson())),
        "event_package_schedules":
            List<dynamic>.from(eventPackageSchedules.map((x) => x.toJson())),
        "event_package_tickets":
            List<dynamic>.from(eventPackageTickets.map((x) => x.toJson())),
        "message": message,
        "status": status,
      };
}

class EventInfo {
  String eventName;
  String eventDescription;
  String timezone;
  int eventStatus;
  String eventCustomUrl;
  DateTime startDatetime;
  String contactEmail;
  String organizedBy;
  String contactNumber;
  String location;
  int eventType;
  String eventWebsite;
  int eventId;
  DateTime endDatetime;
  int? orgId; // Multi-org support
  String? currency; // Multi-currency support
  String? eventLocation; // Alternate field name for location

  EventInfo({
    required this.eventName,
    required this.eventDescription,
    required this.timezone,
    required this.eventStatus,
    required this.eventCustomUrl,
    required this.startDatetime,
    required this.contactEmail,
    required this.organizedBy,
    required this.contactNumber,
    required this.location,
    required this.eventType,
    required this.eventWebsite,
    required this.eventId,
    required this.endDatetime,
    this.orgId,
    this.currency,
    this.eventLocation,
  });

  factory EventInfo.fromJson(Map<String, dynamic> json) => EventInfo(
        eventName: json["event_name"],
        eventDescription: json["event_description"],
        timezone: json["timezone"],
        eventStatus: json["event_status"],
        eventCustomUrl: json["event_custom_url"],
        startDatetime: DateTime.parse(json["start_datetime"]),
        contactEmail: json["contact_email"],
        organizedBy: json["organized_by"],
        contactNumber: json["contact_number"],
        location: json["location"],
        eventType: json["event_type"],
        eventWebsite: json["event_website"],
        eventId: json["event_id"],
        endDatetime: DateTime.parse(json["end_datetime"]),
        orgId: json["org_id"],
        currency: json["currency"],
        eventLocation: json["event_location"],
      );

  Map<String, dynamic> toJson() => {
        "event_name": eventName,
        "event_description": eventDescription,
        "timezone": timezone,
        "event_status": eventStatus,
        "event_custom_url": eventCustomUrl,
        "start_datetime": startDatetime.toIso8601String(),
        "contact_email": contactEmail,
        "organized_by": organizedBy,
        "contact_number": contactNumber,
        "location": location,
        "event_type": eventType,
        "event_website": eventWebsite,
        "event_id": eventId,
        "end_datetime": endDatetime.toIso8601String(),
        if (orgId != null) "org_id": orgId,
        if (currency != null) "currency": currency,
        if (eventLocation != null) "event_location": eventLocation,
      };
}

class EventPackageSchedule {
  int packageId;
  String packageName;
  List<Schedule> schedules;

  EventPackageSchedule({
    required this.packageId,
    required this.packageName,
    required this.schedules,
  });

  factory EventPackageSchedule.fromJson(Map<String, dynamic> json) =>
      EventPackageSchedule(
        packageId: json["package_id"],
        packageName: json["package_name"],
        schedules: List<Schedule>.from(
            json["schedules"].map((x) => Schedule.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "package_id": packageId,
        "package_name": packageName,
        "schedules": List<dynamic>.from(schedules.map((x) => x.toJson())),
      };
}

class Schedule {
  DateTime scheduleEnd;
  int packageId;
  DateTime scheduleStart;
  bool isForAll;
  String forAllData;
  int eventId;
  int eventPackageScheduleId;
  String scheduleTitle;
  int scheduleStatus;
  dynamic workshopDetails;

  Schedule({
    required this.scheduleEnd,
    required this.packageId,
    required this.scheduleStart,
    required this.isForAll,
    required this.forAllData,
    required this.eventId,
    required this.eventPackageScheduleId,
    required this.scheduleTitle,
    required this.scheduleStatus,
    required this.workshopDetails,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) => Schedule(
        scheduleEnd: DateTime.parse(json["schedule_end"]),
        packageId: json["package_id"],
        scheduleStart: DateTime.parse(json["schedule_start"]),
        isForAll: json["is_for_all"],
        forAllData: json["for_all_data"],
        eventId: json["event_id"],
        eventPackageScheduleId: json["event_package_schedule_id"],
        scheduleTitle: json["schedule_title"],
        scheduleStatus: json["schedule_status"],
        workshopDetails: json["workshop_details"],
      );

  Map<String, dynamic> toJson() => {
        "schedule_end": scheduleEnd.toIso8601String(),
        "package_id": packageId,
        "schedule_start": scheduleStart.toIso8601String(),
        "is_for_all": isForAll,
        "for_all_data": forAllData,
        "event_id": eventId,
        "event_package_schedule_id": eventPackageScheduleId,
        "schedule_title": scheduleTitle,
        "schedule_status": scheduleStatus,
        "workshop_details": workshopDetails,
      };
}

class EventPackageTicket {
  int packageId;
  String packageName;
  List<Ticket> tickets;
  List<AddOn> addOns;

  EventPackageTicket({
    required this.packageId,
    required this.packageName,
    required this.tickets,
    required this.addOns,
  });

  factory EventPackageTicket.fromJson(Map<String, dynamic> json) =>
      EventPackageTicket(
        packageId: json["package_id"],
        packageName: json["package_name"],
        tickets:
            List<Ticket>.from(json["tickets"].map((x) => Ticket.fromJson(x))),
        addOns: json["add_ons"] != null
            ? List<AddOn>.from(json["add_ons"].map((x) => AddOn.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "package_id": packageId,
        "package_name": packageName,
        "tickets": List<dynamic>.from(tickets.map((x) => x.toJson())),
        "add_ons": List<dynamic>.from(addOns.map((x) => x.toJson())),
      };
}

class Ticket {
  int currentAvailableCount;
  int actualPrice;
  int gst;
  int ticketStatus;
  int? maxPersonsPerTicket;
  int gatewayCharges;
  int perOrderLimit;
  int currencyType;
  int minPersonsPerTicket;
  int price;
  DateTime validTill;
  int discount;
  String subDescription;
  bool canSeeRemainingTickets;
  int ticketId;
  String ticketDescription;
  String ticketName;
  int maxQuantity;
  DateTime validFrom;
  int packageId;
  int? selectedTicketCount;
  List<AttendeeDetails?> attendeeDetails;
  List<int> dropDownValues;
  DateTime ticketStartDate;
  DateTime ticketEndDate;

  Ticket({
    required this.currentAvailableCount,
    required this.actualPrice,
    required this.gst,
    required this.ticketStatus,
    this.maxPersonsPerTicket,
    required this.gatewayCharges,
    required this.perOrderLimit,
    required this.currencyType,
    required this.minPersonsPerTicket,
    required this.price,
    required this.validTill,
    required this.discount,
    required this.subDescription,
    required this.canSeeRemainingTickets,
    required this.ticketId,
    required this.ticketDescription,
    required this.ticketName,
    required this.maxQuantity,
    required this.validFrom,
    required this.packageId,
    required this.selectedTicketCount,
    required this.attendeeDetails,
    required this.dropDownValues,
    required this.ticketStartDate,
    required this.ticketEndDate,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    int min = json["min_persons_per_ticket"];
    int max = json["max_persons_per_ticket"] ?? 10;
    List<int> dropDownValues = [];
    for (int i = min - 1; i < max; i++) {
      if (i < max) {
        dropDownValues.add(i + 1);
      }
    }
    return Ticket(
        currentAvailableCount: json["current_available_count"],
        actualPrice: json["actual_price"],
        gst: json["gst"],
        ticketStatus: json["ticket_status"],
        maxPersonsPerTicket: json["max_persons_per_ticket"],
        gatewayCharges: json["gateway_charges"],
        perOrderLimit: json["per_order_limit"],
        currencyType: json["currency_type"],
        minPersonsPerTicket: json["min_persons_per_ticket"],
        price: json["price"],
        validTill: DateTime.parse(json["valid_till"]),
        discount: json["discount"],
        subDescription: json["sub_description"],
        canSeeRemainingTickets: json["can_see_remaining_tickets"],
        ticketId: json["ticket_id"],
        ticketDescription: json["ticket_description"]??'',
        ticketName: json["ticket_name"],
        maxQuantity: json["max_quantity"],
        validFrom: DateTime.parse(json["valid_from"]),
        packageId: json["package_id"],
        ticketStartDate: DateTime.parse(json["ticket_start_date"]),
        ticketEndDate: DateTime.parse(json["ticket_end_date"]),
        selectedTicketCount: dropDownValues.firstOrNull,
        attendeeDetails: [],
        dropDownValues: dropDownValues);
  }

  Map<String, dynamic> toJson() => {
        "current_available_count": currentAvailableCount,
        "actual_price": actualPrice,
        "gst": gst,
        "ticket_status": ticketStatus,
        "max_persons_per_ticket": maxPersonsPerTicket,
        "gateway_charges": gatewayCharges,
        "per_order_limit": perOrderLimit,
        "currency_type": currencyType,
        "min_persons_per_ticket": minPersonsPerTicket,
        "price": price,
        "valid_till": validTill.toIso8601String(),
        "discount": discount,
        "sub_description": subDescription,
        "can_see_remaining_tickets": canSeeRemainingTickets,
        "ticket_id": ticketId,
        "ticket_description": ticketDescription,
        "ticket_name": ticketName,
        "max_quantity": maxQuantity,
        "valid_from": validFrom.toIso8601String(),
        "package_id": packageId,
        "ticket_start_date": ticketStartDate,
        "ticket_end_date": ticketEndDate,
      };
}

class EventPackage {
  DateTime eventPackageStartDate;
  DateTime eventPackageEndDate;
  int packageStatus;
  String packageName;
  int eventId;
  String packageDescription;
  int packageId;

  EventPackage({
    required this.eventPackageStartDate,
    required this.eventPackageEndDate,
    required this.packageStatus,
    required this.packageName,
    required this.eventId,
    required this.packageDescription,
    required this.packageId,
  });

  factory EventPackage.fromJson(Map<String, dynamic> json) => EventPackage(
        eventPackageStartDate: DateTime.parse(json["event_package_start_date"]),
        eventPackageEndDate: DateTime.parse(json["event_package_end_date"]),
        packageStatus: json["package_status"],
        packageName: json["package_name"],
        eventId: json["event_id"],
        packageDescription: json["package_description"],
        packageId: json["package_id"],
      );

  Map<String, dynamic> toJson() => {
        "event_package_start_date":
            "${eventPackageStartDate.year.toString().padLeft(4, '0')}-${eventPackageStartDate.month.toString().padLeft(2, '0')}-${eventPackageStartDate.day.toString().padLeft(2, '0')}",
        "event_package_end_date":
            "${eventPackageEndDate.year.toString().padLeft(4, '0')}-${eventPackageEndDate.month.toString().padLeft(2, '0')}-${eventPackageEndDate.day.toString().padLeft(2, '0')}",
        "package_status": packageStatus,
        "package_name": packageName,
        "event_id": eventId,
        "package_description": packageDescription,
        "package_id": packageId,
      };
}

class AttendeeDetails {
  final String email;
  final PhoneNumber mobileNumber;
  final String firstName;
  final String lastName;
  final String gender;
  final String dob;
  final String address;
  final String tShirtSize;
  final String organization;
  final String industry;
  final String yearsOfExperience;
  final bool checkMark;
  final bool validated;
  final bool networkingCheck;
  final String country;
  final String city;
  final List<AddOn> addOns;

  AttendeeDetails(
    this.email,
    this.mobileNumber,
    this.firstName,
    this.lastName,
    this.gender,
    this.dob,
    this.address,
    this.tShirtSize,
    this.organization,
    this.industry,
    this.checkMark,
    this.yearsOfExperience,
    this.validated,
    this.networkingCheck,
    this.city,
    this.country,
    this.addOns,
  );

  Map<String, dynamic> toJson() => {
        "id": 0,
        "first_name": firstName,
        "last_name": lastName,
        "org_name": organization,
        "industry": industry,
        "designation": "sdfsdf",
        "years_of_experience": yearsOfExperience,
        "date_of_birth": dob,
        "gender": gender == "Male"
            ? "1"
            : gender == "Female"
                ? "2"
                : "3",
        "email_id": email,
        "phone_number": mobileNumber.phoneNumber,
        "address": address,
        "tShirtSize": tShirtSize,
        "networkingCheck": networkingCheck,
        "country": country,
        "city": city,
        "add_ons": networkingCheck
            ? addOns.map((e) => {'id': e.ticketId}).toList()
            : [],
      };
}

class AddOn {
  DateTime ticketEndDate;
  DateTime validFrom;
  int ticketId;
  int actualPrice;
  int isAddOn;
  String ticketDescription;
  int price;
  int maxQuantity;
  bool canSeeRemainingTickets;
  String ticketName;
  int minPersonsPerTicket;
  int currentAvailableCount;
  int currencyType;
  int discount;
  int gatewayCharges;
  int? maxPersonsPerTicket;
  int perOrderLimit;
  int ticketStatus;
  int gst;
  DateTime validTill;
  int packageId;
  String subDescription;
  DateTime ticketStartDate;

  AddOn({
    required this.ticketEndDate,
    required this.validFrom,
    required this.ticketId,
    required this.actualPrice,
    required this.isAddOn,
    required this.ticketDescription,
    required this.price,
    required this.maxQuantity,
    required this.canSeeRemainingTickets,
    required this.ticketName,
    required this.minPersonsPerTicket,
    required this.currentAvailableCount,
    required this.currencyType,
    required this.discount,
    required this.gatewayCharges,
    required this.maxPersonsPerTicket,
    required this.perOrderLimit,
    required this.ticketStatus,
    required this.gst,
    required this.validTill,
    required this.packageId,
    required this.subDescription,
    required this.ticketStartDate,
  });

  factory AddOn.fromJson(Map<String, dynamic> json) => AddOn(
        ticketEndDate: DateTime.parse(json["ticket_end_date"]),
        validFrom: DateTime.parse(json["valid_from"]),
        ticketId: json["ticket_id"],
        actualPrice: json["actual_price"],
        isAddOn: json["is_add_on"],
        ticketDescription: json["ticket_description"],
        price: json["price"],
        maxQuantity: json["max_quantity"],
        canSeeRemainingTickets: json["can_see_remaining_tickets"],
        ticketName: json["ticket_name"],
        minPersonsPerTicket: json["min_persons_per_ticket"],
        currentAvailableCount: json["current_available_count"],
        currencyType: json["currency_type"],
        discount: json["discount"],
        gatewayCharges: json["gateway_charges"],
        maxPersonsPerTicket: json["max_persons_per_ticket"],
        perOrderLimit: json["per_order_limit"],
        ticketStatus: json["ticket_status"],
        gst: json["gst"],
        validTill: DateTime.parse(json["valid_till"]),
        packageId: json["package_id"],
        subDescription: json["sub_description"],
        ticketStartDate: DateTime.parse(json["ticket_start_date"]),
      );

  Map<String, dynamic> toJson() => {
        "ticket_end_date": ticketEndDate.toIso8601String(),
        "valid_from": validFrom.toIso8601String(),
        "ticket_id": ticketId,
        "actual_price": actualPrice,
        "is_add_on": isAddOn,
        "ticket_description": ticketDescription,
        "price": price,
        "max_quantity": maxQuantity,
        "can_see_remaining_tickets": canSeeRemainingTickets,
        "ticket_name": ticketName,
        "min_persons_per_ticket": minPersonsPerTicket,
        "current_available_count": currentAvailableCount,
        "currency_type": currencyType,
        "discount": discount,
        "gateway_charges": gatewayCharges,
        "max_persons_per_ticket": maxPersonsPerTicket,
        "per_order_limit": perOrderLimit,
        "ticket_status": ticketStatus,
        "gst": gst,
        "valid_till": validTill.toIso8601String(),
        "package_id": packageId,
        "sub_description": subDescription,
        "ticket_start_date": ticketStartDate.toIso8601String(),
      };
}
