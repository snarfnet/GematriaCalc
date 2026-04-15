"""GematriaCalc - Dark green background with gold Star of David and Hebrew letters"""
from PIL import Image, ImageDraw, ImageFont
import math
import os

SIZE = 1024
img = Image.new('RGB', (SIZE, SIZE), (10, 45, 20))
draw = ImageDraw.Draw(img)

# Dark green radial-style gradient (horizontal bands)
for y in range(SIZE):
    ratio = y / SIZE
    r = int(10 + 5 * ratio)
    g = int(45 + 20 * ratio)
    b = int(20 + 10 * ratio)
    draw.line([(0, y), (SIZE, y)], fill=(r, g, b))

gold = (212, 175, 55)
gold_dim = (160, 130, 30)
dark_gold = (100, 80, 10)
cream = (255, 245, 200)

cx, cy = SIZE // 2, SIZE // 2 - 30

# Outer circle border
draw.ellipse([cx-440, cy-440, cx+440, cy+440], outline=gold_dim, width=2)
draw.ellipse([cx-420, cy-420, cx+420, cy+420], outline=gold, width=3)

# Star of David (two overlapping triangles)
R = 260  # circumradius of each triangle

def triangle_points(center_x, center_y, radius, rotation_deg):
    pts = []
    for i in range(3):
        angle = math.radians(rotation_deg + i * 120)
        x = center_x + radius * math.sin(angle)
        y = center_y - radius * math.cos(angle)
        pts.append((x, y))
    return pts

tri1 = triangle_points(cx, cy, R, 0)    # pointing up
tri2 = triangle_points(cx, cy, R, 60)   # pointing down

# Fill triangles with semi-transparent gold overlay (draw filled then outline)
# Triangle 1 - filled dark, outlined gold
draw.polygon(tri1, fill=(20, 70, 35), outline=gold)
draw.polygon(tri2, fill=(20, 70, 35), outline=gold)
# Redraw outlines thicker
for i in range(3):
    draw.line([tri1[i], tri1[(i+1)%3]], fill=gold, width=6)
    draw.line([tri2[i], tri2[(i+1)%3]], fill=gold, width=6)

# Center circle of Star of David
draw.ellipse([cx-40, cy-40, cx+40, cy+40], fill=(30, 90, 45), outline=gold, width=3)

# Hebrew letters around the star: aleph, bet, gimel, dalet, he, vav
hebrew_letters = ['א', 'ב', 'ג', 'ד', 'ה', 'ו']
try:
    font_heb = ImageFont.truetype("C:/Windows/Fonts/arial.ttf", 52)
    font_title = ImageFont.truetype("C:/Windows/Fonts/arialbd.ttf", 80)
    font_sub = ImageFont.truetype("C:/Windows/Fonts/arial.ttf", 38)
except:
    font_heb = ImageFont.load_default()
    font_title = font_heb
    font_sub = font_heb

letter_r = 340
for i, letter in enumerate(hebrew_letters):
    angle = math.radians(i * 60 - 90)
    lx = cx + letter_r * math.cos(angle)
    ly = cy + letter_r * math.sin(angle)
    try:
        bbox = draw.textbbox((0, 0), letter, font=font_heb)
        tw = bbox[2] - bbox[0]
        th = bbox[3] - bbox[1]
        draw.text((lx - tw//2, ly - th//2), letter, fill=gold, font=font_heb)
    except:
        pass

# Decorative dots at star points
for i in range(6):
    angle = math.radians(i * 60 - 30)
    px = cx + (R + 20) * math.sin(angle)
    py = cy - (R + 20) * math.cos(angle)
    draw.ellipse([px-8, py-8, px+8, py+8], fill=gold)

# Bottom text: GEMATRIA
title = "GEMATRIA"
try:
    bbox = draw.textbbox((0, 0), title, font=font_title)
    tw = bbox[2] - bbox[0]
    draw.text(((SIZE - tw) // 2, SIZE - 200), title, fill=gold, font=font_title)
    # Decorative line above text
    draw.line([SIZE//2 - 180, SIZE - 215, SIZE//2 + 180, SIZE - 215], fill=gold, width=2)
except:
    pass

out = os.path.join(os.path.dirname(os.path.abspath(__file__)),
    "GematriaCalc", "Assets.xcassets", "AppIcon.appiconset", "icon_1024.png")
img.save(out, "PNG")
print(f"Saved: {out}")
img.save(os.path.join(os.path.dirname(os.path.abspath(__file__)), "AppIcon.png"))
print("Done")
