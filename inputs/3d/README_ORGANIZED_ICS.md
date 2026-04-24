# Organized 3D Inputs

This directory now uses compatibility symlinks at the top level.

Folders:
- `meshes/`: 10k/20k/40k/50k mesh `.geo` and `.msh` files
- `ics/10k`, `ics/20k`, `ics/50k`: mesh-specific IC files
- `ics/40k/tracked_legacy`: older tracked 40k IC sweep files
- `ics/40k/diffusion_legacy`: diffusion-based 40k ICs and prediffusion backups
- `ics/40k/spectral`: current spectral 40k template and ICs
- `generators/`: IC generator input decks

Top-level filenames remain available as symlinks for backward compatibility with existing job scripts.
