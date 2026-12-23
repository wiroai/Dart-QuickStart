## 0.2.1 - 2026-12-23

- `WiroTask.chargedCost` is new: what the wallet paid for the run. It is
  `null` until the charge is booked, a second or two after the run ends, so
  read the task again with `getTask`. It is `0` for a free, failed or
  cancelled run. `totalCost` is unchanged; its docs now say that it is the
  list price.
- `WiroModel.discount` is new: the percent that comes off the prices in
  `dynamicPrice`, `approximateCost` and `cps`. `100` means a run is free.
- `defaultValue`, `minimum`, `maximum` and `step` of a model parameter carry
  the values the Wiro API sends. They were always `null`.
- The options of a select parameter carry their display label. It was always
  empty.
- `WiroModelSchema.validate` now reports a number outside the limits of its
  parameter. Without the limits, every number passed.

## 0.2.0 - 2026-12-13

- The upscale samples in the README, `example/bin/upscale_image.dart` and
  the `wiro-flutter` skill run `kandinskylab/kandinsky-imagesr-2-0` with the
  same `inputImage` list. `wiroai/flux-upscaler` retires on wiro.ai on
  2026-12-14 at 07:00 SF time, and a run on it fails after that.
- Breaking: `Wiro.gptImage2` and `WiroGptImage2Request` are replaced by
  `Wiro.gptImage26Sunburst` and `WiroGptImage26SunburstRequest`, which run
  `openai/gpt-image-2-6-sunburst`. OpenAI retires `gpt-image-2` on
  2027-02-10. The `WiroGptImage2*` option enums are renamed to
  `WiroGptImage26Sunburst*`.
- The new request adds the `xhigh` and `max` quality tiers, a `transparent`
  background, `complexity` (`WiroGptImage26SunburstComplexity`) and
  `inputImageMarkups`. The server's default output format is now JPEG.

## 0.1.4 - 2026-11-28

- Docs only: the `WiroModel.dynamicPrice` example uses `per-run`, the
  price-method id the Wiro API serves since 2026-11-27. The SDK is the same
  as in 0.1.3.

## 0.1.3 - 2026-11-12

- README only: the More from Wiro AI table lists the current Wiro AI
  repositories. The SDK is the same as in 0.1.2.

## 0.1.2 - 2026-11-07

- `WiroModel.dynamicPrice` reads `dynamicprice` as JSON text from both
  `Tool/List` and `Tool/Detail`.

## 0.1.1 - 2026-10-29

- The typed `Wiro.sora2Pro` / `WiroSora2ProRequest` binding is removed
  because `openai/sora-2-pro` is not in the public Wiro AI catalog.
- The README and example samples now use `google/veo3-1` and
  `wiroai/flux-upscaler`.

## 0.1.0 - 2026-10-29

First release on pub.dev. The package was developed as `wiro_client` and is
published as `wiro`; import it with `package:wiro/wiro.dart`.

### Removed

- Remove the typed `Wiro.upscaler` / `WiroUpscalerRequest` binding.
  Use `Wiro.model('google/upscaler', parameters: ...)` instead.

## Development history (unpublished `wiro_client` 0.1.0, 2026-07-24)

- Replace string model arguments with the validated
  `WiroModelId` extension type and expose `WiroModel.modelId`.
- Replace string task tokens and IDs with `WiroTaskToken` and
  `WiroTaskId`; split task lookup into `getTask` and `getTaskById`.
- Replace the nullable `WiroTaskUpdate` container with sealed
  snapshot, event, and binary update variants.
- Parse ISO-8601 and Unix task/model timestamps as `DateTime`;
  parse task exit codes and output sizes as `int`.
- Normalize `WiroApiError.code` and
  `WiroApiResultException.code` to `String`.
- Replace model search sort and order strings with
  `WiroModelSort` and `WiroSortOrder`.
