# AI usage log

Tool: Claude (chat, connected to the project folder).

---

## 00 — Planning (before writing code)

Chat in Bangla. I used AI to read the brief with me and review my plan, not to write code.
Topics I asked about, in order:

- Summarize the brief: screens, states, must-haves, rules, deliverables.
- How to work with AI so I make the decisions and AI implements small, scoped steps.
- Mock data: JSON file vs API — how a Dio interceptor answers with `handler.resolve`.
- Where interceptors belong (core vs feature). My AuthInterceptor-in-core habit is fine because it is cross-cutting; the notices mock interceptor is feature-specific.
- Freezed 3 vs equatable / Dart 3 sealed classes; brief requires freezed + riverpod codegen, so I follow it.
- Git workflow: branch per phase, conventional commits, no squash merge.
- dio vs http, l10n basics, `build.yaml` `field_rename: snake` vs `@JsonKey`.
- Local storage: I chose **Hive** (`hive_ce`, the maintained fork) because I have used Hive before.
- Keep it simple: no extra abstractions, default `flutter_lints`.

Decisions I made: Hive for read IDs, `connectivity_plus` kept, fpdart added for functional programming and better error handling, notices JSON stays at `assets/notices.json`.

---

## 01 — Mock data

**Prompt**

> Please make full data json according to the docs and follow the json structure.

(Context agreed before: 12 notices, keep the 5 from the brief, mix all 3 categories and read/unread, full ISO `published_at`, a `link` on 1–2 notices for the attachment-chip bonus.)

**Result:** `assets/notices.json` — 12 notices, 6 unread, 4 per category, `link` on n_006 and n_007.

**Checked:** _(fill in: Bangla text of n_001–n_005 against the brief PDF)_

---

## 02 — App shell (theme, Hive, l10n, router)

**Prompt**

> Project - setup:
> theme:
> use material 3 light + dark mode. build color platte from the suggested  colors code in docs - #0891B2 #E6F6FA #0F2530 #E5484D.
> spacing (padding, margin, gap) will also come from the theme using a ThemeExtension (AppSpacing: xs 4, sm 8, md 16, lg 24). no hard-coded spacing values in widgets.
>
> main.dart:
> initialized hive and easy_localization. for Hive open a box named "notices" and easy_localization (en+bn) follow the standard practices.
>
> Router: currently we will have only one screen, features/notices/presentation/screens/notices_screen.dart. configure the router path and it will provide via riverpod codegen.
>
> translation:
> add assest/translation/en.json + bn.json withonly the app title key.
>
> don't add any other packages without asking.


**Result:** `main.dart`, `app.dart`, `core/theme/{app_colors,app_spacing,app_theme}.dart`, `core/router/app_router.dart`, `core/storage/hive_boxes.dart`, placeholder `NoticesScreen`, `en.json` / `bn.json`.


---

## 03 — Route names in one place

**Prompt**

> app er route name gula screen er vetor rakha hoise, eta valo practice na, route er name gula declarer jonno alada ekta class niye oikhane static akare likho

**Result:** Added `core/router/app_routes.dart` (`AppRoutes.noticesPath`, `AppRoutes.noticesName`). Router uses it; removed the path/name constants from `NoticesScreen`.

---

## 04 — Core network: DioClient

**Prompt**

> Core network layer. I already wrote `ApiClient` (`core/network/api_client.dart`) with GET and POST wrappers over Dio. Based on it and this project's goals, create a `DioClient`. It must be a singleton so the whole project has only one Dio instance.

_Written in Bangla; tidied into English for this log._

