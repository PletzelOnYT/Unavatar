# Unavatar community morph JSON format

The in-game **Import JSON** box accepts a JSON object in the same shape as one entry returned by Unavatar's morph table. The top-level object must contain a `Limbs` object. Other supported top-level sections are `Main`, `Vaginas`, `Breasts`, and `Butts`.

## Minimal example

```json
{
  "Limbs": {
    "SamplePart": {
      "Instance": "Part",
      "Name": "SamplePart",
      "Parent": ["Torso"],
      "Joint": {
        "Part0": "Torso",
        "CFrame": {
          "Position": { "x": 0, "y": 0, "z": 0 },
          "Rotation": { "x": 0, "y": 0, "z": 0 }
        },
        "CFrame1": {
          "Position": { "x": 0, "y": 0, "z": 0 },
          "Rotation": { "x": 0, "y": 0, "z": 0 }
        }
      },
      "Size": { "x": 1, "y": 1, "z": 1 },
      "Transparency": 0,
      "Material": "Enum.Material.SmoothPlastic",
      "Shape": "Enum.PartType.Block",
      "Color": "Base",
      "Function": []
    }
  },
  "Main": {},
  "Vaginas": {},
  "Breasts": {},
  "Butts": {}
}
```

## Requirements and safety

- Each part entry must use `Instance: "Part"` or `Instance: "Mesh"`, a string `Name`, a `Parent` path, positive `Size.x/y/z`, and `Joint.CFrame` / `Joint.CFrame1` with numeric Position and Rotation axes.
- Enum values are JSON strings such as `Enum.Material.SmoothPlastic`. The client converts supported enum types back to Roblox EnumItems and rejects unknown enum names.
- Behavior hooks are restricted to the small allowlist already used by Unavatar. Arbitrary Lua code is never accepted or executed.
- Mesh and decal asset IDs are references to Roblox assets; moderators should inspect them before approving a submission.
- The current community importer accepts the Unavatar morph schema. The existing PartCacher output is a different flat hierarchy format and is **not automatically converted** yet.
- Large or malformed morphs may be rejected. Sync has a smaller payload limit than library submissions.

Use the Import JSON button to apply a compatible morph locally, then enter a name and press Submit Current Morph. Submissions remain private until a moderator approves them.
