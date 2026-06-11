import 'dart:async';
import 'package:flutter_sharing_intent/flutter_sharing_intent.dart';
import '../../presentation/bloc/recipe_bloc.dart';
import '../../presentation/bloc/recipe_event.dart';

class ShareIntentService {
  StreamSubscription? _sub;

  void init(RecipeBloc bloc) {
    print("🟢 ShareIntentService initialized");

    FlutterSharingIntent.instance.getInitialSharing().then((value) {
      print("🟡 getInitialSharing triggered: $value");

      if (value.isNotEmpty) {
        print("🟡 Initial share list size: ${value.length}");

        final text = value.first.value;
        print("🟡 Initial shared value: $text");

        if (text != null && text.isNotEmpty) {
          print("🟢 Dispatching SharedUrlReceived from INITIAL share");
          bloc.add(SharedUrlReceived(text));
        } else {
          print("🔴 Initial share was empty or null");
        }
      } else {
        print("🔴 No initial share data");
      }
    });

    _sub = FlutterSharingIntent.instance.getMediaStream().listen((value) {
      print("🟡 getMediaStream triggered: $value");

      if (value.isNotEmpty) {
        print("🟡 Stream share size: ${value.length}");

        final text = value.first.value;
        print("🟡 Stream shared value: $text");

        if (text != null && text.isNotEmpty) {
          print("🟢 Dispatching SharedUrlReceived from STREAM share");
          bloc.add(SharedUrlReceived(text));
        } else {
          print("🔴 Stream share was empty or null");
        }
      } else {
        print("🔴 Empty stream share event");
      }
    });
  }

  void dispose() {
    print("🟠 ShareIntentService disposed");
    _sub?.cancel();
  }
}
