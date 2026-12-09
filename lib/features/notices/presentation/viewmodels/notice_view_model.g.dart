// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeViewModel)
final noticeViewModelProvider = NoticeViewModelProvider._();

final class NoticeViewModelProvider
    extends $NotifierProvider<NoticeViewModel, NoticeState> {
  NoticeViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeViewModelHash();

  @$internal
  @override
  NoticeViewModel create() => NoticeViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeState>(value),
    );
  }
}

String _$noticeViewModelHash() => r'bc6de8ec76fcd08298749bf7e72d9ffa5ac036b9';

abstract class _$NoticeViewModel extends $Notifier<NoticeState> {
  NoticeState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeState, NoticeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeState, NoticeState>,
              NoticeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
