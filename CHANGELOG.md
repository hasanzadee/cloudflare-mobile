# Changelog

Notable changes per release. Dates are ISO-8601.

## [Unreleased]

## [2.0.8] — 2026-12-23

### Changed

- The explorer's API description is refreshed to Cloudflare's current one:
  4159 operations. New endpoints in Media, Browser Run, AI Gateway,
  Realtime, Workers Observability and organization policies appear in the
  explorer; the pay-per-use, tunnel hostname and Domain Connect v2
  endpoints Cloudflare withdrew are gone from it.

## [2.0.7] — 2026-12-04

### Changed

- The explorer's API description is refreshed to Cloudflare's current one:
  3951 operations. New endpoints in Access, Rulesets, Logpush, Security
  Center, Load Balancers, AI Gateway, Tunnels and Zero Trust risk scoring
  appear in the explorer, and D1 databases now report their size and table
  count.

## [2.0.6] — 2026-11-20

### Changed

- The explorer's API description is refreshed to Cloudflare's current one:
  3773 operations. New endpoints in AI Gateway, Builds, Zero Trust
  integrations and Logs Explorer appear in the explorer; the account-level
  email domain endpoints Cloudflare withdrew are gone from it.
- The weekly spec-update PR now gets its CI checks without a manual nudge.

## [2.0.5] — 2026-11-16

### Fixed

- Load balancer pools and monitors and Email Routing asked for permission
  groups that do not cover them, so a token made by the app's own checklist
  still got 403 there. They now ask for "Load Balancing: Monitors and Pools",
  "Email Routing Rules" and "Email Routing Addresses", and a test checks that
  every permission an endpoint names is in the checklist.
- The by-hand permission checklist and the 403 screen name the menu each
  group lives under (Account, Zone or User). The checklist follows the
  preset you opened, and the 403 screen lists every group the token form
  cannot pre-tick, so a new token does not fix one screen and fail the next.
- The token step no longer says every permission arrives pre-ticked.
- Italian is listed among the README's languages.

Contributed by @gabry1988.

## [2.0.4] — 2026-11-13

### Fixed

- The DNS editor showed "Auto" for any TTL outside its short list, so a record
  set to 15 min, 4 h or 5 h in the dashboard looked automatic while it was
  not. It now shows the record's real TTL and offers the dashboard's 15 min
  and 5 h choices. TTL labels no longer round down: 90 s was shown as "1 min".
  Contributed by @AliverdiSultanli.
- Number fields in the DNS editor are now checked before saving. Text, a
  fraction where a whole number is needed, or a value outside the field's
  range (an SRV port above 65535, CAA flags above 255, an MX priority above
  65535) used to go to Cloudflare as typed and come back as a server error;
  the editor now names the field and the allowed range. LOC seconds accept a
  fraction (up to 59.999), as Cloudflare does, and the editor's validation
  messages are translated. Contributed by @AliverdiSultanli.

## [2.0.3] — 2026-11-13

### Added

- Live DNS log under Zero Trust → Gateway: queries Gateway resolves, refreshed
  every ten seconds while the screen is open, with Blocked / Allowed /
  Overridden filters and a domain search applied on the server. Tapping a row
  shows the policy, location, categories and resolved IPs. Needs the
  **Account Analytics: Read** permission.
- Italian translation, contributed by @gabry1988.

### Fixed

- The weekly Cloudflare spec update had failed since mid-October without
  opening a PR. It now builds against the current spec, and a spec that breaks
  the app opens a draft PR that lists the errors instead of failing silently.

## [2.0.2] — 2026-10-27

### Fixed

- 2.0.1's per-ABI APKs also carried other ABIs' plugin libraries (but not
  `libflutter.so` for them), so a 32-bit phone given the arm64 APK would have
  installed it as armeabi-v7a and crashed on launch. The other ABIs are now
  excluded at packaging time, which the Flutter plugin cannot override, and
  the release refuses to publish an APK holding more than its own ABI.

## [2.0.1] — 2026-10-27

### Fixed

- The universal `app-release.apk` refused to install over any per-ABI APK —
  including 2.0.0's own `app-arm64-v8a-release.apk` — with "App not
  installed". `--split-per-abi` gave the per-ABI files a versionCode of
  1000/2000/4000 plus the build number and the universal file the bare build
  number, so Android read the universal APK as a downgrade. Every APK of a
  release is now built for its ABI on its own and carries one shared
  versionCode (5005 for this release), and the release workflow refuses to
  publish if they ever disagree.

## [2.0.0] — 2026-10-27

A redesign. Every screen is rebuilt on a design system, the home tab becomes
Pulse, and every change that decides whether visitors reach a site now shows
the old and new value before it is written. The networking core, the vault and
the generated client are untouched, so a 1.0.0 install updates in place with
its profiles and PIN.

