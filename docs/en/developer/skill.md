# Let an AI assistant help with packaging

Unfamiliar with TOML or JSON? You don't have to learn to edit the community index by hand. CUR offers an Agent Skill that teaches compatible coding assistants our package format and how to use the existing Python publishing tool.

## Getting started

Run this from your mod project (requires Node.js and npx):

```sh
npx skills add Cuprum-Unknown/Cuprum-Skills --skill cur-developer
```

Select your agent. The skill bundles the CUR v1 reference, manifest example and Python validation tools (Python 3.11+); you do not need to clone the Store beforehand. Your assistant still needs the current Cuprum-Store index when preparing a real submission.

Then, in your plugin project, ask something like:

> Help me package this BepInEx plugin for CUR v1. Inspect the project, generate a manifest and validate the ZIP. Don't upload or publish anything.

If the ZIP is already hosted, give it the actual release URL and publication time and ask it to generate the entry and prepare a PR.

## What can it do?

Initialize a package, fill in the manifest, check the DLL and ZIP layout, prepare publication, generate index entries, and prepare fork or withdrawal changes. It should use the Python tool rather than inventing CUR CLI commands.

It cannot replace your judgement: verify licensing, identity, version, compatibility and release addresses before submitting. AI is completely optional; the [manual publishing guide](./publishing.md) always works.
