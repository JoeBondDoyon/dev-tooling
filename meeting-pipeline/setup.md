# Meeting Transcript Pipeline — IT Setup Guide

This document covers the cloud-side setup needed to automatically capture Teams meeting transcripts and deliver them to a local folder for processing.

## Architecture Overview

```
Teams Meeting → Auto-Record → Transcript Generated → Graph API → OneDrive → Local Mac → Claude Processing
```

Two Power Automate flows handle the cloud side:
1. **Flow 1:** Auto-enable recording and transcription on new meetings
2. **Flow 2:** Save transcripts to OneDrive when they become available

---

## Prerequisites

- Microsoft 365 license with Teams
- Power Automate license (included with most M365 plans)
- Azure AD / Entra ID admin access (for app registration)
- OneDrive for Business

---

## Step 1: Entra ID App Registration

Both flows require an app registration with Graph API permissions.

### Create the App

1. Go to [Entra ID Portal](https://entra.microsoft.com) → **App registrations** → **New registration**
2. Name: `Meeting Transcript Pipeline`
3. Supported account types: **Single tenant**
4. Redirect URI: Leave blank (not needed for daemon flows)
5. Click **Register**

### Configure API Permissions

Add these **Application permissions** (not Delegated):

| Permission | Type | Purpose |
|------------|------|---------|
| `OnlineMeetings.ReadWrite.All` | Application | Enable recording on meetings |
| `OnlineMeetingTranscript.Read.All` | Application | Read transcript content |
| `Calendars.Read` | Application | Read calendar events for meeting detection |

1. Go to **API permissions** → **Add a permission** → **Microsoft Graph** → **Application permissions**
2. Search and add each permission above
3. Click **Grant admin consent for [tenant]** (requires admin)

### Create a Client Secret

1. Go to **Certificates & secrets** → **New client secret**
2. Description: `Meeting Pipeline`
3. Expiry: 24 months
4. Copy the **Value** immediately (it won't be shown again)

### Record These Values

You'll need these for Power Automate:
- **Application (client) ID** — from Overview page
- **Directory (tenant) ID** — from Overview page
- **Client secret** — from the step above

---

## Step 2: Power Automate Flow 1 — Auto-Enable Recording

This flow automatically enables recording and transcription for every new meeting you create.

### Trigger

- **When an event is created (V3)** — Office 365 Outlook connector
- Calendar: your default calendar

### Actions

1. **Get event** — retrieve the full event details including the Join URL

2. **Condition:** Check if the event has an online meeting URL
   - Expression: `not(empty(triggerOutputs()?['body/onlineMeeting/joinUrl']))`

3. **If yes — HTTP action** to find the meeting via Graph API:
   ```
   Method: GET
   URI: https://graph.microsoft.com/v1.0/me/onlineMeetings?$filter=JoinWebUrl eq '{joinUrl}'
   ```
   Authentication: Use the app registration credentials (OAuth2 client credentials)

4. **HTTP action** to update the meeting:
   ```
   Method: PATCH
   URI: https://graph.microsoft.com/v1.0/me/onlineMeetings/{meetingId}
   Body:
   {
     "recordAutomatically": true,
     "allowRecording": true,
     "allowTranscription": true
   }
   ```

### Notes

- The `/me/` endpoint requires delegated permissions. For application permissions, use `/users/{userId}/onlineMeetings/` instead.
- You may need to use the user's Object ID from Entra ID.
- If using delegated auth via the Power Automate connector, `/me/` works directly.

---

## Step 3: Power Automate Flow 2 — Save Transcript to OneDrive

This flow detects when a transcript is ready and saves it to a OneDrive folder.

### Option A: Polling Approach (Simpler)

#### Trigger

- **Recurrence** — every 15 minutes

#### Actions

1. **HTTP action** — List recent transcripts:
   ```
   Method: GET
   URI: https://graph.microsoft.com/v1.0/me/onlineMeetings/{meetingId}/transcripts
   ```

2. **Apply to each** transcript:
   - **HTTP action** — Download transcript content:
     ```
     Method: GET
     URI: https://graph.microsoft.com/v1.0/me/onlineMeetings/{meetingId}/transcripts/{transcriptId}/content?$format=text/vtt
     ```
   - **Create file** — Save to OneDrive:
     - Folder: `/MeetingTranscripts/`
     - Filename: `{date}-{meetingSubject}.vtt`
     - Content: response body from above

### Option B: Change Notification (More Responsive)

Use Graph API change notifications (webhooks) to get notified immediately when a transcript is available.

1. **Subscribe** to `communications/onlineMeetings/getAllTranscripts`
2. Set notification URL to a Power Automate HTTP trigger
3. When notified, download and save the transcript as above

This requires more setup but provides near-real-time processing.

### Permissions Reminder

- `OnlineMeetingTranscript.Read.All` is required
- The transcript content is returned as VTT (WebVTT) format by default
- You can also request `text/plain` format using `$format=text/plain`

---

## Step 4: OneDrive Sync to Local Mac

Once transcripts land in OneDrive, they need to reach the local folder `~/Documents/meeting-transcripts/raw/`.

### Option A: OneDrive Desktop App (Recommended)

1. Install **OneDrive** from the Mac App Store or [download page](https://www.microsoft.com/en-us/microsoft-365/onedrive/download)
2. Sign in with your work account
3. In OneDrive preferences → **Choose folders**, ensure `MeetingTranscripts/` is selected for sync
4. The synced folder appears at `~/Library/CloudStorage/OneDrive-[OrgName]/MeetingTranscripts/`
5. Create a symlink to the expected path:
   ```bash
   ln -s ~/Library/CloudStorage/OneDrive-*/MeetingTranscripts ~/Documents/meeting-transcripts/raw
   ```

### Option B: Manual Download (Fallback)

If OneDrive sync isn't available:

1. After a meeting, go to the **Teams Recap** page for that meeting
2. Click the **Transcript** tab
3. Click **Download** (top right) → saves as `.vtt` or `.docx`
4. Move the downloaded file to `~/Documents/meeting-transcripts/raw/`

The local pipeline will pick it up automatically (within 5 minutes if launchd is running, or immediately via `/process-meetings`).

---

## Step 5: Verify End-to-End

1. Schedule a test Teams meeting with yourself
2. Join the meeting, speak briefly, end it
3. Wait for the transcript to appear (may take 5-10 minutes)
4. Check that Flow 2 saves it to OneDrive
5. Check that OneDrive syncs it to `~/Documents/meeting-transcripts/raw/`
6. Check `~/.claude/logs/meetings.log` for processing activity
7. Check `~/.claude/projects/-Users-jbond-Documents-code/memory/meetings/` for the resulting note

---

## Troubleshooting

| Issue | Check |
|-------|-------|
| Recording doesn't auto-enable | Verify Flow 1 is running; check Graph API permissions |
| Transcript not saved to OneDrive | Check Flow 2 run history in Power Automate |
| File doesn't appear locally | Verify OneDrive sync status; check symlink |
| File not processed | Check `~/.claude/logs/meetings.log`; verify launchd job is loaded (`launchctl list | grep transcript`) |
| Claude returns empty output | Check Claude CLI is accessible (`which claude`); may need API key |

## Permissions Summary

| Permission | Scope | Flow |
|------------|-------|------|
| `OnlineMeetings.ReadWrite.All` | Application | Flow 1 |
| `OnlineMeetingTranscript.Read.All` | Application | Flow 2 |
| `Calendars.Read` | Application | Flow 1 |