### Added

- **Design system** (`lib/ui/ds/`) — tones instead of hand-picked colours,
  panels, status pills, sparklines, metrics, rows, action tiles, callouts and a
  before/after change sheet. A neutral palette with Cloudflare orange as the one
  accent replaces the orange-tinted seeded scheme; Material You is now opt-in.
- **Pulse** replaces Home. Requests, bandwidth, cache hit and threats across
  every zone for the last 24 hours with a sparkline and the change against the
  day before, in one GraphQL round trip per ten zones; tunnels that are down or
  degraded and zones that are not active yet, first; zones sorted by traffic,
  each with its own sparkline.
- **Zone hub, rebuilt.** The zone's state comes first — status, plan, SSL mode,
  nameservers with copy — then what is wrong with it and the one tap that
  fixes it (Flexible or Off SSL → Full (strict), plain HTTP still served,
  pending nameservers). Under attack, Development mode and Purge are big
  buttons. Today's traffic, then the way into DNS, Security, SSL/TLS, rules and
  email, then the curated settings.
- **DNS, rebuilt.** Records grouped by zone with the type colour-coded and
  the zone suffix trimmed (`www`, not `www.example.com`); the orange cloud
  toggles proxying in one tap, through the before/after sheet, because turning
  it off publishes the origin's IP. Filter chips, a proper empty state.
- **Security, Developer and Zero Trust on the new system.** Rules with their
  action as a coloured pill and the expression readable; Workers, Pages, KV,
  D1 and R2 as grouped panels; tunnels sorted broken-first with status dots;
  Access policies and Gateway rules with their decision at a glance. Empty
  tabs say what belongs there instead of "Nothing here".
- **Analytics, More, Settings, lock and onboarding** restyled: metrics in
  panels, grouped settings, a brand mark on the lock screen and a PIN field
  that reads as one.
- **Under attack remembers what it replaced.** Switching it off restores the
  security level the zone had before, instead of assuming Medium.
- `integration_test/showcase_test.dart` poses every new screen against a fake
  account for README and store screenshots; skipped unless
  `--dart-define=SHOWCASE=true`.

### Changed

- **Settings that decide whether visitors reach the site ask first.** SSL mode,
  Always use HTTPS, the minimum TLS version, TLS 1.3, security level and
  development mode now show the old and new value and wait for Apply. v1 wrote
  them the instant a switch moved.
- Choice settings open a sheet of options instead of a clipped dropdown.

### Fixed

- Deleting an IP access rule happened on the first tap of the bin. It now asks,
  like every other delete; removing a block can let an attacker straight back
  in.
- The traffic chart's smoothed curve dipped below zero between a quiet hour
  and a spike.
- About twenty strings were hard-coded in English (onboarding presets, the
  PIN explanation, settings hints, screen titles) and are now translated into
  all eight languages.
- A token that may read analytics for only some zones blanked Pulse: the
  GraphQL API refuses a whole `zoneTag_in` query if any zone in it is off
  limits, and answers with a 200 and an errors array rather than a 403. Pulse
  now asks again without the refused zones and says how many it could not
  read; analytics screens report the refusal as a missing Zone Analytics Read
  permission, with the link to re-issue the token, instead of printing the raw
  GraphQL message.

## [1.0.0] — 2026-08-03

First public release. The project began as a 15-file prototype that could list
zones, edit DNS records and fire a raw API request; almost none of that code
survives.

### Added

- **Zones** — list with server-side search, pagination past the old 50-zone
  ceiling, zone hub with plan, status and nameservers.
