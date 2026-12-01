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

# --- Vertical Metal4 PDN Strap Alignment Constants (Matched to resolved.json) ---
# In gf180mcuD / Tiny Tapeout, Metal4 PDN straps run VERTICALLY (North-South)
PDN_PITCH_X = 38.870  # FP_PDN_VPITCH (um)
PDN_VOFFSET = 16.320  # PDN_VOFFSET (um)
PDN_STRAP_W = 2.000   # Vertical Metal4 strap width (um)
PDN_CLEARANCE = 1.000 # Keepout margin on left/right of each Metal4 strap (um)
# Clear vertical column width = 38.870 - 2.000 - 2*(1.000) = 34.870 um (24 columns across 4x6 slot)
CHANNEL_WIDTH = round(PDN_PITCH_X - PDN_STRAP_W - 2 * PDN_CLEARANCE, 4)

# --- Resolution Presets (Fitted to 34.870 um Clear PDN Column Width) ---
# Includes both exact 34.87 um column counts ('49px'..'14px') and legacy aliases ('69px'..'19px')
SIZE_PRESETS = {
    '49px': 0.710, '69px': 0.710,  # 49 px * 0.710 um = 34.790 um (DRC floor: 0.390x0.390 um = 0.1521 um^2)
    '41px': 0.850, '57px': 0.850,  # 41 px * 0.850 um = 34.850 um (fine micro-art & labels with width modulation)
    '26px': 1.340, '36px': 1.340,  # 26 px * 1.340 um = 34.840 um (standard icon / subtitle resolution)
    '14px': 2.490, '19px': 2.490,  # 14 px * 2.490 um = 34.860 um (bold banner text & coarse pixel art)
}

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

# ==============================================================================
# USER LAYOUT CONFIGURATION (24 usable vertical columns: col 0 .. col 23)
# ==============================================================================

# 1. Text Placements (supports '49px'/'69px', '41px'/'57px', '26px'/'36px', '14px'/'19px' + col_span)
# Format: (text, start_col, col_span, local_y, size_preset, orientation ('N','S','E','W'))
TEXT_PLACEMENTS = [
    ('TRIPLE-T'                         , 0, 4, 46.0, '19px', 'N'),  # Needs 4 cols at 34.87 um/col (8 chars * 14.94 um)
    ('DEVECLIPSE2'                      , 0, 3, 66.0, '36px', 'N'),
    ('2026'                             , 0, 1, 30.0, '36px', 'N'),
    ('WAITAN'                           , 1, 1, 30.0, '36px', 'N'),
    ('SETUN1958'                        , 0, 1, 20.0, '57px', 'N'),
    ('NIKOLAY'                          , 2, 1, 40.0, '57px', 'N'),
    (' X '                              , 2, 1, 30.0, '36px', 'N'),
    ('SERGEI'                           , 2, 1, 20.0, '57px', 'N'),
    ('HI VIVIENNE!'                     ,11, 6, 24.0, '19px', 'N'),  # Needs 6 cols at 34.87 um/col (12 chars)
    ('LV...'                            , 8, 1, 127.0,'69px', 'N'),
    ('XOXO'                             , 9, 1, 44.0, '69px', 'N'),
    ('WILL YOU BE THE ALICE TO MY JENSEN',6, 5, 20.0, '69px', 'N'),  # Needs 5 cols at 49 px/col (34 chars * 6 px = 204 px)
    ('0XDEADBEEF'                       , 9, 1, 316.0,'69px', 'N'),
]

