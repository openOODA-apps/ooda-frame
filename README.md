# `ooda-frame`

Universal low-token AI-morphed native viewport for openOODA. Starts as a clean native frame and morphs on the fly via compact `.oot` definitions and delta patches for both data viewing (tables, charts, terminal streams, restricted-QOI pictures, audio/GPU scopes) and interactive utilities (such as pinned `calculator.oot` and `picture-viewer.oot` apps in the DE menu).

```sh
ooda install --build ooda-frame
ooda-frame render frames/calculator.oot -o /tmp/calc.ppm
ooda-frame pin frames/calculator.oot --name calculator
ooda-frame pin frames/picture-viewer.oot --name picture-viewer
ooda-frame pins
```
