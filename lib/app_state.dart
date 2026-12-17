import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _readingSize = prefs.getDouble('ff_readingSize') ?? _readingSize;
    });
    _safeInit(() {
      _languageInitialised =
          prefs.getBool('ff_languageInitialised') ?? _languageInitialised;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  /// App state readingSize
  double _readingSize = 18.0;
  double get readingSize => _readingSize;
  set readingSize(double value) {
    _readingSize = value;
    prefs.setDouble('ff_readingSize', value);
  }

  /// App state languageInitialised
  bool _languageInitialised = false;
  bool get languageInitialised => _languageInitialised;
  set languageInitialised(bool value) {
    _languageInitialised = value;
    prefs.setBool('ff_languageInitialised', value);
  }

  /// App state mapsTutorialStarted
  bool _mapsTutorialStarted = false;
  bool get mapsTutorialStarted => _mapsTutorialStarted;
  set mapsTutorialStarted(bool value) {
    _mapsTutorialStarted = value;
  }

  /// App state mapsTutorialCompleted
  bool _mapsTutorialCompleted = false;
  bool get mapsTutorialCompleted => _mapsTutorialCompleted;
  set mapsTutorialCompleted(bool value) {
    _mapsTutorialCompleted = value;
  }

  /// App state mapsPracticeCompleted
  bool _mapsPracticeCompleted = false;
  bool get mapsPracticeCompleted => _mapsPracticeCompleted;
  set mapsPracticeCompleted(bool value) {
    _mapsPracticeCompleted = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
