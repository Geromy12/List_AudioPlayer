import 'package:assignment3/model.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class songList extends StatefulWidget {
  const songList({super.key});

  @override
  State<songList> createState() => _songListState();
}

class _songListState extends State<songList> {
  final songAudio = songs;

  late AudioPlayer audioPlayer;
  int? currentIndex;

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();

    audioPlayer.playerStateStream.listen((e){
      if(e.processingState == ProcessingState.completed){
        setState(() {
          currentIndex = null;
        });
      }
    });

    audioPlayer.playingStream.listen((e){
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorite Songs"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: songAudio.length,
          itemBuilder: (_, index) {
            var data = songAudio[index];
            bool isPlaying = currentIndex == index && audioPlayer.playing;
            return Card(
              child: ListTile(
                title: Text(
                  data.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(data.artist),
                trailing: IconButton(
                  onPressed: () {
                    audioPlaying(index);
                  },
                  icon: isPlaying
                      ? Icon(Icons.pause, color: Colors.green)
                      : Icon(Icons.play_arrow, color: Colors.red),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
  
  void audioPlaying(int index) async {
    if (currentIndex == index) {
      if(audioPlayer.playing){
        await audioPlayer.pause();
      }else{
        await audioPlayer.play();
      }
    } else {
        await audioPlayer.setAsset(songAudio[index].url);
        await audioPlayer.play();
        currentIndex = index;
    }
    setState(() {});
  }
}
