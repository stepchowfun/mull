# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.72.1] - 2026-12-21

### Added

- The macOS and Linux installer now installs the manual page.

## [0.72.0] - 2026-11-27

### Added

- VS Code shows a status bar spinner while Mull runs scripts during formatting, including on save.

## [0.71.0] - 2026-11-09

### Changed

- Sections are now nested by indentation rather than by their number of `#`s, so the structure of a page is visible at a glance. Every title is marked with a single `#`. A page's contents are indented by two spaces, and a section's title is indented like the rest of the contents it's in, with its own contents indented by two more spaces. A section ends at the first line indented less than its contents, so closing lines like `###` are gone. A title indented differently than the contents it's in is reported, with a quick fix that moves the section along with its contents, and so is a line in a page indented less than two spaces. Existing wikis must be re-indented.
- A portal's copy is indented under the portal's title like the contents of any section, and formatting re-indents it when the portal moves, rather than re-marking its title lines.
- Code and script blocks must end within the page, section, or portal they start in, so a line indented less than the contents they're in leaves them unclosed rather than being hidden in them.
- The VS Code extension indents the line after a title, folds sections by their indentation, and always indents Mull files with two spaces.

### Fixed

- Formatting no longer crashes on a page without content whose title line ends with whitespace.

## [0.70.0] - 2026-11-08

### Changed

- A link to a section now separates the page's title from the section's with `:` rather than `#`, like `[Pancakes:Steps]`, and a link to a section on the same page is written like `[:Steps]`. In a link, a backslash escapes `:` rather than `#`, which is now a plain character there, so a link to a page whose title has a colon escapes it, like `[Time\: 10\:30]`. A script given a link to a section as an argument receives the titles joined by `:` too. Existing links to sections must be rewritten by hand.

## [0.69.0] - 2026-11-07

### Changed

- The VS Code extension no longer turns on smooth scrolling in Mull files. It was meant for the snap-back scrolling, which is gone.
- Sections are no longer fenced. To end a section before the next title at its level or higher, write its `#`s on a line by themselves, like `###`, which ends the sections within it too. What follows belongs to the section or page containing it. Existing fenced sections must be rewritten by hand, since `::: ### Tips` now reads as a script block with an invalid name.
- A portal is now a section whose title is a link, like `## [Pancakes]`, rather than a block like `::: [Pancakes]`. Like any section, it lasts until the next title at its level or higher, or until a line like `##` ends it, and a blank line separates its title line from its copy. Existing portals must be rewritten by hand, since `::: [Pancakes]` now reads as a script block with an invalid name.
- The title lines and closing lines in a portal's copy are marked as deep under the portal's title as they are under the title of what it shows, so a page's `## Steps` appears as `### Steps` under `## [Pancakes]`. Formatting moves them when the portal's level changes, and changes sync back at the original's levels.
- An empty portal is filled in by formatting, in place of a portal written on one line like `::: [Pancakes] :::`. Emptying a copy now discards its changes rather than emptying what it shows.
- A page's or a section's title can't start with `[`, since a section's title line would then be a portal's.
- The VS Code extension highlights the link in a portal's title line, and its outline lists portals along with the sections and portals in their copies. Completing a fence offers only scripts, and the quick fix for a title's level moves the title lines and closing lines within its section or portal along with it.

### Fixed

- A change which would create a cycle of portals is no longer also reported at the pages and sections it doesn't change.
- Completing a link like `[#...` in a portal's copy within another portal's copy now offers the sections of the page the inner portal shows, rather than the outer one.
- After content before the first page's title is reported, later lines there which look like fences or section titles are no longer reported too.

## [0.68.0] - 2026-10-25

### Added

- Pages can be divided into sections. A section's title is marked with `##`, with another `#` for each level of nesting and no limit on levels, and the section lasts until the next title at the same level or higher. A title after the colons of an opening fence, like `::: ### Tips`, starts a fenced section, which ends at its closing fence. Each section must be one level deeper than the title it's under, and each section in a page must have a different title.
- Links can name a section of a page, like `[Pancakes#Steps]`, or a section of the same page, like `[#Steps]`. A portal can show a section, like `::: [Pancakes#Steps] :::`, and Mull keeps it in sync with the section.
- The VS Code extension completes section titles after `#` in a link, and supports jumping to sections, previewing them, finding links to them, highlighting them, and renaming them. The outline lists each page's sections, and a quick fix corrects a section's level.

### Changed

- In a link, the first `#` separates a page's title from a section's title, so a `#` in a page's title must be written as `\#`. Formatting writes every `#` in a link that way.
- A link to a section doesn't count toward making its page reachable from `Home`, since the page as a whole should be linked somewhere.
- Formatting puts a blank line between a section's title line and what's around it, unless the section is fenced.

## [0.67.0] - 2026-10-23

### Changed

- The VS Code extension's `Mull: Check Wiki` command is now `Mull: Check`, and its ID is now `mull.check` instead of `mull.checkWiki`.

## [0.66.0] - 2026-10-20

### Removed

- The VS Code extension no longer shows a code lens above the current page's title linking back to the previous page. The history of visited pages and the commands to go back (`Command + [` on macOS, `Alt + Left` elsewhere) and forward (`Command + ]`, `Alt + Right`) remain.

## [0.65.0] - 2026-10-18

### Changed

- `mull check` and `mull format` now take `--scripts none`, `--scripts stale`, or `--scripts all` to choose which scripts to run, replacing `--no-scripts` (now `--scripts none`) and `--rerun-scripts` (now `--scripts all`). The default, `stale`, runs the scripts whose block, script, or arguments changed since they last ran, as before.

## [0.64.0] - 2026-10-18

### Removed

- The `mull page` subcommand, which printed the content of a page, is gone.
- Scripts are no longer given the `MULL_WIKI` and `MULL_PAGE` environment variables, and `mull check` and `mull format` no longer use `MULL_WIKI` to find the wiki. Without `--path`, they use the nearest wiki.

## [0.63.4] - 2026-10-17

### Fixed

- In the VS Code extension, formatting a wiki with Windows line endings gives it Unix line endings, as `mull format` does. Before, the editor converted the formatted text back to Windows line endings, so the wiki was saved unformatted and `mull check` reported it.

### Changed

- The VS Code extension gives new wikis Unix line endings by default, with the `files.eol` setting.

## [0.63.3] - 2026-10-17

### Fixed

