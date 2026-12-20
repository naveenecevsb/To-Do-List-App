# To-Do List App (Flutter)

A to-do list built for InternCircle App Development - Project 03.

## Features
- Add tasks from a text field (blank text ignored, spaces trimmed)
- Checkbox to mark tasks done (strike-through)
- Swipe to delete
- Remaining tasks counter in the app bar
- Friendly message when the list is empty

## Run it
1. Open [dartpad.dev](https://dartpad.dev) and choose **Flutter**.
2. Paste the contents of `main.dart` and click **Run**.

## How I tested
- Added 5 tasks, completed 2, deleted 1: counter showed 2 left
- Deleted all tasks: empty message appeared
- Tried blank and space-only input: nothing was added
- Each item has a unique key (ObjectKey)

## Concepts used
`Todo` class, `ListView.builder`, `Dismissible`, `CheckboxListTile`, `TextEditingController`, `setState`.
