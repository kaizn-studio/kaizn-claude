# Kaizn plugins

[Kaizn](https://kaizn.studio) is a video editor for Mac and Windows. Connect it to Claude, ChatGPT, Codex or Cursor, and edit your video by asking. They read the timeline you have open, look at frames, measure sound, and cut and move clips. Every edit to your clips can be undone in Kaizn.

Kaizn's first public release is coming soon.

## Connect

1. Install Kaizn from [kaizn.studio](https://kaizn.studio) and open it.
2. In **Settings › Integrations**, press **Connect** beside your app.

Kaizn connects itself to Claude Code, ChatGPT, Codex and Cursor. For Claude it opens the page that adds Kaizn there.

## Each app

### Claude

Press **Connect** in Kaizn. Claude opens on Kaizn's plugin. There:

1. Press **Sync**, at the bottom right.
2. Press **Add**, at the top right. A notice can cover it: close it first.
3. Press **Continue**. Claude warns about any plugin that runs a program on your computer, and this one does.

By hand: in Claude open **Plugins**, then **Add**, then **Add marketplace**. Type `kaizn-studio/kaizn-plugins`, press **Sync**, then **Add** and **Continue**. In Kaizn, press **Connect** beside Claude if you have not yet.

If Claude shows no Kaizn tools, start a new chat in **Cowork**. If you see no **Add marketplace**, or a message from your organization, ask your administrator to allow `kaizn-studio/kaizn-plugins`.

### Claude Code

Press **Connect** in Kaizn, then start a new session.

To add the plugin yourself, type this in Claude Code:

```
/plugin install kaizn --marketplace kaizn-studio/kaizn-plugins
```

Then press **Connect** in Kaizn, and type `/reload-plugins` in that session.

### ChatGPT and Codex

Press **Connect** in Kaizn, then start a new chat. Codex asks before it runs Kaizn's hooks. Choose **Review hooks**, then **Allow all**. In a terminal, choose **Trust all and continue**. The tools work without them.

The plugin in this repository holds the setup steps only.

### Cursor

Press **Connect** in Kaizn. Cursor, now called Grok Build, picks it up by itself. The plugin in this repository holds the setup steps only.

## What runs on your computer

- **A small program Kaizn keeps there.** It passes your app's requests to the Kaizn you have open.
- **Turn hooks,** in Claude Code and Codex. They tell Kaizn when you send a message and when the reply ends, with both texts. Your chat then shows beside your edits. The hooks run in every chat, and say nothing while Kaizn is closed. Kaizn drops the words of any chat that never uses it, and keeps the others in your project file on this computer. With **Show your messages and replies** off, in Settings › Integrations, it drops all of them.

## Where your data goes

- The plugins talk only to the Kaizn app on this computer.
- What Kaizn answers, frames included, becomes part of your chat in that app.
- Your media and projects stay on your disk. A tool may start a Kaizn feature that uses Kaizn's own service, such as a transcription.

## Remove it

In **Settings › Integrations**, open **⋯** beside the app and press **Disconnect**. If you added the plugin in an app, remove it there too. In Claude it is under **Plugins**.

## Help

Open an issue. For a security problem, see [SECURITY.md](SECURITY.md). These files are generated from Kaizn's source, so a pull request here would be overwritten.

## Licence

Apache-2.0 covers the files in this repository. The Kaizn app has its own terms. The Kaizn name and logo are not licensed. Claude, ChatGPT, Codex and Cursor belong to their owners, who do not sponsor or endorse Kaizn.
