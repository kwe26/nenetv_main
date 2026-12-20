import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:http/http.dart' as http;
import 'package:nenetv/config.dart';
import 'package:video_player/video_player.dart';

class PlayerPage extends StatefulWidget {
  final String stream;
  final String name;
  const PlayerPage({super.key, required this.stream, required this.name});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  bool isLoading = true;
  late VideoPlayerController _controller;
  Map<String, dynamic> channelInfo = {};

  @override
  void initState() {
    super.initState();
    _controller =
        VideoPlayerController.networkUrl(
            Uri.parse("${Config.uri}/proxy/channel/${widget.stream}"),
          )
          ..initialize().then((_) {
            // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
            setState(() {});
            _controller.play();
          });
    checkUrlAndProceed();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  void checkUrlAndProceed() async {
    var response = await http.get(Uri.parse("${Config.uri}/channelinfo/${widget.stream}"));

    if (response.statusCode == 200) {
      setState(() {
        isLoading = false;
      });
      channelInfo = jsonDecode(response.body);
    } else {
      M3EDialog.show(
        context,
        dialog: M3EDialog(
          title: "Connection Error",
          content: Text("We are unable to connect into NeneTV Server!"),
          actions: <Widget>[
            M3EButton.text(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            M3EButton.text(
              onPressed: () {
                checkUrlAndProceed();
                Navigator.pop(context);
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: M3EAppBar.top(
        titleText: widget.name,
        subtitleText: null,
        centerTitle: false,
        variant: M3EAppBarVariant.small,
        hideMode: M3EAppBarHideMode.none,
        density: M3EAppBarDensity.regular,
        shapeFamily: M3EAppBarShapeFamily.square,
        safeArea: true,
        leading: M3EIconButton(
          icon: Icon(Icons.arrow_back),
          variant: .standard,
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: const <Widget>[],
      ),
      body: isLoading
          ? Center(
              child: SizedBox(
                width: 200,
                child: M3EProgressIndicator.linearWavy(),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                mainAxisAlignment: .start,
                crossAxisAlignment: .start,
                children: [
                  Center(
                    child: _controller.value.isInitialized
                        ? SizedBox(
                          height: 200,
                          width: MediaQuery.of(context).size.width,
                          child: AspectRatio(
                              aspectRatio: _controller.value.aspectRatio,
                              child: VideoPlayer(_controller),
                            ),
                        )
                        : SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 200,
                          child: Center(child: M3ELoadingIndicator(),),
                        ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: .start,
                      crossAxisAlignment: .start,
                      children: [
                        Text("${channelInfo['name']} ${channelInfo['always']? "": "(Not 24*7)"}", style: TextStyle(
                          fontSize: 18
                        ),),
                        Text(channelInfo['country'], style: TextStyle(
                          fontSize: 8
                        ),)
                      ],
                    ),
                  ),
                  const M3EDivider()
                ],
              ),
            ),
    );
  }
}