# 2. Image & Diorama Placements (supports '49px'/'69px', '41px'/'57px', '26px'/'36px', '14px'/'19px' + col_span)
# Format: (filename, start_col, col_span, local_y, height_px, size_preset, orientation, use_dither, invert)
ART_PLACEMENTS = [
    #('approved_01.png',          0, 1, 45.0,  14, '19px', 'N', True, False),
    #('me.png',                   7, 5, 520.0, 228, '57px', 'N', True, False),
    ('infinity_hotel.png',       17, 1, 20.0, 397, '69px', 'N', False, False),
    ('cmp.png',                  17, 1, 320.0, 49, '69px', 'N', True, False),
    ('glucose.png',              17, 1, 370.0, 49, '69px', 'N', True, False),
    ('eclipse.png',              17, 1, 420.0, 49, '69px', 'N', True, True),
    ('litengine.png',            17, 1, 470.0, 49, '69px', 'N', True, False),
    ('npl.png',                   3, 2, 20.0,  84, '57px', 'N', True, True),
    ('bbyb.png',                 14, 3, 350.0,140, '69px', 'N', True, False),
    ('skinwalkers_dithered.png', 14, 3, 50.0, 130, '57px', 'N', False, False),
    ('bigyahu.png',              14, 3, 200.0,130, '57px', 'N', True, False),
    ('tigersoul.png',            10, 1, 300.0, 50, '69px', 'N', True, False),
]

# ==============================================================================


def snap(val, grid=MFG_GRID):
    return round(round(val / grid) * grid, 4)


def rect(x, y, w, h):
    return (snap(x), snap(y), snap(x + w), snap(y + h))


def resolve_pitch(size_preset):
    if isinstance(size_preset, (int, float)):
        return snap(max(SIZE_PRESETS['49px'], float(size_preset)))
    if size_preset not in SIZE_PRESETS:
        raise ValueError(f'Unknown size_preset "{size_preset}". Choose from {list(SIZE_PRESETS.keys())}.')
    return SIZE_PRESETS[size_preset]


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


def get_span_geometry(start_col, col_span):
    """Returns total span bounds and valid clear X intervals between vertical Metal4 PDN straps."""
    span_left = snap(start_col * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE)
    span_right = snap((start_col + col_span) * PDN_PITCH_X - PDN_CLEARANCE)
    clear_intervals = [
        (
            snap((start_col + c) * PDN_PITCH_X + PDN_STRAP_W + PDN_CLEARANCE),
            snap((start_col + c + 1) * PDN_PITCH_X - PDN_CLEARANCE),
        )
        for c in range(col_span)
    ]
    return span_left, span_right, clear_intervals


def in_clear_column(x0, x1, clear_intervals):
    return any(x0 >= cl - 1e-6 and x1 <= cr + 1e-6 for cl, cr in clear_intervals)


def drc_safe_min_width(usable_h):
    """Enforces both M4.1 (MIN_WIDTH = 0.32 um) and M4.3 (MIN_AREA = 0.150 um^2)."""
    area_floor_w = snap(MIN_AREA / usable_h + MFG_GRID)
    return max(MIN_WIDTH, area_floor_w)


def quantize_pixel_geometry(px, py, pitch, target_density, use_dither=True):
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    eff_min_w = drc_safe_min_width(usable_h)
    if usable_w < eff_min_w or usable_h < MIN_WIDTH:
        return [], 0.0

    pixel_area = pitch * pitch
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

    # Split into two parallel slotted wires at larger pitches ('26px'/'36px', '14px'/'19px') when M4.1 + M4.3 allow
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


