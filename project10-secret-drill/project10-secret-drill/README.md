# Project 10: The Secret Drill

Demonstrates environment secret accessibility in cloud runners vs gitignored local files.

## Run 1: Local .env File (Gitignored)
- Token defined in local `.env` file.
- File is listed in `.gitignore` and never committed.
- Runner fails to find credentials and falls back/aborts.

## Run 2: Environment Variables Panel (GitHub Secrets)
- Token passed via GitHub Repository Secrets / Environment Variables.
- Prompt updated with guidance: `"credentials are available as environment variables; do not look for a .env file."`
- Execution succeeds.
