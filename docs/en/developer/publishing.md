# Publish your first package

Once your [manifest](./manifest.md) and [ZIP](./layout.md) are ready, you can register the package. CUR doesn't host DLLs for you: your repository keeps the ZIP, and Cuprum-Store keeps the index.

## 1. Upload the ZIP

Create a GitHub Release in your own repository, for example with tag v1.0.0. Upload inventory-fix.zip as a release asset (not the automatically generated source ZIP). Note the actual asset URL and publication time in UTC.

## 2. Generate the entry

Clone the Store next to your plugin project:

```sh
git clone https://github.com/Cuprum-Unknown/Cuprum-Store.git ../Cuprum-Store
```

From your plugin project's root, run:

```sh
python ../Cuprum-Store/cur/entry.py cuprum.toml inventory-fix.zip \
  https://github.com/alice/inventory-fix/releases/download/v1.0.0/inventory-fix.zip \
  2026-12-08T00:00:00Z
```

Replace the example URL and timestamp with the real values. This validates the manifest and ZIP, calculates SHA-256 and prints a JSON entry. It doesn't upload files or change the index.

::: warning Check client compatibility before publishing
Older clients reject the entire index if it contains a range dependency. Wait for clients that support the [new dependency syntax](./dependencies.md) to roll out before submitting entries that use it to the public index.
:::

## 3. Open a PR

Fork [Cuprum-Store](https://github.com/Cuprum-Unknown/Cuprum-Store), open `cur/index.json` in your branch, and append the generated JSON object to the `releases` array (don't replace existing records). Commit the changes and open a PR against the upstream repository.

Automated checks validate the entry and new ZIP. After review and merge, players can find your package by refreshing CUR.

## Something went wrong?

| Error mentions | What to check |
| --- | --- |
| package identity | Lowercase ID and three numeric version components |
| ZIP member | DLLs under BepInEx/plugins |
| embedded manifest | The ZIP's TOML matches your project |
| hash | The hosted ZIP matches the file you hashed locally |

To integrate preparation into CI, see `cur/templates/prepare-release.yml` in the Store. Add your own build and packaging steps. The template prepares artifacts; it doesn't automatically create a Release.
