import argparse
from pathlib import Path

import gdstk
from PIL import Image, ImageDraw

# --- GF180MCU Metal4 (Layer 46/0) Safe DRC & Grid Constants (in microns) ---
ART_LAYER = 46        # Metal4 drawing in gf180mcuD
ART_DATATYPE = 0
MFG_GRID = 0.005      # gf180mcu 5 nm manufacturing grid
OPTICAL_STEP = 0.050  # 50 nm optically distinct wire-width step
MIN_WIDTH = 0.32      # gf180mcu M4.1 min width is 0.28 um
MIN_SPACE = 0.32      # gf180mcu M4.2a min space is 0.28 um
MIN_AREA = 0.150      # gf180mcu M4.3 min area is 0.144 um^2

# --- Vertical Metal4 PDN Strap Alignment Constants ---
# In gf180mcuD / Tiny Tapeout, Metal4 PDN straps run VERTICALLY (North-South)
PDN_PITCH_X = 53.0    # Horizontal pitch between vertical Metal4 power straps (um)
PDN_STRAP_W = 2.0     # Vertical Metal4 strap width (um)
PDN_CLEARANCE = 1.0   # Keepout margin on left/right of each Metal4 strap (um)
# Clear vertical column width = 53.0 - 2.0 - 2*(1.0) = 49.0 um
CHANNEL_WIDTH = PDN_PITCH_X - PDN_STRAP_W - 2 * PDN_CLEARANCE

# Default pixel pitch for Metal4 (finer than Metal5 due to 0.32 um DRC floor)
DEFAULT_PITCH_X = 1.20
DEFAULT_PITCH_Y = 1.20

# --- Complete 5x7 Bitmap Font (A-Z, 0-9, Punctuation) ---
GLYPHS = {
    'A': [14, 17, 17, 31, 17, 17, 17], 'B': [30, 17, 17, 30, 17, 17, 30],
    'C': [14, 17, 16, 16, 16, 17, 14], 'D': [30, 17, 17, 17, 17, 17, 30],
    'E': [31, 16, 16, 30, 16, 16, 31], 'F': [31, 16, 16, 30, 16, 16, 16],
    'G': [14, 17, 16, 23, 17, 17, 15], 'H': [17, 17, 17, 31, 17, 17, 17],
    'I': [31, 4, 4, 4, 4, 4, 31],      'J': [7, 2, 2, 2, 2, 18, 12],
    'K': [17, 18, 20, 24, 20, 18, 17], 'L': [16, 16, 16, 16, 16, 16, 31],
    'M': [17, 27, 21, 21, 17, 17, 17], 'N': [17, 25, 21, 19, 17, 17, 17],
    'O': [14, 17, 17, 17, 17, 17, 14], 'P': [30, 17, 17, 30, 16, 16, 16],
    'Q': [14, 17, 17, 17, 21, 18, 13], 'R': [30, 17, 17, 30, 20, 18, 17],
    'S': [15, 16, 16, 14, 1, 1, 30],   'T': [31, 4, 4, 4, 4, 4, 4],
    'U': [17, 17, 17, 17, 17, 17, 14], 'V': [17, 17, 17, 17, 17, 10, 4],
    'W': [17, 17, 17, 21, 21, 27, 17], 'X': [17, 17, 10, 4, 10, 17, 17],
    'Y': [17, 17, 10, 4, 4, 4, 4],     'Z': [31, 1, 2, 4, 8, 16, 31],
    '0': [14, 17, 19, 21, 25, 17, 14], '1': [4, 12, 4, 4, 4, 4, 14],
    '2': [14, 17, 1, 2, 4, 8, 31],     '3': [30, 1, 1, 14, 1, 1, 30],
    '4': [2, 6, 10, 18, 31, 2, 2],     '5': [31, 16, 30, 1, 1, 17, 14],
    '6': [6, 8, 16, 30, 17, 17, 14],   '7': [31, 1, 2, 4, 8, 8, 8],
    '8': [14, 17, 17, 14, 17, 17, 14], '9': [14, 17, 17, 15, 1, 2, 12],
    '-': [0, 0, 0, 31, 0, 0, 0],       '_': [0, 0, 0, 0, 0, 0, 31],
    '.': [0, 0, 0, 0, 0, 12, 12],      ':': [0, 12, 12, 0, 12, 12, 0],
    '/': [1, 2, 2, 4, 8, 8, 16],       '!': [4, 4, 4, 4, 4, 0, 4],
    '+': [0, 4, 4, 31, 4, 4, 0],       ' ': [0] * 7,
}

