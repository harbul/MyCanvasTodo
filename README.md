# Canvas Todo

Canvas Todo is a lightweight, iOS-only SwiftUI app that syncs your **Canvas LMS assignments** into a **priority-sorted todo list** with **local notifications**.

It requires **no school/admin permissions**, **no Canvas developer keys**, and **no OAuth**.

Instead, you paste:
- your **Canvas Base URL** (example: `https://sjsu.instructure.com`)
- a **Canvas Personal Access Token (PAT)**

Everything runs **on-device**. There is **no backend server**.

## Features (MVP scope)
- Sync **active courses** + **assignments**
- Priority buckets: Overdue / Red / Orange / Yellow / Later / No due date
- Local notifications for assignments due within **24 hours** (Yellow/Orange/Red + Missed)
- “What changed?” explanations generated from structured diffs (no LLM)
- Lightweight natural-language search (e.g. “due tomorrow”, “overdue”, “next 3 days”)
- Token-expired UX: detect invalid/expired token and prompt for replacement

## Quick start

### 1) Clone the repo

```bash
git clone https://github.com/harbul/MyCanvasTodo.git
cd MyCanvasTodo
```

### 2) Open in Xcode
- Open `CanvasTodo.xcodeproj` (or `CanvasTodo.xcworkspace` if present)
- Select an iPhone simulator (or your real device)
- Press **Run**

### 3) Create a Canvas Personal Access Token (PAT)
In Canvas:
- **Account → Settings**
- Under **Approved Integrations**, choose **New Access Token**
- Create a token and copy it

### 4) Configure the app
In the app’s **Settings**:
- Paste **Canvas Base URL** (e.g. `https://sjsu.instructure.com`)
- Paste **Personal Access Token**
- Tap **Validate**

## PAT expiration / renewal
Many schools enforce PAT expirations (often ~120 days). If the app detects an invalid/expired token (HTTP 401), it will show **“Token expired — paste a new token”**.

To renew, generate a new PAT in Canvas (same steps above) and paste it into the app.

## Privacy
- Your Canvas Base URL + PAT are stored **locally in the iOS Keychain**
- Assignments/course data are stored **locally on-device**
- No analytics, no server, no third-party tracking

## License
MIT. See `LICENSE`.

