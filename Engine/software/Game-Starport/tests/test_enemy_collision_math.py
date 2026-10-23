"""Exact, independent rational closest-point oracle for Q16.16 motion."""
import random
import subprocess
import sys

Q = 65536
R = 22 * Q
cases = []
# Exact tangency and +/- one fractional unit, at endpoints and segment interior.
for radius in (R - 1, R, R + 1):
    for distance in (0, 1, Q, 20 * Q, 1000 * Q):
        cases.extend([(-distance, radius, 2 * distance, 0),
                      (radius, -distance, 0, 2 * distance),
                      (radius, 0, distance, 0), (radius, 0, -distance, 0)])
rng = random.Random(22022)
for _ in range(24000):
    # Include full-world segments, reversals, and local subpixel boundaries.
    bound = rng.choice((R + 8 * Q, 1024 * Q))
    dx, dy, ex, ey = [rng.randrange(-bound, bound + 1) for _ in range(4)]
    cases.append((dx, dy, ex - dx, ey - dy))

def reference(dx, dy, mx, my):
    length2 = mx * mx + my * my
    if length2 == 0:
        return dx * dx + dy * dy < R * R
    along = max(0, min(length2, -dx * mx - dy * my))
    # Evaluate the closest point as an exact rational. This deliberately
    # avoids the core's cross-product formula and all fixed-width arithmetic.
    px = dx * length2 + mx * along
    py = dy * length2 + my * along
    return px * px + py * py < R * R * length2 * length2

result = subprocess.run([sys.argv[1], '--geometry'],
                        input=''.join('%d %d %d %d\n' % c for c in cases),
                        capture_output=True, text=True, check=True, timeout=45)
answers = result.stdout.splitlines()
assert len(answers) == len(cases)
for case, actual in zip(cases, answers):
    assert int(actual) == int(reference(*case)), (case, actual)
print(f'COLLISION_MATH_PASS exact_rational_cases={len(cases)}')
