import 'package:flutter/material.dart';

// 定义标签页数据
class TabItem {
  final String title;
  final Widget content;
  // 背景颜色
  TabItem({required this.title, required this.content});
}

class XTab extends StatefulWidget {
  const XTab({
    super.key,
    required this.tabs,
    this.spacing = 0,
    this.padding = const EdgeInsets.all(0),
    this.contentPadding = const EdgeInsets.all(5),
    this.defaultIndex = 0,
    this.backgroundColor = Colors.white,
    this.controller = const SizedBox.shrink()
  });

  final Color backgroundColor;

  // 标签页数据列表
  final List<TabItem> tabs;

  // 内容间隔
  final double spacing;

  // 全局Padding
  final EdgeInsetsGeometry padding;

  // 内容Padding
  final EdgeInsetsGeometry contentPadding;

  // 默认页
  final int defaultIndex;

  // 控制按钮
  final Widget controller;

  @override
  State<XTab> createState() => _XTabState();
}

class _XTabState extends State<XTab> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: widget.tabs.length,
      initialIndex: widget.defaultIndex,
      vsync: this,
    );

    // 添加监听器以在标签页更改时更新UI
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        drawerScrimColor: Colors.transparent,
        body: Column(
          spacing: widget.spacing,
          children: [
            Container(
                height: 65,
                padding: EdgeInsets.all(8),
                child: Container(
                  height: 40,
                  padding: EdgeInsets.only(left: 5, right: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TabBar(
                        controller: _tabController,
                        // 标签栏指示器颜色
                        indicatorColor: Colors.transparent,
                        // 分割线颜色
                        dividerColor: Colors.transparent,
                        overlayColor: WidgetStateProperty.all(
                            Colors.transparent),
                        // 选中标签文本
                        labelColor: Theme
                            .of(context)
                            .primaryColor,
                        // splashBorderRadius: BorderRadius.circular(5),
                        // 标签栏指示器高度
                        indicatorWeight: 3,
                        isScrollable: true,
                        tabAlignment: TabAlignment.start,
                        indicatorAnimation: TabIndicatorAnimation.elastic,
                        // 标签栏高度
                        indicatorSize: TabBarIndicatorSize.label,
                        // 标签页列表
                        tabs:
                        widget.tabs
                            .map((tab) => Tab(child: Text(tab.title)))
                            .toList(),
                      ),
                      Spacer(),
                      widget.controller
                    ],
                  ),
                )
            ),
            Expanded(
              child: Container(
                padding: widget.contentPadding,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: widget.backgroundColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  // 使用AnimatedSwitcher实现淡入淡出效果
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 100),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: SizedBox.expand(
                      key: ValueKey<int>(_tabController.index),
                      child: widget.tabs[_tabController.index].content,
                    ),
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