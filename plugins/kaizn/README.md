# Kaizn for Claude

Edit your video in Kaizn by asking Claude. Claude can read the timeline and clips of the project open in Kaizn, look at frames and measure sound. Then it cuts and moves clips as you ask, and saves your editing preferences. Every change can be undone in Kaizn, and with Draft on nothing lands until you keep it.

## What you need

- Kaizn installed on this computer, on macOS or Windows: https://kaizn.studio
- A Kaizn account.
- Kaizn open. When it is closed, Claude says so and offers to open it.

## What this plugin runs

- **A small program Kaizn keeps on this computer.** The plugin ships no program of its own. Its server runs the one Kaizn put at `~/Library/Application Support/kaizn-studio/outside-agents/kaizn-connect` on macOS and at `%APPDATA%\kaizn-studio\outside-agents\kaizn-connect.exe` on Windows, with `--kaizn-connect=claude-desktop`. It opens no window and passes Claude's requests to the Kaizn you have open.
- **Turn hooks** (`hooks/kaizn-turn.sh`). When you send a message, when Claude finishes, when you stop it, and when a turn fails, the script runs that same program. Kaizn's chat list then shows where the turn stands. It passes your message and Claude's last reply to Kaizn on this computer. Kaizn's switch «Show your messages and replies» (Settings › Integrations) turns that text off.
- **A turn gate,** in the same script, only inside Claude Desktop's sandbox. It keeps two empty marker files per session in the temp folder. When a turn used Kaizn and did not hand the timeline back, it asks Claude once to do so. It sends nothing.

## Where your data goes

- The plugin talks only to the Kaizn app on this computer. It uses a local socket on macOS and a named pipe on Windows, each guarded by a fresh token every time Kaizn starts.
- Your media and projects stay on your disk. A tool Claude calls may start a Kaizn feature that uses Kaizn's own service, such as a transcription. Kaizn's privacy policy covers those features.
- The plugin sends nothing to any other service.

## Support

https://kaizn.studio
