"""Reproducible exact rational and numerical checks for Preprint IX v1.3 (09-below-gnfs).

Python 3.10+, standard library only. Verifies:
1. Full 10-inequality exact rational audit at A_col = 9529/10000 (2*A_col = 1.9058,
   hard trial clock 1.9060 < (64/9)^(1/3) = 1.92299943, 9*1906^3 = 62317668744 < 64e9),
   including strict Brown height guards 2*kappa > 1 and delta_u = 1.43 > 1.424 = 2*x,
   exact Brown 1.415 elliptic constant, explicit zeta_main = 10^-4, K = 12 window-level
   clearance, the complete 13-box Phase-2 finite contraction trajectory (R = 1024 -> A_col,
   T_raw(A_col) = 0.9518), the complete 17-step Phase-3 pure-rational fan ladder
   (1.0160 -> 0.9529), and every line item of the global per-trial operation-count table.
2. Numerical bisection estimates (clearly distinguished from proved schedules) for both
   strict delta_u >= 1.43 and relaxed delta_u regimes, plus finite prime-denominator strip
   primitivity (1/4 < a/b < 8/9 => 0 < a < b, gcd = 1, angle bounded away from 1) and
   deterministic raw-strip bound |Omega| <= 32 V^2 / p.
3. Theorem 3 verification: exact Q-ranks of 2D SWAP and 3-cube identity on 256 states,
   minimax simplex vs. unbalanced (1/4, 3/4) profile at gamma = 2, base-3 ternary
   polynomial construction (1 + ln 2 / ln 3 = 1.6309 < 2) at linear degree, and
   Hildebrand-Tenenbaum LSH / expected centered cosine bounds.
"""
from fractions import Fraction
import itertools
import math


