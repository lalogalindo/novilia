# Novilia — Fase 1 MVP dummy

## 1. Lógica de negocio
- `single_purchase`: cada order pagado crea exactamente una invitación independiente; no existen paquetes, créditos, `orders.quantity` ni `orders.used_quantity`.
- `organizer`: una subscription activa permite múltiples invitaciones; si no está activa, el acceso público se bloquea.
- Una invitación se edita solo si está `draft`/`published`, el evento no ha pasado, no está bloqueada y tiene acceso activo.
- Una invitación pública se muestra solo si está publicada, no bloqueada, dentro de la ventana post-evento de 60 días y con acceso activo; si falla, se muestra un mensaje genérico.
- La lógica vive centralizada en `src/lib/access.ts`, no en componentes.

## 2. Estructura de carpetas
- `src/components`: UI reutilizable por dominio.
- `src/data`: mocks de Fase 1.
- `src/layouts`: layouts public, user y admin estilo TailAdmin.
- `src/lib`: helpers puros de acceso, CSV, YouTube e iconos.
- `src/pages`: rutas públicas, usuario y admin.
- `src/types`: entities TypeScript.
- `database`: SQL físico para Supabase.

## 3. Modelos/entities
`User`, `Plan`, `Order`, `Subscription`, `Category`, `Template`, `Invitation`, `Guest`, `Rsvp`, `MediaAsset`, `SystemSetting`.

## 4. Rutas
- Públicas: `/`, `/templates`, `/templates/:slug/preview`, `/checkout/mock`, `/login`, `/i/:invitationSlug`, `/i/:invitationSlug/g/:guestToken`, `/unavailable`.
- Usuario: `/app`, `/app/invitations`, `/app/invitations/:id/edit`, `/app/invitations/:id/rsvp`, `/app/account`.
- Admin: `/admin`, `/admin/users`, `/admin/plans`, `/admin/orders`, `/admin/subscriptions`, `/admin/templates`, `/admin/invitations`, `/admin/guests`, `/admin/settings`.

## 5. Componentes principales
`TemplateGallery`, `TemplateCard`, `InvitationEditor`, `SectionEditor`, `FieldRenderer`, `InvitationRenderer`, `GuestCsvUpload`, `GuestUrlReport`, `RsvpForm`, `RsvpManager`, `AdminLayout`, `UserLayout`.

## 6. SQL requerido
- `database/migrations/001_create_enums.sql`
- `database/migrations/002_create_tables.sql`
- `database/migrations/003_create_indexes.sql`
- `database/migrations/004_create_rls_policies.sql`
- `database/migrations/005_seed_initial_data.sql`
- `database/patches/001_alter_templates.sql`
- `database/rollback/001_drop_all.sql`
