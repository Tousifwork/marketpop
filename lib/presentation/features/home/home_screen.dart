import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketpop/presentation/widgets/search_bar_widget.dart';
import 'package:marketpop/presentation/widgets/drawer_widgets.dart';
import '../../widgets/app_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // You'll use this key to open/close the drawers.
    final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: _scaffoldKey,
      endDrawer: buildEndDrawer(),
      drawer: buildDrawer(),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF5E5A9),
              Color(0xFFFBEA),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [

              //SizedBox(height: MediaQuery.of(context).padding.top + 0),
              HomeAppBarWidget(
                onMenuPressed: () {
                  _scaffoldKey.currentState?.openEndDrawer();
                },
                onNotificationPressed: () {
                  // TODO: Add notification icon pressed logic
                },
              ),
              const SizedBox(height: 20),
              SearchBarWidget(
                onFilterPressed: () {
                  _scaffoldKey.currentState?.openDrawer();
                },
              ),
              // TODO: Add other content for the home screen below
            ],
          ),
        ),
      ),
    );
  }
}
