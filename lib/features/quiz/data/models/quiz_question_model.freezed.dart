// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuizOptionModel _$QuizOptionModelFromJson(Map<String, dynamic> json) {
  return _QuizOptionModel.fromJson(json);
}

/// @nodoc
mixin _$QuizOptionModel {
  String? get id => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  bool get isCorrect => throw _privateConstructorUsedError;

  /// Serializes this QuizOptionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuizOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizOptionModelCopyWith<QuizOptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizOptionModelCopyWith<$Res> {
  factory $QuizOptionModelCopyWith(
    QuizOptionModel value,
    $Res Function(QuizOptionModel) then,
  ) = _$QuizOptionModelCopyWithImpl<$Res, QuizOptionModel>;
  @useResult
  $Res call({String? id, String text, bool isCorrect});
}

/// @nodoc
class _$QuizOptionModelCopyWithImpl<$Res, $Val extends QuizOptionModel>
    implements $QuizOptionModelCopyWith<$Res> {
  _$QuizOptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = null,
    Object? isCorrect = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            isCorrect: null == isCorrect
                ? _value.isCorrect
                : isCorrect // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuizOptionModelImplCopyWith<$Res>
    implements $QuizOptionModelCopyWith<$Res> {
  factory _$$QuizOptionModelImplCopyWith(
    _$QuizOptionModelImpl value,
    $Res Function(_$QuizOptionModelImpl) then,
  ) = __$$QuizOptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? id, String text, bool isCorrect});
}

/// @nodoc
class __$$QuizOptionModelImplCopyWithImpl<$Res>
    extends _$QuizOptionModelCopyWithImpl<$Res, _$QuizOptionModelImpl>
    implements _$$QuizOptionModelImplCopyWith<$Res> {
  __$$QuizOptionModelImplCopyWithImpl(
    _$QuizOptionModelImpl _value,
    $Res Function(_$QuizOptionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = null,
    Object? isCorrect = null,
  }) {
    return _then(
      _$QuizOptionModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        isCorrect: null == isCorrect
            ? _value.isCorrect
            : isCorrect // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizOptionModelImpl implements _QuizOptionModel {
  const _$QuizOptionModelImpl({
    this.id,
    required this.text,
    this.isCorrect = false,
  });

  factory _$QuizOptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizOptionModelImplFromJson(json);

  @override
  final String? id;
  @override
  final String text;
  @override
  @JsonKey()
  final bool isCorrect;

  @override
  String toString() {
    return 'QuizOptionModel(id: $id, text: $text, isCorrect: $isCorrect)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizOptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.isCorrect, isCorrect) ||
                other.isCorrect == isCorrect));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, text, isCorrect);

  /// Create a copy of QuizOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizOptionModelImplCopyWith<_$QuizOptionModelImpl> get copyWith =>
      __$$QuizOptionModelImplCopyWithImpl<_$QuizOptionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizOptionModelImplToJson(this);
  }
}

abstract class _QuizOptionModel implements QuizOptionModel {
  const factory _QuizOptionModel({
    final String? id,
    required final String text,
    final bool isCorrect,
  }) = _$QuizOptionModelImpl;

  factory _QuizOptionModel.fromJson(Map<String, dynamic> json) =
      _$QuizOptionModelImpl.fromJson;

  @override
  String? get id;
  @override
  String get text;
  @override
  bool get isCorrect;

  /// Create a copy of QuizOptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizOptionModelImplCopyWith<_$QuizOptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuizQuestionModel _$QuizQuestionModelFromJson(Map<String, dynamic> json) {
  return _QuizQuestionModel.fromJson(json);
}

/// @nodoc
mixin _$QuizQuestionModel {
  int? get questionNumber => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<QuizOptionModel> get options => throw _privateConstructorUsedError;
  String? get quizCode => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;

  /// Serializes this QuizQuestionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuizQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizQuestionModelCopyWith<QuizQuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizQuestionModelCopyWith<$Res> {
  factory $QuizQuestionModelCopyWith(
    QuizQuestionModel value,
    $Res Function(QuizQuestionModel) then,
  ) = _$QuizQuestionModelCopyWithImpl<$Res, QuizQuestionModel>;
  @useResult
  $Res call({
    int? questionNumber,
    String content,
    List<QuizOptionModel> options,
    String? quizCode,
    String? userId,
  });
}

