# Publish to CUR and host third-party repositories

The official CUR repository and third-party repositories share the exact same CUR v3 recipe format and snapshot tooling. Prepare Python 3.11 or newer and read the [submission rules](./policies.md) before starting.

## 1. Publish upstream artifacts and write the recipe

Upload your compiled archive (`.zip`/`.7z`/`.rar`) or standalone file to a public GitHub Release (or GitLab / Codeberg / another public HTTPS host; use a `manual` source for Nexus Mods).

Compute the 64-character lowercase SHA-256 of each source file, author your `.toml` (or `.json`) recipe, and note the UTC publication timestamp (e.g. `2026-12-26T00:00:00Z`).

## 2. Test locally first {#local-recipe}

Before submitting, test your recipe directly in Cuprum by temporarily setting `package.id` to `cur:local/<namespace>/<name>` and omitting `[publication]`:

```sh
python ../Cuprum-Store/cur/recipe.py check my-mod.toml --local
```

Open **Mods → Browse → CUR → Load Local Recipe** in Cuprum and select the file. The Task Center previews dependency resolution, external host prompts, manual source pickers and target domains before installing.

## 3. Submit to official Cuprum-Store

1. Fork [Cuprum-Store](https://github.com/Cuprum-Unknown/Cuprum-Store) on GitHub and clone your fork (or update your existing checkout):

   ```sh
   git clone https://github.com/YOUR-GITHUB-NAME/Cuprum-Store.git ../Cuprum-Store
   ```

2. Set `package.id` to your official ID `cur:<namespace>/<name>`, add `[publication]` with `published_at`, and save it as:

   ```text
   cur/packages/<namespace>/<name>/<version>.toml
   ```

   (Use `<version>-<revision>.toml` when `revision > 1`.)

3. Validate from the Cuprum-Store root and inspect staged files:

   ```sh
   cd ../Cuprum-Store
   python cur/snapshot.py check
   python -m unittest discover -s cur
   git status --short --untracked-files=all
   ```

4. Confirm only the new recipe file is added (never commit archives or edit published records). Commit, push to your fork and open a pull request (PR) to Cuprum-Store. Once merged and published to the `cur-v3` branch, players can refresh CUR and install your package.

## Host a read-only third-party CUR repository {#third-party-repo}

Any community or friend group can host a static read-only CUR v3 repository on any clean HTTPS host (GitHub Pages, Cloudflare Pages, Codeberg Pages, etc.):

1. Pick a unique repository ID (`<repo>`, never `official` or `local`) and organize recipes and optional revocation markers as:

   ```text
   recipes/<namespace>/<name>/<version>.toml
   recipes/<namespace>/<name>/<version>-2.toml
   recipes/<namespace>/<name>/<version>.revoked.json
   ```

   Every recipe’s `package.id` must match `cur:<repo>/<namespace>/<name>` to prevent impersonating official or other third-party packages.

2. Validate and build static `catalog.json` and `packages/<namespace>/<name>.json` shards (each at most 2 MiB) using `cur/snapshot.py`:

   ```sh
   python cur/snapshot.py check --source recipes --repo friends
   python cur/snapshot.py build recipes dist --repo friends --revision "$(git rev-parse HEAD)"
   ```

3. Serve `dist/` over clean public HTTPS and share `https://<your-host>/<path>/catalog.json` plus the repo ID so players can add it in **Settings → Services**.

## Publish an update {#update}

Keep the package ID and never overwrite an existing artifact or rewrite a published record:

- **Upstream release:** bump `version` (e.g. `1.4.0` → `1.4.1`) and add `1.4.1.toml`.
- **Recipe-only fix:** keep `version` unchanged and increment `revision` (e.g. `revision = 2`, add `1.4.0-2.toml`).

For serious problems, [request a withdrawal](./policies.md#withdraw).

## Troubleshooting

| Problem | What to check |
| --- | --- |
| `snapshot.py check` reports ID/path mismatch | Confirm `<namespace>/<name>/<version>[-<rev>].toml` matches the recipe’s `id`, `version` and `revision` |
| Download host rejected | Ensure the URL is clean HTTPS without query strings, IP literals or Nexus CDN hosts |
| Local assembly matched 0 files | Verify `strip_prefix` and `include` against the actual paths inside the archive |
| Third-party catalog fails to load | Confirm the URL ends with `/catalog.json` and every package ID uses `cur:<repo>/` |
| Players can’t see the release | Confirm the PR was merged and `Publish CUR v3 snapshot` ran, then refresh CUR |
