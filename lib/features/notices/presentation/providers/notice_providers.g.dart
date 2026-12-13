// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getNoticesUseCase)
final getNoticesUseCaseProvider = GetNoticesUseCaseProvider._();

final class GetNoticesUseCaseProvider
    extends
        $FunctionalProvider<
          GetNoticeUseCase,
          GetNoticeUseCase,
          GetNoticeUseCase
        >
    with $Provider<GetNoticeUseCase> {
  GetNoticesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNoticesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNoticesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetNoticeUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetNoticeUseCase create(Ref ref) {
    return getNoticesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNoticeUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNoticeUseCase>(value),
    );
  }
}

String _$getNoticesUseCaseHash() => r'b79a3d8cb9dc00f33e2513ed8728053b6a970d45';

@ProviderFor(markAsReadUseCase)
final markAsReadUseCaseProvider = MarkAsReadUseCaseProvider._();

final class MarkAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkAsReadUseCase,
          MarkAsReadUseCase,
          MarkAsReadUseCase
        >
    with $Provider<MarkAsReadUseCase> {
  MarkAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAsReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAsReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAsReadUseCase create(Ref ref) {
    return markAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAsReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAsReadUseCase>(value),
    );
  }
}

String _$markAsReadUseCaseHash() => r'7fe7e50069c9528954afbbef7b5c3353488f6577';

@ProviderFor(markAllAsReadUseCase)
final markAllAsReadUseCaseProvider = MarkAllAsReadUseCaseProvider._();

final class MarkAllAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkAllAsReadUsecase,
          MarkAllAsReadUsecase,
          MarkAllAsReadUsecase
        >
    with $Provider<MarkAllAsReadUsecase> {
  MarkAllAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllAsReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAllAsReadUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllAsReadUsecase create(Ref ref) {
    return markAllAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllAsReadUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllAsReadUsecase>(value),
    );
  }
}

String _$markAllAsReadUseCaseHash() =>
    r'7ce638d8f00d770a36b5b4e16e6804cf2d1aa915';