- **DNS** — all 21 record types with per-type structured forms (SRV's
  service/proto/priority/weight/port/target, CAA's flags/tag/value, and so on),
  proxy toggle inline, TTL, comments, tags, search, BIND export.
- **Cache** — purge by URL, host, prefix or tag, and purge-everything behind a
  type-to-confirm gate.
- **Zone settings** — SSL/TLS mode, HSTS, minimum TLS version, cache level,
  security level and 15 more.
- **Analytics** — traffic, cache hit ratio, threats, status codes, top
  countries, content types and firewall events, over a hand-written GraphQL
  layer because the Analytics API is absent from the OpenAPI description.
- **Security** — WAF custom rules and rate limiting (create, enable, disable,
  delete), IP access rules (list, create, delete). Creating the first rule in a
  phase puts the entry point ruleset into being, since a zone that has never
  had one has no ruleset id to post a rule to.
- **Adding profiles after setup** — a second account, or the same account with
  a differently scoped key. The vault and the switcher were always
  multi-profile; there had been no way to reach any of it once onboarding was
  done, and Settings' "Add profile" opened the Cloudflare website and stopped
  there.
- **Developer platform** — Workers scripts, routes and cron triggers; Pages
  projects and deployments; KV namespaces with key browse, read, edit, delete;
  D1 with a SQL console that gates destructive statements; R2 buckets.
- **Zero Trust** — tunnels with live connector status, Access applications and
  policies, Gateway rules.
- **Traffic, TLS and email** — page rules, load balancers, waiting rooms,
  certificate packs, custom hostnames, DNSSEC, email routing, Turnstile,
  notification policies.
- **API explorer** — every one of the 3240 endpoints, with forms built from the
  endpoint's own schema: typed inputs, enum dropdowns, required flags, ranges
  and a pre-filled request body.
- **Multi-profile credentials** — API tokens and Global API keys, switchable
  without signing out, each encrypted separately.
- **PIN and biometric unlock** — AES-256-GCM under a PBKDF2-HMAC-SHA256 key
  (210 000 iterations, derived in a background isolate). Biometrics are bound to
  an Android Keystore key with `setUserAuthenticationRequired`, unwrapped
  through `BiometricPrompt` with a `CryptoObject`, so the TEE enforces them
  rather than the UI.
- **Token wizard** — opens the Cloudflare dashboard with the right permissions
  pre-ticked via a template URL; presets for full access, DNS-only and
  read-only. A 403 names the missing permission group and offers a link that
  adds it.
- **Eight languages** — English (default), Azerbaijani, German, Spanish,
  French, Turkish, Russian, Chinese.
- **Appearance** — Material 3 with dynamic colour, light/dark/system, adaptive
  icon with a monochrome variant, configurable auto-lock.
- `FLAG_SECURE` on by default, `allowBackup=false`, no telemetry of any kind.

### Fixed

Carried over from the prototype, each of these was silent:

- The rate-limit interceptor waited for `Retry-After` and then passed the 429
  through without retrying, so throttled requests simply failed.
- `per_page` was hardcoded and `result_info` was parsed but never read, so
  everything past the first page of zones and records was invisible.
- Biometric unlock stored a random key next to the ciphertext it protected; the
  fingerprint prompt was a UI gate with no cryptographic effect.
- PBKDF2 ran on the UI isolate, freezing the frame for seconds on unlock.
- Release builds were signed with the debug key.
- The token template deep link used three permission keys that do not exist
  (`dns_records`, `cache_purge`, `waf`). The dashboard drops unknown keys
  without comment, so "create a token" produced one missing DNS, cache purge and
  firewall.
- The account picker awaited an `autoDispose` provider from a callback; with no
  listener the provider was disposed mid-flight and its `CancelToken` cancelled
  the request, so the button did nothing at all.
- The zone chip only rendered once a zone was already selected and had no tap
  handler, making every zone-scoped screen unreachable without a detour through
  the Zones tab.
- The "read + write" token link claimed more than the format can deliver.
  Cloudflare's template URLs accept 27 keys and Zone WAF is not among them, so
  a token made from that button still could not open the Security tab. Eight
  such groups are now listed as a checklist instead of being silently omitted.
- `FailureView` took an `onFixPermissions` callback that no caller ever passed,
  so the offer to re-create a token existed only in the widget's source.
- Signing in left the home screen reading "problem" until the app was
  restarted: the shell replaced onboarding a moment before a credential
  existed, and nothing invalidated the providers holding that first failure.
- Toggling a WAF rule always failed. The Ruleset API replaces rather than
  merges, so `{enabled: false}` on its own was rejected for a missing action
  and expression.
- The loading skeleton was a `ListView`, which throws when `AsyncView` is
  nested in a page that already scrolls — the analytics charts went red for as
  long as the request was in flight.
- Locking hid nothing. The lock screen replaces what `home` renders, but pushed
  routes sit above it, so "Lock now" and auto-lock both left the previous
  screen fully visible.
- The splash screen never drew: the stock template wraps the icon in `<bitmap>`,
  which accepts only a raster, and this icon is a vector.

### Security

- Certificates are deliberately **not** pinned; release builds do not trust
  user-installed CAs instead. Rationale in the README.
- There is deliberately **no offline write queue**. A DNS change queued at 09:00
  and applied silently at 14:00 is the worst bug this app could ship.

[Unreleased]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.8...HEAD
[2.0.8]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.7...v2.0.8
[2.0.7]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.6...v2.0.7
[2.0.6]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.5...v2.0.6
[2.0.5]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.4...v2.0.5
[2.0.4]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.3...v2.0.4
[2.0.3]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.2...v2.0.3
[2.0.2]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.1...v2.0.2
[2.0.1]: https://github.com/hasanzadee/cloudflare-mobile/compare/v2.0.0...v2.0.1
[2.0.0]: https://github.com/hasanzadee/cloudflare-mobile/compare/v1.0.0...v2.0.0
[1.0.0]: https://github.com/hasanzadee/cloudflare-mobile/releases/tag/v1.0.0