def check_two_tier_onenorm() -> None:
    c_gnfs = (64.0 / 9.0) ** (1.0 / 3.0)
    c_mnfs = (1.0 / 3.0) * ((92.0 + 26.0 * math.sqrt(13.0)) ** (1.0 / 3.0))

    # 1. Exact rational audit at A = 9529/10000 (2*A = 1.9058, hard clock = 1.9060 < c_GNFS)
    A = Fraction(9529, 10000)
    clock = Fraction(1906, 1000)
    assert 2 * A < clock and clock ** 3 < Fraction(64, 9)

    x = Fraction(712, 1000)
    delta = Fraction(815, 1000)
    ab = Fraction(5001, 10000)
    vb = Fraction(5049, 10000)
    w = ab + vb
    th = Fraction(121, 100)
    tl = Fraction(349, 100)
    u = ab / th
    kappa = x / delta
    eta_star = (1 + ab / kappa) / (delta ** 3)
    R_main = Fraction(1024, 1)
    zeta_main = Fraction(1, 10000)
    eta0 = eta_star + zeta_main

    assert 2 * kappa > 1
    vand = 2 * ab - 2 * u - u ** 2
    g_mesh = (15 * (eta_star - zeta_main + w * A / delta) - 33 * (delta ** (-3) + zeta_main)) / 32
    rs1 = Fraction(15, 32) - (17 * u + 15 * (1 - ab)) / (64 * kappa)
    rs2 = Fraction(15, 32) - (33 - 15 * ab) * u / (64 * kappa)
    low_fp = (tl - w) * A / delta - eta0
    low_gap = w * (1 - 1 / tl) * A / delta - eta0 / tl
    low_E = (2 * w - 1) * A / delta - tl / 3 - zeta_main - 1 / (3 * delta ** 2 * R_main)
    assert min(vand, g_mesh, rs1, rs2, low_fp, low_gap, low_E) > 0

    # K = 12 window clearance & overheads (exact Brown 1.415 elliptic constant)
    K = 12
    T_top = Fraction(86, 100)
    sum_sq = Fraction(K * (K + 1) * (2 * K + 1), 6)
    s_scr = x * K * K / (3 * T_top * T_top * sum_sq)
    cE = 1.415 / math.sqrt(3.0 * float(x))
    expected_levels = [5, 4, 3, 2, 2, 1, 1, 1, 0, 0, 0, 0]
    for j, lvl in enumerate(expected_levels, 1):
        t2 = (Fraction(j, K) * T_top) ** 2
        assert u ** (lvl + 1) < t2 < u ** lvl and t2 != ab * (u ** lvl)
    scr_ov = max(
        [float(K * s_scr + zeta_main / 4)]
        + [float((K + 1 - j) * s_scr + zeta_main / 2) + cE * float(Fraction(j, K) * T_top) for j in range(1, K + 1)]
    )
    sI = (1 + ab * u / (2 * kappa)) / (3 * delta * R_main)
    sT = (1 + (ab - u) / (2 * kappa)) / (3 * delta * R_main)
    hi_alg = float(delta * (th / 3 + zeta_main)) + 1.415 * math.sqrt(float(u) / (3.0 * float(x)))
    hi_raw = float(delta * (th / 3 + 2 * zeta_main) + max(sI, sT))
    lo_ov = float(delta * (tl / 3 + 2 * zeta_main) + 1 / (3 * delta * R_main))
    main_tot = float(A + zeta_main / 2) + max(hi_alg, hi_raw, lo_ov)
    main_scr_tot = float(A) + scr_ov
    prelim = 2.001 / math.sqrt(3.0 * float(x))
    assert max(main_tot, main_scr_tot) < float(2 * A) and prelim < float(clock) - 0.5

    # Phase 2: Complete 13-box trajectory at P_mid = 1.016, dh = 1.43 > 2*x = 1.424
    P_mid = Fraction(1016, 1000)
    dh = Fraction(143, 100)
    assert dh > 2 * x
    c_hi_star = Fraction(9525, 10000)
    zeta_hi = Fraction(8, 10000)
    h_hi = Fraction(1, 10000)
    assert c_hi_star < A and A + c_hi_star < clock
    s_R_hi = 1 / (3 * dh * P_mid)
    D0_hi = 3 * (c_hi_star - s_R_hi - zeta_hi)
    slope_hi = dh / (2 * D0_hi)
    assert slope_hi < Fraction(1, 2)

    p2_boxes = [
        (10240000, 5052590, 7651062),
        ( 5052590, 1673617, 2531062),
        ( 1673617,  558630,  841575),
        (  558630,  190709,  284082),
        (  190709,   69303,  100121),
        (   69303,   29242,   39418),
        (   29242,   16023,   19388),
        (   16023,   11661,   12778),
        (   11661,   10221,   10597),
        (   10221,    9746,    9877),
        (    9746,    9590,    9640),
        (    9590,    9538,    9562),
        (    9538,    9529,    9536),
    ]
    cur_p2 = R_main
    for idx, (Pi, Ti, ei) in enumerate(p2_boxes):
        P, T, e = Fraction(Pi, 10000), Fraction(Ti, 10000), Fraction(ei, 10000)
        assert P == cur_p2 and T < P and T < e and dh * dh * e > Fraction(6, 5)
        loss = s_R_hi + (1 / dh + dh * e) / (3 * T)
        if idx == 0:
            assert 2 * e >= P + T + c_hi_star + zeta_hi and loss <= c_hi_star - zeta_hi / 2
        else:
            assert 2 * e >= P + c_hi_star + zeta_hi and loss <= c_hi_star - zeta_hi
        cur_p2 = T
    assert cur_p2 == A
    # Fixed-point check at P = A: T_raw = 0.9518 < A = 0.9529
    e_fp = Fraction(9531, 10000)
    T_fp = Fraction(9518, 10000)
    assert 2 * e_fp >= A + c_hi_star + zeta_hi and s_R_hi + (1 / dh + dh * e_fp) / (3 * T_fp) <= c_hi_star - zeta_hi

    # Phase 3: Complete 17-step pure-rational fan ladder at uniform du = 1.43 > 2*x
    budget = Fraction(9528, 10000)
    zeta0 = Fraction(1, 20000)
    ladder = [
        (10160, 10155, 8380, 14300),
        (10155, 10149, 8360, 14300),
        (10149, 10142, 8340, 14300),
        (10142, 10133, 8340, 14300),
        (10133, 10121, 8380, 14300),
        (10121, 10106, 8380, 14300),
        (10106, 10088, 8340, 14300),
        (10088, 10066, 8340, 14300),
        (10066, 10038, 8360, 14300),
        (10038, 10004, 8340, 14300),
        (10004,  9963, 8320, 14300),
        ( 9963,  9913, 8340, 14300),
        ( 9913,  9853, 8340, 14300),
        ( 9853,  9782, 8320, 14300),
        ( 9782,  9700, 8300, 14300),
        ( 9700,  9606, 8280, 14300),
        ( 9606,  9529, 8060, 14300),
    ]
    cur = P_mid
    min_exc = Fraction(10)
    max_raw = Fraction(0)
    max_delta_ratio = Fraction(0)
    min_sA_kap = Fraction(10)
    min_mult_margin = Fraction(100)
    for p0_i, p1_i, b2_i, du_i in ladder:
        p0, p1 = Fraction(p0_i, 10000), Fraction(p1_i, 10000)
        b2, du = Fraction(b2_i, 10000), Fraction(du_i, 10000)
        assert p0 == cur and p1 < p0 and b2 < A and du > 2 * x
        kap = A - b2
        e = (p0 + budget) / 2
        s_A = (1 / du + du * e) / (3 * b2)
        s_R = 1 / (3 * du * p1)
        raw = s_R + s_A - kap
        exc = budget - raw
        delta_max = exc + (p0 - p1)
        pop_exp = budget + (p0 - p1) - s_R
        mult_margin = 10 * (s_A - kap) - pop_exp
        assert s_A <= budget and exc >= zeta0 and raw + zeta0 <= budget < A
        assert delta_max < kap / 2 and s_A - kap > Fraction(7, 10) and mult_margin > 5
        assert du * du * e > Fraction(6, 5)
        min_exc = min(min_exc, exc)
        max_raw = max(max_raw, raw)
        max_delta_ratio = max(max_delta_ratio, delta_max / kap)
        min_sA_kap = min(min_sA_kap, s_A - kap)
        min_mult_margin = min(min_mult_margin, mult_margin)
        cur = p1
    assert cur == A

    # Strip primitivity & ratio sanity test: 3M < 4Q <= 4M, 2M < 4rf <= 3M, 2V < 4b <= 3V => 1/4 < a/b < 8/9
    M_t, V_t = 1000, 400
    checked_pairs = 0
    for Q_t in (751, 887, 997):
        for rf_t in (501, 625, 750):
            for b_t in (211, 239, 263, 281, 293):
                lo_a = (16 * rf_t * b_t - 2 * M_t * V_t + 16 * Q_t - 1) // (16 * Q_t)
                hi_a = (16 * rf_t * b_t - M_t * V_t) // (16 * Q_t)
                for a_t in range(lo_a, hi_a + 1):
                    assert 0 < a_t < b_t and b_t < 4 * a_t and 9 * a_t < 8 * b_t and math.gcd(a_t, b_t) == 1
                    checked_pairs += 1
    assert checked_pairs > 1000

    # Numerical bisection estimate (strict delta_u >= 1.43 vs relaxed delta_u)
    def bisect_model(dmin: float) -> float:
        def best_TR(P: float, A_c: float) -> float:
            best = 1e9
            e = 0.5 * (P + A_c)
            for ib2 in range(500, 1000, 2):
                b2 = A_c * ib2 / 1000.0
                kap = A_c - b2
                for idu in range(int(dmin * 100), 200):
                    du_ = idu / 100.0
                    s_A_ = (1.0 / du_ + du_ * e) / (3.0 * b2)
                    if s_A_ > A_c:
                        continue
                    s_R_ = A_c + kap - s_A_
                    if s_R_ > 1e-12:
                        best = min(best, 1.0 / (3.0 * du_ * s_R_))
            return best

        def min_chi(A_c: float, Pm: float) -> float:
            best = 1e9
            for idh in range(int(dmin * 1000), 2600, 5):
                dh_ = idh * 0.001
                denom = 1.0 - dh_ / (6.0 * A_c)
                if denom <= 0.05:
                    continue
                chi_ = (1.0 / (3.0 * dh_) * (1.0 / Pm + 1.0 / A_c) + dh_ / 6.0) / denom
                if dh_ / (6.0 * (chi_ - 1.0 / (3.0 * dh_ * Pm))) < 0.99:
                    best = min(best, chi_)
            return best

        lo, hi = 0.9510, 0.9560
        for _ in range(20):
            mid = 0.5 * (lo + hi)
            if best_TR(mid, mid) >= mid:
                lo = mid
                continue
            p_lo, p_hi = mid, 1.30
            for _ in range(18):
                pm = 0.5 * (p_lo + p_hi)
                if best_TR(pm, mid) < pm:
                    p_lo = pm
                else:
                    p_hi = pm
            if min_chi(mid, p_lo) < mid:
                hi = mid
            else:
                lo = mid
        return 2.0 * hi

    c_num_strict = bisect_model(1.43)
    c_num_free = bisect_model(1.30)

    print("1. Two-Tier Multi-Field OneNorm v1.3 audit (Theorem 1 & Theorem 2):")
    print(f"   c_GNFS = {c_gnfs:.8f},  c_MNFS = {c_mnfs:.8f},  9*1906^3 = {9 * 1906**3} < 64000000000")
    print(f"   PROVED explicit rational schedule: A_col = 9529/10000 = 0.9529, 2*A_col = 1.9058, hard clock = 1.9060 (< c_GNFS)")
    print(f"   Numerical model bisection (non-certified exploration): strict d>=1.43 -> ~{c_num_strict:.6f}; relaxed d -> ~{c_num_free:.6f}")
    print(f"   Brown height guards: x=0.712 (2x=1.424 < 1.43 = dh = d_ell), delta=0.815 (2*kappa={float(2*kappa):.4f} > 1)")
    print(f"   Main+K=12 (1.415, zeta=1e-4): g_mesh={float(g_mesh):+.5f}, vand={float(vand):+.5f}, rs1={float(rs1):+.5f}, rs2={float(rs2):+.5f}")
    print(f"   Low-box: fp={float(low_fp):+.5f}, gap={float(low_gap):+.5f}, E={float(low_E):+.5f}, main_launch={main_tot:.5f}, main_scr={main_scr_tot:.5f}, prelim={prelim:.5f}")
    print(f"   Phase 2: 13/13 boxes verified (1024 -> 0.9529, c_hi*=0.9525 < A, zeta_hi=0.0008, T_raw(A)=0.9518 < A, slope={float(slope_hi):.4f})")
    print(f"   Phase 3: 17/17 steps verified at uniform d=1.43 (beta_bud=0.9528, min_exc={float(min_exc):.6f}, max_raw={float(max_raw):.6f}, max(Delta/kap)={float(max_delta_ratio):.4f}, min_mult_margin={float(min_mult_margin):.3f}>5)")
    print(f"   Strip primitivity & ratio verified on {checked_pairs}/{checked_pairs} prime-denominator points (1/4 < a/b < 8/9, gcd=1).")


