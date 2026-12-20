# Security Policy

This repository holds editor and terminal configuration files, not a running application. Even so, configs can cause real harm when people copy them into their own setup, so security reports are welcome.

## What counts as a security issue

- **Leaked secrets:** API keys, tokens, passwords, SSH keys, private URLs or personal information committed in any file or in git history.
- **Unsafe commands:** shell configs, plugins or scripts that download and run code from untrusted sources, or run commands the user wouldn't expect.
- **Unsafe settings:** options that weaken security without saying so, e.g. disabling TLS verification, opening remote-control sockets to other users, or auto-trusting workspaces.
- **Malicious contributions:** a PR or file that hides harmful behavior.

A config that just doesn't work is a bug, not a security issue. Please use the [bug report form](https://github.com/DevanshSharmaT-T/Editor-Settings/issues/new/choose) for that.

## Supported versions

Only the latest version on the `master` branch is supported. Older commits and personal branches are not maintained.

## Reporting a vulnerability

**Please don't open a public issue for security problems.**

Report privately through GitHub:

1. Go to the [Security tab](https://github.com/DevanshSharmaT-T/Editor-Settings/security) of this repository.
2. Click **Report a vulnerability**.
3. Describe the problem, the affected file(s), and how it could be exploited.

If that option isn't available, contact the maintainer privately through one of the links on the [GitHub profile](https://github.com/DevanshSharmaT-T) and ask for a private channel. Don't include the details in a public message.

## What to expect

- An acknowledgement within **7 days**.
- For leaked secrets, the file is fixed and, where needed, the secret is purged from git history. If the secret is yours, please rotate it right away; removing it from the repo does not make it safe again.
- Credit in the fix commit or advisory, if you'd like it.

## Staying safe when using these configs

- Read a config before you copy it, especially shell files like `.zshrc` and anything that runs `curl`, `wget` or `git clone`.
- Never commit your own secrets when contributing. Use placeholders like `YOUR_API_KEY` instead.
