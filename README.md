# Novilia

MVP SaaS para crear invitaciones digitales de boda. El nombre público/UI/branding es **Novilia**; el nombre interno puede ser Paola.

## Fase actual
Fase 1 dummy/mock:
- React + TypeScript + Tailwind CSS.
- Layouts públicos, usuario y admin con base visual tipo TailAdmin.
- Iconografía exclusivamente vía Font Awesome.
- Login, Stripe, Supabase, Cloudinary y consultas en modo mock.
- Renderer público central por `sectionRendererMap`.
- Editor básico dinámico por `sections_schema`.
- RSVP CSV mock con generación de URLs.
- SQL físico listo para Supabase en `/database`.

## Comandos
```bash
npm install
npm run dev
npm run build
```

> Nota: el entorno actual bloqueó descargas del registry npm con 403; los archivos del proyecto están listos para instalarse en un entorno con acceso npm.
