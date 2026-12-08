NOOR QURAN ACADEMY — PROJECT PACKAGE

Files:
- index.html: public multilingual academy website (Pashto, Dari, Arabic, English, German, French, Dutch)
- admin.html: teacher dashboard frontend (students, lessons, attendance, progress, payments)
- supabase-schema.sql: database schema and row-level security policies
- د-پيل-او-مديريت-لارښود.txt: Pashto setup and deployment instructions

Academy operator and teacher: Al-Hafiz Qari Safiullah Saidy
Email: safiullahsaidy792@gmail.com
WhatsApp: +93 78 795 9793

IMPORTANT:
The package is prepared but is not yet live. A Supabase project, database setup, teacher account, and GitHub Pages deployment must be completed by the account owner. Public sign-ups must remain disabled; create only the teacher's account manually. Never expose the Supabase service_role key or database password in client-side code.

The dashboard uses Supabase Auth and database tables. Row-level security is enabled and policies permit authenticated users only. Because this single-admin setup assumes only one account exists, do not enable public sign-ups or create additional accounts without first implementing role-based access controls.

The public enquiry form opens a prefilled email draft; it does not store enquiries. Native-language review of all translations and child-safeguarding/privacy review are recommended before public launch.
