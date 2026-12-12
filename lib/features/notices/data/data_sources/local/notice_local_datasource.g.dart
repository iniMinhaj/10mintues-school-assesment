// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_local_datasource.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The box is opened in main.dart before runApp, so Hive.box is ready here.

@ProviderFor(noticeLocalDataSource)
final noticeLocalDataSourceProvider = NoticeLocalDataSourceProvider._();

/// The box is opened in main.dart before runApp, so Hive.box is ready here.

final class NoticeLocalDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeLocalDataSource,
          NoticeLocalDataSource,
          NoticeLocalDataSource
        >
    with $Provider<NoticeLocalDataSource> {
  /// The box is opened in main.dart before runApp, so Hive.box is ready here.
  NoticeLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeLocalDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeLocalDataSource create(Ref ref) {
    return noticeLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeLocalDataSource>(value),
    );
  }
}

String _$noticeLocalDataSourceHash() =>
    r'0399e21ccb2c54cb8dac061b356c7d8dfbd54e02';
