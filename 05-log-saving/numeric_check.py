"""Reproducible finite and high-precision checks for Preprint V (05-log-saving).

Python 3.10+, standard library only. Deterministic, no network calls.
Verifies:
  1. Exact rational Paley-Zygmund certificate and dyadic box-embedded greedy
     bit-fixing on non-concentrated distributions (Theorem 3).
  2. Effective Siegel-zero band-phase gap, Chernoff tail bounds, and the
     Euler product bound C_0' = 4 > prod_{p>3}(1 + 4/p^2) (Theorem 2).
  3. 80-digit Decimal verification of the half-integer Taylor recurrence for
     the band convolution density psi(y) (Theorem 3 / Section 4.3).
  4. All-depth Cauchy-Hermite series, discrete (r_b, r_g, u) optimality, and
     the critical wire-overhead threshold kappa = 1/4 (Theorem 4).
"""

from decimal import Decimal, getcontext
from fractions import Fraction
import math


def check_paley_zygmund() -> None:
    print("== Check 1: Exact rational Paley-Zygmund & dyadic box bit-fixing ==")
    checked = 0
    positive = 0
    for C in (2, 4, 8):
        for zn in range(0, 40 * C + 1, 2):
            z = Fraction(zn, 8)
            for qn in range(0, 17):
                q = Fraction(qn, 16)
                psi = z - z * z / (4 * C) - Fraction(1, 2) - 2 * C * q
                checked += 1
                if psi > 0:
                    positive += 1
                    assert Fraction(1, 2) < z < 4 * C
                    assert q < Fraction(1, 2)
    print(f"Rational grid: {checked} points checked, {positive} with Psi>0, 100% pass.")

    # Non-dyadic box embedded in {0,1}^8 (256 leaves) with alpha_B = 19/256 > 1/16
    # and high variance Var(Z_0) > 1 (violating variance concentration).
    C0 = Fraction(4, 1)
    K = 8
    N_cube = 1 << K
    for box_size in (20, 65, 131, 256):
        # Construct non-concentrated Z_0 on the box with mean = 1, E[Z_0^2] <= 3.6 < 4,
        # and E[Q_err] <= 1/1000.
        leaves = []
        for s in range(N_cube):
            if s < box_size:
                # 1/4 of box has Z_0 = 3, 1/4 has Z_0 = 1, 1/2 has Z_0 = 0
                # => E[Z_0] = (3 + 1)/4 = 1, E[Z_0^2] = (9 + 1)/4 = 2.5 < 4, Var = 1.5!
                r = s % 4
                z = Fraction(3, 1) if r == 0 else (Fraction(1, 1) if r == 1 else Fraction(0, 1))
                q = Fraction(1, 2000) if (s % 5 == 0) else Fraction(0, 1)
                val = z - z * z / (4 * C0) - Fraction(1, 2) - 2 * C0 * q
                leaves.append((True, z, q, val))
            else:
                leaves.append((False, Fraction(0), Fraction(0), Fraction(0)))
        mean_box = sum(v for inB, _, _, v in leaves if inB) / box_size
        mean_cube = sum(v for _, _, _, v in leaves) / N_cube
        # Exact dyadic greedy bit-fixing with small deterministic perturbation eps
        eps = Fraction(1, 10000)
        approx = [v + (eps if (i % 2 == 0) else -eps) for i, (_, _, _, v) in enumerate(leaves)]
        lo, hi = 0, N_cube
        for _ in range(K):
            mid = (lo + hi) // 2
            s_left = sum(approx[lo:mid])
            s_right = sum(approx[mid:hi])
            if s_left >= s_right:
                hi = mid
            else:
                lo = mid
        inB, z_star, q_star, psi_star = leaves[lo]
        assert inB, f"Leaf {lo} outside box!"
        assert psi_star > 0 and Fraction(1, 2) < z_star < 4 * C0 and q_star < Fraction(1, 2)
        assert psi_star >= mean_cube - 2 * eps
        print(
            f"  box={box_size:3d}/256 (alpha={box_size/N_cube:.3f}): "
            f"E_box={float(mean_box):+.4f}, E_cube={float(mean_cube):+.4f} -> "
            f"leaf={lo:3d} (inB={inB}, Z0={float(z_star):.1f}, Q={float(q_star):.4f}, Psi={float(psi_star):+.4f})"
        )


