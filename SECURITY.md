# Security

## Reporting a vulnerability

Email [security@delminio.com](mailto:security@delminio.com). Please do not open a public issue. We acknowledge every report within 2 working days and tell you what we are doing about it within 7 days. If you want, we credit you in the changelog once it is fixed.

## In scope

- The client in this repository and the files it writes on your computer.
- Delminio Cloud (`app.delminio.com`), using your own account, and a Delminio Enterprise installation you are entitled to test.
- The release signature: any way to make the client install a file that is not in the signed manifest.

Please do not test against other customers' spaces, and do not run load tests against Delminio Cloud.

## How the client is protected

- Every file the client installs is listed, with its sha256, in a manifest signed with the release key. The key is not on the server.
- The machine token is readable only by its owner (600, in a 700 folder), and it is never passed on the command line.
- Scripts a project adds to run at the start or end of a session run only if you wrote them, or after you accept them with `delminio accept`. A change by someone else asks again.
- The agent cannot sign a change or open a secret: both need a person's passkey.

## Supported versions

The latest release. Delminio Cloud is always on it; on Enterprise, you install updates when you decide.