# --- User Layout Configuration ---
# Each item specifies `rail_col` (which 53 um vertical Metal4 PDN column it sits in: 0, 1, 2...)
# and `local_y` offset inside that column. X is automatically centered between vertical straps!
# Format: (text, rail_col, local_y, orientation ('N','S','E','W'), pitch_x, pitch_y)
TEXT_LABELS = [
    ('TRIPLE-T THE TERNARY ASIC', 0, 2.0, 'N', 0.95, 1.20),
    ('2026 : ALPS',     0, 14.0, 'N', 1.20, 1.20),
]

# Format: (filename, rail_col, local_y, target_px_w, target_px_h, pitch_x, pitch_y, orient, dither, invert)
# Note: 36 px @ pitch_x=1.20 um = 43.2 um wide -> fits inside the 49.0 um column between vertical M4 straps!
ART_PLACEMENTS = [
    ('art/infinity_hotel.png', 1, 2.0, 36, 36, DEFAULT_PITCH_X, DEFAULT_PITCH_Y, 'N', True, False),
    ('art/tigersoul.png', 4, 22.0, 36, 36, DEFAULT_PITCH_X, DEFAULT_PITCH_Y, 'N', True, False),
]


def snap(val, grid=MFG_GRID):
    return round(round(val / grid) * grid, 4)


def rect(x, y, w, h):
    return (snap(x), snap(y), snap(x + w), snap(y + h))


def transform_coords(dx, dy, w, h, orientation):
    if orientation == 'N':
        return dx, dy
    if orientation == 'S':
        return (w - 1 - dx), (h - 1 - dy)
    if orientation == 'E':
        return dy, (w - 1 - dx)
    if orientation == 'W':
        return (h - 1 - dy), dx
    raise ValueError(f'Unknown orientation: {orientation}')


def srgb_to_perceptual_lightness(r_8bit, g_8bit, b_8bit):
    """Maps 8-bit sRGB channels to normalized CIE L* perceptual lightness [0.0, 1.0]."""
    def linearize(c_8bit):
        c = c_8bit / 255.0
        return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4

    y = 0.2126 * linearize(r_8bit) + 0.7152 * linearize(g_8bit) + 0.0722 * linearize(b_8bit)
    l_star = (903.3 * y) if y <= 0.008856 else (116.0 * (y ** (1.0 / 3.0)) - 16.0)
    return max(0.0, min(1.0, l_star / 100.0))


def channel_center_x(rail_col, item_width_um):
    """
    Computes the exact X coordinate inside `rail_col` so `item_width_um` sits centered
    between the left Metal4 strap [col*53, col*53 + 2] and right strap [(col+1)*53, (col+1)*53 + 2].
    """
    if item_width_um > CHANNEL_WIDTH + 1e-6:
        raise ValueError(
            f'Item width {item_width_um:.2f} um exceeds clear Metal4 PDN column width {CHANNEL_WIDTH:.2f} um'
        )
    channel_left = rail_col * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE
    return snap(channel_left + (CHANNEL_WIDTH - item_width_um) / 2.0)


def drc_safe_min_width(usable_h):
    """Enforces both M4.1 (MIN_WIDTH) and M4.3 (MIN_AREA = 0.150 um^2)."""
    area_floor_w = snap(MIN_AREA / usable_h + MFG_GRID)
    return max(MIN_WIDTH, area_floor_w)


