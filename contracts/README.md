# contracts

The API contract shared by the web, the mobile app and the new backend (phase 2 of `docs/web-plan.md`): protobuf services checked by `buf` and served with Connect (gRPC, gRPC-Web and Connect on one handler), plus JSON test vectors for the learning logic generated from the Dart app. The Go server, the TypeScript client for the web and the Dart client for the app are generated from it. The design is in `docs/system-design.html`.
