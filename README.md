# Tapicería Harturo · borrador de Cast

Web, sistema del taller y evaluación para Tapicería Harturo.

| Carpeta | Qué es | Se ve en |
|---|---|---|
| `web/` | Sitio público: cotizador, catálogo de 22 telas, probador 3D, antes y después | https://harturo-borrador.pages.dev |
| `sistema/` | Demo del sistema del taller (usuario `admin`, clave `admin`; datos de ejemplo en el navegador) | /sistema |
| `evaluacion/` | Evaluación en PDF (`evaluacion.html` → `evaluacion-harturo.pdf` con Chrome headless) | /evaluacion.pdf |

## Publicar

Cada push a `main` se publica solo en Cloudflare Pages (`.github/workflows/deploy.yml`).
Necesita el secreto `CLOUDFLARE_API_TOKEN` en el repo (token de Cloudflare con permiso *Cloudflare Pages: Edit*).

A mano: `./publicar.sh` (o `./publicar.sh local` para solo armar `dist/`).

## Probador 3D

El sillón se viste con un recorte real de la foto de cada tela (`web/img/telas/<tela>-textura.webp`),
sin teñir nada: se busca una zona pareja de la franja elegida, se le quita el degradado de luz,
se empalma sin costura y se arma un mosaico al azar a escala real (~6,4 mosaicos por metro).
El catálogo anterior (tema oscuro) queda en la historia de git.