def quantize_pixel_geometry(px, py, pitch_x, pitch_y, target_density, use_dither=True):
    usable_w = snap(pitch_x - MIN_SPACE)
    usable_h = snap(pitch_y - MIN_SPACE)
    eff_min_w = drc_safe_min_width(usable_h)
    if usable_w < eff_min_w or usable_h < MIN_WIDTH:
        return [], 0.0

    pixel_area = pitch_x * pitch_y
    min_density = (eff_min_w * usable_h) / pixel_area
    max_density = (usable_w * usable_h) / pixel_area

    if not use_dither:
        if target_density >= 0.5 * max_density:
            return [rect(px, py, usable_w, usable_h)], max_density
        return [], 0.0

    if target_density < 0.5 * min_density:
        return [], 0.0

    desired_total_w = max(eff_min_w, min(usable_w, (target_density * pixel_area) / usable_h))
    snapped_total_w = max(eff_min_w, min(usable_w, snap(desired_total_w, OPTICAL_STEP)))

    # Split into two parallel slotted wires when both wires meet M4.1 + M4.3 area rules
    if snapped_total_w >= (2 * eff_min_w + 0.15) and usable_w >= (2 * eff_min_w + MIN_SPACE):
        w1 = snap(snapped_total_w / 2.0, MFG_GRID)
        w2 = snap(snapped_total_w - w1, MFG_GRID)
        gap = snap(usable_w - (w1 + w2), MFG_GRID)
        if w1 >= eff_min_w and w2 >= eff_min_w and gap >= MIN_SPACE:
            return [
                rect(px, py, w1, usable_h),
                rect(px + w1 + gap, py, w2, usable_h),
            ], ((w1 + w2) * usable_h) / pixel_area

    offset_x = snap((usable_w - snapped_total_w) / 2.0, MFG_GRID)
    return [rect(px + offset_x, py, snapped_total_w, usable_h)], (snapped_total_w * usable_h) / pixel_area




def render_image_in_m4_column(path, rail_col, ly, target_px_w, target_px_h,
                              pitch_x, pitch_y, orientation='N', use_dither=True, invert=False):
    pitch_x = snap(max(0.75, pitch_x))
    pitch_y = snap(max(0.75, pitch_y))
    usable_w = snap(pitch_x - MIN_SPACE)
    usable_h = snap(pitch_y - MIN_SPACE)
    max_density = (usable_w * usable_h) / (pitch_x * pitch_y)

    with Image.open(path) as img:
        rgba = img.convert('RGBA')
        rgba.thumbnail((target_px_w, target_px_h), Image.Resampling.LANCZOS)

    w, h = rgba.size
    out_w = w if orientation in ('N', 'S') else h
    lx = channel_center_x(rail_col, out_w * pitch_x)

    grid = [[0.0] * w for _ in range(h)]
    active = [[False] * w for _ in range(h)]

    for y in range(h):
        for x in range(w):
            r, g, b, a = rgba.getpixel((x, y))
            alpha = a / 255.0
            if alpha < 0.15:
                continue
            perceptual = srgb_to_perceptual_lightness(r, g, b)
            if invert:
                perceptual = 1.0 - perceptual
            grid[y][x] = alpha * perceptual * max_density
            active[y][x] = True

    shapes = []
    for y in range(h):
        x_range = range(w) if (y % 2 == 0) else range(w - 1, -1, -1)
        direction = 1 if (y % 2 == 0) else -1

        for x in x_range:
            if not active[y][x]:
                continue
            target = max(0.0, min(max_density, grid[y][x]))
            tx, ty = transform_coords(x, h - 1 - y, w, h, orientation)
            rects, actual = quantize_pixel_geometry(
                lx + tx * pitch_x, ly + ty * pitch_y, pitch_x, pitch_y, target, use_dither=use_dither
            )
            shapes.extend(rects)

            if use_dither:
                err = target - actual
                nx = x + direction
                if 0 <= nx < w and active[y][nx]:
                    grid[y][nx] += err * (7.0 / 16.0)
                if y + 1 < h:
                    bx = x - direction
                    if 0 <= bx < w and active[y + 1][bx]:
                        grid[y + 1][bx] += err * (3.0 / 16.0)
                    if active[y + 1][x]:
                        grid[y + 1][x] += err * (5.0 / 16.0)
                    if 0 <= nx < w and active[y + 1][nx]:
                        grid[y + 1][nx] += err * (1.0 / 16.0)

    return shapes