- An unclosed block is reported across its whole opening fence, like `::: calc`, rather than only its colons. In the VS Code extension, this keeps the error hidden while the fence is being typed, so choosing a script from the suggestions after typing part of its name, like `:::ca`, no longer briefly shows an error.

## [0.63.2] - 2026-10-17

### Added

- The example wiki has a new script, `calc.js`, which evaluates arithmetic. On each line with an `=`, it replaces whatever follows the `=` with the value of the arithmetic before it, so `3 + 5 =` becomes `3 + 5 = 8`, and the result is recomputed whenever the line changes. A block of a single line doesn't need the `=`. It supports `+`, `-`, `*`, `/`, `^`, and parentheses, and numbers can have commas between their digits. The example wiki's bookshelf cut list uses it.

## [0.63.1] - 2026-10-17

### Fixed

- The suggestions after `:::` come back as you keep typing a script's name, after none matched or they were dismissed, the same way the suggestions for links do. For example, after `:::sozz` matches nothing, deleting back to `:::so` and typing `r` suggests `sort` again.

## [0.63.0] - 2026-10-17

### Added

- Fences no longer need whitespace between their parts. `:::sort` opens a script block, `:::[Page]:::` is a portal written on one line, and `:::#0a1b2c3d4e5f` is a closing fence with a hash.

### Changed

- Formatting writes each script block's fences in a canonical form, whether or not its script runs: a single space after the colons and between the script's name and its arguments, and the shortest fence longer than any in the body. For example, `:::    sort    desc` becomes `::: sort desc`. The arguments themselves are kept as written, so no script runs again because of this.
- Typing after `:::` narrows the editor's suggestions to the scripts whose names match, rather than closing them.
- Choosing a script from the suggestions after `:::` puts the cursor in the new block's body rather than after the script's name, since scripts are more often run without arguments.

## [0.62.2] - 2026-10-17

### Fixed

- In the VS Code extension, asking for code actions (e.g., with `Cmd+.`) right after typing a link to a missing page offers to create the page again. The error hidden while typing there wasn't sent with the request, so the fix wasn't offered until the cursor moved away and back. Asking for code actions now also shows the hidden errors, since it means you're done typing.

## [0.62.1] - 2026-10-17

### Fixed

- In editors other than VS Code, such as Helix, the language server no longer sends commands that only the VS Code extension can run. Creating a missing page with a quick fix no longer fails afterward trying to reveal the page, completing a directory or a portal no longer asks the editor to reopen suggestions, and a link to a directory now opens the directory itself instead of pointing to an extension command. The VS Code extension tells the server it's present with a new initialization option, so it works as before.

## [0.62.0] - 2026-10-17

### Removed

- The VS Code extension's `mull.snapBackToCurrentPage` setting is gone, along with the scrolling it turned on, which brought the page being edited back into view after it was scrolled away. It was off by default.

## [0.61.0] - 2026-10-16

### Changed

- Embeds are now called *portals*. A portal is a window into another page: it holds a copy of the page's contents, and Mull keeps them in sync. The old name suggested the page lived inside the page embedding it. The syntax is unchanged, while error messages, the editor's completion ("Open a portal to a page"), and the documentation now say "portal".

## [0.60.5] - 2026-10-15

### Changed

- In the VS Code extension, errors at the cursor are hidden while typing there, until the cursor moves away. For example, a link isn't flagged as missing its target or pointing to a page that doesn't exist while its target is still being typed.

## [0.60.4] - 2026-10-15

### Changed

- When a script block can't be run while the editor formats a wiki, it's reported as an error at the script's name, rather than in a notification. The error stays until scripts run again, following the block as the wiki is edited. The Mull output still has the full details.

## [0.60.3] - 2026-10-15

### Changed

- In the VS Code extension, the colons of fences and the hashes after closing fences are dimmed, so the contents of blocks stand out from their fences. The page linked by an embed and the name and arguments of a script stay as they are.

## [0.60.2] - 2026-10-15

### Changed

- When a script fails while the editor formats a wiki, the notification shows only what the script printed as errors, or just says that the script failed if it printed none. The Mull output still has the full details, such as the script's exit status.

## [0.60.1] - 2026-10-14

### Changed

- In the VS Code extension, a line which wraps continues one level further in than where it starts, with a tab size of 2, so the continuation of a bullet like `- hello` lines up with its text rather than its dash.

## [0.60.0] - 2026-10-14

### Added

- After running a script, Mull adds a hash after the closing fence of its block, like `::: #3f9a0c2b1e8d`. The hash covers the script, its arguments, and the contents of the block, and formatting skips a block whose hash still matches, so a wiki with many scripts formats quickly. `mull format --rerun-scripts` and `mull check --rerun-scripts` run every script anyway.

## [0.59.1] - 2026-10-14

### Changed

- In the VS Code extension, the name and arguments of a script block are highlighted like the colons of its opening fence, rather than like ordinary text.

### Fixed

- In the VS Code extension, a block written on one line, like `::: [Page] :::`, no longer highlights the rest of its page as if it were inside the block.
- In the VS Code extension, inline code is now highlighted in themes which style only `markup.raw`, like Monokai Pro, as well as those which style `markup.inline.raw`.

## [0.59.0] - 2026-10-14

### Removed

- The VS Code extension no longer shows a Run link above each script block, since formatting runs every script.

## [0.58.0] - 2026-10-14

### Changed

- Formatting now runs a wiki's scripts. `mull format` runs them unless given `--no-scripts`, and `mull check` runs them without writing anything, failing if their output would change the wiki. In the VS Code extension, formatting runs them too, including on save, except in Restricted Mode.
- The `mull run` subcommand and the **Mull: Run Scripts** command are gone, since formatting runs every script. The Run link above each script block still runs just that block.

## [0.57.0] - 2026-10-14

### Changed

- A script which a script block uses now counts as linked, so it doesn't need a link from the wiki like other files in `<wiki>_files`. A script which no block uses still needs one.

## [0.56.1] - 2026-10-14

### Changed

- The Run links above script blocks now start with a triangle, as in `▶︎ Run`.

### Fixed

- The example wiki's sort script no longer fails on purpose, which a test of the error case had left in it.

## [0.56.0] - 2026-10-14

### Added

- In the VS Code extension, a Run link above each script block runs its script, and the **Mull: Run Scripts** command runs every script in the wiki. Pending changes to embedded pages are propagated first, and the output is applied as an edit, which isn't applied if the wiki changed while the scripts ran. Scripts don't run in Restricted Mode.
- Typing `:::` on a line of its own now also suggests each script in `<wiki>_files/scripts`, writing a script block for it.

