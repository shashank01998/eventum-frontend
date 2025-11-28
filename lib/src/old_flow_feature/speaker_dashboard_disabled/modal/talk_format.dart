class TalkFormat {
  final String title;
  final int coSpeakerAllowed;

  TalkFormat({required this.title, required this.coSpeakerAllowed});
}

List<TalkFormat> talkFormats = [
  TalkFormat(title: 'Lighting Talk (9 min)', coSpeakerAllowed: 0),
  TalkFormat(title: 'Ted-like Talk (18 min)', coSpeakerAllowed: 1),
  //TalkFormat(title: 'Startup Pitch (18 min)', coSpeakerAllowed: 1),
  TalkFormat(title: 'Industry Case Study (30 min)', coSpeakerAllowed: 1),
  TalkFormat(title: 'Keynote (30 min)', coSpeakerAllowed: 1),
  TalkFormat(title: 'Workshop (3 hrs)', coSpeakerAllowed: 3),
];
