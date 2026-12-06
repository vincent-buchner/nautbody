# Security

Nautbody is still in Alpha, so some rough edges are expected, but security issues are never one of them. If you find something, we'd love to hear about it privately.

## Don't open a public issue

Security vulnerabilities should **not** be reported through public issues, discussions, or pull requests. A public report tells everyone about the problem before there's a fix.

## How to report

1. Go to the [Nautbody repository](https://github.com/vincent-buchner/nautbody).
2. Select the **Security and quality** tab.
3. Click **Report a vulnerability** and fill in the form.

This opens a private advisory that only the maintainers can see.

## What to include

The more detail you can share, the faster we can fix it:

- The commit, tag, or branch where you saw the issue — ideally the commit that introduced it.
- Your operating system and version.
- Any tooling you used to find it (scanner, fuzzer, manual testing, versions).
- Steps to reproduce, as precisely as you can.
- What you expected to happen, what actually happened, and the impact you think it could have.

## What we want to know about

We're interested in anything that could harm Nautbody, its users, or their machines. That includes, but isn't limited to:

- **Data loss**: backups, recordings, or other local data being deleted, corrupted, or overwritten while Nautbody runs.
- **Supply chain**: dependencies that run unexpected code on install, suspicious post-install scripts, or packages that don't do what they claim.
- **Session and transport**: sensitive cookies missing `Secure` or `HttpOnly`, tokens sent in the clear, weak session handling.
- **Content spoofing**: UI, transcripts, or responses that can be made to look like they came from someone or somewhere they didn't.
- **Secrets**: credentials, API keys, or tokens committed to the repo, logged, or exposed to the client.
- **Access control**: authentication or authorization bypasses, or one user reaching another user's data.
- **Injection**: SQL, command, template, or prompt injection that leads to real impact.
- **Client-side issues**: XSS, CSRF, or similar in the web client.
- **Exposure of private data**: conversations, audio, transcripts, or personal information.
- **Denial of service**: anything that reliably takes down the service or the user's machine.

If you're unsure whether something counts, report it anyway. We'd rather triage a false alarm than miss a real issue.

## No harmful demonstration needed

You don't need to prove a vulnerability is exploitable to report it. Please don't:

- Access, modify, or delete data that isn't yours.
- Run destructive payloads, or anything that could damage a system.
- Use the issue against other people's deployments.

Stop as soon as you've confirmed enough to describe the problem, and include what you observed.

## Credit and disclosure

We'll credit you as the discoverer when the problem is published, unless you'd rather stay anonymous: just say so in your report.

We'd like to play an active role in publishing the details once a fix is in, so the write-up is accurate and users have had a chance to update. We'll keep you in the loop as we work through it.

## Supported versions

Nautbody is in Alpha. Fixes land on `main`, and we don't backport security fixes to older versions or commits.

Thank you for helping keep Nautbody safe!
