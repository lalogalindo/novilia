-- Novilia / Paola backend preparation - enums and shared types
create type public.user_role as enum ('admin','user');
create type public.account_type as enum ('single_purchase','organizer','admin');
create type public.plan_type as enum ('single_purchase','subscription');
create type public.record_status as enum ('active','inactive');
create type public.template_status as enum ('draft','active','inactive','deprecated','archived');
create type public.invitation_status as enum ('draft','published','paused','archived','blocked');
create type public.order_status as enum ('pending','paid','failed','refunded','cancelled');
create type public.subscription_status as enum ('active','past_due','canceled','expired','grace_period');
create type public.access_type as enum ('single_purchase','subscription','manual_override');
create type public.editor_mode as enum ('basic','advanced');
create type public.guest_status as enum ('pending','opened','confirmed','declined');
