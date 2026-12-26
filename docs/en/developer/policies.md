# Submission rules and withdrawals

Make sure you have permission to distribute every file referenced by your package or recipe. These rules also cover descriptions, images and external links. Read the full [CUR repository policies](https://github.com/Cuprum-Unknown/Cuprum-Store/blob/main/cur/POLICIES.md).

## Before submitting

- **Licenses and credit.** Follow the licenses for code, assets and third-party libraries. Include required attribution and license files. For a Patch or Fork, identify the original project and explain your changes. Public source code alone doesn’t grant redistribution rights.
- **Compliant sources & no unauthorized rehosting.** Point CUR v3 `https` sources at the upstream author’s authorized public release URLs; do not rehost third-party mods without permission. **Never** use direct Nexus CDN links or attempt to bypass authentication, Premium limits, download pages or rate limits. For Nexus Mods or other browser-gated downloads, use a `manual` source pointing to the official public web page with an exact `sha256`.
- **Safety and privacy.** Malicious code, unauthorized system operations and unauthorized collection or transmission of personal information are prohibited. CUR v3 allows declarative file-level assembly only; never disguise DLLs or executables inside non-code targets (`config`, `sprites`, `lang`). Modifying or deleting user files outside game and mod management requires a legitimate purpose and informed consent.
- **Content restrictions.** Sexually explicit content is prohibited. If mature themes such as gore or violence exceed what the original game typically shows, disclose the type, severity and applicable restrictions in your PR. A warning doesn’t guarantee acceptance.

Authors and third-party repository operators maintain their own work. Inclusion in CUR or adding a third-party repository does not imply endorsement by Cuprum or guarantee functionality, safety, compatibility, completeness or continued availability. Maintainers can reject submissions that violate these rules or withdraw releases with serious problems.

## What if I find a mistake after release?

For ordinary bugs, missing files or metadata corrections, [publish a new version](./publishing.md#update) (bump `version` for upstream changes, or bump `revision` for CUR v3 recipe-only fixes). Keep existing artifacts and records unchanged and available.

## Withdraw a release with a serious problem {#withdraw}

For a public issue, follow the [Store withdrawal instructions](https://github.com/Cuprum-Unknown/Cuprum-Store/blob/main/cur/POLICIES.md) and open a PR adding `<version>.revoked.json` (or `<version>-<revision>.revoked.json`) with the package ID, affected versions and reason. For security or privacy issues, contact the maintainers privately first and keep sensitive details out of public issues and PRs.

Once the directory updates, players can no longer install the withdrawn release from it. Existing installations remain in place. Tell affected players what to do and offer a new release once you’ve fixed the problem.
