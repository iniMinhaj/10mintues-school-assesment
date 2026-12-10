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