## [0.55.0] - 2026-10-14

### Added

- A block can now be computed by a script. Put the script in `<wiki>_files/scripts`, make it executable, and name it at the start of a block, like `::: sort --ignore-case`. `mull run` runs each script with its block's body on standard input, and replaces the body with what the script prints. Arguments after the name are passed to the script, with links to pages passed as their titles, links to files as their full paths, and code as written. A script that fails, isn't executable, prints something that isn't valid Mull, or runs longer than 30 seconds is reported, and its block is left as it was.
- `mull page Title` prints the content of a page, for scripts to read.
- When no wiki path is given, every subcommand uses the wiki in `MULL_WIKI`, which is set for scripts, before looking for one.

### Changed

- An opening fence whose argument doesn't start with a link, like `::: Other`, is now a script block rather than a malformed embed. The "Unclosed embed." error is now "Unclosed block.", since it applies to script blocks too.

## [0.54.0] - 2026-10-13

### Changed

- An empty directory in `<wiki>_files` now needs a link of its own, like a file, unless a directory containing it is linked. Only the outermost such directory is reported, and an empty `<wiki>_files` needs the link `[/]`. Links to directories without files are now allowed, so linking to an empty directory keeps it deliberately. Note that Git can't store empty directories, so in a fresh clone, an empty directory is missing and a link to it is broken.
- In the VS Code extension, completion and directory previews now include empty directories, and renaming a file no longer deletes a directory it leaves empty if a link names that directory.

## [0.53.1] - 2026-10-13

### Fixed

- In the VS Code extension, formatting a wiki now keeps the cursor in place within its page. Before, when formatting moved the page, the cursor stayed behind and ended up in another page.

## [0.53.0] - 2026-10-13

### Added

- In the VS Code extension, typing `:::` alone on a line offers to embed a page. Accepting it writes `::: [] :::` with the cursor between the brackets and suggests the page titles. It isn't offered where `:::` would close an embed, or in code.

## [0.52.0] - 2026-10-13

### Added

- The page an embed shows and its copies can now all be edited. While the wiki is open in VS Code, formatting applies a change to the page or to any of its copies to all of them, and a page and its copies which were changed in different ways are reported as an error instead. Mull only remembers which version was the latest while the wiki is open, so outside the editor, the page and its copies must already match.
- An embed can now be written on one line, like `::: [Page] :::`, which formatting expands into a copy of the page.

### Changed

- `mull check` and `mull format` now report an error when a page and its copies don't match, rather than replacing the copies with the page. To discard the changes to a copy, replace it with `::: [Page] :::`.

### Removed

- The VS Code extension no longer dims the bodies of embeds, since they can now be edited, so the `mull.dimEmbeds` setting is gone.

## [0.51.0] - 2026-10-13

### Changed

- Embeds no longer have a verb, so an embed is now written `::: [Page]` rather than `::: embed [Page]`. The old form is now an error. To convert a wiki, you can run `sed -i '' -E 's/^([[:space:]]*:{3,})[[:space:]]+embed[[:space:]]+/\1 /' wiki.mull` (omit `''` with GNU sed).

## [0.50.1] - 2026-10-13

### Fixed

- Formatting a wiki twice no longer reorders its pages. Before, formatting filled in the copies that embeds show, and the links in them then changed the order of the pages the next time. The links in a copy no longer affect where pages go, or whether they count as reachable.

## [0.50.0] - 2026-10-13

### Added

- An embed can now be indented, such as to nest it in a list. Formatting gives every line of its copy, including the closing fence, the same indentation as the opening fence.

## [0.49.1] - 2026-10-12

### Fixed

- Previews of images whose EXIF orientation turns them a quarter turn, like many photos from phones, now have the right proportions. Before, they were stretched, since their width and height were read as stored rather than as shown.

## [0.49.0] - 2026-10-12

### Added

- In the VS Code extension, files copied in a file manager, or from the explorer, can now be pasted into a saved wiki as well. Files can also be dropped into a saved wiki by holding Shift while dropping them. A file already in `<wiki>_files` is linked where it is, rather than copied. When pasting a file copied in a file manager, the file is pasted rather than its name.

## [0.48.0] - 2026-10-12

### Added

- In the VS Code extension, pasting a file whose data is on the clipboard into a saved wiki, such as a screenshot, now copies it into the wiki's `<wiki>_files` directory and links to the copy where it's pasted. A copy is numbered, like `image-1.png`, if its name is taken. When the clipboard also has text, as when copying from a spreadsheet, which also copies an image of the cells, the text is pasted instead, and the file can be pasted from the paste widget.

## [0.47.0] - 2026-10-11

### Added

- In the VS Code extension, the bodies of the embeds in the current page are now dimmed, since formatting regenerates them. The new `mull.dimEmbeds` setting turns this off.

## [0.46.0] - 2026-10-11

### Added

- A page can embed another page's content with an embed, which starts with a fence like `::: embed [Page]` and ends with a fence of as many colons alone, like `:::`. Formatting refreshes the content between the fences with a copy of the embedded page's content, choosing fences long enough for any embeds within it. An embed must name a page with a single link, and embeds can't form a cycle.

### Changed

- A line which starts with three or more colons followed by whitespace or nothing else is now a fence, so it's no longer taken as text.

## [0.45.0] - 2026-10-11

### Added

