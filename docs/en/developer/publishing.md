# Publish to CUR

A release has two files. **Host the player’s ZIP on your GitHub Release and submit one JSON release record to Cuprum-Store.**

Prepare [cuprum.toml](./manifest.md), the [plugin ZIP](./layout.md) and Python 3.11 or newer. Read the [submission rules](./policies.md). We’ll follow Alice as she publishes Bag Search 1.0.0. The steps are the same for all three package types.

## 1. Upload the plugin

Create a public Release in your GitHub project, attach `bag-search.zip` and publish it. Use the ZIP you built. GitHub’s automatic source archives usually lack the compiled plugin.

Copy the ZIP asset’s direct download link. Note the actual Release publication time in UTC, down to the second, for example `2026-12-08T00:00:00Z`.

## 2. Generate the release record

Fork [Cuprum-Store](https://github.com/Cuprum-Unknown/Cuprum-Store) on GitHub. Forking this repository lets you submit changes and has no bearing on your package category.

Run the following command from your mod project root, replacing `YOUR-GITHUB-NAME` with your GitHub username. If you already have your copy of Cuprum-Store next to your project, bring it up to date and skip the clone.

```sh
git clone https://github.com/YOUR-GITHUB-NAME/Cuprum-Store.git ../Cuprum-Store
```

Stay in your mod project root. Substitute the actual ZIP filename, download link and publication time below. Use the exact ZIP you uploaded.

```sh
python ../Cuprum-Store/cur/entry.py cuprum.toml bag-search.zip https://github.com/alice/bag-search/releases/download/v1.0.0/bag-search.zip 2026-12-08T00:00:00Z --output-root ../Cuprum-Store
```

The command checks your package details and ZIP, writes a new file in your local Cuprum-Store copy and prints its path. Alice gets `cur/packages/alice/bag-search/1.0.0.json`. The tool doesn’t upload or commit anything.

## 3. Check and submit

Switch to Cuprum-Store and check the record and the files you’re about to submit.

```sh
cd ../Cuprum-Store
python cur/snapshot.py check
git status --short --untracked-files=all
```

Confirm that only this release’s JSON file needs to be submitted. Commit it, push it to your fork and open a pull request (PR) to Cuprum-Store. Leave out the ZIP and keep existing records and `cur/index.json` unchanged.

Briefly explain what the plugin does and which versions you tested. For a Patch, name the required original. For a Fork, cover the upstream project, redistribution rights, changes and whether both editions can run together. After the PR is merged and published, players using a Cuprum version that supports CUR v2 can refresh the directory and search for your package.

## Publish an update {#update}

Keep the package ID and choose a new version, for example `1.0.1` after `1.0.0`. Rebuild the ZIP, publish a new Release and submit the new JSON file. Even a description correction needs a new version. For serious problems, [request a withdrawal](./policies.md#withdraw).

## Troubleshooting

| Problem | What to check |
| --- | --- |
| The output file already exists | Check whether you already published this version. The tool won’t overwrite a record |
| Unsupported ZIP path | Open the archive and look for `BepInEx` at the top level |
| Package details don’t match | Check for an outdated `cuprum.toml` in the ZIP |
| Local checks pass but the PR download fails | Sign out of GitHub and check that the asset link still downloads the same ZIP |
| Players can’t see the release | Confirm it was merged and published, then update Cuprum and refresh CUR. Older clients won’t see new submissions |
