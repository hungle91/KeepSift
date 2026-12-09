import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/permission_repository.dart';

class FakePermissions implements PermissionRepository {
  FakePermissions([this.state = NotificationPermission.denied]);

  NotificationPermission state;

  /// What [requestNotification] leaves [state] as.
  NotificationPermission afterRequest = NotificationPermission.granted;
  var requests = 0;
  MediaPermission mediaState = MediaPermission.granted;
  var mediaRequests = 0;

  /// What [requestMedia] leaves [mediaState] as.
  MediaPermission afterMediaRequest = MediaPermission.granted;
  var settingsOpened = 0;

  /// With limited access, the system offers only its photo picker.
  var pickerOnly = false;

  /// Media reads and requests throw, as a broken bridge would.
  var failReads = false;

  /// Only the audio reads and requests throw.
  var failAudioReads = false;

  @override
  Future<MediaPermission> media() async {
    if (failReads) throw StateError('bridge');
    return mediaState;
  }

  @override
  Future<MediaPermission> requestMedia() async {
    if (failReads) throw StateError('bridge');
    mediaRequests++;
    return mediaState = afterMediaRequest;
  }

  @override
  Future<bool> mediaNeedsSettings() async {
    if (failReads) throw StateError('bridge');
    return mediaState == MediaPermission.permanentlyDenied ||
        mediaState == MediaPermission.limited && pickerOnly;
  }

  MediaPermission audioState = MediaPermission.denied;
  var audioRequests = 0;

  /// What [requestAudio] leaves [audioState] as.
  MediaPermission afterAudioRequest = MediaPermission.granted;

  @override
  Future<MediaPermission> audio() async {
    if (failReads || failAudioReads) throw StateError('bridge');
    return audioState;
  }

  @override
  Future<MediaPermission> requestAudio() async {
    if (failReads || failAudioReads) throw StateError('bridge');
    audioRequests++;
    return audioState = afterAudioRequest;
  }

  MediaPermission locationState = MediaPermission.denied;
  var locationRequests = 0;

  /// What [requestMediaLocation] leaves [locationState] as.
  MediaPermission afterLocationRequest = MediaPermission.granted;

  @override
  Future<MediaPermission> mediaLocation() async => locationState;

  @override
  Future<MediaPermission> requestMediaLocation() async {
    locationRequests++;
    return locationState = afterLocationRequest;
  }

  @override
  Future<NotificationPermission> notification() async => state;

  @override
  Future<NotificationPermission> requestNotification() async {
    requests++;
    return state = afterRequest;
  }

  @override
  Future<void> openAppSettings() async => settingsOpened++;
}
