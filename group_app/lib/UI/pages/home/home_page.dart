import 'package:flutter/material.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/drawer_widget.dart';
import 'package:group_app/UI/widgets/navbar_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppbarWidget(title: "HomePage").build(context),
      ),
      drawer: DrawerWidget(),
      bottomNavigationBar: NavbarWidget(),

      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: SizedBox(
              width: double.infinity,
              child: CarouselView(
                itemExtent: 300,
                children: [
                  Card(color: Colors.red),
                  Card(color: Colors.blue),
                  Card(color: Colors.green),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: SizedBox(width: double.infinity, child: Text("BBB")),
          ),
          Expanded(flex: 1, child: SizedBox(width: double.infinity)),
        ],
      ),
    );
  }
}