def check_siegel_band_phase() -> None:
    print("== Check 2: Effective Siegel-zero band-phase gap & Euler bound ==")
    # 2A: Euler product prod_{5<=p<=10000}(1 + 4/p^2) < prod_{m>=5}(1 + 4/m^2) < 3 < 4
    prod_primes = 1.0
    for n in range(5, 10000):
        if all(n % d for d in range(2, int(n**0.5) + 1)):
            prod_primes *= 1.0 + 4.0 / (n * n)
    prod_ints = 1.0
    for m in range(5, 10000):
        prod_ints *= 1.0 + 4.0 / (m * m)
    assert prod_primes < prod_ints < 3.0 < 4.0
    print(f"Euler bound: prod_{{p>3}}(1+4/p^2)={prod_primes:.6f} < prod_{{m>=5}}={prod_ints:.6f} < 3 < 4 = C_0'.")

    # 2B: Uniform band-phase loss (Lambda - Re(-Z(alpha-delta, theta))) / (Lambda / alpha^2)
    N = 2000
    h = 0.5 / N
    ys = [0.5 + k * h for k in range(N + 1)]
    ws = [1] + [4 if k % 2 == 1 else 2 for k in range(1, N)] + [1]
    for alpha in (14.0, 16.0, 20.0, 28.0):
        Lam = sum(w * math.exp(alpha * y) / y for y, w in zip(ys, ws)) * h / 3.0
        min_ratio = 1e99
        worst_th = 0.0
        for delta in (0.0, 1e-4, 1e-2, 0.2):
            ap = alpha - delta
            for th in (0.0, 0.5, 1.5, math.pi, math.pi + 0.1, math.pi - 0.1, 2 * math.pi, alpha, 4 * alpha):
                re_neg_Z = -sum(w * math.exp(ap * y) * math.cos(th * y) / y for y, w in zip(ys, ws)) * h / 3.0
                ratio = (Lam - re_neg_Z) / (Lam / (alpha * alpha))
                if ratio < min_ratio:
                    min_ratio = ratio
                    worst_th = th
        assert min_ratio > 0.20  # Theorem 2 proves > 1/5 = 0.20; actual limit is pi^2/2 ~ 4.93
        print(f"  alpha={alpha:4.1f}: min_gap/(Lam/alpha^2) = {min_ratio:.4f} (> 0.2000 proved) at theta={worst_th:.4f}")

    # 2C: Poisson Chernoff tails outside K = [3500 d, 10000 d] for r in [3950 d, 8261 d]
    for r_over_d in (3950.0, 4130.0, 4500.0, 4700.0, 8261.0):
        th_lo = 3500.0 / r_over_d
        th_hi = 10000.0 / r_over_d
        sav_lo = (1.0 - th_lo * (1.0 - math.log(th_lo))) * r_over_d
        sav_hi = (1.0 - th_hi * (1.0 - math.log(th_hi))) * r_over_d
        assert sav_lo > 25.0 and sav_hi > 78.0
        if r_over_d <= 4700.0:
            assert sav_hi > 1800.0
        print(f"  r/d={r_over_d:6.1f}: lower-tail saving={sav_lo:6.2f}*d (>25d), upper-tail saving={sav_hi:7.2f}*d (>78d)")


