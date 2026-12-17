# js-commons - Development Guide

Shared configuration packages for abi group JavaScript and TypeScript repositories,
published to npm as `@abinnovision/*`.

## Linear

Issues for this repository live in the **abi software** (`ABIS`) Linear team, under the
`Area › abinnovision/js-commons` label.

## Project Structure

Yarn 4 monorepo with Turbo. Package names in parentheses are used for `turbo --filter`:

- `packages/commitlint-config` (`@abinnovision/commitlint-config`)
- `packages/eslint-config-base` (`@abinnovision/eslint-config-base`)
- `packages/eslint-config-react` (`@abinnovision/eslint-config-react`)
- `packages/prettier-config` (`@abinnovision/prettier-config`)
- `packages/tsconfig` (`@internal/tsconfig`) - TypeScript configuration for this repository

Published packages build with `tsdown`. Releases run through release-please.

## Common Commands

```bash
mise run setup-dev # Install dependencies and the git hooks
yarn build         # Build all packages
yarn check         # Check linting and formatting
yarn fix           # Fix linting and formatting
yarn test-unit     # Run all unit tests
```

Tool versions are pinned in `.config/mise.toml`.

## Git Hooks

[hk](https://hk.jdx.dev/) runs the git hooks (`.config/hk.pkl`): formatters and linters on
pre-commit, conventional commit format on commit-msg. When a hook fails, fix the cause.
