# prettier-plugins

Prettier plugins, distributed from [GitHub Releases](https://github.com/shokkunrf/prettier-plugins/releases) rather than npm.

| Plugin | Description |
| --- | --- |
| [minimal-diff](plugins/minimal-diff) | Options for output with smaller diffs, starting with compact Markdown tables |

## Development

Each plugin lives in `plugins/<name>/` with its own `package.json` and tests.

```sh
cd plugins/<name>
npm ci
npm test
npm run typecheck
npm run build # Writes dist/index.mjs, the release file
npm run test:dist # Formats the test fixtures with dist/index.mjs
```

Tests load the TypeScript source directly. To test another Prettier version, run `npm install --no-save prettier@<version>` before `npm test`. Type checks expect the version in `package-lock.json`, and the minimal-diff tests need Prettier 3.6 or later.

CI checks formatting and runs each plugin's tests on the latest Prettier and the one bundled with the VS Code Prettier extension, on pushes, pull requests, and weekly. When adding a plugin, add it to the test matrix in `.github/workflows/plugins-ci.yml`.

This repository formats itself with minimal-diff (see `.prettierrc`). To check formatting, run `plugins/minimal-diff/node_modules/.bin/prettier --check .` from the repository root.

## Releasing

Dependabot opens its npm version updates against `next`, which holds the next version, so they do not land on `develop` under the released version. Its security updates still target `develop`: change their base to `next` or bump `version` in the same pull request.

1. Merge or close the open pull requests against `next`. Merging `next` deletes it, and GitHub then changes their base to `develop`.
2. Check that `version` in `plugins/<name>/package.json` on `next` is the version to release, and merge `next` to `develop`.
3. Run **CD: Draft Plugin Release** from the Actions tab, choosing the branch (normally `develop`) and the plugin. It tests and builds that branch, then creates a draft release `<name>/v<version>` with `<package>.mjs`, `<package>-<version>.tgz`, and `SHA256SUMS`.
4. Review the draft and publish it. Publishing creates the tag.
5. Recreate `next` from `develop` and bump `version` there. Without `next`, Dependabot cannot open npm updates.

If the draft is wrong, delete it and run the workflow again. Never move a tag after publishing; bump the version instead.

## License

[MIT](LICENSE)
