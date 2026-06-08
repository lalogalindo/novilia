-- Future-ready patch: marks invitations using a template for notification after template updates.
alter table public.templates add column if not exists updated_notification_pending boolean not null default false;
alter table public.invitations add column if not exists manual_blocked boolean not null default false;
alter table public.invitations add column if not exists manual_grace_until timestamptz;
