# Maintaining Job Search Hub

## Layout

| Path | What it is |
|---|---|
| `.claude-plugin/marketplace.json` | Lets Claude install the plugin from this repository |
| `plugin/.claude-plugin/plugin.json` | Plugin manifest. Raise `version` with every release |
| `plugin/.claude-plugin/icon.png` | Plugin icon, 1024 by 1024 |
| `plugin/shared/hub-rules.md` | The rules and file layout. This is the one copy to edit |
| `plugin/skills/<name>/SKILL.md` | One skill per workflow |
| `plugin/skills/<name>/references/hub-rules.md` | Each skill's own copy of the rules, so it still works when installed alone |
| `plugin/LICENSE`, `plugin/NOTICE` | Copies of the root files, so they ship inside the installed plugin |

## Changing the rules

Edit `plugin/shared/hub-rules.md` only. Then copy it over the `references/hub-rules.md` file in each of the eight skill folders, so all nine copies match. Do not edit the copies directly.

If `LICENSE` or `NOTICE` in the repository root changes, copy them into `plugin/` as well.

## Releasing

1. Raise `version` in `plugin/.claude-plugin/plugin.json` and add a section to `CHANGELOG.md`.
2. Check that the nine copies of `hub-rules.md` match and that `plugin/LICENSE` and `plugin/NOTICE` match the root files.
3. Run Claude Code's plugin validator on the `plugin` folder with the directory profile, and on the repository root for the marketplace file.
4. Make a zip of the contents of the `plugin` folder (not the folder itself), named `job-search-hub.zip`, leaving out `.DS_Store` files.
5. Create a GitHub release tagged with the new version, attach the zip, and put the setup steps in the release notes.

Keep setup and shell commands out of the files in this repository. The Claude plugin directory's review refuses plugins that contain them, so they belong only in the release notes.