- Replace `WiroModelParameter` with sealed select, number, text,
  file, and forward-compatible unknown parameter variants.
- Add `WiroModelSchema.validate` and `WiroSchemaValidationException` for
  required, select-option, and numeric-bound validation.
- Replace dynamic WebSocket messages with sealed log, progress,
  outputs, and unknown payload variants.
- Make `subscribe` return `WiroTaskSuccess` or
  `WiroTaskFailure`; remove `throwOnTaskFailure` and
  `WiroTaskFailedException`.
- Add `subscribeStream` for `await for` task update consumption.
- Add ±20% retry jitter with an injectable `Random` for deterministic tests.
- Add the mock-friendly `WiroClientBase` interface.
- Add observable diagnostics for malformed nested JSON that remains lenient.
- Add image, video, audio, and text convenience getters to task outputs.
- Make server-derived model IDs, task IDs, task tokens, and socket tokens
  nullable so incomplete responses remain safe to parse.
- Restore progress parsing for JSON-encoded WebSocket message strings.
- Route malformed nested JSON diagnostics through each client's logger instead
  of global mutable state.
- Stop polling or WebSocket tracking when a `subscribeStream` listener cancels.
- Make `WiroSchemaValidationException` a local SDK exception with structured
  validation issues.
- Avoid a redundant binary-frame copy when normalizing socket task updates.
- Verify model-sort wire values against the Wiro `search_models` schema.
- Move model parameter defaults onto typed parameter variants.
- Replace `WiroTask.elapsedSeconds` with `Duration? elapsed`.
- Add typed `WiroTaskFailureReason` values to failed subscription results.
- Parse socket message IDs as nullable, validated `WiroTaskId` values.
- Remove redundant cancellation handling from `subscribeStream`.
- Add the `WiroModelRequest` interface with `runRequest` and
  `subscribeRequest` client methods for compile-time checked model inputs.
- Add typed `WiroFlux2ProRequest` and `WiroRunwayGen45Request` bindings
  generated from the live Wiro model schemas.
- Add `WiroClient.proxied` for credential-free clients that route requests
  through a backend proxy, with custom per-request headers.
- Add the `Wiro` namespace so every model request is discoverable from a
  single IDE autocomplete entry point: typed factories such as
  `Wiro.flux2Pro`, plus `Wiro.model` for any model without a typed
  binding.
- Add typed requests generated from the live Wiro schemas for GPT Image 2,
  Nano Banana Pro, Seedream v4, Grok Imagine Image, Google Upscaler,
  Seedance 2.0, Kling V3, Veo 3.1, Sora 2 Pro, Hailuo 2.3 Fast,
  Grok Imagine Video, and Lyria 3.
- Add an internal `tool/generate.dart` code generator that produces typed
  request classes from live Wiro model schemas.
- Add `WiroFileInput` for file parameters: `WiroFileInput.url` wraps hosted
  files and `WiroFileInput.bytes` wraps device files, which the client
  uploads automatically before the model runs.
- Add the initial Wiro API client.
- Add model discovery, execution, file upload, and task operations.
- Add API key and signature authentication.
- Add typed models, schemas, tasks, run results, and upload results.
- Add typed authentication, validation, rate-limit, network, timeout, and
  cancellation exceptions.
- Add request cancellation, configurable retries, backoff, timeouts, and
  structured logging.
- Add task progress streams.
- Add typed task WebSocket events, progress payloads, and binary frames.
- Add `subscribe` for one-call model execution and task polling.
- Allow `subscribe` to select polling or WebSocket task tracking.
- Normalize both transports through `WiroTaskUpdate`.
- Add explicit `callbackUrl` support for completion webhooks.
- Add Flutter, image-generation, and video-generation examples.
- Add strict analysis, 90% coverage enforcement, CI, and trusted publishing.
- Handle application-level API failures with a typed exception.
- Avoid automatic retries for model runs and file uploads.
- Add streaming uploads and stronger public input validation.
