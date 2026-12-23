"""Giriş səhifəsindəki Azərbaycan xəritəsi.

Kontur: static/vendor/azerbaijan.geojson (Natural Earth, 1:10 000 000).
Şəhərlərin koordinatları: GeoNames, cities cədvəlindəki ilə eynidir.
Burada təkrar yazılıb ki, giriş səhifəsi Oracle işləməyəndə də açılsın.

Kontur və markerlər eyni project() funksiyasından keçir, ona görə hər marker
xəritədə öz həqiqi yerindədir.
"""
import json
from math import cos, radians
from pathlib import Path

OUTLINE_FILE = Path(__file__).parent / "static" / "vendor" / "azerbaijan.geojson"

WIDTH = 1000  # xəritənin SVG vahidləri ilə eni
PAD = 12      # konturun kənar xətti kəsilməsin

# Ad, enlik, uzunluq, adın markerə görə tərəfi (style.css: .az-city.top və s.)
CITIES = [
    ("Bakı", 40.3777, 49.8920, "bottom"),
    ("Sumqayıt", 40.5897, 49.6686, "top"),
    ("Quba", 41.3611, 48.5134, "right"),
    ("Şəki", 41.1919, 47.1706, "top"),
    ("Mingəçevir", 40.7640, 47.0595, "corner"),
    ("Gəncə", 40.6828, 46.3606, "top"),
    ("Şuşa", 39.7601, 46.7499, "right"),
    ("Lənkəran", 38.7543, 48.8506, "left"),
    ("Naxçıvan", 39.2089, 45.4122, "bottom"),
]

# Marşrut və hər hissənin əyriliyi: mənfi və müsbət dəyər xətti fərqli tərəfə əyir.
ROUTE = [("Bakı", "Mingəçevir", -0.2), ("Mingəçevir", "Gəncə", -0.2), ("Gəncə", "Şuşa", -0.22)]


def build_map():
    """Şablon üçün hazır xəritə: SVG ölçüsü, kontur, marşrut və markerlər (faizlə)."""
    geometry = json.loads(OUTLINE_FILE.read_text(encoding="utf-8"))["geometry"]
    rings = [polygon[0] for polygon in geometry["coordinates"]]
    west = min(lon for ring in rings for lon, _ in ring)
    east = max(lon for ring in rings for lon, _ in ring)
    south = min(lat for ring in rings for _, lat in ring)
    north = max(lat for ring in rings for _, lat in ring)
    # Bu enlikdə 1 dərəcə uzunluq 1 dərəcə enlikdən qısadır, cos() nisbəti düzəldir.
    squeeze = cos(radians((south + north) / 2))
    scale = (WIDTH - 2 * PAD) / ((east - west) * squeeze)
    height = round((north - south) * scale + 2 * PAD)

    def project(lat, lon):
        return PAD + (lon - west) * squeeze * scale, PAD + (north - lat) * scale

    points = {name: project(lat, lon) for name, lat, lon, _ in CITIES}

    def curve(start, end, bend):
        (x1, y1), (x2, y2) = points[start], points[end]
        cx = (x1 + x2) / 2 - (y2 - y1) * bend
        cy = (y1 + y2) / 2 + (x2 - x1) * bend
        return f"M{x1:.1f} {y1:.1f}Q{cx:.1f} {cy:.1f} {x2:.1f} {y2:.1f}"

    return {
        "width": WIDTH,
        "height": height,
        "outline": "".join(
            "M" + "L".join("{:.1f} {:.1f}".format(*project(lat, lon)) for lon, lat in ring) + "Z"
            for ring in rings
        ),
        "routes": [curve(*part) for part in ROUTE],
        "cities": [{
            "name": name, "side": side,
            "left": round(points[name][0] / WIDTH * 100, 2),
            "top": round(points[name][1] / height * 100, 2),
        } for name, _, _, side in CITIES],
    }


AZ_MAP = build_map()  # fayl bir dəfə, server açılanda oxunur
