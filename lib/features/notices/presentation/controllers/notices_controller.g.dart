// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Holds the notices list. Its state is an AsyncValue:
/// loading → skeleton, error (a Failure) → error view, data → list.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Holds the notices list. Its state is an AsyncValue:
/// loading → skeleton, error (a Failure) → error view, data → list.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<NoticeEntity>> {
  /// Holds the notices list. Its state is an AsyncValue:
  /// loading → skeleton, error (a Failure) → error view, data → list.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'1d08bde3827695feb77525eb5378d1ce62591088';

/// Holds the notices list. Its state is an AsyncValue:
/// loading → skeleton, error (a Failure) → error view, data → list.

abstract class _$NoticesController extends $AsyncNotifier<List<NoticeEntity>> {
  FutureOr<List<NoticeEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<NoticeEntity>>, List<NoticeEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<NoticeEntity>>, List<NoticeEntity>>,
              AsyncValue<List<NoticeEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
