// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostModelStruct extends BaseStruct {
  PostModelStruct({
    int? id,
    String? title,
    String? date,
    String? description,
    String? imageUrl,
  })  : _id = id,
        _title = title,
        _date = date,
        _description = description,
        _imageUrl = imageUrl;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  set imageUrl(String? val) => _imageUrl = val;

  bool hasImageUrl() => _imageUrl != null;

  static PostModelStruct fromMap(Map<String, dynamic> data) => PostModelStruct(
        id: castToType<int>(data['id']),
        title: data['title'] as String?,
        date: data['date'] as String?,
        description: data['description'] as String?,
        imageUrl: data['imageUrl'] as String?,
      );

  static PostModelStruct? maybeFromMap(dynamic data) => data is Map
      ? PostModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'date': _date,
        'description': _description,
        'imageUrl': _imageUrl,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'imageUrl': serializeParam(
          _imageUrl,
          ParamType.String,
        ),
      }.withoutNulls;

  static PostModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      PostModelStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        imageUrl: deserializeParam(
          data['imageUrl'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PostModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PostModelStruct &&
        id == other.id &&
        title == other.title &&
        date == other.date &&
        description == other.description &&
        imageUrl == other.imageUrl;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, title, date, description, imageUrl]);
}

PostModelStruct createPostModelStruct({
  int? id,
  String? title,
  String? date,
  String? description,
  String? imageUrl,
}) =>
    PostModelStruct(
      id: id,
      title: title,
      date: date,
      description: description,
      imageUrl: imageUrl,
    );