/// @nodoc
class _$QuizQuestionModelCopyWithImpl<$Res, $Val extends QuizQuestionModel>
    implements $QuizQuestionModelCopyWith<$Res> {
  _$QuizQuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionNumber = freezed,
    Object? content = null,
    Object? options = null,
    Object? quizCode = freezed,
    Object? userId = freezed,
  }) {
    return _then(
      _value.copyWith(
            questionNumber: freezed == questionNumber
                ? _value.questionNumber
                : questionNumber // ignore: cast_nullable_to_non_nullable
                      as int?,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            options: null == options
                ? _value.options
                : options // ignore: cast_nullable_to_non_nullable
                      as List<QuizOptionModel>,
            quizCode: freezed == quizCode
                ? _value.quizCode
                : quizCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuizQuestionModelImplCopyWith<$Res>
    implements $QuizQuestionModelCopyWith<$Res> {
  factory _$$QuizQuestionModelImplCopyWith(
    _$QuizQuestionModelImpl value,
    $Res Function(_$QuizQuestionModelImpl) then,
  ) = __$$QuizQuestionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? questionNumber,
    String content,
    List<QuizOptionModel> options,
    String? quizCode,
    String? userId,
  });
}

/// @nodoc
class __$$QuizQuestionModelImplCopyWithImpl<$Res>
    extends _$QuizQuestionModelCopyWithImpl<$Res, _$QuizQuestionModelImpl>
    implements _$$QuizQuestionModelImplCopyWith<$Res> {
  __$$QuizQuestionModelImplCopyWithImpl(
    _$QuizQuestionModelImpl _value,
    $Res Function(_$QuizQuestionModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questionNumber = freezed,
    Object? content = null,
    Object? options = null,
    Object? quizCode = freezed,
    Object? userId = freezed,
  }) {
    return _then(
      _$QuizQuestionModelImpl(
        questionNumber: freezed == questionNumber
            ? _value.questionNumber
            : questionNumber // ignore: cast_nullable_to_non_nullable
                  as int?,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        options: null == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<QuizOptionModel>,
        quizCode: freezed == quizCode
            ? _value.quizCode
            : quizCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizQuestionModelImpl extends _QuizQuestionModel {
  const _$QuizQuestionModelImpl({
    this.questionNumber,
    required this.content,
    required final List<QuizOptionModel> options,
    this.quizCode,
    this.userId,
  }) : _options = options,
       super._();

  factory _$QuizQuestionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizQuestionModelImplFromJson(json);

  @override
  final int? questionNumber;
  @override
  final String content;
  final List<QuizOptionModel> _options;
  @override
  List<QuizOptionModel> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  final String? quizCode;
  @override
  final String? userId;

  @override
  String toString() {
    return 'QuizQuestionModel(questionNumber: $questionNumber, content: $content, options: $options, quizCode: $quizCode, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizQuestionModelImpl &&
            (identical(other.questionNumber, questionNumber) ||
                other.questionNumber == questionNumber) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.quizCode, quizCode) ||
                other.quizCode == quizCode) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    questionNumber,
    content,
    const DeepCollectionEquality().hash(_options),
    quizCode,
    userId,
  );

  /// Create a copy of QuizQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizQuestionModelImplCopyWith<_$QuizQuestionModelImpl> get copyWith =>
      __$$QuizQuestionModelImplCopyWithImpl<_$QuizQuestionModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizQuestionModelImplToJson(this);
  }
}

abstract class _QuizQuestionModel extends QuizQuestionModel {
  const factory _QuizQuestionModel({
    final int? questionNumber,
    required final String content,
    required final List<QuizOptionModel> options,
    final String? quizCode,
    final String? userId,
  }) = _$QuizQuestionModelImpl;
  const _QuizQuestionModel._() : super._();

  factory _QuizQuestionModel.fromJson(Map<String, dynamic> json) =
      _$QuizQuestionModelImpl.fromJson;

  @override
  int? get questionNumber;
  @override
  String get content;
  @override
  List<QuizOptionModel> get options;
  @override
  String? get quizCode;
  @override
  String? get userId;

  /// Create a copy of QuizQuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizQuestionModelImplCopyWith<_$QuizQuestionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
