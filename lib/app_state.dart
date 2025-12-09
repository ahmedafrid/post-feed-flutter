import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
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
      _lastFetchedTime = prefs.containsKey('ff_lastFetchedTime')
          ? DateTime.fromMillisecondsSinceEpoch(
              prefs.getInt('ff_lastFetchedTime')!)
          : _lastFetchedTime;
    });
    _safeInit(() {
      _postsCache = prefs
              .getStringList('ff_postsCache')
              ?.map((x) {
                try {
                  return PostModelStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _postsCache;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  DateTime? _lastFetchedTime;
  DateTime? get lastFetchedTime => _lastFetchedTime;
  set lastFetchedTime(DateTime? value) {
    _lastFetchedTime = value;
    value != null
        ? prefs.setInt('ff_lastFetchedTime', value.millisecondsSinceEpoch)
        : prefs.remove('ff_lastFetchedTime');
  }

  List<PostModelStruct> _postsCache = [];
  List<PostModelStruct> get postsCache => _postsCache;
  set postsCache(List<PostModelStruct> value) {
    _postsCache = value;
    prefs.setStringList(
        'ff_postsCache', value.map((x) => x.serialize()).toList());
  }

  void addToPostsCache(PostModelStruct value) {
    postsCache.add(value);
    prefs.setStringList(
        'ff_postsCache', _postsCache.map((x) => x.serialize()).toList());
  }

  void removeFromPostsCache(PostModelStruct value) {
    postsCache.remove(value);
    prefs.setStringList(
        'ff_postsCache', _postsCache.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromPostsCache(int index) {
    postsCache.removeAt(index);
    prefs.setStringList(
        'ff_postsCache', _postsCache.map((x) => x.serialize()).toList());
  }

  void updatePostsCacheAtIndex(
    int index,
    PostModelStruct Function(PostModelStruct) updateFn,
  ) {
    postsCache[index] = updateFn(_postsCache[index]);
    prefs.setStringList(
        'ff_postsCache', _postsCache.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInPostsCache(int index, PostModelStruct value) {
    postsCache.insert(index, value);
    prefs.setStringList(
        'ff_postsCache', _postsCache.map((x) => x.serialize()).toList());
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
