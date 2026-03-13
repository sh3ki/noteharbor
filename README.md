# NoteHarbor

> A native Android note-taking app with rich text, tagging, and seamless cloud sync.

---

## Overview

NoteHarbor is a feature-rich note-taking app built natively for Android. Users write formatted notes, organize with tags and folders, pin important items, and search across everything instantly. Notes sync to Firebase so they're available on any device the user signs into.

---

## Problem

Most Android users settle for a basic notes app that lacks formatting, tagging, or sync. Third-party note apps are often subscription-gated, slow, or have bloated feature sets that obscure simple writing. A fast, capable, sync-enabled notes app shouldn't require a paid plan.

---

## Solution

NoteHarbor provides a clean rich-text editor, fast tag and full-text search, folder organization, and reliable Firebase sync — without a subscription. Data is stored locally in Room first for instant access, then synced to Firestore when online.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Kotlin |
| UI | Jetpack Compose + Material 3 |
| Architecture | MVVM + Repository pattern |
| DI | Hilt |
| Local Storage | Room (SQLite) |
| Preferences | DataStore (Proto) |
| Auth | Firebase Authentication (email + Google) |
| Cloud Sync | Firebase Firestore |
| Rich Text | Compose RichText / Markwon |
| Async | Kotlin Coroutines + Flow |
| Navigation | Compose Navigation |
| Search | Room FTS4 full-text search |

---

## Features

**Core**
- Create and edit notes with rich text: bold, italic, headings, bullet lists, numbered lists, inline code
- Pin notes to keep them at the top of the list
- Organize notes into folders and assign multiple color-coded tags
- Archive notes without deleting them
- Trash with 30-day automatic recovery window
- Note word count and last-modified timestamp

**Backend & Infrastructure**
- Firebase Auth with email/password and Google OAuth; session token persisted and refreshed automatically via Firebase SDK
- Room as primary store: `notes`, `folders`, `tags`, `note_tags` tables with FTS4 virtual table for full-text search
- Firestore as sync layer: notes are written to Room first (instant local save), then written to Firestore `users/{uid}/notes/{noteId}` in the background
- Firestore real-time listener on the user's notes collection — changes on another device appear within seconds without a manual refresh
- Two-way sync conflict resolution: last-write-wins using `updated_at` timestamp comparison; user is never prompted
- DataStore records user preferences (theme, default font, sort order) and device-local sync metadata (last sync timestamp per device)
- Hilt provides ViewModel injected with repository, enabling unit testing of sync logic without Android framework dependencies

**Search & Organization**
- Room FTS4 full-text search across note titles and body text — results appear as the user types
- Filter by folder, tag, creation date, and pinned status
- Sort by last modified, alphabetical, or manual drag order
- Deep link to a note directly from Android home screen shortcut

**Sync & Offline**
- Full offline functionality — notes are written to Room immediately regardless of connectivity
- Pending Firestore writes queued and flushed on reconnect
- Sync status indicator: silent green dot (synced), yellow spinner (pending), red dot with retry (error)
- Note deletion is soft-deleted (Room + Firestore) and supports undo within 5 seconds

---

## Challenges

- Implementing reliable two-device, real-time sync with conflict resolution without a dedicated backend API
- Room FTS4 keeping in sync with the canonical notes table when notes are edited offline and synced later
- Handling the DataStore / Room migration gracefully when the schema changes across app versions

---

## Screenshots

_Notes List · Editor · Folders · Search_
