# Key decisions

## Why MockNoticeDb (my own fake server database)

In a real app, the app calls an API and the server reads a database and sends the response back: App → API → Database. This project has no real API or database, so I built both myself:

- `MockNoticeDb` is my database. It loads `notices.json` from assets only once when the app starts and keeps the notices in a list in memory. That list is the real data source from then on: reading notices, mark as read and mark all read all work on it, so changes stay until the app is closed.
- `NoticesMockInterceptor` is my API. When a fake endpoint is called, it decides what the response is and sends it back, like a server would.

The app code (data source, repository, controller) doesn't know any of this is fake. It works the same way it would with a real server.

## Mock DB uses Map, not model

I treat `MockNoticeDb` like the server's database, so I didn't use any model there. Everything is kept as `Map<String, dynamic>`, same as the JSON. A real server doesn't know about my app's models, it just sends JSON, so the mock should do the same.

The model conversion happens in the remote data source. It calls the API through `ApiClient`, the mock interceptor answers with the JSON map, and then I convert it with `NoticeModel.fromJson`. This way my JSON parsing is tested the same way it would be with a real server, and if I remove the mock later, nothing changes in the data source or the model.

## Why a Dio mock interceptor (not reading MockNoticeDb directly)

The brief allows either a Dio mock adapter or a plain fake class. I first tried the simple way: the data source read `MockNoticeDb` directly. The list showed fine and mark as read / mark all read worked, but I found these problems:

- My first version loaded `notices.json` again inside `getNotices()`. So on pull to refresh the JSON was read again from assets and every change (read flags) was reset. The data must be loaded once and kept in memory.
- Because the data was local, nothing could fail like a real network call. The brief wants a debug switch that makes the next load or save fail once, and an error state when the internet is off. With direct calls I would have to fake errors inside the data source, and the internet-off case (`ConnectivityInterceptor`) and my `ErrorHandler` for `DioException` would never run.
- The stack asks for dio, and my `DioClient` / `ApiClient` would not be used at all.

So I call my fake endpoints through Dio, like a real server. `NoticesMockInterceptor` checks the request path and method (from `RequestOptions`) and sends back its own response with `handler.resolve()`, or an error with `handler.reject()` when the debug switch is on. No real server is needed, but the app gets server-like responses.

`MockNoticeDb` loads `notices.json` from assets only once at app start and keeps the notice list in memory. Every operation changes that in-memory list, so after pull to refresh the next GET returns the updated data and nothing resets. The data source only knows `ApiClient`; to use a real server later I just remove the interceptor and set the real base URL.

## Preventing duplicate API calls

There are a few ways to stop the same API call from running twice: a boolean flag, debounce, throttle, or saving IDs in a set. The right one depends on the case.

- **Debounce** waits until the user stops for a short time, then sends only the last call. It is good for search and filters, not for taps.
- **Throttle** allows only one call in a fixed time. I could use it here, but it works on time, not on the request. If the request is slow, a second tap can still get through. If it is fast, a normal tap can be blocked for no reason.
- **Boolean flag** does not fit mark as read, because the call is per notice. One flag would block all other notices while one is saving.

**What I chose for mark as read:** a `Set` of IDs (`_savingIds`).
When the method is called, I first check if the notice is already read or its ID is already in the set. If yes, I skip the call. If not, I add the ID to the set, call the API, and remove the ID when the call ends (success or fail). So the guard lasts exactly as long as the request.

**For mark all read:** it is one action with no ID, so a simple boolean flag (`_isMarkingAll`) is enough.

## Optimistic update and rollback

Optimistic update means the UI changes before the API call finishes. There are a few ways to roll back, like saving a copy of the old state and restoring it. I kept it simple and direct.

- **Update first:** when the user taps a notice, I update the notices state right away (`isRead = true`). Riverpod updates the UI. The unread badge is counted from the list, so it goes down at the same time.
- **Then call the API:** if it succeeds, nothing else changes, because the state is already correct. I save the read ID to Hive only after success, so a failed save never shows as read after a restart.
- **Rollback if it fails:** I update the state again and set only the changed notices back to unread. I don't restore a full copy of the old list, because the user may read other notices while the call is running, and a full copy would undo those too.
- **Show a kind message:** the controller returns the `Failure`, and the screen shows a snackbar with Retry. No raw error is shown.
- **Safety check:** after the API call, I check `ref.mounted` before changing the state, in case the controller was closed while waiting.

## Debug switches stay on (For better User experience)

The brief describes a switch that makes the next load or save fail once. I made the switches stay on until they are turned off, with a badge on the bug icon while one is on. This makes it easy to repeat the error state and the rollback while testing or recording, and it works in release builds too. To recover, turn the switch off and tap Retry.
