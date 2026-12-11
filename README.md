# naju-minutes

Meeting minutes for NAJU groups: cover page, agenda, votes and to-do lists. The generated labels are available in German and English.

## Usage

Create a new project from the template:

```sh
typst init @local/naju-minutes:0.1.0 my-protocol
cd my-protocol
typst compile --font-path fonts main.typ
```

Or import the package into an existing document:

```typ
#import "@local/naju-minutes:0.1.0": *

#show: protokoll.with(
  title: "Gruppentreffen",
  author: "Your Name",
  date: date(2026, 10, 25),
  location: "Bamberg",
  protocol-keeper: "Your Name",
  moderator: "Moderator",
  present: ("Person 1", "Person 2"),
  absent: "Person 3",
  lang: "de",
)

= First agenda item

#todos(
  (due: date(2026, 11, 16), assignee: "Person 1", todo-text: "Protokoll verschicken"),
)

#vote("Testabstimmung", 12, 10, 10)

#todo-page()
#vote-page()
```

### Functions

| Name | Purpose |
| --- | --- |
| `protokoll` | Show rule that sets up the pages, headings, cover page and agenda. |
| `date(y, m, d)` | Shorthand for a date. |
| `day(title)` | Large heading on a new page that starts a day of a multi-day meeting. |
| `vote(caption, yes, no, abstention)` | Table with the result of a vote. |
| `vote-list()` | Table of all votes in the document with their results. |
| `vote-page()` | Section with the table of all votes, on a new page in long protocols. |
| `todo(due:, assignee:, todo-text:)` | Box with a single to-do. |
| `todos(..items)` | Box with several to-dos. |
| `todo-list()` | Table of all to-dos in the document. |
| `todo-page()` | Section with the table of all to-dos, on a new page in long protocols. |
| `checkbox` | An empty checkbox. |

The package also exports `icons`, `colors` and `fonts`.

### Multi-day meetings

Split the protocol into days with `day`. Each day starts on a new page with a large heading and gets a highlighted entry in the agenda. The title is optional; the days are numbered automatically, and the agenda items keep counting across days.

```typ
#day[Samstag]

= Begrüßung

#day[Sonntag]

= Exkursion
```

### Languages

Pass `lang: "de"` (the default) or `lang: "en"` to `protokoll`. This sets the labels, the date format and the language of the text, which decides hyphenation and quotation marks. Agenda items are called "TOP" in German and "Item" in English.

The labels are in `src/i18n.typ`. To add a language, add an entry with the same keys there; missing languages and labels fall back to German.

### Compact layout

Protocols with up to three pages of text use a compact layout: the agenda goes on the cover, and the overviews of to-dos and votes follow the text without page breaks. Longer protocols get separate pages for them. Only the text before the first overview counts.

To choose the layout yourself, pass `compact: true` or `compact: false` to `protokoll`. The limit is `max-compact-pages` in `src/compact.typ`.

### Logo

Pass your own image to `protokoll` to replace the default logo, or `none` to leave it out:

```typ
#show: protokoll.with(
  logo: image("my-logo.png"),
  // ...
)
```

## Installation

### Local

Clone this repository and link it into Typst's local package directory. On macOS, from the repository root:

```sh
D="$HOME/Library/Application Support/typst/packages/local/naju-minutes"
mkdir -p "$D" && ln -s "$PWD" "$D/0.1.0"
```

On Linux the directory is `~/.local/share/typst/packages/local/naju-minutes`, on Windows `%APPDATA%\typst\packages\local\naju-minutes`.

### Typst web app

Publishing a private package needs a Typst Pro or Teams subscription. Upload the files of this repository to a project, open `typst.toml` and click "Publish". See the [web app documentation](https://typst.app/docs/web-app/private-packages/).

## Fonts

The template uses [Open Sans](https://fonts.google.com/specimen/Open+Sans) and [Philosopher](https://fonts.google.com/specimen/Philosopher). Typst packages cannot provide fonts themselves, so they are in `template/fonts/` and get copied into every new project. The web app finds them there automatically; on the command line, pass `--font-path fonts`.

If you import the package into an existing document, add the fonts to that project or install them on your system.

## Development

- `src/` contains the library, with `src/lib.typ` as its entrypoint.
- `resources/` contains the default logo and the icons.
- `template/` contains the files that are copied into new projects.

With the package linked as described above, changes in `src/` take effect immediately:

```sh
mkdir -p target
typst watch --font-path template/fonts template/main.typ target/main.pdf
```

When releasing a new version, update the number in `typst.toml`, `template/main.typ` and this README, and link the new version.

## License

The code is available under the [MIT License](LICENSE). This does not cover:

- the logo `resources/Logo.png`, which belongs to its respective rights holder,
- the fonts in `template/fonts/`, which are under the [SIL Open Font License 1.1](https://openfontlicense.org).
