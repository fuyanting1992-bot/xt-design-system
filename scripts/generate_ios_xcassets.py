#!/usr/bin/env python3
"""Generate XTColors.xcassets from tokens/color.json."""

import json
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOKEN_FILE = ROOT / "tokens" / "color.json"
OUTPUT = ROOT / "dist" / "ios" / "XTColors.xcassets"

FLAT_COLORS = {
    "brand-primary": "#FF7A00",
    "brand-primary-bg": "#FFF2E5",
    "brand-100": "#FF7A00",
    "brand-90": "#FF871A",
    "brand-80": "#FF9533",
    "brand-70": "#FFA24D",
    "brand-60": "#FFAF66",
    "brand-50": "#FFBD80",
    "brand-40": "#FFCA99",
    "brand-30": "#FFD7B3",
    "brand-20": "#FFE5CC",
    "brand-10": "#FFF2E5",
    "info": "#0092FF",
    "info-bg": "#E5F4FF",
    "warning": "#FFA800",
    "warning-bg": "#FFF6E5",
    "error": "#FF4D4D",
    "error-bg": "#FFEDED",
    "success": "#00CC6F",
    "success-bg": "#E5FAF1",
    "text-primary": "#222222",
    "text-secondary": "#666666",
    "text-tertiary": "#999999",
    "text-disabled": "#CCCCCC",
    "text-inverse": "#FFFFFF",
    "divider": "#E2E2E2",
    "bg": "#F5F5F5",
    "bg-list": "#F9F9F9",
    "white": "#FFFFFF",
}


def hex_to_components(hex_value: str) -> dict:
    value = hex_value.lstrip("#")
    r = int(value[0:2], 16) / 255
    g = int(value[2:4], 16) / 255
    b = int(value[4:6], 16) / 255
    return {
        "alpha": "1.000",
        "red": f"{r:.3f}",
        "green": f"{g:.3f}",
        "blue": f"{b:.3f}",
    }


def write_colorset(name: str, hex_value: str) -> None:
    folder = OUTPUT / f"{name}.colorset"
    folder.mkdir(parents=True, exist_ok=True)
    contents = {
        "colors": [
            {
                "color": {
                    "color-space": "srgb",
                    "components": hex_to_components(hex_value),
                },
                "idiom": "universal",
            }
        ],
        "info": {"author": "xcode", "version": 1},
    }
    (folder / "Contents.json").write_text(
        json.dumps(contents, indent=2) + "\n", encoding="utf-8"
    )


def main() -> None:
    OUTPUT.mkdir(parents=True, exist_ok=True)
    for name, hex_value in FLAT_COLORS.items():
        write_colorset(name, hex_value)

    catalog = {
        "info": {"author": "xcode", "version": 1},
        "properties": {"provides-namespace": True},
    }
    (OUTPUT / "Contents.json").write_text(
        json.dumps(catalog, indent=2) + "\n", encoding="utf-8"
    )
    print(f"Generated {len(FLAT_COLORS)} colorsets → {OUTPUT}")


if __name__ == "__main__":
    main()
