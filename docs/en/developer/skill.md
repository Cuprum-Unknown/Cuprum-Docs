# Prepare a submission with an AI assistant

Once you’ve [chosen a package type](./index.md), a coding assistant can help write `cuprum.toml`, check the ZIP and prepare your submission. You can also follow the [manual publishing guide](./publishing.md).

## Set up the tools

Use a coding assistant that supports Agent Skills. Install Node.js, npx and Python 3.11 or newer. Run the command below in your mod project and select your assistant when prompted.

```sh
npx skills add Cuprum-Unknown/Cuprum-Skills --skill cur-developer
```

## Explain what you’re publishing

For the [Chinese input patch](./forks.md#patch), you could use this request.

> I’m publishing a Patch that fixes Chinese input in Bag Search. Players need the original enabled alongside it. I’ve only tested cur:alice/bag-search@1.0.0. Inspect the project, prepare cuprum.toml, build the ZIP and check it. Leave the original DLL out of the ZIP. Ask me for missing details. Don’t upload or submit anything yet.

For a Fork, include the original project URL, redistribution terms, changes and coexistence test results. Ask the assistant to omit `provides` unless you’ve verified compatibility with mods that require the original.

## Prepare the submission after uploading

Give the assistant the actual Release asset link and UTC publication time. Ask it to follow the current Cuprum-Store instructions to generate and check the record. Review the package ID, version, license, dependencies and ZIP contents. Check that the PR adds only the new release record.
