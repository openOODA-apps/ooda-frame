# ooda-frame — Canonical Frame & Pin Authoring Blueprint

**Rule #1: Every user-facing GUI in openOODA is a Frame.**
Desktop apps, settings panels, viewers, and utilities are authored as `ooda-frame` pins/views rendered into `ooda-compositor` `CW_*` shared VMOs.

## 1. Mandatory Native UI Kit (`ooda-standard`)
All pure-native (`--target x86_64-openooda --forbid-recursion`, zero-alloc) frame UIs **MUST** import:
- `import "ooda-standard/core/app/ui/native/kit.oo";` (which pulls `surf.oo`)

Use its canonical Omarchy + GNOME weighted primitives—never draw raw flat rectangles for buttons or hardcode hex colors:
- **Surface:** `UiNSurf { cw: cw, w: w, h: h, fmt: fmt }` (`CW_PIX_OFF = 4096`)
- **Elevated Cards:** `ui_n_card(s, x, y, w, h, rad)` — dual drop shadows, border, 1px top highlight bevel
- **Weighted 3D Buttons:** `ui_n_btn_var(s, (x << 32) | y, (w << 32) | h, variant, state)`
  - `variant`: `0 = secondary (surface2)`, `1 = primary (accent)`, `2 = danger (err)`, `3 = pill (surface1)`
  - `state`: `((hover & 1) << 4) | (press_depth & 7)` — hover glow + 3-stage press-down spring; returns adjusted `by` Y-coord for centered label text
- **Tab Underline:** `ui_n_tab_bar_ind(s, x, y, w, h, active)`
- **Live Theme Palette (`ui_n_pal(cw, slot)`):** Reads the 11-slot `CW_PAL_BASE` (`cw + 256`) synced live by `ooda-compositor`:
  `0=bg, 1=surface1, 2=surface2, 3=border, 4=fg, 5=muted, 6=accent, 7=info, 8=ok, 9=warn, 10=err`.

## 2. Compositor & Frame Layout Contract
- **Window Chrome:** `ooda-compositor` owns universal `Min / Max / Float-Tile / Close` titlebar buttons for every window. Frames only render their body inside `CW_W x CW_H`.
- **Frame Descriptor (`frames/<slug>.oot`):** Declares `name`, `role`, `layout=floating|tiled`, `width`, `height`, and `caps`.
- **Native Modules (`core/native/`):** `proto.oo` (VMO/state offsets), `fx.oo` (wrapper over `kit.oo`), `text.oo` (bitmap glyphs), `view.oo` (painters), `input.oo` (clicks/keys), `main.oo` (VMO event loop).

## 3. Verification
Every native `.oo` file must pass:
- `ooda-compiler check --target x86_64-openooda --forbid-recursion <file>`
- `make build-openooda && make test`
