---
name: diary-distill
description: End-of-day (or weekly) distill of Tim's Getty vimwiki diary at $ONEDRIVE_DIR/Documents/wiki/diary/. Turns a messy day's scratchpad entry into short summaries, decisions and links, moving anything worth keeping into work folders, reference pages or career/, following the wiki README. Use whenever the user asks to distill, tidy, wrap up, clean up or "do the end of day" on a diary entry (today, yesterday, a date) or to sweep the week's entries for open to-dos and questions, even if they don't say "distill".
---

# Diary distill

The diary is a scratchpad: fast, messy, append-only. Work folders and reference
pages are the permanent record. A distill moves what's still true next week out
of the diary, leaves a link behind, and carries open to-dos forward, so the diary
stays skimmable and nothing useful is stranded in a dated file nobody reopens.

## Before anything else

1. The wiki is at `$ONEDRIVE_DIR/Documents/wiki`. If that variable or folder is
   missing, say so and stop.
2. Read `README.md` in the wiki root, at least the sections "Layout", "Where does
   this go?", "Naming", "Templates", "Linking" and "Diary". It is the source of
   truth; if it disagrees with this skill, follow the README and mention the
   mismatch.
3. The current team is named in the "Work Notes" section of the user's global
   CLAUDE.md. Read the hub for that team (`<team>/index.md`) and
   `general/index.md` so you know which work items already exist.

## Pick the entry

- Default: today's `diary/YYYY-MM-DD.md`. Accept "yesterday", a weekday name, or a
  date. If the file doesn't exist, say so and list the nearest entries.
