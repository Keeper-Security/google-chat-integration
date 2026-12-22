# Changelog

All notable changes to the Keeper Google Chat app are documented in this file.

## [1.2.1] - 2026-12-22

### Changed

- The image is based on Node.js 24 (`node:24-alpine`). The app now requires Node.js 22 or later.
- Updated `@google-cloud/pubsub` to 6.5.1, `@google-apps/chat` to 0.37.0 and the Keeper Secrets Manager SDK
  to 18.0.0.
- Removed the unused `pino` and `google-auth-library` dependencies.

### Security

- Improved log handling: sensitive values are redacted from log output, and each log call writes a single line.
- Updated dependencies to clear all open advisories, including `cross-spawn`, `protobufjs`, `glob` and `minimatch`.
- The workflows pin their actions to commit SHAs.

## [1.2.0] - 2026-12-22

### Added

- Kubernetes support: in a Kubernetes pod, `localhost` in the Commander service URL is replaced with
  the Commander service name (`COMMANDER_HOST`, default `commander-gchat`), as it already was in
  Docker, so the app can reach Commander Service Mode when deployed to Kubernetes.

### Changed

- The container runs as the numeric user `1000:1000`, so Kubernetes `runAsNonRoot` policies accept it,
  and `/app/logs` is writable by that user.

## [1.1.4] - 2026-10-13

### Changed

- Updated the Keeper Secrets Manager SDK to 17.6.0, which retries throttled KSM requests correctly
  and no longer skips records created in shared folders by Commander or the Vault UI.
- Updated `google-auth-library` to 10.9.1.

### Security

- Updated `brace-expansion` to 2.1.7.

## [1.1.3] - 2026-10-13

### Security

- Updated `@grpc/grpc-js` to 1.14.6.

## [1.1.2] - 2026-10-13

### Security

- Requesters can no longer approve their own requests, from the approval card or from search results.
- Record and folder titles, notes, and search text are escaped wherever they are shown in cards and
  messages, and text in requests can no longer render as a clickable link.
- Search text can no longer pass command-line options to Commander.
- `/keeper-create-secret` only offers, and only accepts, folders the requester can add records to,
  including access granted through a Keeper team. The target is checked again on submit: a classic
  subfolder must be inside a shared folder the requester can write to, and a nested share subfolder
  needs write access of its own.

## [1.1.1] - 2026-09-18

### Fixed

- A Keeper Secrets Manager failure at startup no longer reports misleading local-configuration
  advice. The startup error now distinguishes "KSM was never configured" from "KSM was configured
  and failed", and includes the underlying KSM error, so an operator running with `KSM_CONFIG` set
  is no longer told to set it (#11).

## [1.1.0] - 2026-09-18

### Added

- Multi-channel approver: approval requests are routed to a per-team Google Chat space based on the
  requester's Keeper team membership, resolved through Commander `list-team`. Disabled by default.
  Configured with `multichannel_approver` in `config.yaml`, or with `multi_channel_approvers_enabled`
  and `approvals_teams` on the KSM `GCHAT_RECORD` for Docker deployments. Team names must match the
  Keeper team name exactly. When the feature is off, or the requester belongs to no mapped team, the
  request goes to the default approvals space as before.
- Optional approver boundaries: `allowed_folder_uids` and `allowed_record_uids` on a team limit what an
  approver searching from that team's space can find. Teams configured without either list stay
  unrestricted (routing only).
- No-argument request forms: `/keeper-request-record`, `/keeper-request-folder`,
  `/keeper-external-share`, and `/keeper-create-secret` now open a form card when invoked with no
  arguments, instead of returning a usage error.

### Changed

- The record, folder, and external-share request handlers now share a single request path.

### Security

- Updated `js-yaml` to 4.3.2.

## [1.0.0] - 2026-08-27

Initial release.

### Added

- Google Chat app for Keeper approval workflows, delivered over Cloud Pub/Sub so no inbound
  HTTP endpoint is required.
- Slash commands: `/keeper-request-record`, `/keeper-request-folder`, `/keeper-external-share`,
  and `/keeper-create-secret`.
- Approval cards in a dedicated Google Chat space, with record search, permission and duration
  selection, and direct-message notifications to the requester.
- Optional Endpoint Privilege Manager elevation approvals via background polling.
- Optional Cloud SSO device approvals via background polling.
- Configuration from `config.yaml` for local use, or from Keeper Secrets Manager in production.
- Multi-architecture container image published to `keeper/gchat-app` for `linux/amd64` and
  `linux/arm64`.

[1.2.1]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.2.1
[1.2.0]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.2.0
[1.1.4]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.1.4
[1.1.3]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.1.3
[1.1.2]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.1.2
[1.1.1]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.1.1
[1.1.0]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.1.0
[1.0.0]: https://github.com/Keeper-Security/google-chat-integration/releases/tag/v1.0.0
