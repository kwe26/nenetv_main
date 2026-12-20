import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:http/http.dart' as http;
import 'package:nenetv/config.dart';
import 'package:nenetv/pages/player.dart';

class HomeRoute extends StatefulWidget {
  const HomeRoute({super.key});

  @override
  State<HomeRoute> createState() => _HomeRouteState();
}

class _HomeRouteState extends State<HomeRoute> {
  bool isLoading = true;
  List<Map> channels = [];

  @override
  void initState() {
    super.initState();
    checkUrlAndProceed();
  }

  ScrollController scrlM3Nav = ScrollController();

  void checkUrlAndProceed() async {
    var response = await http.get(Uri.parse("${Config.uri}/list/channels"));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      // Success!! Eurekaaa!!!
      setState(() {
        channels = List.from(data);
        isLoading = false;
      });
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
      body: isLoading
          ? Center(
              child: M3ELoadingIndicator(
                variant: M3ELoadingIndicatorVariant.defaultStyle,
                size: 104,
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  for (var country in channels)
                    SizedBox(
                      width: 1000,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: .start,
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                country['name'],
                                style: TextStyle(fontSize: 20),
                              ),
                              for (var chanl in List.from(country['channels']))
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    maxHeight: 140,
                                    minHeight: 120,
                                    maxWidth: 1000,
                                  ),
                                  child: M3ECard(
                                    variant: M3ECardVariant.elevated,
                                    enabled: true,
                                    expanded: false,
                                    vertical: false,
                                    onPressed: () {
                                      Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => PlayerPage(stream: chanl['streamString'], name: chanl['name'])));
                                    },
                                    headline: chanl['name'],
                                    subhead: 'Subhead',
                                    supportingText:
                                        'Supporting text for the card body.',
                                    media: SizedBox(
                                      width: 80,
                                      height: 80,
                                      child: Padding(padding: const EdgeInsets.all(8.0), child: Image.network(
                                        chanl['image'],
                                        fit: BoxFit.cover,
                                      ),),
                                    ),
                                    contentOnMedia: false,
                                    contentOverlayPlate: false,
                                    dividerAfterMedia: false,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