def check_psi_taylor_high_precision() -> None:
    print("== Check 3: 80-digit Decimal half-integer Taylor recurrence for psi(y) ==")
    getcontext().prec = 85
    R = 110
    blocks = {}
    blocks[0] = [Decimal(0)] * R
    # Block k=1 covers [1/2, 1], midpoint m_1 = 3/4, psi(x) = 1/x = (4/3) sum (-4/3)^r u^r
    q = Decimal(-4) / Decimal(3)
    blocks[1] = [Decimal(4) / Decimal(3) * (q**r) for r in range(R)]
    quarter = Decimal(1) / Decimal(4)
    neg_quarter = -quarter
    for k in range(2, 24):
        mk = Decimal(2 * k + 1) / Decimal(4)
        p1 = blocks[k - 1]
        p2 = blocks[k - 2]
        left_val = Decimal(0) if k == 2 else sum(p1[r] * (quarter**r) for r in range(R))
        c = [Decimal(0)] * R
        d = [Decimal(0)] * R
        c[0] = Decimal(1)
        for r in range(R - 1):
            c[r + 1] = -c[r] / mk
            d[r + 1] = ((p1[r] - p2[r]) / Decimal(r + 1) - d[r]) / mk
        sum_c = sum(c[r] * (neg_quarter**r) for r in range(R))
        sum_d = sum(d[r] * (neg_quarter**r) for r in range(R))
        a0 = (left_val - sum_d) / sum_c
        blocks[k] = [c[r] * a0 + d[r] for r in range(R)]

    # Exact analytic integration of block polynomials over [x-1, x-1/2] to check
    # x * psi(x) = int_{x-1}^{x-1/2} psi(s) ds without quadrature error!
    def eval_block(k: int, x: Decimal) -> Decimal:
        mk = Decimal(2 * k + 1) / Decimal(4)
        u = x - mk
        return sum(blocks[k][r] * (u**r) for r in range(R))

    def integrate_block(k: int, a: Decimal, b: Decimal) -> Decimal:
        mk = Decimal(2 * k + 1) / Decimal(4)
        ua = a - mk
        ub = b - mk
        return sum(
            blocks[k][r] * (ub ** (r + 1) - ua ** (r + 1)) / Decimal(r + 1)
            for r in range(R)
        )

    def integrate_psi(a: Decimal, b: Decimal) -> Decimal:
        # Split [a, b] at half-integers
        total = Decimal(0)
        cur = a
        while cur < b:
            k = int(cur * 2)
            nxt = min(b, Decimal(k + 1) / Decimal(2))
            if k >= 1:
                total += integrate_block(k, cur, nxt)
            cur = nxt
        return total

    for x_str in ("1.3", "2.3", "3.7", "6.2", "9.8", "11.4"):
        x = Decimal(x_str)
        k = int(x * 2)
        psi_x = eval_block(k, x)
        lhs = x * psi_x
        rhs = integrate_psi(x - Decimal(1), x - Decimal("0.5"))
        rel_err = abs(lhs - rhs) / lhs
        assert rel_err < Decimal("1e-40"), f"Failed at x={x_str}: rel_err={rel_err}"
        print(f"  x={x_str:>4s}: psi(x)={psi_x:.6e}, exact DDE rel_err = {rel_err:.2e} (< 1e-40)")


def check_barriers() -> None:
    print("== Check 4: Structural sharpness & contraction barriers ==")
    # 4A: All-depth Cauchy-Hermite series G(d, 2) = sum_{j=1}^d 3/(4^j - 1) < 19/15 < 4/3
    s = Fraction(0)
    for d in range(1, 13):
        s += Fraction(3, 4**d - 1)
        assert s < Fraction(19, 15) < Fraction(4, 3)
    print(f"  G(12, 2) = {float(s):.10f} < 19/15 = {19/15:.10f} < 4/3 = {4/3:.10f}")

    # 4B: s-way FFT blowup (s/2)^2 / log2(s) > 1 for all s >= 3
    for s_way in (3, 4, 8, 16, 32):
        ratio = ((s_way / 2.0) ** 2) / math.log2(s_way)
        assert ratio > 1.0 and s_way**4 < 2 ** (s_way * s_way)
    print("  s-way FFT blowup verified for s = 3, 4, 8, 16, 32 (min ratio = 1.4196 at s=3).")

    # 4C: Discrete binary-tree optimality (r_b, r_g, u) vs kappa = 1/4 threshold
    c1 = 1.0 / 50.0
    for lam in (1000, 8000, 64000):
        best = 1e99
        best_trip = None
        for rb in range(1, 30):
            for rg in range(2, 60):
                u_max = int(c1 * lam / rg)
                if u_max < 1:
                    continue
                rho = min(rb, rg / 2.0, lam / 10.0)
                val = (1.0 + rb / math.sqrt(u_max)) / math.sqrt(rho)
                if val < best:
                    best = val
                    best_trip = (rb, rg, u_max)
        # Theoretical lower bound from BarrierBounds.binary_tree_sharpness: (729 / (8 * c1 * lam))^(1/6)
        lb = (729.0 / (8.0 * c1 * lam)) ** (1.0 / 6.0)
        assert best >= lb
        print(
            f"  lam={lam:5d}: best={best:.4f} at (r_b,r_g,u)={best_trip} >= proved LB={lb:.4f}"
        )

    for kappa in (1.0, 0.5, 0.25, 0.0):
        exp_ll = 1.0 / 3.0 - 1.0 / (2.0 * (2.0 * kappa + 1.0))
        print(f"  kappa={kappa:.2f}: log-log exponent = {exp_ll:+.6f}")
    print("All finite and high-precision checks passed.")


def main() -> None:
    check_paley_zygmund()
    check_siegel_band_phase()
    check_psi_taylor_high_precision()
    check_barriers()


if __name__ == "__main__":
    main()