def build_geometry(assets_dir):
    shapes = []
    max_col = 0

    for text, rail_col, ly, orient, pitch_x, pitch_y in TEXT_LABELS:
        max_col = max(max_col, rail_col)
        pitch_x = snap(max(0.75, pitch_x))
        pitch_y = snap(max(0.75, pitch_y))
        usable_w = snap(pitch_x - MIN_SPACE)
        usable_h = snap(pitch_y - MIN_SPACE)

        text_cols_px = (6 * len(text) - 1) if orient in ('N', 'S') else 7
        lx = channel_center_x(rail_col, text_cols_px * pitch_x)
        char_advance = snap(6 * (pitch_x if orient in ('N', 'S') else pitch_y))

        for idx, ch in enumerate(text.upper()):
            bitmap = GLYPHS.get(ch, GLYPHS[' '])
            gx = lx + (idx * char_advance if orient in ('N', 'S') else 0)
            gy = ly + (idx * char_advance if orient in ('E', 'W') else 0)
            for row, bits in enumerate(bitmap):
                for col in range(5):
                    if bits & (16 >> col):
                        px, py = transform_coords(col, 6 - row, 5, 7, orient)
                        shapes.append(rect(gx + px * pitch_x, gy + py * pitch_y, usable_w, usable_h))

    for fname, rail_col, ly, tpw, tph, px, py, orient, use_dither, invert in ART_PLACEMENTS:
        max_col = max(max_col, rail_col)
        img_path = assets_dir / fname
        if not img_path.exists():
            print(f'[WARN] Skipping missing image: {img_path}')
            continue
        shapes.extend(
            render_image_in_m4_column(
                img_path, rail_col, ly, tpw, tph, px, py, orientation=orient, use_dither=use_dither, invert=invert
            )
        )

    if not shapes:
        raise SystemExit('No geometry generated.')

    min_y = min(r[1] for r in shapes)
    shift_y = snap(2.0 - min_y)
    aligned = [rect(l, b + shift_y, r - l, t - b) for l, b, r, t in shapes]

    num_cols = max_col + 1
    macro_w = snap(num_cols * PDN_PITCH_X + PDN_STRAP_W)
    macro_h = snap(max(r[3] for r in aligned) + 2.0)
    return aligned, macro_w, macro_h, num_cols


def write_m4_slotted_lef(lef_path, macro_name, width, height, num_cols):
    """
    Emits a LEF macro whose Metal4 OBS blockages exist ONLY inside the clear vertical columns
    between vertical Metal4 PDN straps—leaving the vertical Metal4 strap corridors open
    so OpenLane's PDN generator can drop vertical Metal4 straps and Via4s cleanly.
    """
    obs_lines = ['    LAYER Metal4 ;']
    for col in range(num_cols):
        ch_left = snap(col * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE)
        ch_right = snap((col + 1) * PDN_PITCH_X - PDN_CLEARANCE)
        obs_lines.append(f'      RECT {ch_left:.3f} 0.000 {ch_right:.3f} {height:.3f} ;')

    lef_content = '\n'.join([
        'VERSION 5.7 ;',
        'BUSBITCHARS "[]" ;',
        'DIVIDERCHAR "/" ;',
        '',
        f'MACRO {macro_name}',
        '  CLASS BLOCK ;',
        '  ORIGIN 0.000 0.000 ;',
        f'  FOREIGN {macro_name} 0.000 0.000 ;',
        f'  SIZE {width:.3f} BY {height:.3f} ;',
        '  SYMMETRY X Y ;',
        '  OBS',
        *obs_lines,
        '  END',
        f'END {macro_name}',
        '',
        'END LIBRARY',
        '',
    ])
    lef_path.write_text(lef_content)


