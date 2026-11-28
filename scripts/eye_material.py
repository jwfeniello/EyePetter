"""Bake the EyePet eye layers to a portable glTF base-color texture."""
from io import BytesIO
from pathlib import Path

import numpy as np
from PIL import Image


def bake_eye(white_png, iris_file, center_x):
    size = 512
    axis = (np.arange(size) + 0.5) / size
    u, v = np.meshgrid(axis, axis)
    x, y = (u - center_x) / .19, (v - .55) / .19
    radius = np.hypot(x, y)
    pupil_radius = .52

    # Preserve the source iris streaks while expanding the small authored pupil.
    source_radius = np.interp(radius, [0, pupil_radius, 1], [0, .135, .98])
    scale = source_radius / np.maximum(radius, 1e-6)
    with Image.open(iris_file) as source:
        mask = np.asarray(source.convert('RGB'), dtype=float) / 255
    row = np.clip(((1 + y * scale) * .5 * mask.shape[0]).astype(int), 0, mask.shape[0]-1)
    col = np.clip(((1 + x * scale) * .5 * mask.shape[1]).astype(int), 0, mask.shape[1]-1)
    detail = mask[row, col, 1]
    amber = (.24 + .55 * detail + .16 * np.clip(y, 0, 1))[:, :, None]
    color = np.array([63, 32, 18]) + amber * np.array([124, 98, 46])

    def smooth(low, high, values):
        t = np.clip((values-low)/(high-low), 0, 1)
        return (t*t*(3-2*t))[:, :, None]

    def mix(a, b, weight):
        return a * (1-weight) + b * weight

    color = mix([15, 10, 9], color, smooth(pupil_radius-.015, pupil_radius+.018, radius))
    color = mix(color, [49, 30, 23], smooth(.85, .98, radius))
    with Image.open(BytesIO(white_png)) as white:
        sclera = np.asarray(white.convert('RGB').resize((size,size), Image.Resampling.BICUBIC))
    color = mix(color, sclera, smooth(.985, 1.015, radius))
    # A broad window reflection stays legible in viewers without environment lights.
    shine = np.hypot((x+.29)/.125, (y+.34)/.145)
    color = mix(color, [255, 251, 240], 1-smooth(.78, 1.18, shine))
    out = BytesIO()
    Image.fromarray(np.uint8(np.clip(color,0,255))).save(out,format='PNG')
    return out.getvalue()
