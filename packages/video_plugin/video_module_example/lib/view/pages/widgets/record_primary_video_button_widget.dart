import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_module_example/bl/record_video_bloc/record__video_bloc.dart';
import 'package:video_module_example/global/enums/enums.dart';

class RecordPrimaryVideoButtonWidget extends StatelessWidget {
  const RecordPrimaryVideoButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => RecordVideoBloc(),
        child: BlocConsumer<RecordVideoBloc, RecordVideoState>(
            listener: (context, state) {},
            builder: (context, state) {
              return Container(
                  child: (state is Recording)
                      ? Stack(
                          children: [
                            (!state.isRecording)
                                ? IconButton(
                                    icon: const Icon(
                                        Icons.fiber_manual_record_outlined),
                                    onPressed: (() {
                                      context.read<RecordVideoBloc>().add(
                                          StartRecordVideoEvent(
                                              VideoSource.primary.value));
                                    }))
                                : IconButton(
                                    icon: const Icon(Icons.fiber_manual_record,
                                        color: Colors.red),
                                    onPressed: (() {
                                      context.read<RecordVideoBloc>().add(
                                          StopRecordVideoEvent(
                                              VideoSource.primary.value));
                                    }))
                          ],
                        )
                      : IconButton(
                          icon: const Icon(Icons.record_voice_over_rounded),
                          onPressed: (() {}),
                        ));
            }));
  }
}
