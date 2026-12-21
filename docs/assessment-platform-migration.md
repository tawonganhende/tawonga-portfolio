# Assessment platform transition

## Current production route

`/learning/computer-science/assessments/` is the permanent website entry point. Its portal button opens the full-page workspace at `/learning/computer-science/assessments/portal/`, which embeds the deployed Google Apps Script application. Keep these website routes stable when changing the assessment provider.

The standalone Apps Script application currently owns authentication and assessment records in Google Sheets and Google Drive. The embedded application authenticates its trusted parent origin with a nonce-based `postMessage` handshake; no credentials or student records are sent through that channel. The TDS website does not require Supabase authentication for this workflow.

The Apps Script deployment currently trusts `https://www.tawonganhende.tech` and `https://tawonganhende.tech` as parent origins. Test the live portal on the approved TDS domain; Vercel preview domains are intentionally not trusted by the Apps Script handshake.

## Preserving the Supabase implementation

The existing Supabase schema and prototype remain in the repository as a separate future implementation. They are not part of the production assessment route and should not be removed as part of this transition.

## Future migration checklist

Do not switch the production link until the following are complete:

1. Export and back up the Apps Script Google Sheets data and Drive files. Preserve stable user, assessment, assignment, submission and file identifiers, as well as timestamps and release/marking state.
2. Map teacher, student and parent accounts, assessment versions, assignments, answers, marks, feedback and assessment history to the Supabase schema. Extend the schema as necessary before importing; do not discard fields that lack a direct destination.
3. Import uploaded Drive files into private storage and retain a mapping from every old file identifier to its new private object path. Verify that file access is limited to the appropriate student and teacher.
4. Import historical records with their original dates and status. Reconcile row counts, marks, assignment links and representative attachments against the source exports.
5. Test sign-in, student isolation, teacher access, drafts, submissions, released results and history using separate test accounts. Keep the Apps Script source and backups intact through a defined rollback period.
6. Only after verification, replace the embedded Apps Script workspace at `/learning/computer-science/assessments/portal/` with the Supabase-backed portal. Preserve the permanent website routes so existing links continue to work.
