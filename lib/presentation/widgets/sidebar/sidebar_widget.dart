import 'package:flutter/material.dart';
import 'collections_tree_widget.dart';
import 'history_list_widget.dart';

class SidebarWidget extends StatelessWidget {
  const SidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color, // Use card color (White in light, dark gray in dark)
        border: Border(
           right: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
            tabs: [
              Tab(text: "Collections"),
              Tab(text: "History"),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                CollectionsTreeWidget(),
                HistoryListWidget(),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}
