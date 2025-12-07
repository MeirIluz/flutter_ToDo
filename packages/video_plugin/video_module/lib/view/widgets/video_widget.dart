import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:video_module/global/consts/consts.dart';

import 'package:video_module/view/widgets/video_painter.dart';

import '../../../../bl/video_bloc/video_bloc.dart';

class VideoWidget extends StatelessWidget {
  final double? _videoWidth;
  final double? _videoHeight;
  final int _id;

  const VideoWidget(this._videoHeight, this._videoWidth, this._id, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VideoBloc(_id),
      child: BlocConsumer<VideoBloc, VideoState>(
        listener: (context, state) {
          context
              .read<VideoBloc>()
              .add(SizeWidgetChangedEvent(_videoHeight!, _videoWidth!));
        },
        builder: (context, state) {
          return InkWell(
              child: Stack(children: [
            Ink(
                child: (state is VideoStateUpdateFrame)
                    ? SizedBox(
                        width: state.image.width.toDouble(),
                        height: state.image.height.toDouble(),
                        child: Stack(children: [
                          CustomPaint(painter: VideoPainter(state.image)),
                          if (!state.isConnected) _loadingWidget(),
                        ]),
                      )
                    : _loadingWidget()),
          ]));
        },
      ),
    );
  }

  Widget _loadingWidget() {
    return SpinKitRing(
      size: ((_videoWidth!) * (_videoHeight!)),
      lineWidth: Consts.lineWidth,
      color: Colors.white70,
    );
  }
}
