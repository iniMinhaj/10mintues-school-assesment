// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_filter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilterController)
final noticeFilterControllerProvider = NoticeFilterControllerProvider._();

final class NoticeFilterControllerProvider
    extends $NotifierProvider<NoticeFilterController, NoticeFilter> {
  NoticeFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterControllerHash();

  @$internal
  @override
  NoticeFilterController create() => NoticeFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterControllerHash() =>
    r'c13565959a0699dc0f32062104cd3a13a995f222';

abstract class _$NoticeFilterController extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
