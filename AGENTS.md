# Repository Guidelines

## Project Structure & Module Organization
- `lib/`: core framework libraries (`core`, `data_struct`, `async`, `drivers`, `systems`) and public headers in `lib/include`.
- `platform/`: board and OS integration layers (`platform/bsp`, `platform/osal`, `platform/sync`).
- `build/`: shared XMake entrypoint, toolchain/config rules, and custom tasks (including `xmake flash`).
- `samples/`: runnable examples, including host-side concurrency validation in `samples/host/ringbuf`.
- `docs/`: onboarding and process docs (`docs/quick_start.md`, `docs/process/*.md`).
- `.github/`: CI workflows and pull request template.

## Build, Test, and Development Commands
- `xmake f -c --toolchain=gnu-rm -m debug`: configure embedded debug build.
- `xmake`: build configured targets.
- `xmake flash --target=robot_project`: flash firmware via J-Link (reads preset/CLI flash options).
- `xmake format --dry-run --error`: check formatting against `.clang-format`.
- `xmake check clang.tidy`: run naming/style lint rules from `.clang-tidy`.
- Host sample test flow:
  - `xmake f -c -P samples/host/ringbuf -p windows -a x64 -m debug`
  - `xmake build -P samples/host/ringbuf host_ringbuffer_test_c`
  - `xmake run -P samples/host/ringbuf host_ringbuffer_test_c`

## Coding Style & Naming Conventions
- Use `.clang-format` defaults: 4-space indentation, no tabs, Linux brace style.
- Run format and tidy checks before pushing.
- Identifier rules (enforced by clang-tidy):
  - Types (`struct`, `enum`, aliases): `CamelCase`
  - Functions and variables: `lower_case`
  - Members: `camelBack`
  - Enum constants: `UPPER_CASE`

## Testing Guidelines
- There is no dedicated `tests/` directory yet; use focused sample builds/runs for validation.
- For pure software changes, include local compile/test evidence.
- For hardware-related changes, document board/model and attach logs or waveform screenshots in the PR.

## Commit & Pull Request Guidelines
- Branch from `integration` with issue-linked names like `feature/15-osal-mutex` or `fix/42-can-timeout`.
- Commit subject format: `type(scope): short description (#<issue>)`.
- Allowed types: `feat`, `fix`, `docs`, `style`, `refactor`, `chore`.
- Keep commits atomic; separate feature, fix, and formatting work.
- Target `integration` for normal work and use `Refs #<id>` in PR text; use `Fixes #<id>` only when PR target is `main`.
