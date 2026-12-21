# Assessment platform transition

## Current production route

`/learning/computer-science/assessments/` is the permanent website entry point. It opens the deployed Google Apps Script assessment portal in a new tab. Keep this website route stable when changing the assessment provider; update the destination link on this page rather than asking students and parents to use a new website URL.

The standalone Apps Script application currently owns authentication and assessment records in Google Sheets and Google Drive. The website does not embed it or require Supabase authentication.

## Preserving the Supabase implementation

The existing Supabase schema and prototype remain in the repository as a separate future implementation. They are not part of the production assessment route and should not be removed as part of this transition.

## Future migration checklist

Do not switch the production link until the following are complete:

1. Export and back up the Apps Script Google Sheets data and Drive files. Preserve stable user, assessment, assignment, submission and file identifiers, as well as timestamps and release/marking state.
2. Map teacher, student and parent accounts, assessment versions, assignments, answers, marks, feedback and assessment history to the Supabase schema. Extend the schema as necessary before importing; do not discard fields that lack a direct destination.
3. Import uploaded Drive files into private storage and retain a mapping from every old file identifier to its new private object path. Verify that file access is limited to the appropriate student and teacher.
4. Import historical records with their original dates and status. Reconcile row counts, marks, assignment links and representative attachments against the source exports.
5. Test sign-in, student isolation, teacher access, drafts, submissions, released results and history using separate test accounts. Keep the Apps Script source and backups intact through a defined rollback period.
6. Only after verification, update the destination in `/learning/computer-science/assessments/` to the Supabase-backed portal. Preserve the permanent website route so existing links continue to work.
