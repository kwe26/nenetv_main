import 'package:material_ui/material_ui.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:http/http.dart' as http;
import 'package:nenetv/config.dart';
import 'package:nenetv/pages/home.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    checkUrlAndProceed();
  }

  void checkUrlAndProceed() async {
    var response = await http.get(Uri.parse("${Config.uri}/index"));

    if (response.statusCode == 200) {
      // Success!! Eurekaaa!!!
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => HomePage()));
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
        titleText: 'NeneTV',
        subtitleText: null,
        centerTitle: false,
        variant: M3EAppBarVariant.small,
        hideMode: M3EAppBarHideMode.none,
        density: M3EAppBarDensity.compact,
        shapeFamily: M3EAppBarShapeFamily.square,
        safeArea: true,
        leading: const Icon(M3EIcons.tv),
        actions: const <Widget>[],
      ),
      body: Center(child: SizedBox(width: 200,child: M3EProgressIndicator.linearWavy())),

    );
  }
}
