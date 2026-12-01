# Approved Community Avatars

This folder contains Unavatar community presets approved by the project owner.

## Filename convention

Use `character___code.json`:

- `twilight___dfrys.json` → display name: `twilight`, preset code: `dfrys`
- `fliers___fliers2.json` → display name: `fliers`, preset code: `fliers2`

Only JSON files matching `^[A-Za-z0-9_-]+___[A-Za-z0-9_-]+\.json$` appear in the in-game Community Avatars list.

## JSON contents

The file must contain a JSON-encoded Unavatar morph object compatible with the serializer/decoder in `ClemonRC.lua`. It must include a top-level `Limbs` table and pass the morph-section and hook allowlists. EnumItems must use the serializer's tagged enum representation, and mixed string/number-key tables must use its tagged mixed-table representation.

Keep files under the 24 KB import limit. Treat submissions as untrusted: the project owner must inspect and validate a morph before adding it here. Do not commit chat chunk lines directly as a JSON file; reconstruct and export the complete JSON object first.

Unapproved submissions do not appear here. The client reads this folder from the public `main` branch.
