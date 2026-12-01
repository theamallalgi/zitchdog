## Zitchdog Color Palettes

Currently available in `Lua`, `JSON`, and `CSS` formats,
each format contains separate files for both variants.

### Usage

1. **Lua**

import the palette directly:

```lua
local palette = dofile("extras/colors/lua/zitchdog-grape.lua")

print(palette.purple) -- #8543e4
print(palette.green)  -- #46cda8
```

2. **JSON**

Load a palette in JavaScript:

```ts
import palette from "./extras/colors/json/zitchdog-grape.json" with { type: "json" };

console.log(palette.purple);
```

3. **CSS**

Import the stylesheet:

```scss
@import "./extras/colors/css/zitchdog-grape.css";

body {
  background: var(--zitchdog-darkblack);
  color: var(--zitchdog-white);
  accent-color: var(--zitchdog-purple);
}
```

> palettes are part of [zitchdog](https://github.com/theamallalgi/zitchdog) and are distributed under the same license.

## Available Palettes

Zitchdog currently provides two color variants: **Grape** and **Pine**.

| Color       | Grape     | Pine      |
| ----------- | --------- | --------- |
| Purple      | `#8543e4` | `#9c467d` |
| Green       | `#46cda8` | `#428c49` |
| Orange      | `#e39069` | `#c96d06` |
| Coral       | `#e4465d` | `#e4462f` |
| Cyan        | `#17c5cb` | `#188e5c` |
| Red         | `#e4384c` | `#ff4939` |
| Pink        | `#d95be2` | `#da5b64` |
| White       | `#db94e3` | `#b996a8` |
| Gray        | `#513b50` | `#3c2c46` |
| Ash         | `#191324` | `#191219` |
| Black       | `#0d0910` | `#070508` |
| Dark Black  | `#0b080e` | `#000000` |
| Magenta     | `#8443e4` | `#9c2b66` |
| Yellow      | `#e09066` | `#b07c12` |
| Mauve       | `#281a42` | `#281b24` |
| Blue        | `#64aae2` | `#69689b` |
| Charcoal    | `#0d0910` | `#0a070b` |
| Slate       | `#542a91` | `#633f52` |
| Graphite    | `#272045` | `#272045` |
| Lilac       | `#5a3c8d` | `#8e273e` |
| Amethyst    | `#201638` | `#201520` |
| Aubergine   | `#150f25` | `#12080d` |
| Ebony       | `#09080e` | `#0a090f` |
| Maroon      | `#481219` | `#3f0002` |
| Pine        | `#0b1618` | `#0a1613` |
| Indigo      | `#212f4a` | `#212e27` |
| Umber       | `#331b17` | `#321c12` |
| Clay        | `#331016` | `#462809` |
| Mulberry    | `#2e1d46` | `#2d1e26` |
| Teal        | `#08313f` | `#083122` |
| Light Black | `#100d17` | `#150a16` |