- "Week" or "Friday sweep": the entries that exist from Monday to today. See
  [Week mode](#week-mode).
- **An entry older than today** is a different job: things may have moved on
  since. Before carrying a to-do or setting a work item's Status, check later
  diary entries, the branch (`git log`, read-only), and `career/` for whether it
  was finished. "Carry to tomorrow" for a past entry means **today's** entry.

Stay inside the requested entries. If a section depends on an earlier entry
that was never distilled, or is a re-paste of one, say so in the proposal
instead of distilling that entry too.

## Where facts may come from

The diary text first. You may also read, read-only, to fill in what the diary
leaves out: later diary entries, git in the user's repos, Claude session
transcripts, and the wiki itself. In the proposal, mark anything that didn't
come from the diary text, for example "(from git)" or "(from session)", so the
user can tell recorded facts from reconstructed ones.

A `claude --resume <id>` needs the directory it ran from, which the diary never
records. Look it up:

```sh
f=$(find ~/.claude/projects -name '<id>.jsonl' | head -1)
grep -o '"cwd":"[^"]*"' "$f" | sort -u; grep -o '"gitBranch":"[^"]*"' "$f" | sort -u
```

Use the `cwd` field, not the project folder name: the folder name flattens `/`
and `_` into `-`, so it's ambiguous.

## Sort every line

Go through the entry section by section (`## <Topic>`). For each piece of
content decide one of:

| Decision | When | Goes to |
|---|---|---|
| **Keep** | One line saying what happened, `- !` decisions, links, existing `- →` lines | Stays in the diary |
| **Move** | Anything still useful next week: notes, findings, commands, plans, tables | The work item (`<team>/<slug>/`), a reference page (`<team>/<topic>.md`, `general/<topic>.md`), or `career/` |
| **Carry** | Open to-dos and unanswered questions | The work item's "Where I left off", or today's entry if there's no work item |
| **Drop** | Content that already exists elsewhere, finished to-dos, repeated pastes | Nowhere; leave a link if the copy elsewhere is the useful one |

How much stays: one line per thread plus its `- !` decisions and a `- →` link.
Keep the existing `##` headings (the title is built from them); don't split or
rename sections unless the user asks. Normalise kept lines to the README's `-`
markers.

Specific cases:

- **Implicit to-dos and questions.** "I will dig into…", "Need to…", numbered
  `2. [ ]` items, and a pasted Claude reply ending "Want me to…?" are open items.
  Turn them into `- [ ]` or `- ?`.
- **Repeated pastes in the same section.** Merge into one copy that keeps
  anything only one of them has, then Drop the rest.
- **Pasted Claude replies or documents.** Drop with a link when the real copy
  lives in a page. If it only exists in the diary (or only in unmerged git
  commits), it's a Move.
- **Quotes from other people.** Keep them verbatim and attributed. If the diary
  doesn't say who said it, ask.
- **Link-only lines with no context** (bare MR or ticket URLs): ask where they
  belong rather than guessing from the section they sit in.
- **`claude --resume <id>`** goes into the work item's `index.md` **Claude** field
  with its `cwd`. It's useless in the diary once the day is over.
- **Brag-worthy outcomes:** grep `career/` first; if it's already there, don't
  suggest it. Otherwise suggest a line and ask which `career/key-outcomes/<year>/`
  file is the live one. The user decides; it's their review material.

## Work items

- Match against the hubs' existing slugs before inventing a new one. New slugs
  follow the README's naming rules.
- Most existing work folders predate the README and have no `index.md`. Touching
  one in a distill means creating its `index.md` from the README template. Fill
  only what you can source; write `TBD` for the rest and list those fields as
  questions. Then change its hub line to the template form
  (`[[<slug>/index|Title]]: one line`).
- New work items get a line in their hub's **Active** list (or **Done** if the
  user confirms it's finished).

## Verify before proposing

Wrong targets are the main way this goes bad, so check rather than guess:

- `ls` the parent folder of every file you'll create, and every existing file a
  link will point to. A link to a page that doesn't exist is a bug.
- Grep the wiki for distinctive strings from the content you plan to move
  (`rg -F '<phrase>' "$ONEDRIVE_DIR/Documents/wiki"`). If it's already there,
  it's a **Drop**, not a **Move**.
- If you can't tell where something belongs, which file the user filed it in, or
  whether it's finished, ask. Don't pick a plausible answer.

## Propose, then wait

Show the proposal and change nothing until the user says yes. Format:

1. A table: content (short label) · from section · decision · target · action
   (keep / create / append / drop: already in X).
2. The diary entry as it will read afterwards, using the README's line markers
   (`- !`, `- ?`, `- [ ]`, `- → [[/…]]`).
3. Each new file in full, and each append as the lines being added with the
   heading they go under.
4. Questions for the user, numbered, each with your default if they don't care.

## Apply

- **Re-read every file immediately before editing it.** The user edits the wiki
  in Neovim at the same time; if a file changed since the proposal, re-plan that
  file and say what changed instead of overwriting their edit.
- Links: root-relative (`[[/<area>/<slug>/index|Label]]`) from the diary, hubs,
  and anywhere that crosses areas; relative (`[[notes]]`) only between files in
  the same work folder.
- If the set of `##` headings changed, rewrite the `# …` title the way the
  user's Neovim header generator does: the `##` headings joined with `, `,
  then the date as `Mon DD, YYYY` (e.g.
  `# Doc Cleanup, Goals and Performance Review, Dec 01, 2026`). Update the
  matching `- [<title>](<date>)` line in `diary/diary.md` too.
- Edit only inside the wiki. Never edit `$DROPBOX_DIR/vimwiki/career/`; it's a
  one-way mirror that Neovim updates on save, and the mirror deletes anything
  that isn't in the wiki.
- Never move or rename existing folders; the diary links to them.

Finish with a short list of the files created or changed.

## Week mode

1. Collect open items from the week's existing entries (skip missing dates):
   ```sh
   cd "$ONEDRIVE_DIR/Documents/wiki/diary"
   rg -n '^\s*([-*]|\d+\.) \[ \]|^\s*[-*] \?' <existing files>
   ```
   Then read each entry too: the regex misses implicit to-dos and questions
   buried in prose or pasted replies.
2. Find sections that were never distilled: longer than a few lines with no
   `- →` link out.
3. Propose: open items grouped by work item (carry to its "Where I left off" or
   close them if later entries show they're done), plus a normal distill for each
   undistilled section. On a Friday, carry anything with no work item into the
   hub's **Active** list as a to-do, or ask, rather than creating Monday's entry.
   Apply as above after the user confirms.

## Example

A housekeeping day. The entry had a `claude --resume` line and a "For you" list
under **Doc Cleanup**, a pasted table of new Neovim keys under **New VimWiki
Helpers**, one keymap under **Superfile Neovim Plugin**, and an empty
**Goals and Performance Review** section.

| Content | Decision | Target |
|---|---|---|
| Resume ID + open follow-ups | Move | new `general/wiki-setup/index.md` (Claude field, "Where I left off" to-dos), added to the General hub's Active list |
| Keymap table | Drop | already in `README.md` → Neovim keys; link left behind |
| `<leader>fs` | Drop | already in `general/neovim.md` |
| "What I'd expect" note | Keep | as a `- !` decision |
| Goals and review | Keep | `- !` line + link, after confirming which file under `career/` holds them |

Diary afterwards:

```markdown
## Doc Cleanup
- Moved the Getty wiki Dropbox → OneDrive, restructured it into team areas, wrote [[/README|Conventions]].
- ! Wiki is not a git repo; `career/` mirrors one-way to Dropbox
- → [[/general/wiki-setup/index|Wiki setup]]: follow-ups, Claude session
```