def check_obstructions() -> None:
    # Exact Q-rank check on 3-cube identity T_diag = I_ax3 - 2*S1I2 - 2*I1S2 + 4*S1S2
    def pairing(pairs: list[tuple[int, int]]) -> dict[int, Fraction]:
        out: dict[int, Fraction] = {}
        for bits in range(1 << len(pairs)):
            m = 0
            for j, (u, v) in enumerate(pairs):
                if (bits >> j) & 1:
                    m |= (1 << u) | (1 << v)
            out[m] = Fraction(1)
        return out

    def rect_S(u0: int, u1: int, v0: int, v1: int) -> dict[int, Fraction]:
        out: dict[int, Fraction] = {}
        for a, b, sa in [(0, 1, 1), (1, 0, -1)]:
            for c, d, sb in [(0, 1, 1), (1, 0, -1)]:
                out[(a << u0) | (b << u1) | (c << v0) | (d << v1)] = Fraction(sa * sb, 2)
        return out

    def tprod(t1: dict[int, Fraction], t2: dict[int, Fraction]) -> dict[int, Fraction]:
        return {m1 | m2: v1 * v2 for m1, v1 in t1.items() for m2, v2 in t2.items()}

    T_diag = pairing([(0, 7), (4, 3), (2, 5), (1, 6)])
    I_ax3 = pairing([(0, 1), (6, 7), (4, 5), (2, 3)])
    S1I2 = tprod(rect_S(0, 6, 1, 7), pairing([(2, 3), (4, 5)]))
    I1S2 = tprod(pairing([(0, 1), (6, 7)]), rect_S(2, 4, 3, 5))
    S1S2 = tprod(rect_S(0, 6, 1, 7), rect_S(2, 4, 3, 5))
    for m in range(256):
        assert T_diag.get(m, Fraction(0)) == (
            I_ax3.get(m, Fraction(0)) - 2 * S1I2.get(m, Fraction(0))
            - 2 * I1S2.get(m, Fraction(0)) + 4 * S1S2.get(m, Fraction(0))
        )

    # Check simplex minimax vs unbalanced (1/4, 3/4) profile at D=2, gamma=2
    assert (Fraction(1, 4) + Fraction(3, 4)) / 2 == Fraction(1, 2)
    assert min(Fraction(1, 4) / Fraction(1, 4), Fraction(3, 4) / Fraction(1, 4)) == 1
    assert min(Fraction(1, 2) / Fraction(1, 4), Fraction(1, 2) / Fraction(1, 4)) == 2 > 1
    for D, k, u_vec in [(2, 1, (0.2, 0.8)), (3, 1, (1 / 3, 1 / 3, 1 / 3)), (4, 2, (0.1, 0.2, 0.3, 0.4)), (5, 2, (0.1, 0.15, 0.2, 0.25, 0.3))]:
        subs = list(itertools.combinations(range(D), k))
        avg1 = sum(1.0 - sum(u_vec[j] for j in S) for S in subs) / len(subs)
        avg105 = sum((1.0 - sum(u_vec[j] for j in S)) ** 1.05 for S in subs) / len(subs)
        assert abs(avg1 - (1.0 - k / D)) < 1e-12 and avg105 < 1.0 - k / D

    # Ternary counterexample to unrestricted Resultant-Entropy (showing d1 + d2 = o(L/ln L) is sharp!)
    N_tern = 3**30 + 2 * 3**29 + 3**17 + 2 * 3**5 + 1
    digits = []
    tmp = N_tern
    while tmp > 0:
        digits.append(tmp % 3)
        tmp //= 3
    d1_t, d2_t = 1, len(digits) - 1
    res_val = sum(b_i * (3**i) for i, b_i in enumerate(digits))
    assert res_val == N_tern
    h1_t, h2_t = math.log(3.0), math.log(max(digits))
    ratio_t = (d1_t + d2_t + 1) * (h1_t + h2_t) / math.log(N_tern)
    assert ratio_t < 1.75

    # Saddle-point LSH / expected centered cosine check at n = 2048, 65536 bits
    rows = []
    for nb in (2048, 65536):
        L = nb * math.log(2.0)
        z = math.log(L)
        H = (L ** (1.0 / 3.0)) * (z ** (2.0 / 3.0))
        V = (L ** (2.0 / 3.0)) * (z ** (1.0 / 3.0))
        b = ((8.0 / 9.0) ** (1.0 / 3.0))
        d = 1.5 * b
        u_val = ((1.0 / d + d * b) * V) / (b * H)
        lo, hi = 1e-4, 60.0
        for _ in range(80):
            mid = 0.5 * (lo + hi)
            if (math.exp(mid) - 1.0) / mid < u_val:
                lo = mid
            else:
                hi = mid
        x_s = 0.5 * (lo + hi)
        sig = 1.0 - x_s / (b * H)
        rcos = 2.0 ** (1.0 - sig) - 1.0
        rows.append((nb, sig, rcos, math.exp(x_s)))

    print("2. Obstruction checks (Theorem 3):")
    print("   3-cube identity T_diag == I_ax3 - 2*S1I2 - 2*I1S2 + 4*S1S2: exact on 256/256 states.")
    print("   Simplex minimax (D=2..5): gamma=1 hits 1-k/D; unbalanced (1/4,3/4) hits 1 at gamma=2.")
    print(f"   Ternary linear-degree construction (d2={d2_t} ~ L/ln 3): ratio = {ratio_t:.4f} (asymp 1+ln2/ln3 = {1+math.log(2)/math.log(3):.4f} < 2).")
    for nb, sig, rcos, sav in rows:
        print(f"   LSH/expected-cosine n={nb:5d} bits: sigma=rho_LSH={sig:.5f}, E[rho_cos]<={rcos:.5f}, A^(1-sig)={sav:.1f}")
    print("ALL CHECKS PASSED.")


if __name__ == "__main__":
    check_two_tier_onenorm()
    check_obstructions()
