import argparse
import json
import math
import sys

from . import __version__, bags, bed, covers, pot, round_bed


def number(text):
    try:
        value = float(text.replace(",", "."))
    except ValueError:
        value = math.nan
    if not math.isfinite(value):
        raise argparse.ArgumentTypeError(f"not a number: {text}")
    return value


def build_parser():
    p = argparse.ArgumentParser(
        prog="garden-volume",
        description="Work out how much soil, compost, mulch or gravel a bed or pot takes.",
        epilog="examples: garden-volume bed 2.4 1.2 30 --bag 50 | garden-volume round 1.5 5 | "
        "garden-volume pot 30 22 28 --quantity 6 --bag 40 | garden-volume covers 1000 5",
    )
    p.add_argument("--version", action="version", version=__version__)
    sub = p.add_subparsers(dest="command", required=True)
    shapes = {
        "bed": ("rectangular bed", [("length", "m"), ("width", "m"), ("depth", "cm")]),
        "round": ("round bed", [("diameter", "m"), ("depth", "cm")]),
        "pot": ("round pot", [("top", "cm"), ("bottom", "cm"), ("height", "cm")]),
    }
    for name, (text, sizes) in shapes.items():
        s = sub.add_parser(name, help=text)
        for size, unit in sizes:
            s.add_argument(size, type=number, help=f"in {unit}")
        s.add_argument("--quantity", type=int, default=1, help="how many beds or pots")
        s.add_argument("--extra", type=number, default=0.0, help="percent to add for settling")
        s.add_argument("--bag", type=number, help="bag size in litres")
        s.add_argument("--json", action="store_true")
    s = sub.add_parser("covers", help="area a volume covers")
    s.add_argument("litres", type=number)
    s.add_argument("depth", type=number, help="in cm")
    s.add_argument("--json", action="store_true")
    return p


def main(argv=None):
    parser = build_parser()
    a = parser.parse_args(argv)
    try:
        if a.command == "covers":
            area = covers(a.litres, a.depth)
            print(json.dumps({"square_metres": area}) if a.json else f"{area:.2f} m2")
            return 0
        if a.quantity < 1 or a.extra < 0:
            raise ValueError("quantity must be at least 1 and extra cannot be negative")
        one = {"bed": lambda: bed(a.length, a.width, a.depth),
               "round": lambda: round_bed(a.diameter, a.depth),
               "pot": lambda: pot(a.top, a.bottom, a.height)}[a.command]()
        litres = one * a.quantity * (1 + a.extra / 100)
        out = {"litres": litres, "cubic_metres": litres / 1000}
        if a.bag is not None:
            out["bags"] = bags(litres, a.bag)
    except ValueError as e:
        parser.error(str(e))
    if a.json:
        print(json.dumps(out))
        return 0
    print(f"{litres:.0f} litres ({litres / 1000:.2f} m3)" if litres >= 10 else f"{litres:.1f} litres")
    if "bags" in out:
        print(f"{out['bags']} bags of {a.bag:g} litres")
    return 0


if __name__ == "__main__":
    sys.exit(main())
