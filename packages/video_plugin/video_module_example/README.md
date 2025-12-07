# video_module_example

This project demonstrates working with the video module plugin.

## Table of Contents

- [Getting started](#getting-started)
  - [Installation](#installation)
- [Usage](#usage)
  - [Init](#init)
  - [How to use the video repository](#how-to-use-the-video-repository)
  - [Example of a way to manage your streams](#example-of-a-way-to-manage-your-streams)
- [How to use this Example](#how-to-use-this-example)
  - [How to use the recording](#how-to-use-the-recording)

## Getting Started

### Installation

The `video plugin` includes the `gstreamer_launch` and the `video_module`. You need to download the `video plugin` and add them to your project.

To get started, go to your `pubspec.yaml` file and define a new dependency under the `dependencies` tag:

```yaml
dependencies:
   video_module:
    path: ../video_module
```


## Usage

The main connection with the `video plugin` is through the `video repository`.

### Init
At the start of your project, you need to initialize the video plugin using these two functions. 
!!! It is important to use them in this order !!!
```dart
 registerVideoModuleModels();
 initVideoModuleRepositories();
```

### How to use the video repository

Here's an example of how to communicate with the `video repository`:

```dart
class VideoModule implements IVideoModule {
  final IJsonManager _configManager;
  final IVideoRepository _iVideoRepository;

  late String _primaryStreamSource;
  late String _secondaryStreamSource;
  late String _primaryRecordingStreamSource;
  late String _secondaryRecordingStreamSource;

  VideoModule()
      : _configManager = GetIt.I.get(),
        _iVideoRepository = GetIt.I.get() {
    var _configData = _configManager.read(ConstsString.configFileName);
    _primaryStreamSource =
        _configData[ConstsString.configKeykarnafColibriStreamSource];
    _secondaryStreamSource =
        _configData[ConstsString.configKeykarnafStreamSource];
    _primaryRecordingStreamSource =
        _configData[ConstsString.configKeykarnafColibriRecordingStreamSource];
    _secondaryRecordingStreamSource =
        _configData[ConstsString.configKeykarnafRecordingStreamSource];
  }

  void play(int id) {
    if (id == VideoSource.primary.value) {
      _iVideoRepository.playVideo(_primaryStreamSource,
          _primaryRecordingStreamSource, VideoSource.primary.value);
    }
    if (id == VideoSource.secondary.value) {
      _iVideoRepository.playVideo(_secondaryStreamSource,
          _secondaryRecordingStreamSource, VideoSource.secondary.value);
    }
  }

  void stop(int id) {
    if (id == VideoSource.primary.value) {
      _iVideoRepository.stopVideo(VideoSource.primary.value);
    }
    if (id == VideoSource.secondary.value) {
      _iVideoRepository.stopVideo(VideoSource.secondary.value);
    }
  }

  void resume(int id) {
    if (id == VideoSource.primary.value) {
      _iVideoRepository.resumeVideo(VideoSource.primary.value);
    }
    if (id == VideoSource.secondary.value) {
      _iVideoRepository.resumeVideo(VideoSource.secondary.value);
    }
  }
}
```
In the `videoModule` , you can see how to start playing a video stream, stop it, and resume it. 
You can also see the ID reference. 
It is your responsibility to manage the ID depending on the number of streams in your project.
It is recomended to use the function `playVideo` in the `video repository` at the start of your project only on time.

### Example of a way to manage your streams
Here's an example of how to manage your streams in your project using an enum:
```dart
enum VideoSource {
  primary(0),
  secondary(1);

  const VideoSource(this.value);
  final int value;
}
```

## How to use this Example: 
At the start, no video will show. 
You need to click on the `Plus Camera Icon` button to start receiving video.
starting with the `Primary` video first.


### How to use the recording
It is important to check the location in the pipeline for the destination of the recording file.
```dart
"udpsrc port=11024 multicast-group=225.1.2.3 ! tsparse ! tee name=t t. ! queue ! filesink append=1 location=path/to/your/recording/diractory/{a}.mp4 t. ! queue ! decodebin ! videoconvert ! videoscale ! video/x-raw,format=RGBA ! queue ! appsink name=appsink max-buffers=1 drop=1 sync=false",
```