- In the VS Code extension, a code block whose first line is just the name of a language, like ```` ```yaml ````, is now highlighted as that language. Many common languages are supported, using the editor's grammars for them, as is Mull itself. Other code blocks are shown as before.

## [0.44.2] - 2026-10-11

### Fixed

- In the VS Code extension, typing in a link now reopens completion, such as after fixing a typo which closed it. Before, it had to be reopened manually.

## [0.44.1] - 2026-10-11

### Fixed

- In the VS Code extension, previews of text files are now highlighted according to their file extensions, like `js`, or as plain text if the editor doesn't recognize the extension. Before, they were highlighted as Mull.

## [0.44.0] - 2026-10-11

### Added

- In the VS Code extension, hovering over a filesystem link to a text file now previews the start of the file. A file counts as text if it's valid UTF-8 without control characters other than line breaks and tabs.

## [0.43.2] - 2026-10-11

### Changed

- In the VS Code extension, completion is no longer offered in content outside any page, such as before the first title, like the other editor features.
- In the VS Code extension, completion in a link containing an unexpected `[`, like `[a [b`, now completes from the first `[`. Completing a title which contains `[` escapes it, which repairs the link.

## [0.43.1] - 2026-10-11

### Changed

- Errors are now reported strictly in source order. An unclosed link is reported before any errors within it, since it starts before them.
- In the VS Code extension, completion is no longer offered in a link containing an unexpected `[`, like `[a [b`, whose target is unreliable. Before, it completed as if the link started at the second `[`.
- The wiki is now parsed in a single pass, which is faster. Completion now waits for the wiki to be parsed, which can make it slower in very large wikis.

## [0.43.0] - 2026-10-10

### Added

- Code, which starts with a run of backticks and ends with the next run of exactly as many backticks, is now taken as written. Code written with one or two backticks must end on the same line, but code written with three or more can span lines, and anything right after the opening backticks, such as the name of a language, is part of the code. A line starting with `# ` in code no longer starts a new page, square brackets don't make a link, and backslashes don't escape anything, so they don't need to be doubled. Backticks are plain characters in a title and in a link's target. A run of backticks which isn't closed is reported as an error and otherwise ignored, so it can't hide the rest of the wiki. The VS Code extension highlights code as raw text and doesn't offer completions in it.
- A backtick outside a link can be escaped as ``\` ``, so it doesn't start code. In a link, where backticks are plain characters, ``\` `` is reported as an error, and the error message lists only the characters which can be escaped there.

### Fixed

- In the VS Code extension, the rest of the line after an unclosed `[` is highlighted as link contents, as it's parsed, so escapes there follow a link's rules. Links, code, and escapes in a line starting with `##` through `######` are now highlighted, since such a line is ordinary content.

## [0.42.1] - 2026-10-10

### Fixed
- An unclosed link now ends at the end of its line, so the lines after it are read as usual. Before, the link stayed open until a later `]`, possibly several lines down, and the links in between were lost. Such a link is now reported as unclosed rather than as containing a line break.
- In the VS Code extension, an escaped bracket like `\[` is no longer colored as a bracket, and an unclosed `[` is highlighted as invalid, like an unexpected `]`.

## [0.42.0] - 2026-10-10

### Changed
- A title line now always starts with `# `. A line which is just `#` is no longer an empty title, but ordinary content, like `##` or `#hashtag`. A title line with nothing after `# ` is still an empty title.

### Fixed
- Formatting no longer turns a line of content which is `#` followed by a tab or other whitespace into a title, which made the formatted wiki invalid.

## [0.41.3] - 2026-10-10

### Changed
- An empty link, such as `[]`, is now a syntax error rather than a broken link, since no page title can be empty. As with other syntax errors, the editor no longer formats a wiki containing one. Page titles, whether in a title line, a link, or a rename, are now checked by one set of rules.

## [0.41.2] - 2026-10-10

### Changed
- Formatting now renders each page from the wiki's source, rather than from a normalized copy of the page's content that parsing made in advance, so all of the formatting rules live in one place. Escaping is done by plain functions rather than a dedicated type for text as it appears in content, since nothing kept values of that type. There's no change in behavior.

## [0.41.1] - 2026-10-10

### Fixed
- A link containing a backslash which doesn't escape anything is no longer treated as a link. Before, `[A\B]` still linked to a page named `A\B` even though the backslash was reported as an error.
- In the VS Code extension, completion no longer offers titles while the text typed into a link ends in a backslash that doesn't escape anything yet. Titles are offered again once the escape is complete.

## [0.41.0] - 2026-10-10

### Changed
- A backslash in a page's content must now be followed by `[`, `]`, or another backslash, so a backslash itself is written as `\\`. Any other backslash, including one at the end of a line, is now a syntax error rather than a literal backslash, so it's never mistaken for an escape, and new escapes can be added later without changing the meaning of existing wikis. Titles are still taken as written. In the VS Code extension, such a backslash is highlighted as invalid, and a quick fix escapes it.
- `\#` is no longer an escape, since `#` is only special as a title marker at the start of a line, so a line of a page's content can't start with `# `. An indented line can.

### Fixed
- Formatting no longer removes the indentation of the first line of a page's content. Before, it could turn an indented line starting with `# ` into a title.

## [0.40.0] - 2026-10-10

### Changed
- The `mull fix` command is now called `mull format`, since it only formats a wiki, and only once the wiki is free of errors. It's still the default command. It now reports "Formatted `wiki.mull`." when it rewrites a wiki, and `mull check` suggests running `mull format` when a wiki isn't formatted correctly.

## [0.39.5] - 2026-10-10

### Added
- Hovering over a link to an image file, such as `[/photo.jpg]`, now previews the image, scaled down to fit within 480 by 360 pixels. The image must exist as spelled in the wiki's `_files` directory.
- Hovering over a link to a directory, such as `[/photos/]`, now lists the files and directories in it as the links that would name them, with directories first.

## [0.39.4] - 2026-10-09

### Changed
- The error for a page that can't be reached from `Home` now reads "Page `Title` can't be reached by following links starting from `Home`.", to make clear that `Home` doesn't have to link to every page directly.

## [0.39.3] - 2026-10-09

### Changed
- Finding references, such as with `Shift + F12` in VS Code, now works anywhere in a page, not just on its title or a link to it. Outside a title or link, it finds the backlinks of the page containing the cursor.

## [0.39.2] - 2026-10-09

### Changed
- Hover previews now show the linked page as it's written, highlighted as Mull and in the editor's font, so they look like the page itself. Links in previews are no longer clickable, but following a link in the editor still works.

## [0.39.1] - 2026-10-09

### Added
- The VS Code extension has a `Mull: Check Wiki` command, which checks the current wiki again right away and reports the result, or that a newer change interrupted the check. It helps if the diagnostics ever miss a change to the filesystem.

## [0.39.0] - 2026-10-09

### Changed
- A wiki's linked files now live in a directory ending in `_files` instead of `_attachments`. For example, `[/photo.jpg]` in `notes.mull` now refers to `notes_files/photo.jpg`. To migrate an existing wiki, rename its `_attachments` directory accordingly. Diagnostics also name this directory by its path instead of calling it the attachments directory.

## [0.38.0] - 2026-10-09

### Changed
- Nodes are now called *pages*, a friendlier word for the same thing. Diagnostics, hover text, and documentation say "page" instead of "node", and the VS Code extension's commands and settings are renamed to match: `mull.dimOtherNodes` is now `mull.dimOtherPages`, `mull.snapBackToCurrentNode` is now `mull.snapBackToCurrentPage`, and the `mull.goToNodeStart`, `mull.goToNodeEnd`, `mull.selectToNodeStart`, and `mull.selectToNodeEnd` commands are now `mull.goToPageStart`, `mull.goToPageEnd`, `mull.selectToPageStart`, and `mull.selectToPageEnd`.

## [0.37.2] - 2026-10-08

### Changed
- The VS Code extension's history of visited nodes now works like a browser's. Going back always returns to the node visited just before, even if that means revisiting nodes. Before, revisiting a node cut the history back to its earlier visit, so after visiting `Home`, `A`, `B`, `C`, and `A` again, going back led to `Home` rather than `C`. The history also no longer always starts with `Home`. The back link's tooltip shows the latest visits.

## [0.37.1] - 2026-10-07

### Changed
- The VS Code extension no longer snaps the view back to the node containing the cursor by default. Set `mull.snapBackToCurrentNode` to `true` to turn it back on.

## [0.37.0] - 2026-10-07

### Changed
- Filesystem links are now relative to the *attachments directory*, which sits beside the wiki and is named after it, with `_attachments` in place of the `.mull` extension. For example, `[/photo.jpg]` in `notes.mull` refers to `notes_attachments/photo.jpg`. Only files in the attachments directory need to be linked to, so files next to the wiki no longer cause errors, and a wiki without an attachments directory has no files to check. To migrate an existing wiki, move the files it links to into its attachments directory. The links themselves don't need to change.
- Diagnostics now write paths as links would, starting with `/`, so they aren't mistaken for paths relative to the current directory. A link to a missing file also names the attachments directory it was sought in.

## [0.36.26] - 2026-10-06

### Fixed
- In the VS Code extension, clicking a link to a directory outside the workspace now opens the directory in the system's file manager. Before, it did nothing, since the explorer only shows the workspace's folders.

## [0.36.25] - 2026-10-06

### Changed
- Following a link from a hover preview, or creating a missing node with a quick fix, now scrolls the node's title to the top of the view rather than the middle, showing as much of the node as possible.

## [0.36.24] - 2026-10-05

### Added
- The VS Code extension now keeps a history of the nodes visited in each wiki. A code lens above the current node's title links back to the previous node, like a browser's back button, and hovering it shows the whole trail. The trail always starts with `Home`, so visiting `Home` starts it over. Commands go back (`Command + [` on macOS, `Alt + Left` elsewhere) and forward (`Command + ]`, `Alt + Right`).

## [0.36.23] - 2026-10-05

### Changed
- The VS Code extension's snap-back scrolling is simpler and more reliable. It no longer eases the view back whenever too much of a neighboring node is in view. Instead, once the node containing the cursor is scrolled entirely out of view, the extension scrolls just far enough to bring the node's nearer edge back. It now also works in editors that don't have focus.

## [0.36.22] - 2026-10-05

### Fixed
- The VS Code extension no longer scrolls away blank lines at the end of the node containing the cursor. Before, enough of them would be treated as the next node and eased back out of view, so they couldn't be reached by scrolling.

## [0.36.21] - 2026-10-05

### Added
- The VS Code extension now works in Restricted Mode, for workspaces that aren't trusted. There, it ignores the workspace's `mull.executablePath` setting, which could otherwise make it run any program.

## [0.36.20] - 2026-10-05

### Added
- After scrolling past the node containing the cursor, the VS Code extension now eases the view back onto it once the scrolling stops, like a rubber band. It also pulls a node into view when the cursor moves to it, as when clicking a dimmed node. The `mull.snapBackToCurrentNode` setting turns this off.

### Changed
- The VS Code extension now scrolls Mull files smoothly by default.

## [0.36.19] - 2026-10-04

### Changed
- The error for a node that can't be reached from `Home` now reads "Node `Title` can't be reached by following links from `Home`." rather than "There's no way to get to `Title` starting from `Home`."

## [0.36.18] - 2026-10-04

### Fixed
- Renaming a node, and the other features that act on the node under the cursor, now work with the cursor at the end of the node's title line, including after trailing whitespace.

## [0.36.17] - 2026-10-04

### Added
- The VS Code extension now dims everything outside the node containing the cursor, so the node being edited stands out. The `mull.dimOtherNodes` setting turns this off.

### Removed
- The VS Code extension no longer folds everything outside the node being edited, which dimming replaces, so the `mull.foldOtherNodes` setting is gone.

## [0.36.16] - 2026-10-04

### Fixed
- Renaming a node, and the other features that act on the node under the cursor, now work with the cursor at the start of the node's title line, before the `#`, where navigating to a node leaves it.

## [0.36.15] - 2026-10-04

### Changed
- Following a link in a hover preview, or choosing a node in Go to Symbol, the outline, or the breadcrumbs, now puts the cursor at the start of the node instead of selecting its title, as following a link in the editor does.

## [0.36.14] - 2026-10-04

### Changed
- The code action that creates a missing node now places the cursor at the start of the new node, right before its `#`, rather than at the end of its title.

## [0.36.13] - 2026-10-04

### Changed
- The VS Code extension now colors filesystem links like links to nodes.
- Following a link to a node now puts the cursor at the start of the node instead of selecting its title.

### Fixed
- Hovering over a link with the go-to-definition modifier held, such as `Command` on macOS, no longer shows the raw source of the destination node below its preview.

## [0.36.12] - 2026-10-04

### Changed
- `mull --version` now prints the program's name capitalized, as in `Mull 0.36.12`.

### Fixed
- In the VS Code extension, following a link to a later node in the wiki once again folds away everything before that node. This broke in 0.36.11.

## [0.36.11] - 2026-10-04

### Added
- The VS Code extension now has a `mull.foldOtherNodes` setting, which turns off folding everything outside the node containing the cursor.
- The VS Code extension now warns when the Mull executable's version differs from its own, as when only one of them was upgraded. The extension's version now matches Mull's.

## [0.36.10] - 2026-10-04

### Added
- The VS Code extension now folds away everything outside the node containing the cursor, so the node being edited appears to be the whole document. The folds follow the cursor to whichever node it moves to, as when following a link.
- The VS Code extension now has commands to jump to the start or end of the node containing the cursor, bound to `Command + Up` and `Command + Down` on macOS and `Control + Home` and `Control + End` elsewhere, the usual shortcuts for the top and bottom of a document. Holding `Shift` selects text along the way.

### Changed
- The VS Code extension now hides line numbers in wikis by default, since they count from the top of the wiki's file rather than the node being edited. It also hides fold controls, since folding follows the node being edited, and the unused glyph margin.

## [0.36.9] - 2026-10-04

### Changed
- The code action that creates a missing node now inserts it where formatting the wiki would put it, rather than after the node with the broken link, at the start of the wiki for the home node, or at the end. Formatting the wiki afterward no longer moves the new node.

## [0.36.8] - 2026-10-04

### Changed
- The language server now ignores any text an editor includes when it reports a save, which the server doesn't ask for. The edits the editor reports before the save already contain the saved text.

## [0.36.7] - 2026-10-03

### Fixed
- Made completing links faster while typing in large wikis. Completion no longer waits for each new version of the wiki to be parsed. It finds the link on the cursor's line, and until the new version is parsed, it offers the titles of the most recently parsed version. In a 10 MB wiki, the wait for completions after each keystroke went from about 80 milliseconds to about 30. Completion is no longer offered with the cursor right before a link's opening delimiter.

## [0.36.6] - 2026-10-03

### Fixed
- Made completing links much faster in large wikis. The language server now offers only the titles which contain the typed characters in order, at most 100 of them, rather than sending every title to the editor to filter. When more titles match, those which start with the typed text are offered first, and the editor asks again as more is typed. In a 10 MB wiki, completion went from about 70 milliseconds to a few milliseconds.

## [0.36.5] - 2026-10-03

### Fixed
- Made completing a link which hasn't been closed yet faster in large wikis. The language server now finds the link on the cursor's line rather than parsing a copy of the wiki with the link closed. In a 10 MB wiki, completion went from about 150 milliseconds to 70.

## [0.36.4] - 2026-10-03

### Fixed
- Kept the editor responsive while it parses a large wiki. The language server now parses on a separate thread, so a parse no longer holds up other messages from the editor. When five edits to a 10 MB wiki were each followed by a hover preview, all of the previews were ready after 0.2 seconds instead of 0.36 seconds.

## [0.36.3] - 2026-10-02

### Fixed
- Made reporting many errors much faster for large wikis. Each error's source listing no longer scans the wiki from the start to find the error's line, and the command line no longer rebuilds its output for each error it prints. For a 10 MB wiki where no node is reachable from Home, the editor's diagnostics went from about 12 seconds to 0.2 seconds, and `mull check` went from about 13 seconds to under 0.1 seconds.

## [0.36.2] - 2026-10-02

### Fixed
- Made language server features faster for large wikis by parsing each version of a wiki at most once and sharing the result across features and diagnostics, rather than parsing it again for every request. For a 10 MB wiki, navigation, hover previews, references, link highlighting, and clickable links went from about 55 milliseconds to a few milliseconds per request.

## [0.36.1] - 2026-10-02

### Fixed
- Made language server features much faster for large wikis. Converting between source offsets and editor positions no longer scans the wiki from the start each time, so features like the outline, which convert many positions, no longer take time proportional to the square of the wiki's size. For a 10 MB wiki, the outline went from about a minute to under 200 milliseconds.

## [0.36.0] - 2026-09-30

### Changed
- Ordered formatted nodes by a depth-first traversal from Home instead of by their minimum text-link distance from Home, so each node appears right after its parent. Nodes are placed under the first of their closest-to-Home parents, and the targets of each node's links are visited in title order.

## [0.35.3] - 2026-09-30

### Changed
- Showed a ruler at column 80 in `.mull` files in the VS Code extension.

## [0.35.2] - 2026-09-29

### Changed
- Moved the cursor to the end of the new node's title after the "Create node" quick fix in the VS Code extension.

## [0.35.1] - 2026-09-29

### Changed
- Allowed renaming in a wiki with syntax errors. A link that's malformed by a syntax error isn't updated, but it's reported as a broken link once the syntax error is fixed.

## [0.35.0] - 2026-09-29

### Changed
- Kept navigation, hover previews, references, link highlighting, the document outline, clickable filesystem links, completion, and quick fixes working in a wiki with syntax errors. A hover preview of a node with a syntax error shows only its title.
- Explained that renaming requires fixing the wiki's syntax errors first, rather than silently doing nothing.

## [0.34.0] - 2026-09-28

### Changed
- Reported validation errors, like broken links and unreachable nodes, even when the wiki has syntax errors. A node with a syntax error keeps the links in it which are well-formed, so the nodes and files it links to aren't reported as unlinked. The links in a duplicate node, under an invalid title, or before the first title are still ignored until the syntax error is fixed. A wiki with syntax errors is still never formatted.
- Reported syntax errors in the content under an invalid title or before the first title.

## [0.33.2] - 2026-09-27

### Changed
- Reported every broken filesystem link. The limit of 50 errors now applies only to files that aren't linked to, which a large directory could otherwise flood the output with.

## [0.33.1] - 2026-09-27

### Changed
- Updated the project description to "A tool for managing a wiki stored in a plain text file."

## [0.33.0] - 2026-09-27

### Changed
- Removed Mull's escapes from content before it reaches Markdown in hover previews, so any Markdown can be written. For example, `\[text\](url)` is now a Markdown link rather than literal text. Write `\\\[` for a bracket that Markdown should also treat as literal.
- Let a backslash escape a following `#` in content, like `\# Heading` for a Markdown heading, which a line starting with `#` can't express because it starts a node. In an existing wiki, this changes the meaning of `\#` inside a link.
- Highlighted escapes outside links in the VS Code extension.

### Fixed
- Kept the text before a link in a hover preview from changing the link. A `!` right before a link made it an image, and a literal backslash right before a link hid it.

## [0.32.0] - 2026-09-27

### Changed
- Let a backslash escape a following backslash in a node's content, as in Markdown, in addition to `[` and `]`. So `\\[Home]` is a literal backslash followed by a link, and `[Five\\]` links to a node titled `Five\`, which previously couldn't be linked to. Any other backslash is still a literal character. In an existing wiki, this changes the meaning of `\\` before a square bracket and of `\\` inside a link.
- Escaped backslashes in the titles and paths that completions and renames insert.

### Fixed
- Showed a backslash before an escaped square bracket correctly in hover previews, rather than as a raw `&#91;`. Content outside links now reaches the preview unchanged, since Mull's escapes are also Markdown escapes.

## [0.31.3] - 2026-09-27

### Fixed
- Treated a position past the end of a line in a language server request as the end of that line, as the Language Server Protocol specifies. Such requests previously got no response.

## [0.31.2] - 2026-09-27

### Changed
- Inserted the node that a quick fix creates for a missing link destination right after the first node linking to it, rather than at the end of the wiki. Formatting still moves it to its usual place.

### Fixed
- Attached the quick fix that creates a missing `Home` node only to the diagnostic reporting it. It was also offered as the preferred fix for every other diagnostic without a source location, such as a file that isn't linked to, since all of them are reported at the start of the document. Quick fixes now come from the diagnostics they fix, so one fix covers every diagnostic it resolves, such as several links to the same missing node.

## [0.31.1] - 2026-09-27

### Fixed
- Kept a directory that a rename moves a file into through a symlink. Previously, renaming `d/x.txt` to `lnk/y.txt`, where `lnk` is a symlink to `d`, deleted `d` along with the file it had just moved into it.
- Refused to move a directory into itself through a symlink, which rewrote its links before failing to move it.

## [0.31.0] - 2026-09-27

### Changed
- Stopped guessing which name on disk a misspelled filesystem link refers to. A misspelling is now reported as ``` `x` doesn't match the spelling of any name on disk.```, and the link no longer covers the file it was meant to, which is reported as unlinked until the link is fixed. The guess could name the wrong file, such as another hard link to the same file.
- Reported a wiki whose own path is spelled differently than on disk, as when running `mull check --path WIKI.mull` for `wiki.mull` on a filesystem that ignores case. Previously, the wiki's spelling on disk was guessed.

## [0.30.0] - 2026-09-27

### Changed
- Moved the `--path` option from the top-level command to the `check` and `fix` subcommands, so it's written after them, as in `mull check --path notes/wiki.mull`. Placing it before the subcommand, as in `mull --path notes/wiki.mull check`, is no longer accepted.

## [0.29.7] - 2026-09-27

### Changed
- Reworded error messages so that similar problems are described the same way, and so that a broken rule is stated in general terms. For example, an unlinked file is reported as ``File `x` isn't linked to.``, a duplicate heading as ``Node `X` already exists.``, and an empty heading as "A node title can't be empty.", just as a rename to such a title is refused.

## [0.29.6] - 2026-09-27

### Changed
- Represented text as it appears in a node's content, where link delimiters are escaped, and Markdown for hover previews with distinct types, so neither can be mixed up with plain text such as a node title. There's no change in behavior.

## [0.29.5] - 2026-09-27

### Changed
- Treated `[/.]`, which names the wiki directory, as a directory link, formatted as `[/]`. Previously, it was a file link, which the checker reported since the wiki directory isn't a file.
- Parsed each filesystem link's target into a canonical form that determines how the link is written, rather than normalizing and rendering link paths separately. There's no other change in behavior.

## [0.29.4] - 2026-09-27

### Changed
- Reported a filesystem link that goes through a directory that can't be listed, since the spelling of its path can't be checked. Previously, the path was accepted as written. Such a link can't start a rename or be followed, and a rename into such a directory is refused.

## [0.29.3] - 2026-09-27

### Changed
- Represented filesystem paths spelled as on disk and link paths as written with distinct types, so the two can no longer be compared by accident. This caused the case-sensitivity bugs fixed in the previous few releases. There's no change in behavior.

## [0.29.2] - 2026-09-26

### Fixed
- Recognized the wiki itself when its path is spelled differently than on disk, as when checking `WIKI.mull` for `wiki.mull` on a filesystem that ignores case. The checker reported the wiki as unreferenced, completion offered it, and a link to it could rename it.

## [0.29.1] - 2026-09-26

### Changed
- Deleted a directory that a rename leaves empty even if a directory link names it, since such a link only stands for the files within the directory.

### Fixed
- Rejected a rename whose new path goes through an existing directory spelled differently than on disk. On filesystems that ignore case, such a rename moved the file and then deleted the directory it had moved into, along with the file.
- Rejected a rename starting from a link spelled differently than on disk, which updated only the links spelled like that one and broke any spelled correctly.
- Stopped making links spelled differently than on disk clickable, just as for links whose targets are missing.
- Rejected a rename that only changes the case of a name. VS Code skipped renaming the file but still updated its links, leaving them misspelled.

## [0.29.0] - 2026-09-26

### Changed
- Required a directory link to point to a directory containing at least one file that isn't ignored, however deeply nested, since directories only matter for the files in them.
- Rejected links to ignored files and directories, including anything within an ignored directory or a `.git` or `.hg` directory.
- Stopped offering directories without such files as completions.

### Fixed
- Reported the correct spelling of a misspelled symlink when other symlinks point to the same target, instead of suggesting one of the others and reporting the symlink as unreferenced.

## [0.28.0] - 2026-09-25

### Changed
- Required filesystem links to spell each path exactly as it is on disk. On filesystems that ignore case or Unicode normalization, a link with a different spelling was accepted, but its target was then reported as unreferenced, and the link would break on other filesystems. Such links are now reported with the spelling on disk.
- Reported a directory link to a file as needing no trailing `/`, and a link to something that's neither a file nor a directory without suggesting a change to its trailing `/`.

## [0.27.1] - 2026-09-25

### Changed
- Started the rename of a linked file or directory from its path without the leading `/` or a directory's trailing `/`, since the rename adds them itself.

## [0.27.0] - 2026-09-25

### Added
- Allowed renaming a linked directory to a path within itself, such as moving `images` to `images/raw`, which pushes its contents down a level and updates every link to it or to anything within it.

## [0.26.1] - 2026-09-24

### Changed
- Highlighted text links and filesystem links in the VS Code extension with the scopes that Markdown uses for link text and link destinations, so they're distinct and match each theme's Markdown links.

## [0.26.0] - 2026-09-24

### Changed
- Replaced the `./` prefix of filesystem links with `/`. Paths remain relative to the wiki's directory, so `[/notes.txt]` is a file, `[/images/]` is a directory, and `[/]` is the wiki directory. Node titles may no longer start with `/`.
- Accepted new names with or without a leading `/` when renaming a linked file or directory.

## [0.25.0] - 2026-09-24

### Added
- Made filesystem links in language-server hover previews clickable: a file link opens the file, and a directory link reveals the directory in the explorer.

## [0.24.0] - 2026-09-24

### Changed
- Replaced the `file:` and `dir:` link prefixes with `./`. A link whose target starts with `./` is a filesystem link, and a trailing `/` marks a directory, so `[./notes.txt]` is a file, `[./images/]` is a directory, and `[./]` is the wiki directory. Node titles may no longer start with `./`.
- Formatted filesystem links with their `./` and, for a directory, a trailing `/`.
- Reported a filesystem link whose trailing `/` doesn't match the kind of its target.
- Offered both files and directories when completing any filesystem link.

## [0.23.0] - 2026-09-24

### Changed
- Stopped preserving a trailing `/` when formatting or renaming filesystem link paths.
- Omitted the underlying reason from errors about missing link targets.

## [0.22.0] - 2026-09-24

### Added
- Made filesystem links clickable in the editor through the language server: a file link opens the file, and a directory link reveals the directory in the explorer.

### Changed
- Removed whitespace at the end of each line when formatting.

## [0.21.0] - 2026-09-24

### Changed
- Formatted filesystem link paths in their normalized form, keeping a leading `./` or a trailing `/`, so formatting and renaming write links the same way.
- Ignored whitespace between the `file:` or `dir:` prefix of a link and its path, so the path no longer starts with that whitespace, and formatting removes it.

## [0.20.0] - 2026-09-24

### Added
- Added language-server renaming of linked files and directories, which renames the file or directory on disk, updates every link to it or to anything within it, creates any missing directories, and deletes directories the rename leaves empty.

## [0.19.1] - 2026-09-23

### Changed
- Reported absolute filesystem link paths and paths containing `..` with separate, more specific error messages.

## [0.19.0] - 2026-09-23

### Added
- Added language-server completion of paths in file and directory links, suggesting the entries of the typed directory one level at a time.

## [0.18.1] - 2026-09-23

### Fixed
- Rendered node titles literally in language-server hover previews instead of interpreting them as Markdown.

## [0.18.0] - 2026-09-23

### Added
- Rechecked open wikis through the language server when files in the workspace change, so filesystem-link errors stay current without an edit.

## [0.17.0] - 2026-09-23

### Added
- Added language-server quick fixes that create a missing `Home` node or the missing destination node of a text link.

## [0.16.0] - 2026-09-23

### Added
- Made language-server go to definition on a node's title return the node itself, so editors can fall back to finding its references.

### Changed
- Rejected node titles that start with `file:` or `dir:`, since text links can't target them.
- Made language-server completions replace the whole text link, including its delimiters.
- Excluded trailing whitespace from the node ranges used by language-server outlines and go to definition.

## [0.15.2] - 2026-09-23

### Changed
- Formatted wikis through the language server whenever they parse, even if they fail validation.
- Stopped superseded language-server checks partway through instead of letting them finish.
- Mentioned in the `language-server` command's help text that editors use it.

## [0.15.1] - 2026-09-23

### Added
- Added the VS Code extension package to GitHub releases.

## [0.15.0] - 2026-09-22

### Added
- Added language-server document highlights for text nodes and filesystem links.

## [0.14.2] - 2026-09-22

### Changed
- Consolidated the language server's declaration and text-link resolution into a single lookup.
- Renamed the `mull.openNode` editor command to `mull.revealRange`.

## [0.14.1] - 2026-09-22

### Changed
- Completed text links with their closing delimiter so the cursor lands after the link.

## [0.14.0] - 2026-09-22

### Added
- Added language-server document symbols for editor outlines and document navigation.

## [0.13.0] - 2026-09-22

### Added
- Made resolved text links in language-server hover previews clickable.

### Changed
- Rendered filesystem links in language-server hover previews as inline code.

## [0.12.0] - 2026-09-22

### Added
- Added language-server completion for text links.
- Added language-server support for renaming text nodes and their links.

### Changed
- Rendered language-server node previews as Markdown and made them available from node titles.

## [0.11.1] - 2026-09-22

### Changed
- Used one optional source path consistently for wiki diagnostics and filesystem validation.

### Fixed
- Enabled language-server formatting for untitled wikis.

## [0.11.0] - 2026-09-22

### Added
- Added language-server diagnostics and text-node navigation for untitled wikis.
- Logged language-server initialization and shutdown.

### Changed
- Reported filesystem links in untitled wikis as errors until the wiki is saved.
- Continued validating open wikis when their backing files disappear.

## [0.10.0] - 2026-09-21

### Added
- Added language-server support for jumping to nodes, previewing nodes on hover, and finding references.

## [0.9.1] - 2026-09-21

### Changed
- Clarified user-facing error messages.

### Fixed
- Stopped treating content after an empty title as content before the first title.
- Stopped reporting formatting differences as language-server diagnostics.

## [0.9.0] - 2026-09-21

### Added
- Formatted valid wikis on save through the language server and VS Code extension.

### Changed
- Simplified source-located diagnostics by removing redundant node context.

## [0.8.0] - 2026-09-21

### Added
- Reported parsing, validation, and formatting errors as live language-server diagnostics.

## [0.7.1] - 2026-09-20

### Changed
- Reported a bare title marker as an empty title while continuing to treat other hash-prefixed lines as content.

## [0.7.0] - 2026-09-20

### Changed
- Added source-aware diagnostics that quote and underline the relevant portions of the wiki.

## [0.6.2] - 2026-09-20

### Changed
- Reported distinct errors for empty filesystem link paths and paths that escape the wiki tree.
- Documented unreachable filesystem-link branches and clarified filesystem validation comments.

## [0.6.1] - 2026-09-20

### Changed
- Limited filesystem validation to 50 errors to avoid excessive diagnostics and unnecessary work.

## [0.6.0] - 2026-09-19

### Changed
- Inferred directory references from their contents while continuing to support explicit recursive directory links.
- Followed symbolic links while preserving distinct logical paths and validating filesystem-link path syntax.

## [0.5.2] - 2026-09-19

### Changed
- Preserved logical error boundaries so each independent error receives its own command-line prefix.
- Avoided redundant errors for the contents of unreferenced directories.

## [0.5.1] - 2026-09-19

### Changed
- Formatted code-like values distinctly in command output and diagnostics.
- Separated wiki parsing, scoring, and validation into dedicated modules.

## [0.5.0] - 2026-09-18

### Changed
- Ordered formatted nodes by their minimum text-link distance from Home, using titles to break ties.
- Reported independent parsing and validation errors together.

## [0.4.0] - 2026-09-18

### Added
- Added file and directory links, filesystem coverage validation, and node reachability validation.

## [0.3.0] - 2026-09-18

### Changed
- Normalized whitespace within links and rejected links containing line breaks.

## [0.2.1] - 2026-09-18

### Changed
- Improved command feedback and avoided rewriting wikis that already look good.

## [0.2.0] - 2026-09-18

### Added
- Added link parsing and validation.

## [0.1.0] - 2026-09-18

### Added
- Added wiki discovery, parsing, format checking, and automatic fixing.

## [0.0.0] - 2026-09-17

### Added
- Initial release.
