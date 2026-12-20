import 'package:material_ui/material_ui.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:http/http.dart' as http;
import 'package:nenetv/config.dart';
import 'package:nenetv/pages/routes/home.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    checkUrlAndProceed();
  }

  ScrollController scrlM3Nav = ScrollController();

  void checkUrlAndProceed() async {
    var response = await http.get(Uri.parse("${Config.uri}/index"));

    if (response.statusCode == 200) {
      // Success!! Eurekaaa!!!
      print("works!");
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

  int indexSel = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: M3ETheme.of(context).brightness == .dark
      //     ? Color.fromRGBO(55, 44, 48, 1)
      //     : Color.fromRGBO(238, 187, 240, 1),
      appBar: M3EAppBar.top(
        titleText: 'Welcome to NeneTV',
        subtitleText: null,
        centerTitle: false,
        variant: M3EAppBarVariant.mediumFlexible,
        hideMode: M3EAppBarHideMode.none,
        density: M3EAppBarDensity.regular,
        shapeFamily: M3EAppBarShapeFamily.square,
        safeArea: true,
        actions: const <Widget>[],
      ),
      body: indexSel == 0 ? HomeRoute() : Center(child: Icon(Icons.error),),
      bottomNavigationBar: M3ENavigationBar(
        destinations: const <M3ENavigationBarDestination>[
          M3ENavigationBarDestination(icon: Icon(M3EIcons.home), label: 'Home'),
          M3ENavigationBarDestination(
            icon: Icon(M3EIcons.category),
            label: 'Browse',
            badgeDot: false,
          ),
          M3ENavigationBarDestination(
            icon: Icon(M3EIcons.library_books),
            label: 'Library',
          ),
          M3ENavigationBarDestination(
            icon: Icon(M3EIcons.person),
            label: 'Profile',
          ),
        ],
        selectedIndex: indexSel,
        onDestinationSelected: (int index) {
          setState(() {
            indexSel = index;
          });
        },
        autoLayout: true,
        layout: M3ENavBarLayout.wide,
        alignment: M3ENavBarAlignment.center,
        wideDestinationWidth: 128,
        labelBehavior: M3ENavBarLabelBehavior.alwaysShow,
        iconBehavior: M3ENavBarIconBehavior.alwaysShow,
        size: M3ENavBarSize.medium,
        shapeFamily: M3ENavBarShapeFamily.square,
        density: M3ENavBarDensity.regular,
        indicatorStyle: M3ENavBarIndicatorStyle.pill,
        hideOnScroll: true,
        scrollController: scrlM3Nav,
      ),
    );
  }
}
