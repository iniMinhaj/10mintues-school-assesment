// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_datasource.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeRemoteDataSource)
final noticeRemoteDataSourceProvider = NoticeRemoteDataSourceProvider._();

final class NoticeRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          NoticeDataSource,
          NoticeDataSource,
          NoticeDataSource
        >
    with $Provider<NoticeDataSource> {
  NoticeRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<NoticeDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeDataSource create(Ref ref) {
    return noticeRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeDataSource>(value),
    );
  }
}

String _$noticeRemoteDataSourceHash() =>
    r'3390287ea28b1ade03ec22db2c186f613e9cd590';
