import 'package:flutter/material.dart';
import 'package:stack1/Animated%20Container/animated_container.dart';
import 'package:stack1/Animated%20CrossFade/animated_crossfade_screen.dart';
import 'package:stack1/Animation%20Controller/animation_controller_screen.dart';
import 'package:stack1/BackdropFilter/animated_glassy_screen.dart';
import 'package:stack1/BackdropFilter/backdrop_filter_screen.dart';
import 'package:stack1/BackdropFilter/practice_backdrop_screen.dart';
import 'package:stack1/Data%20Table/data_table_screen.dart';
import 'package:stack1/Data%20Table/sorting&row_selection_screen.dart';
import 'package:stack1/Dismissible/dismissible_screen.dart';
import 'package:stack1/Dismissible/silverlist_dismissible_screen.dart';
import 'package:stack1/Dragabble%20and%20DragTarget/InteractiveViewer.dart';
import 'package:stack1/Dragabble%20and%20DragTarget/draggable_screen.dart';
import 'package:stack1/Dragabble%20and%20DragTarget/fruit_drop_game.dart';
import 'package:stack1/Dragabble%20and%20DragTarget/long_press_draggable.dart';
import 'package:stack1/Expansion%20Tile/expansion_tile.dart';
import 'package:stack1/List%20Wheel%20Scroll%20View/ios_style_number_picker.dart';
import 'package:stack1/List%20Wheel%20Scroll%20View/list_wheel_scrollview_screen.dart';
import 'package:stack1/Page%20View/dot_inidcator_screen.dart';
import 'package:stack1/Page%20View/pageview_screen.dart';
import 'package:stack1/ReorderAble%20ListView/reorderable_listView_screen.dart';
import 'package:stack1/Stepper/stepper_screen.dart';
import 'package:stack1/Toast/toast_screen.dart';
import 'package:stack1/Tool%20Tip/tool_tip_screen.dart';
import 'package:stack1/Tween%20Animation%20Builder/tween_animation_builder_screen.dart';
import 'package:stack1/Page%20View/auto_slider_screen.dart';
import 'package:stack1/paractice_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ToastScreen(),
    );
  }
}