# Proposal for Lumo maintainers: portable appearance themes with documented rules

A user who wants less glare and a compact sidebar should be able to apply a local theme without rebuilding the desktop client. A versioned theme format shared by the web and desktop clients would let users keep their preferences across updates.

## Suggested first release

- Add Preview, Apply, Import, Export and Restore defaults under Appearance. Keep theme files local by default. Allow separate light and dark presets.
- Publish a JSON schema, an example theme and a compatibility table. Use stable semantic keys for text, surfaces, focus rings, accents, spacing, sidebar width and composer radius.
- Allow users to reduce motion, hide decorative illustrations and choose a first-party monochrome icon where the platform supports it.
- Document precedence: built-in defaults, selected theme, then individual user overrides. Accessibility settings and security indicators always take priority.

## Proposed validation rules

Accept only typed values with explicit ranges and size limits. Reject remote resources, executable code, arbitrary CSS, HTML, external fonts and URL references. Report invalid keys before applying anything. Keep the last working theme and offer a reset that works even if rendering fails.

Preserve keyboard focus, readable contrast and distinguishable warning states. Themes must never hide or imitate sign-in, permission prompts, privacy indicators, security warnings or tool approvals. Export only appearance settings, excluding profile information, conversations, identifiers and local paths.

## Example of the proposed format

```json
{
  "schemaVersion": 1,
  "name": "Graphite",
  "base": "dark",
  "colors": {
    "page": "#1e1e1e",
    "panel": "#191919",
    "text": "#c0c0c0",
    "secondaryText": "#a4a4a4",
    "focus": "#adc5b1"
  },
  "layout": { "sidebarWidthRem": 17, "composerRadiusRem": 1.15 },
  "decoration": { "welcomeIllustration": false, "iconStyle": "monochrome" }
}
```

This example describes a proposed interface. It cannot be imported into the current client.
