# flutter-column-driven-reports

Describe a report column once; let the screen table, CSV and PDF all read it.

## The problem

A business app shows the same list as a table, exports it and prints it. When each output decides its own columns, they drift: a column hidden in one appears in another, a width is changed in one place only.

## The approach

```
ColumnDef<T>  (id, title, value, flex, defaults)      written by the developer
     +  ColumnChoice per id                           saved choices of the user
     =  ColumnLayout<T>
          screenColumns -> ScreenTable
          outputColumns -> toCsv, toPdf
```

Decisions:

- **Two switches.** "On screen" and "in export" are separate: what you watch is not always what you hand to someone.
- **One width.** The same flex drives the table and the PDF.
- **Values keep their type.** A `num` stays a number in CSV; text is quoted and cannot start a spreadsheet formula.
- **No global storage.** The layout is immutable and passed in, so tests need no setup.

## Run

Needs Flutter with Dart 3.13.7 or later (built with Flutter 3.47.9).

```bash
flutter pub get
flutter run -d chrome     # or: -d windows
flutter test
```

## Dependencies (from pubspec.lock)

| Package | Version | Used for |
|---|---|---|
| pdf | 3.12.0 | building the PDF |
| printing | 5.14.3 | sharing or downloading it |

## Limitations

- Choices live in memory; a real app would save them by column id.
- PDF uses the built-in font, so Latin text only. Arabic needs an embedded font and right-to-left layout.
- The screen table builds every row; large lists need a lazy table.
- No column permissions or reordering.
- A central definition grows: keep drawing concerns (icons, colours, buttons) out of it, or it becomes the file everything depends on.
