import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_module/view/widgets/video_widget.dart';
import 'package:video_module_example/view/pages/widgets/primary_video_control_widget.dart';
import 'package:video_module_example/view/pages/widgets/secondary_video_control_widget.dart';

import '../../bl/main_bloc/main_bloc.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            appBar: AppBar(
              title: const Text('Video Model Example app'),
            ),
            body: BlocProvider(
              create: (context) => MainBloc(),
              child: BlocConsumer<MainBloc, MainState>(
                listener: (context, state) {
                  // TODO: implement listener
                },
                builder: (context, state) {
                  return Container(
                      alignment: Alignment.center,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                const SizedBox(
                                    height: 100,
                                    child: PrimaryVideoControlWidget()),
                                Expanded(
                                  child: LayoutBuilder(
                                    builder: (BuildContext, BoxConstraints) {
                                      return VideoWidget(
                                          BoxConstraints.maxHeight,
                                          BoxConstraints.maxWidth,
                                          0);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                              child: Column(
                            children: [
                              const SizedBox(
                                  height: 100,
                                  child: SecondaryVideoControlWidget()),
                              Expanded(
                                child: LayoutBuilder(
                                  builder: (BuildContext, BoxConstraints) {
                                    return VideoWidget(BoxConstraints.maxHeight,
                                        BoxConstraints.maxWidth, 1);
                                  },
                                ),
                              ),
                            ],
                          ))
                        ],
                      ));
                },
              ),
            )));
  }
}
