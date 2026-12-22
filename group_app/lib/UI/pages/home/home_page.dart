import 'package:flutter/material.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/drawer_widget.dart';
import 'package:group_app/UI/widgets/event_cards.dart';
import 'package:group_app/UI/widgets/navbar_widget.dart';
import 'package:group_app/model/support/util/event_Enum.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedIndexNotifier,
      builder: (context, value, child) {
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
                      EventCards(event: EventEnum.sport),
                      EventCards(event: EventEnum.hangout),
                      EventCards(event: EventEnum.study),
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
      },
    );
  }
}
