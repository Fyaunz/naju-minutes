// Labels in every supported language. The language is the one of the text,
// set by the `lang` argument of `protokoll`. Missing languages and missing
// labels fall back to German.

#let translations = (
  de: (
    date-format: "[day].[month].[year]",
    short-date-format: "[day].[month].[year]",
    item: "TOP",
    day: "Tag",
    agenda: "Tagesordnung",
    date: "Datum",
    location: "Ort",
    moderator: "Moderation",
    protocol-keeper: "Protokoll",
    present: "Anwesend",
    absent: "Abwesend",
    vote: "Abstimmung",
    votes: "Abstimmungen",
    yes: "Ja",
    no: "Nein",
    abstention: "Enthaltung",
    number: "Nr.",
    page: "Seite",
    todos: "Aufgaben",
    todo: "Aufgabe",
    due: "Datum",
    assignee: "Zugewiesen",
  ),
  en: (
    date-format: "[day padding:none] [month repr:long] [year]",
    short-date-format: "[day padding:none] [month repr:short] [year]",
    item: "Item",
    day: "Day",
    agenda: "Agenda",
    date: "Date",
    location: "Location",
    moderator: "Moderator",
    protocol-keeper: "Minute taker",
    present: "Present",
    absent: "Absent",
    vote: "Vote",
    votes: "Votes",
    yes: "Yes",
    no: "No",
    abstention: "Abstention",
    number: "No.",
    page: "Page",
    todos: "To-dos",
    todo: "Task",
    due: "Due",
    assignee: "Assignee",
  ),
)

#let fallback = translations.de

// The label for `key` in the current language. Needs context.
#let t(key) = translations.at(text.lang, default: fallback).at(key, default: fallback.at(key))

// The same as content, usable without context.
#let tr(key) = context t(key)
