<!--
SPDX-License-Identifier: CC0-1.0
SPDX-FileCopyrightText: 2024 Jason Yundt <jason@jasonyundt.email>
-->

# Changelog

All notable changes to this project will be documented in this file.

The format is based on
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/). See
[`./VERSIONING.md`](./VERSIONING.md) for information about this
project’s version numbers.

## [v0.10.0] — 2026-12-28

### Added

- Added a new `cargo-upgrade` pre-commit hook.

### Changed

- `repo-style-checker` now requires that the new `cargo-upgrade` hook is
used if the repository contains a `Cargo.toml` file.

- `repo-style-checker` no longer requires any command-line arguments are
used with the `cargo-update` hook.

- The base gitignore templates that `gitignore-generator` uses have been
updated.

## [v0.9.2] — 2026-12-22

### Fixed

- Stop the `check-if-rust-edition-is-old` from failing for projects that
enable `bindeps` using [`.cargo/config.toml`].

<!-- editorconfig-checker-disable -->
[`.cargo/config.toml`]: https://doc.rust-lang.org/cargo/reference/config.html#hierarchical-structure
<!-- editorconfig-checker-enable -->

## [v0.9.1] — 2026-12-18

### Fixed

- Corrected copyright year range in standard EditorConfig.

- Remove accidental duplicate quote from the standard EditorConfig’s
comments.

- Fix subject verb agreement in one of the standard EditorConfig’s
comments.

## [v0.9.0] — 2026-09-28

### Added

- A new `check-if-rust-edition-is-old` pre-commit hook

- A new `old-subtree-alert` pre-commit hook

- A new `gitignore-generator` pre-commit hook

### Changed

- `repo-style-checker` now requires that the [`cargo-update`] and
[`cargo-fmt`] pre-commit hooks are used if the repository contains at
least one `Cargo.toml` file.

- `repo-style-checker`’s standard EditorConfig file has been updated so
that there isn’t line length limits for `.lock` files.

- `repo-style-checker` now allows you to extend pre-commit hook exclude
patterns. This means that you can now exclude additional files on top of
what you are required to exclude.

- `repo-style-checker` now requires that the new `gitignore-generator`
hook is used if the repository contains a `Extra.gitignore` file.

- `repo-style-checker` now requires that a new Hint for Contributors is
present if the repository contains a `Extra.gitignore` file.

### Fixed

- `repo-style-checker --line-ending lf` will now actually use LF [line
endings][line-endings] when you run it on Windows. Previously, if you
ran that command on Windows, then it would incorrectly use CRLF line
endings.

<!-- editorconfig-checker-disable -->
[`cargo-fmt`]: https://github.com/AndrejOrsula/pre-commit-cargo/blob/0.5.0/.pre-commit-hooks.yaml#L1
[`cargo-update`]: https://github.com/AndrejOrsula/pre-commit-cargo/blob/0.5.0/.pre-commit-hooks.yaml#L10
[line-endings]: https://www.unicode.org/versions/Unicode18.0.0/core-spec/chapter-5/#G10213
<!-- editorconfig-checker-enable -->

## [v0.8.0] — 2026-09-14

### Changed

- Removed UTF-8 [encoding declarations] from the top of `.py` files.

    [As of Python 3.0, the default character encoding for `.py` files is
    UTF-8.][default character encoding] This means that including a
    UTF-8 encoding declaration does nothing if you’re using Python
    version 3.0 or higher. The `pyproject.toml` file for the previous
    version of Jason’s Pre-commit Hooks (v0.7.1) already specified that
    you need Python version 3.12 or higher in order to install Jason’s
    Pre-commit Hooks.

    As far as I can tell, this change makes the source code for Jason’s
    Pre-commit Hooks smaller, but it does not change the behavior of
    Jason’s Pre-commit Hooks at all.

- Miscellaneous code clean up. In other words, the code for Jason’s
Pre-commit Hooks was improved without significantly changing its
behavior.

<!-- editorconfig-checker-disable -->
[encoding declarations]: https://docs.python.org/3.14/reference/lexical_analysis.html#encoding-declarations
[default character encoding]: https://docs.python.org/3.14/whatsnew/3.0.html#text-vs-data-instead-of-unicode-vs-8-bit
<!-- editorconfig-checker-enable -->

## [v0.7.1] — 2026-01-15

### Fixed

- `flake-lock-updater` no longer crashes every time it is run.

