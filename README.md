# Summer Buckets

Standalone responsibility matrix project connected to Google Sheets.

## What it does

- Reads responsibility data from the connected Google Sheet
- Shows people as columns and tasks as rows
- Lets you click a person to spotlight only their rows while keeping the full matrix visible
- Refreshes automatically every 30 seconds

## Run it

Double-click `start.command` in Finder.

That starts a small local web server and opens:

- `http://localhost:8010/index.html`

Keep the Terminal window open while you use the app.

## Data format

The current app is already connected to this sheet:

`https://docs.google.com/spreadsheets/d/1kf2O9n5ldRzHZIOuSbVH7WgiFYFxijYFSTwn7SgQbh4/gviz/tq?tqx=out:csv&gid=0`

Expected headers:

| Task | Category | Type | Notes | Person A | Person B |
| --- | --- | --- | --- | --- | --- |
| Staff scheduling | Ops | Core | Weekly | X | |
| Supervise Ben | Leadership | Supervision | 1:1 | X | |

Rules:

- `Task` is required.
- `Category`, `Type`, and `Notes` are optional.
- Every remaining column is treated as a person's name.
- Use `X`, `Yes`, `TRUE`, or `1` to mark responsibility.
