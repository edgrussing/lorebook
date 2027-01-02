# Lorebook

A private campaign notebook for a game master, to use alongside D&D Beyond, written in [Blood](https://github.com/anomalyco/blood) 0.0.30 as a
trial of the language. It keeps people, places, items, quests, secrets, factions, events, lore and session notes, links them
by reading the text, and rolls encounters, items and plots out of them. Initiative stays in D&D Beyond.

- **Campaigns** have their own notes, sessions and everything else, and characters who play in them.
- **Characters** have notes of their own, and play in any number of campaigns. Each note belongs to one campaign, or
  goes to all of theirs. What happened in one campaign doesn't show up in another, and a campaign keeps what was
  written in it after a character leaves.
- **Character sheets** for fifth edition: import the PDF that D&D Beyond exports, or fill one in by hand. Your browser reads
  the PDF, and shows what it found before anything is saved. Every part can be edited, and hit points, spell slots and rests
  have buttons. A newer PDF lists what changes, and leaves the character's notes alone.
- **Encounters** are built from monsters: choose them by challenge rating, kind or name from the 330 free ones of the SRD 5.2.1
  and your own, or let Lorebook choose. It says how hard the fight is for your party, whose levels come from their sheets.
  A kept encounter has the stat blocks on its page. A monster of yours can have a stat block too: paste one, or start from
  a free one.
- **Items** know who has them and who had them before. **Secrets** keep what is true, what the party knows and where they
  could find out. **Quests** have a giver, a reward and an end. There are pages for gods, monsters and house rules too.
- **Relationships** say who loves, hates or owes whom, and how each faction feels about the party, in words and as a web.
- **Ticking clocks** are what happens if nobody steps in. Each step you let happen goes on the timeline.
- **The timeline** puts history, sessions, events and the characters' notes in order, and each opens its page. Give the
  world its own months, weeks, holidays and moons, and it can be read as a calendar too.
- **I need this** is where a campaign opens, for the middle of a game. One tap gives a person, a name, a fight, a tavern, a
  rumor, a scene, a map, treasure, an item, a plot or a whole land. The session being played is under it, with one line for
  adding to it.
- **What was that?** is the other half: ask, or start typing a name to go to its page. Under that are what happened last
  time, the clues the players have found, who has come up lately, the timeline and the relationships.
- **Between games** has everything that can wait: wrapping up, preparing, bringing in notes, details and backups.
- **Prepare session** puts on one page what happened last, what is still moving and who is likely to come up. It also lists
  the clues the players have found and may have forgotten, and writes a "Previously on" recap for them that keeps back what
  sounds like a secret. A secret's page is where clues are ticked off.
- **Wrap up a session** reads the rough notes you type after a game and suggests what to update: new people and places,
  who died or turned up, quests and secrets, and who has what now. Each suggestion shows the line it came from. You check
  them all on one page, and nothing changes until you save. It goes by patterns of words, in the browser, and isn't an AI.
- **Meanwhile…** suggests what factions and villains did between two sessions, from your clocks, their relationships and
  what just happened, and what the party may notice of it. Change, reroll or drop each one. What you keep goes on the
  timeline.
- **What they left behind** lists the lines in your characters' pages that leave something open and haven't come up in the
  sessions, each with a way to bring it in, and who hasn't been heard from lately. It looks for patterns of words.
- **Does it add up?** lists what your notes say two ways: somebody's age, looks, family or home, the year of an event, and
  the dead who go on talking. It shows both lines, and you can say that both are fine. It goes by patterns of words.
- **For your players** makes a page to send them. You pick what goes in and write what they read, so your own notes are
  never in it. You can look at it as they will before you save it as a file.
- **Handouts** are letters and pictures for the players. Show one on the screen with nothing else around it, or save it as a
  file to send. Players have no login of their own.
- **I need…** rolls scenes, fights, people, maps, items, treasure, loot by the rules, taverns, rumors and villain plots. A person comes with a face, a
  voice and something to say, a past, what they want, fear and hide, and a tie to something already in your notes. Any line can be rolled again by itself. Maps are of a dungeon, a town or a region, and come with what is in each room or town. Keep what you like.
- **A whole land** grows a whole region from one number: towns that live on what the land gives, 120 years in which one thing
  leads to another, the powers that came out of it, and people whose lives turned on those events. Open a town, then somebody in it. Keep
  one person or the whole land, and go back in from the region's page with **Look closer**.
- **Nothing yet?** An empty notebook offers a one-shot or a whole campaign for your number of players and their level. You see
  what it is before you keep it, and then it's ordinary pages: scenes, people, maps, fights, a secret with clues and a page to
  run the evening from. Type an idea first if you have one. It knows a list of words, for trouble, places, people,
  things and monsters, and tells you what it took and what it left. Your own AI, if you connect one, can use all of it.
- **Random tables** of your own roll from the same page. Number the lines to make some likelier, and put the name of
  another table in {braces} to roll on that one too.
- **Bring in notes** reads text or Markdown you already have and suggests what each part is. You check it before it's added.
- **Asking** answers questions such as "what was the kid they met at the beginning called?" from all of those notes. It
  quotes the lines it found and says whose notes they're from. This is a search that runs in the browser, not an AI:
  it knows many words for the same thing and when things happened, but it can't reason, and it says so when the notes
  may not have an answer.

## Run it

You need Blood 0.0.30, and Clang 16 or newer with its `wasm-ld`. On Windows you also need the Visual Studio C++ build
tools; Blood calls its Windows support experimental, and Lorebook has not been run there yet.

- **Windows:** double-click `Start Lorebook.cmd`. The first start builds the program. After getting a newer
  version of the files, delete `lorebook.exe` and `web\page.wasm`, and it builds them again.
- **Mac or Linux:** `./build.sh && ./lorebook`

Then open <http://127.0.0.1:3400>. It listens on your own computer only, and has no login.

`./build.sh` also makes a demo in `web/demo`: the same page with the sample campaign, as plain files. It runs in the
visitor's browser, has no server to talk to, saves nothing, and starts over when reloaded.

To run it on a Linux server instead, behind a password, see [`deploy/`](deploy/README.md).

## Your notes

Everything is in `data/lorebook.json`, which is plain text. A `data/campaign.json` from before there could be several
campaigns is read once, and left as it is. Each day's first change copies the old file to
`data/backups`. Pictures on handouts are files in `data/pictures`. A damaged file is never saved over. To move elsewhere, take the whole `data` folder, or use Files in the app for Markdown. A version
from before items and quests, from before random tables, or from before character sheets, can't open a file that has them.

## Your own AI

Everything works without an AI. To use one, choose "Connect your own AI" and give its address, a model and a key if it
needs one. Claude, and anything that answers the way OpenAI's chat completions do, will work, including Ollama and LM
Studio on your own computer. It can then write the people and encounters you roll, answer questions and look for
contradictions.

The browser asks it directly. The address and key are kept in the browser and never go to Lorebook's server, so they
aren't in the notebook, its copies or its backups. An AI on your computer has to allow the address you open Lorebook at:
`OLLAMA_ORIGINS` in Ollama, "Enable CORS" in LM Studio. It gets a shorter piece of your notes, because those often read
only a few thousand words at once.

## Claude Code

"Write it up", "Ask Claude" and "Check" use Claude Code if `claude` is installed and signed in on the computer, with all its
tools switched off. They send your notes, or the most relevant 90 KB of them, to Claude. Everything else works without
it, and Copy prompt gives you the same text to paste into a chat. Set `LOREBOOK_CLAUDE` to use a program elsewhere, or to `off`.

## The code

Everything is Blood, including the page, which runs in the browser as WebAssembly through
[blood-web](https://github.com/anomalyco/blood-web). The only JavaScript is the framework's own.

| Folder | What it is |
|---|---|
| `book/` | What a campaign is: its rules, links, encounter forge and prompts. The server and the page share it |
| `page/` | The page: state, what each action does, and what is drawn. `page/wasm` is its way into the browser, and `page/demo_wasm` the demo's |
| `server/` | The file on disk, the web server, and running Claude |
| `libs/mentions` | Library: finds known names in a text, and names nobody has recorded yet |
| `libs/recall` | Library: answers a question with the passages that best fit it, allowing for other words, typos and time |
| `libs/folk` | Library: names for people, towns and inns, and quick characters, from a seed |
| `libs/world` | Library: a region's history, powers, towns and people, grown from a seed on an `atlas` map |
| `libs/yarn` | Library: sentences grown from small parts, where a later line can answer an earlier one |
| `libs/scenario` | Library: one evening's adventure for a tabletop game, from who and where: what went wrong, what is behind it, five scenes, clues and endings |
| `libs/atlas` | Library: maps of dungeons, towns and regions as SVG, from a seed |
| `libs/trove` | Library: items, treasure, tavern and villain details, from a seed |
| `libs/rolls` | Library: random tables written as plain lines, with ranges and tables inside tables |
| `libs/almanac` | Library: calendars for made-up worlds, with weeks, moons and holidays, and dates as people write them |
| `libs/weave` | Library: lays out a small web of names so that what is tied sits close together |
| `libs/pdfform` | Library: the filled-in boxes of a PDF form, with where each one is on the page |
| `libs/beyond` | Library: a D&D Beyond character PDF as a `tabletop` sheet |
| `libs/tabletop` | Library: fifth edition rules for sheets, stat blocks and encounters. A copy from [blood-libraries](https://github.com/DaGruMan/blood-libraries) |
| `libs/srd` | Library: the SRD's creatures and magic items, under CC BY 4.0. A copy from blood-libraries too |
| `libs/drafts` | Library: saves while someone types, one save at a time, and tries again after a failure |
| `deploy/` | Running it on a server: the locked-down service, the web server in front, and removing it again |
| `web/` | Styles, fonts and the sample campaign |

`blood test` runs all the tests, the page's included, without a browser. Blood and blood-web both break things between
versions, so both are pinned.

[Lorebook in Blood or in Rust](docs/blood-or-rust.md) says how the two languages compare for an app like this one, with
measurements of one piece written in both.

### Using the libraries elsewhere

Each is a package of its own. Add one to a `package.blood` with the commit you want:

```blood
Dep { name: "mentions", source: .Git { url: "https://github.com/DaGruMan/lorebook.git", rev: "<commit>", path: "libs/mentions" } }
```

```blood
let names = mentions.Index.new()
names.add("Mara Vell", 1)
names.add("The Salt Crown", 2)
let hits = names.scan("Mara Vell slept at the salt crown.")         // owners 1 and 2, once each
let new = mentions.unknown("Lady Corwen Ash arrived.", ["Mara"], 8) // ["Lady Corwen Ash"]
```

`recall` takes your own list of texts: `recall.search(docs, recall.read("who was the kid they met?"), 3)`.

`atlas.draw("town", 42).to_svg("Dunford")` gives a whole SVG file, with `legend()` for what the numbers mean.
`atlas.KINDS` lists the kinds of map. Lorebook saves a map as its recipe, `town1:42`, and draws it again when needed. In
`folk`, try `folk.full_name(mut rng, "northern")`, `folk.place_name(mut rng)` or `folk.inn_name(mut rng)`.

`drafts` works with any blood-web page. `libs/drafts/drafts_tests.blood` holds a complete small page that uses it.

## License

Lorebook is unofficial, and not made or endorsed by Wizards of the Coast or D&D Beyond. This work includes material from the
System Reference Document 5.2.1 ("SRD 5.2.1") by Wizards of the Coast LLC, available at https://www.dndbeyond.com/srd. The
SRD 5.2.1 is licensed under the Creative Commons Attribution 4.0 International License, available at
https://creativecommons.org/licenses/by/4.0/legalcode.

The code is MIT, see `LICENSE`. The creatures and item names in `libs/srd` are not: they stay under CC BY 4.0. The fonts, Alegreya, Alegreya Sans and Cormorant Garamond, have their own license in `web/fonts/LICENSE.txt`.

**The logo is not MIT licensed.** The pen nib with wings, in `web/icons` and `page/logo.blood`, was paid for and belongs to its owner, all rights reserved.
Use your own in your own version. See `web/icons/LICENSE.txt`.

The pictures in `web/icons` (`art-*.webp`) are not MIT licensed either. They were made by AI, apart from one old ornament: see `web/icons/ART.txt`.

Blood and blood-web,
parts of which are in the built program and page, are MIT licensed too. `web/licenses.txt` has all the notices, and goes along with the demo.
