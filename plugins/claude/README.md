# Kaizn for Claude

Edit your video in Kaizn by asking Claude. Claude can read the timeline and clips of the project open in Kaizn, look at frames and measure sound. Then it cuts and moves clips as you ask, and saves your editing preferences. Every edit to your clips can be undone in Kaizn. With **Wait for your OK** on, changes show marked until you keep or discard them.

For example, ask:

- What is on my timeline?
- Cut the first five seconds.
- Which clip is the loudest?

## Install

**Claude.** In Kaizn's **Settings › Integrations**, press **Connect** beside Claude. Kaizn opens the page in Claude that adds this plugin.

**Claude Code.** Press **Connect** beside Claude Code there, then start a new session. To add this plugin yourself, type this:

```
/plugin install kaizn --marketplace kaizn-studio/kaizn-plugins
```

Then press **Connect**, and type `/reload-plugins` in that session.

## What you need

- Kaizn installed on this computer, on macOS or Windows: https://kaizn.studio
- A Kaizn account.
- Kaizn open. When it is closed, Claude says so and offers to open it.

## What this plugin runs

- **A small program Kaizn keeps on this computer.** The plugin ships no program of its own. Its server runs the one Kaizn put at `~/Library/Application Support/kaizn-studio/outside-agents/kaizn-connect` on macOS and at `%APPDATA%\kaizn-studio\outside-agents\kaizn-connect.exe` on Windows, with `--kaizn-connect=claude-desktop`. It opens no window and passes Claude's requests to the Kaizn you have open.
- **Turn hooks** (`hooks/kaizn-turn.sh`). When you send a message, when Claude finishes, when you stop it, and when a turn fails, the script runs that same program. Kaizn's chat list then shows where the turn stands. It passes your message and Claude's last reply to Kaizn on this computer. The hooks run in every chat, and say nothing while Kaizn is closed. Kaizn drops the words of any chat that never uses it, and keeps the others in your project file on this computer. With **Show your messages and replies** off, in Settings › Integrations, it drops all of them.
- **A turn gate,** in the same script, only inside Claude Desktop's sandbox. After a Kaizn tool, and as a turn starts and ends, it copies the hook's input to a temporary file, reads the session and the tool's name there, and deletes it. It keeps two empty marker files per session in the temp folder. When a turn used Kaizn and did not hand the timeline back, it asks Claude once to do so. It sends nothing.

## Where your data goes

- The plugin talks only to the Kaizn app on this computer. It uses a local socket on macOS and a named pipe on Windows, each guarded by a fresh token every time Kaizn starts.
- What Kaizn answers, frames included, becomes part of your chat with Claude.
- Your media and projects stay on your disk. A tool Claude calls may start a Kaizn feature that uses Kaizn's own service, such as a transcription.
- The plugin sends nothing to any other service.

## Support

https://github.com/kaizn-studio/kaizn-plugins/issues
