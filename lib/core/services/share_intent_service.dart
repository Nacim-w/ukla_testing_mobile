import 'dart:async';
import 'package:flutter_sharing_intent/flutter_sharing_intent.dart';
import '../../presentation/bloc/recipe_bloc.dart';
import '../../presentation/bloc/recipe_event.dart';

class ShareIntentService {
  StreamSubscription? _sub;

  void init(RecipeBloc bloc) {
    FlutterSharingIntent.instance.getInitialSharing().then((value) {
      if (value.isNotEmpty) {
        final text = value.first.value;

        if (text != null && text.isNotEmpty) {
          bloc.add(SharedUrlReceived(text));
        }
      }
    });

    _sub = FlutterSharingIntent.instance.getMediaStream().listen((value) {
      if (value.isNotEmpty) {
        final text = value.first.value;

        if (text != null && text.isNotEmpty) {
          bloc.add(SharedUrlReceived(text));
        }
      }
    });
  }

  void dispose() {
    _sub?.cancel();
  }
}