def render_preview_png(png_path, shapes, width, height, num_cols, px_per_um=24):
    """Renders the Metal4 silicon art alongside the simulated vertical Metal4 PDN power straps."""
    img_w = max(64, int(round(width * px_per_um)))
    img_h = max(64, int(round(height * px_per_um)))

    img = Image.new('RGB', (img_w, img_h), (18, 24, 36))
    draw = ImageDraw.Draw(img)

    # Simulated vertical Metal4 PDN power straps (amber/gold)
    for col in range(num_cols + 1):
        rail_l = col * PDN_PITCH_X
        rail_r = rail_l + PDN_STRAP_W
        draw.rectangle([rail_l * px_per_um, 0, rail_r * px_per_um, img_h], fill=(180, 120, 40))

        # LEF OBS column boundary (cyan outline)
        if col < num_cols:
            ch_l = rail_r + PDN_CLEARANCE
            ch_r = (col + 1) * PDN_PITCH_X - PDN_CLEARANCE
            draw.rectangle([ch_l * px_per_um, 1, ch_r * px_per_um, img_h - 2], outline=(0, 200, 240), width=1)

    # Generated Metal4 artwork polygons
    for l, b, r, t in shapes:
        draw.rectangle(
            [l * px_per_um, (height - t) * px_per_um, r * px_per_um, (height - b) * px_per_um],
            fill=(232, 238, 248),
        )

    img.save(png_path)


def main():
    parser = argparse.ArgumentParser(description='Metal4 PDN-aligned pre-PnR silicon art GDS, LEF, and PNG generator')
    parser.add_argument('--name', default='silicon_art_macro_m4', help='Macro cell name')
    parser.add_argument('--assets', type=Path, default=Path(__file__).resolve().parents[1] / 'artwork')
    parser.add_argument('--out-dir', type=Path, default=Path('build_art'))
    parser.add_argument('--pdn-offset-x', type=float, default=14.0,
                        help='X coordinate of the first vertical Metal4 PDN strap in your floorplan (um)')
    parser.add_argument('--px-per-um', type=int, default=24)
    args = parser.parse_args()

    args.out_dir.mkdir(parents=True, exist_ok=True)
    shapes, macro_w, macro_h, num_cols = build_geometry(args.assets)

    lib = gdstk.Library(unit=1e-6, precision=1e-9)
    cell = lib.new_cell(args.name)
    for l, b, r, t in shapes:
        cell.add(gdstk.rectangle((l, b), (r, t), layer=ART_LAYER, datatype=ART_DATATYPE))
    cell.add(gdstk.rectangle((0, 0), (macro_w, macro_h), layer=0, datatype=0))

    gds_path = args.out_dir / f'{args.name}.gds'
    lib.write_gds(gds_path)

    lef_path = args.out_dir / f'{args.name}.lef'
    write_m4_slotted_lef(lef_path, args.name, macro_w, macro_h, num_cols)

    png_path = args.out_dir / f'{args.name}_preview.png'
    render_preview_png(png_path, shapes, macro_w, macro_h, num_cols, px_per_um=args.px_per_um)

    total_metal_area = sum((r - l) * (t - b) for l, b, r, t in shapes)
    avg_density = (total_metal_area / (macro_w * macro_h)) * 100.0

    print(f'Generated Metal4 macro {args.name} ({macro_w:.3f} um x {macro_h:.3f} um | density: {avg_density:.1f}%):')
    print(f'  GDS     : {gds_path}')
    print(f'  LEF     : {lef_path}')
    print(f'  Preview : {png_path}')
    print(f'  Place in macro_placement.cfg at X = {args.pdn_offset_x:.3f} + k * {PDN_PITCH_X:.3f} (e.g., {args.pdn_offset_x:.3f} Y N)')


if __name__ == '__main__':
    main()