class Song {
  late String name;
  late String artist;
  late String url;

  Song({required this.name, required this.artist, required this.url});
}

final List<Song> songs = [
  Song(name: "Tapos Na", artist: 'Earl Agustin', url: 'music/tapos.mp3'),
  Song(name: "Pagtingin", artist: 'Ben&Ben', url: 'music/pagtingin.mp3'),
  Song(name: "Indak", artist: 'Up Dharma Down', url: 'music/indak.mp3'),
  Song(name: "Luna", artist: 'Up Dharma Down', url: 'music/luna.mp3'),
  Song(name: "Rosas", artist: 'Skusta Clee ft. Yuridope', url: 'music/rosas.mp3'),
];
