# `ooda-frame`

Universal low-token AI-morphed native viewport (`v0.9.0`) for openOODA. Renders `.oot` frames across TUI/PPM/Wayland and pure-native `CW_*` VMO surfaces (`ooda-frame-native`) with 17 flat Omarchy views, slim 24px window chrome (`Min`/`Max`/`Float-Tile`/`Close`), and live 41-theme `op 29` `ooda-theme` Settings integration.

```sh
make build
make test
ooda-frame render frames/calculator.oot -o /tmp/calc.ppm
ooda-frame eval "2048*16+512"
ooda-frame pin frames/calculator.oot --name calculator
ooda-frame pins
```