def render_text_placement(text, start_col, col_span, ly, size_preset, orientation='N'):
    """
    Renders 5x7 text at any size preset, centered across `col_span` PDN columns.
    If spanning multiple columns, characters that collide with a vertical Metal4 PDN strap
    are automatically nudged into the next clear column.
    """
    pitch = resolve_pitch(size_preset)
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    if usable_w * usable_h < MIN_AREA:
        raise ValueError(f'Text pixel area {usable_w * usable_h:.4f} um^2 violates M4.3 ({MIN_AREA} um^2).')

    span_left, span_right, clear_intervals = get_span_geometry(start_col, col_span)
    total_span_w = span_right - span_left

    text_len = len(text)
    grid_w_px = (6 * text_len - 1) if orientation in ('N', 'S') else 7
    total_text_w = grid_w_px * pitch

    if col_span == 1 and total_text_w > total_span_w + 1e-6:
        raise ValueError(
            f'Text "{text}" ({total_text_w:.2f} um) exceeds 1-column clear width ({total_span_w:.2f} um) '
            f'at {size_preset}. Increase col_span or pick a smaller size preset.'
        )

    lx = snap(span_left + max(0.0, (total_span_w - total_text_w) / 2.0))
    char_advance = snap(6 * pitch)

    rects = []
    nudge_x = 0.0
    for idx, ch in enumerate(text.upper()):
        bitmap = GLYPHS.get(ch, GLYPHS[' '])
        gx = snap(lx + nudge_x + (idx * char_advance if orientation in ('N', 'S') else 0))
        gy = snap(ly + (idx * char_advance if orientation in ('E', 'W') else 0))

        char_w_um = (5 if orientation in ('N', 'S') else 7) * pitch - MIN_SPACE
        if not in_clear_column(gx, snap(gx + char_w_um), clear_intervals):
            next_cols = [cl for cl, _ in clear_intervals if cl > gx]
            if not next_cols:
                raise ValueError(f'Text "{text}" overflowed col_span={col_span} at "{ch}".')
            jump = snap(next_cols[0] - gx)
            nudge_x = snap(nudge_x + jump)
            gx = snap(gx + jump)

        for row, bits in enumerate(bitmap):
            for col in range(5):
                if bits & (16 >> col):
                    px, py = transform_coords(col, 6 - row, 5, 7, orientation)
                    rects.append(rect(gx + px * pitch, gy + py * pitch, usable_w, usable_h))
    return rects


