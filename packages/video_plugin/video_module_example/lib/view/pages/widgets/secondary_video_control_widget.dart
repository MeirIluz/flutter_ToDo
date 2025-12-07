import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_module_example/bl/main_bloc/main_bloc.dart';
import 'package:video_module_example/global/enums/enums.dart';
import 'package:video_module_example/view/pages/widgets/record_secondary_video_button_widget%20copy.dart';

class SecondaryVideoControlWidget extends StatelessWidget {
  const SecondaryVideoControlWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Text("Secondary video source"),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
              onPressed: () {
                context
                    .read<MainBloc>()
                    .add(PlayStreamEvent(VideoSource.secondary.value));
              },
              icon: const Icon(Icons.add_a_photo)),
          const Padding(padding: EdgeInsets.all(10)),
          IconButton(
              onPressed: () {
                context
                    .read<MainBloc>()
                    .add(StopStreamEvent(VideoSource.secondary.value));
              },
              icon: const Icon(Icons.stop)),
          const Padding(padding: EdgeInsets.all(10)),
          IconButton(
              onPressed: () {
                context
                    .read<MainBloc>()
                    .add(ResumeStreamEvent(VideoSource.secondary.value));
              },
              icon: const Icon(Icons.restart_alt)),
          const Padding(padding: EdgeInsets.all(10)),
          const RecordSecondaryVideoButtonWidget(),
        ],
      ),
    ]);
  }
}
