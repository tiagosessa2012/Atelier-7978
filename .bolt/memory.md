# Project memory

## Product intent & audience

- Project: "Atelier delle Verdure" — an export/mirror of an original website (content and images sourced from the original site) rebuilt as a static catalog site.
- Structure: Home, archive pages with filters, 70 project detail pages, Studio, News, Media, Contacts, legal pages.
- Audience: visitors of the original site; archive browsing of portfolio projects.

## Brand personality & voice

- Italian-language site; editorial/portfolio tone consistent with the original site's content.

## Visual design & UX direction

- All text and images come from the original site; assets stored locally.
- Catalog is static (prebuilt data), image-heavy (~1010 images) with build-time optimization.
- Contact form opens the user's mail program (mailto-style behavior) instead of a backend.

## Decisions, constraints & rationale

- Workspace uses Bun (not npm); dependencies must be installed with `bun install`. An `npm install` failed in this environment.
- Build verified successfully via Bun after restoring dependencies in a fresh session.
- Three images could not be downloaded from the source; their galleries show an explanatory note instead. Do not retry silently — keep the notes.
- No backend: fully static export; contact handled via mail client.
- DEFAULT_TO_DEV framework applies (per `.bolt/prompt`-level instructions; details not restated here).

## Open questions & assumptions

- Possible next steps mentioned but undecided: a summary page, aesthetic improvements, or publishing/deployment.
- Assumed all 1010 catalog images are optimized in the final build; only the 3 unavailable source images are missing.