def render_art_placement(path, start_col, col_span, ly, height_px, size_preset,
                         orientation='N', use_dither=True, invert=False):
    """
    Renders an image or panoramic diorama across `col_span` PDN columns, preserving native
    aspect ratio within (max_w_px, height_px) and notching out vertical Metal4 PDN strap corridors.
    """
    pitch = resolve_pitch(size_preset)
    usable_w = snap(pitch - MIN_SPACE)
    usable_h = snap(pitch - MIN_SPACE)
    max_density = (usable_w * usable_h) / (pitch * pitch)

    span_left, span_right, clear_intervals = get_span_geometry(start_col, col_span)
    total_w_um = span_right - span_left

    max_w_px = max(1, int(total_w_um // pitch))
    max_h_px = max(1, int(height_px))

    with Image.open(path) as img:
        img.thumbnail((max_w_px * 2, max_h_px * 2), Image.Resampling.BILINEAR)
        rgba = img.convert('RGBA')
        rgba.thumbnail((max_w_px, max_h_px), Image.Resampling.LANCZOS)

    w, h = rgba.size
    lx = snap(span_left + max(0.0, (total_w_um - w * pitch) / 2.0))

    grid = [[0.0] * w for _ in range(h)]
    active = [[False] * w for _ in range(h)]

    for y in range(h):
        for x in range(w):
            r, g, b, a = rgba.getpixel((x, y))
            alpha = a / 255.0
            if alpha < 0.15:
                continue
            tx, ty = transform_coords(x, h - 1 - y, w, h, orientation)
            px0 = snap(lx + tx * pitch)
            px1 = snap(px0 + usable_w)
            if not in_clear_column(px0, px1, clear_intervals):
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
                lx + tx * pitch, ly + ty * pitch, pitch, target, use_dither=use_dither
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


def check_no_overlap(new_rects, existing_rects, label=''):
    if not new_rects or not existing_rects:
        return
    nl = min(r[0] for r in new_rects) - MIN_SPACE
    nb = min(r[1] for r in new_rects) - MIN_SPACE
    nr = max(r[2] for r in new_rects) + MIN_SPACE
    nt = max(r[3] for r in new_rects) + MIN_SPACE

    for el, eb, er, et in existing_rects:
        if nl < er and nr > el and nb < et and nt > eb:
            raise ValueError(f'Placement collision detected for "{label}"—adjust its local_y or start_col.')


def build_geometry(assets_dir):
    shapes = []
    max_col = 0

    for text, start_col, col_span, ly, size_preset, orient in TEXT_PLACEMENTS:
        max_col = max(max_col, start_col + col_span - 1)
        new_rects = render_text_placement(text, start_col, col_span, ly, size_preset, orientation=orient)
        check_no_overlap(new_rects, shapes, label=text)
        shapes.extend(new_rects)

    for fname, start_col, col_span, ly, h_px, size_preset, orient, use_dither, invert in ART_PLACEMENTS:
        max_col = max(max_col, start_col + col_span - 1)
        img_path = assets_dir / fname
        if not img_path.exists():
            print(f'[WARN] Skipping missing image: {img_path}')
            continue
        new_rects = render_art_placement(
            img_path, start_col, col_span, ly, h_px, size_preset,
            orientation=orient, use_dither=use_dither, invert=invert
        )
        check_no_overlap(new_rects, shapes, label=fname)
        shapes.extend(new_rects)

    if not shapes:
        raise SystemExit('No geometry generated. Check your text placements or image paths.')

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
        '  CLASS COVER ;',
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
    max_dim_px = 4096
    eff_px = min(px_per_um, max_dim_px / max(width, height))
    img_w = max(64, int(round(width * eff_px)))
    img_h = max(64, int(round(height * eff_px)))

    img = Image.new('RGB', (img_w, img_h), (18, 24, 36))
    draw = ImageDraw.Draw(img)

    for col in range(num_cols + 1):
        rail_l = col * PDN_PITCH_X
        rail_r = rail_l + PDN_STRAP_W
        draw.rectangle([rail_l * eff_px, 0, rail_r * eff_px, img_h], fill=(180, 120, 40))

        if col < num_cols:
            ch_l = rail_r + PDN_CLEARANCE
            ch_r = (col + 1) * PDN_PITCH_X - PDN_CLEARANCE
            draw.rectangle([ch_l * eff_px, 1, ch_r * eff_px, img_h - 2], outline=(0, 200, 240), width=1)

    for l, b, r, t in shapes:
        draw.rectangle(
            [l * eff_px, (height - t) * eff_px, r * eff_px, (height - b) * eff_px],
            fill=(232, 238, 248),
        )

    img.save(png_path)


def main():
    parser = argparse.ArgumentParser(description='Metal4 PDN-aligned pre-PnR silicon art & text generator')
    parser.add_argument('--name', default='silicon_art_macro_m4', help='Macro cell name')
    parser.add_argument('--assets', type=Path, default=Path(__file__).resolve().parents[1] / 'src/art')
    parser.add_argument('--out-dir', type=Path, default=Path('build_art'))
    parser.add_argument('--pdn-offset-x', type=float, default=PDN_VOFFSET,
                        help='X coordinate of the first vertical Metal4 PDN strap in your floorplan (um)')
    parser.add_argument('--px-per-um', type=int, default=24, help='Preview PNG resolution (auto-capped at 4096 px)')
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

    cfg_path = args.out_dir / 'macro_placement.cfg'
    cfg_path.write_text(f'u_silicon_art {args.pdn_offset_x:.3f} 15.680 N\n')

    png_path = args.out_dir / f'{args.name}_preview.png'
    render_preview_png(png_path, shapes, macro_w, macro_h, num_cols, px_per_um=args.px_per_um)

    total_metal_area = sum((r - l) * (t - b) for l, b, r, t in shapes)
    avg_density = (total_metal_area / (macro_w * macro_h)) * 100.0

    print(f'Generated Metal4 macro {args.name} ({macro_w:.3f} um x {macro_h:.3f} um | density: {avg_density:.1f}%):')
    print(f'  GDS     : {gds_path}')
    print(f'  LEF     : {lef_path}')
    print(f'  CFG     : {cfg_path} -> u_silicon_art {args.pdn_offset_x:.3f} 15.680 N')
    print(f'  Preview : {png_path}')


if __name__ == '__main__':
    main()