- `unreleased-commit-checker` no longer uses incorrect types when
calling certain [Dulwich](https://pypi.org/project/dulwich) functions.

## [v0.7.0] — 2025-09-05

### Added

- `repo-style-checker` now has a new `--ignore-path-pattern`
command-line option.

### Changed

- `repo-style-checker` no longer requires that you use the
`fix-encoding-pragma` pre-commit hook if your repository contains
Python code. The latest versions of the `fix-encoding-pragma` pre-commit
hook will always give you an error that says that you should no longer
use the `fix-encoding-pragma` pre-commit hook.
- `repo-style-checker` no longer requires that you use the
`flake-lock-updater` pre-commit hook.

## [v0.6.0] — 2025-08-05

### Added

- This repository now has a new pre-commit hook named
`forbid-template-markers`.
- `repo-style-checker` now requires that you use the new
`forbid-template-markers` pre-commit hook.
- `repo-style-checker` now requires that you use [`gdlint`] if you have
`.gd` files in your repo.

### Changed

- `repo-style-checker`’s standard EditorConfig has been updated:
    - It now uses two spaces for indentation in `flake.lock` files.
    - It now no longer sets a line length limit for `.nix` files or
    `.license` files.
- `repo-style-checker` now requires that you pass the `--dry-run`
argument to the  [`pre-commit-update`] pre-commit hook.
- `repo-style-checker` now requires that you use the `ruff-check`
pre-commit hook instead of the `ruff` pre-commit hook. [(`ruff` is a
legacy alias for `ruff-check`).][legacy alias]

### Fixed

- A `repo-style-checker` error message no longer contains a typo.
- The `flake-lock-updater` pre-commit hook will now always run, even if
you haven’t modified `flake.lock`.

## [v0.5.0] — 2025-07-28

### Added

- `repo-style-checker` now requires that you use [the
`nix-check-flake` and the `nix-format` pre-commit
hooks](https://codeberg.org/hxr404/nix-pre-commit-hooks).

### Changed

- `repo-style-checker`’s standard EditorConfig has been updated. It now
no longer puts a limit on the lengths of lines in `flake.lock`.

### Removed

- `repo-style-checker` no longer requires that you use [the `nixfmt`
pre-commit hook](https://github.com/NixOS/nixfmt). Now that, the
`nix-format` pre-commit hook is required, it doesn’t make sense to
require two different formatters for `.nix` files. Having two formatters
is redundant and could possibly result in situations where one formatter
insists that you do things one way and another formatter insists that
you do things another way.

## [v0.4.0] — 2025-05-18

### Added

- This repository now has a [Nix](https://nix.dev)
[flake](https://nix.dev/concepts/flakes). The flake’s outputs include a
Nix package for Jason’s Pre-commit Hooks and a dev shell for working on
this repository.
- This repository now has a `stable` branch. The `stable` branch can be
used to easily access the latest stable version of Jason’s Pre-commit
Hooks.

### Changed

- `repo-style-checker` now uses [the upstream `yamllint`
repository](https://github.com/adrienverge/yamllint) instead of [a
fork](https://github.com/Jayman2000/yamllint-pr). The only reason that a
fork was being used was because [this pull
request](https://github.com/adrienverge/yamllint/pull/630) hadn’t been
merged yet. Now that it’s been merged, there’s no need to use a fork of
yamllint.
- `repo-style-checker` now has a `--line-ending` option. That option
should be helpful when working on repositories that only contain
Windows-only software.

## [v0.3.0] — 2024-10-04

### Added

- `repo-style-checker` now requires that you use
[`nixfmt`](https://github.com/NixOS/nixfmt) if you have `.nix` files in
your repo.
- `repo-style-checker` now requires that you use [`pre-commit-update`].
- This repo now has a new pre-commit hook named `flake-lock-updater`.
- `repo-style-checker` now requires that you use `flake-lock-updater` if
you have a `flake.lock` file in your repo.

### Changed

- `repo-style-checker`’s standard EditorConfig now uses two spaces for
the indentation of `.nix` files.
- The comments in `repo-style-checker`’s standard EditorConfig have been
improved.
- `repo-style-checker`’s standard `coping.md` file now uses a stable
version of the REUSE Specification.
- `repo-style-checker`’s standard `coping.md` file now does a better job
at explaining how some items on the SPDX License List aren’t necessarily
licenses.

## [v0.2.0] — 2024-08-09

### Added

- `repo-style-checker` now has a `--disable-hook` option.

### Changed

- The text for one of `repo-style-checker`’s standard Hints for
Contributors was changed so that it doesn’t link to the original
Markdown site. It now only links to the CommonMark site.
- Multiple small improvements to the comments in `repo-style-checker`’s
standard EditorConfig file were made.

### Fixed

- `repo-style-checker` used to use the old URL for `pre-commit-update`’s
repo. That old URL now 404s. `repo-style-checker` now uses
`pre-commit-update`’s new URL.
- A grammar mistake in one of `repo-style-checker`’s error messages was
fixed.
- A grammar mistake in `repo-style-checker`’s standard EditorConfig file
was fixed.

## [v0.1.0] — 2024-07-05

### Added

- A pre-commit hook named `unreleased-commit-checker`. It has no options
at the moment (other than `--help`).

### Changed

- `repo-style-checker` now requires that `unreleased-commit-checker` is
enabled if repos contain `/VERSIONING.md`.

## [v0.0.0] — 2024-02-07

### Added

- A pre-commit hook named `repo-style-checker`. It has one option:
`--skip`
- A pre-commit hook named `detect-bad-unicode`
- A pre-commit hook named `unreleased-commit-checker`
- A version numbering scheme.

### Removed

- Support for Python versions less than 3.12.

## [pre-version-0] — 2024-01-10

Initial prerelease. This prerelease was created before I had chosen a
version numbering scheme. That’s why its version number is so weird.

### Added

- A pre-commit hook named `forbid-paths-that-match`

<!--
editorconfig-checker-disable
-->
[v0.10.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.10.0
[v0.9.2]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.9.2
[v0.9.1]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.9.1
[v0.9.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.9.0
[v0.8.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.8.0
[v0.7.1]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.7.1
[v0.7.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.7.0
[v0.6.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.6.0
[v0.5.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.5.0
[v0.4.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.4.0
[v0.3.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.3.0
[v0.2.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.2.0
[v0.1.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.1.0
[v0.0.0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/v0.0.0
[pre-version-0]: https://github.com/Jayman2000/jasons-pre-commit-hooks/releases/tag/pre-version-0

[`gdlint`]: https://github.com/Scony/godot-gdscript-toolkit/blob/b1bcaa19612ccb94049251302b216e5e48b46e66/.pre-commit-hooks.yaml#L1
[`pre-commit-update`]: https://gitlab.com/vojko.pribudic.foss/pre-commit-update
[legacy alias]: https://github.com/astral-sh/ruff-pre-commit/blob/4cbc74d53fe5634e58e0e65db7d28939c9cec3f7/.pre-commit-hooks.yaml#L23-L25
<!--
editorconfig-checker-enable
-->