**Result:** `DioClient.instance` (single Dio: placeholder base URL, timeouts above the mock's 5s delay, JSON headers, debug-only logging), `ConnectivityInterceptor` (rejects with a connection error when offline, so the error state shows with internet off), `ApiEndpoints.baseUrl`. `ApiClient` now imports `DioClient`.

---

## 05 — Domain: notice entity

**Prompt**

> feat/notices/domain/entity/notice_entity.dart - amra amader domain layer theke suru korbo, prothome amader notice_entity ta create koro with help of freezed.
> ekhane kuno json serialization er jonno extra method thakbe na.

**Result:** `NoticeEntity` (freezed, no `fromJson`/`toJson`) and `NoticeCategory` enum (`classes`, `exams`, `general`) in `features/notices/domain/entity/notice_entity.dart`.

---

## 06 — Data: notice model

**Prompt**

> now in data layer:
> data/model/notice_model.dart: create NoticeModel class with help of freezed, copywith( ), toString() , fromJson method will be added here. Model class must follow the notices json response.

**Result:** `NoticeModel` (freezed + json_serializable) in `features/notices/data/model/notice_model.dart`, fields matching each item in `notices`.

---

## 07 — Data: model → entity mapper

**Prompt**

> we also need a mapper class which convert NoticeModel class to NoticeEntity, here please Extension method

**Result:** `features/notices/data/mapper/notice_mapper.dart` with `NoticeModel.toEntity()` and `List<NoticeModel>.toEntities()`. Category string → `NoticeCategory`, unknown values fall back to `general`.

---

## 08 — Data: mock DB and mock interceptor

I designed the core concept of the interceptor, and used AI to write the code based on my design.

**Design (mine):** see `docs/decisions.md` → "Mock DB uses Map, not model" and "Why a Dio mock interceptor".

**Result:** `features/notices/data/mock/mock_notice_db.dart` (loads `notices.json` once, keeps notices as maps in memory, fail-once debug switches) and `features/notices/data/mock/notices_mock_interceptor.dart` (answers GET /notices (+ ?filter=unread), POST /notices/{id}/read and POST /notices/read-all with `handler.resolve`, or a 500 with `handler.reject` when a switch is on). I asked AI to simplify the first version, adapted the mock DB (method name, asset path constant) and went through every part until I understood it.

---

## 09 — Presentation: notices UI (widgets only)

**Prompt**

> According our brief , please complete the ui part for this app. Follow our theme and instruction. Use all the latest and standard design concepts.
>
> for showing notices:
>
> * use listview.builder
> * use expansionTile for notice card OR You can make it custom or can suggest me better design approach.
> * Make the ui smoother without any frame drop.
> * use RepaintBoundary on Listview.builder if it requres

**My answers to AI's questions before it started:** UI widgets only (I will write the controller myself), custom card with AnimatedSize instead of ExpansionTile, debug flags in core with a debug menu in the AppBar, EN / বাং button in the AppBar.

**Result:** `NoticesView` (draws loading skeleton, error, empty / caught-up and list states from an `AsyncValue`), `NoticeCard`, `NoticeList` (ListView.builder), `NoticeFilterBar`, `NoticeSkeletonList`, `NoticeStateView`, language and debug buttons, snackbar helper, filter enum, time formatter, en/bn translations. Debug flags moved from `MockNoticeDb` to `core/debug/debug_switches.dart`. `NoticesScreen` shows the loading state until the controller is connected.

---

## 10 — Refactor: providers next to their classes

**Prompt**

> okay dependency gula refactor koro, sob gula jar jar layer a, breif er niyom mene. Domain layer ta independent thakbe. Domain layer usecases gula Presentation a niye asbe. r prottekta provider tar class er sathei thakbe.

**My decision after AI reviewed it:** The brief says *screens* never import the data layer, so no override is needed. Use the common Riverpod / clean architecture style.

**Result:** `dioProvider` and `apiClientProvider` in core, `noticeRemoteDataSourceProvider`, `noticeLocalDataSourceProvider` and `noticeRepositoryProvider` (typed as the domain contract) in the data layer, use case providers in `presentation/providers/` (domain stays free of Riverpod). `main.dart` no longer builds the repository or overrides anything.

---


## 11 — Finish the app: filter, skeleton, file layout, delays

**Prompt**

> sob complete koro, amader skeleton desing ta aro sundor hobe, refresh a beshi somoy lagtsase( breif a) dekhba eta niye kichu bolchi ki na.
>
> age project sesh kro tarpor amra module by module review kore kore amade AI log + decision doc sjodi dorkar hoy update korbo.
>
> UI section clean and readable rakhba, kuno over eingieering, separation of concenc folllow korba. ekta single file a jaate onk code na thake. ui te use howa section ba wdiget gulo k same file na rkehe sundor kore alada alada file rakhba jaate pura code clean and concise lage.
>
> naming convension and coding structure sob sohoz easy approach and readalbe hobe

**Result:**
- `NoticeFilterController` (All / Unread / category chips). The open card stays visible under "Unread" after it is read.
- Skeleton cards shaped like real cards with a shimmer (`Shimmer`, no package), still when reduced motion is on.
- UI split into small files: `widgets/app_bar/`, `widgets/card/`, `widgets/list/`, `widgets/states/`, `notices_body.dart`; the screen only connects controllers to widgets.
- Mock delays: the brief says both "5 seconds" (loading state) and "about half a second" (mock API). First load is 5s, refresh / retry / saves are 500 ms.
- Empty-state line restored in the interceptor; pubspec description updated.

---

## 12 — Remove extra comments

**Prompt**

> project joto extra comment ache eigula clean koro

**Result:** Removed all hand-written comments in `lib/` (generated files untouched). Kept only the commented-out empty-state line in the mock interceptor, because the brief asks to comment out the mock response to show the empty state. The reasons behind the code now live in `docs/decisions.md` and the README.

---

## 13 — Fix language switch not updating some text

**Prompt**

> amar language switching a ekhono kichu somossa che, notice tile and mark all read ei duita jinish language switch a always change hoy na, please check and fix

**Cause:** `'key'.tr()` reads translations without the widget subscribing to them. After a language switch the new translations load a moment later, so a widget that rebuilt before that kept the old language.

**Fix:** use `context.tr('key')` in every widget (it subscribes the widget to the current localization), and pass `context` to `formatNoticeTime` so the card's time text updates too.
