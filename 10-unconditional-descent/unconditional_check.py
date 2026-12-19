"""Reproducible exact rational and numerical checks for Preprint X (10-unconditional-descent).

Python 3.10+, standard library only. Verifies:
1. All three classical unconditional (zero RH, zero GRH, zero LPP on Y_0 / Y_1) single-scale
   Twisted-Class split high/low schedules in exact Fraction arithmetic, enforcing all U14.1
   range guards (4*R_0 < 1, v_hi/kappa < 1, 4*R_1 < v_hi/kappa, (5*v_hi + 1)*R_1 < 1) and
   strict OneNorm Lemma B.3 lattice mesh (> 2.2) whenever Gaussian sampling is used:
   - Headline (Gaussian + strict B.3 + 28c + streamed Hensel): C = 6.29 (-55.4% vs. 14.1)
   - Pure Uniform-box (U14.1 windows, zero B.3 + 28c + stream): C = 7.29 (-48.3% vs. 14.1)
   - Non-streamed Uniform-box (U14.1 copy charges, zero B.3):   C = 8.72 (-38.2% vs. 14.1)
   plus the separate conditional extension assuming Cureton-Thorner (2610.00200v2):
   - Extension (Gaussian + strict B.3 + Cureton-Thorner):       C = 5.32 (-62.3% vs. 14.1)
2. Concrete finite tests of Landau-Page matching elimination, Schur-Gershgorin
   twisted-character second moment, principal-genus even pairing, and Twisted-Class Private Switch.
"""
from fractions import Fraction
import math


def verify_schedule(
    label: str, C: Fraction, A: Fraction, c: Fraction, kappa: Fraction,
    v_hi: Fraction, a_hi: Fraction, a_lo: Fraction, s_ex: Fraction,
    use_gaussian: bool, include_28c: bool, conservative_copy: bool = False,
) -> None:
    assert v_hi > 2 and kappa > v_hi and a_hi > v_hi and kappa > 2
    r_star = (1 + v_hi / (2 * kappa)) / (3 * A * c)
    v_bot = 2 + s_ex
    assert s_ex >= Fraction(101, 100) and 2 * s_ex * A > r_star
    R0 = Fraction(1, 2) / kappa
    R1 = v_hi / (2 * kappa * a_hi)
    assert 4 * R0 < 1 and 4 * R1 < v_hi / kappa
    sep = (5 * v_hi + 1) * R1
    assert sep < 1
    mesh = 1 + v_hi / kappa + v_bot * A * (c ** 2)
    if use_gaussian:
        assert mesh > Fraction(11, 5), f"OneNorm B.3 mesh failed: {float(mesh)}"
    eta_m = ((1 + v_hi / kappa) if use_gaussian else (3 + v_hi / kappa + 2 * v_hi / (kappa * a_hi))) / (c ** 3)
    lo_gap = (a_lo - v_bot) * A / c - eta_m
    assert lo_gap > 0
    p_hi = a_hi * c / 3
    p_lo = a_lo * c / 3
    mean_gap = (2 * v_bot - 1) * A - (p_lo + r_star)
    assert mean_gap > 0
    s = A + kappa * c / 3
    vA_hi = s + p_hi
    vraw_hi = vA_hi + r_star
    vraw_lo = s + p_lo + r_star
    cube_coord = (1 - s / C) ** 3 - Fraction(1, 2)
    theta_guard = v_hi / (2 * kappa) + Fraction(1, 10000)
    cube_alg = (1 - vA_hi / C) ** 3 - theta_guard
    assert cube_coord > 0 and cube_alg > 0
    probe = (28 * c) if include_28c else (c / 3)
    la = (3 * A) if conservative_copy else (2 * A)
    copy_lo = (vraw_lo + 2 * A) if conservative_copy else vraw_lo
    dmax = max(probe, la, copy_lo, vraw_hi)
    assert dmax < C
    save = 100.0 * (14.1 - float(C)) / 14.1
    print(f"   [{label}] C = {float(C):.2f} (-{save:4.1f}% vs 14.1):")
    print(f"     4R0={float(4*R0):.3f}<1, sep={float(sep):.4f}<1, mesh={float(mesh):.4f}, lo_gap={float(lo_gap):.4f}>0, mean_gap={float(mean_gap):.4f}>0, dir={float(dmax):.4f}<C")
    print(f"     s={float(s):.4f}, vA_hi={float(vA_hi):.4f}, cube_coord={float(cube_coord):+.6f}>0, cube_alg={float(cube_alg):+.6f}>0")


def legendre(a: int, p: int) -> int:
    a %= p
    if a == 0:
        return 0
    v = pow(a, (p - 1) // 2, p)
    return -1 if v == p - 1 else v


def is_sqfree(n: int) -> bool:
    d = 2
    while d * d <= n:
        if n % (d * d) == 0:
            return False
        d += 1
    return True


def sqfree_part(n: int) -> int:
    out = 1
    d = 2
    m = n
    while d * d <= m:
        c = 0
        while m % d == 0:
            m //= d
            c ^= 1
        if c:
            out *= d
        d += 1
    if m > 1:
        out *= m
    return out


def check_twisted_engine() -> None:
    # 1. Verify matching property on K_0 = odd sqfree k <= 200 coprime to 6*N, for fixed exceptional core m* = 15 (Wait: odd sqfree 35)
    p0, q0 = 101, 103
    N = p0 * q0
    K0 = [k for k in range(1, 201, 2) if k % 3 != 0 and math.gcd(k, N) == 1 and is_sqfree(k)]
    m_star = 35
    deg = {k: 0 for k in K0}
    for k1 in K0:
        for k2 in K0:
            if k1 != k2 and sqfree_part(k1 * k2) == m_star:
                deg[k1] += 1
    assert max(deg.values()) <= 1
    # Greedy independent set:
    rem = list(K0)
    indep = []
    while rem:
        x = rem.pop(0)
        indep.append(x)
        rem = [y for y in rem if sqfree_part(x * y) != m_star]
    assert 2 * len(indep) >= len(K0)

    # 2. Verify Schur-Gershgorin bound on a concrete prime window P_Z = primes in (500, 1000]
    def is_prime(n: int) -> bool:
        if n < 2:
            return False
        d = 2
        while d * d <= n:
            if n % d == 0:
                return False
            d += 1
        return True

    primes = [p for p in range(501, 1001, 2) if is_prime(p)]
    a_vec = [legendre(-12 * N, p) for p in primes]
    # Exact L^2 average over k in indep:
    sq_sum = 0
    for k in indep:
        s_k = sum(a_vec[i] * legendre(k, primes[i]) for i in range(len(primes)))
        sq_sum += s_k * s_k
    # Exact Schur row bound on G_{k1, k2} = sum_{p in P_Z} (k1*k2 / p):
    max_row = 0
    for k1 in indep:
        row_l1 = sum(abs(sum(legendre(k1 * k2, p) for p in primes)) for k2 in indep)
        if row_l1 > max_row:
            max_row = row_l1
    assert sq_sum <= max_row * len(primes)
    mean_rel_rms = math.sqrt(sq_sum / len(indep)) / len(primes)

    # 3. Verify Twisted-Class Private Switch in Z[sqrt(-3*k*N)] for k = 5, N = 101 * 103
    k_tw = 5
    u, v = p0, q0
    num = u + 3 * k_tw * v
    den = u - 3 * k_tw * v
    assert (num + den) % u == 0 and (num - den) % v == 0
    assert math.gcd(num, N) == 1 and math.gcd(den, N) == 1
    ratio = (num * pow(den, -1, N)) % N
    assert ratio % u == u - 1 and ratio % v == 1

    print("2. Twisted-Class One-Norm finite audit (Theorem 1):")
    print(f"   |K_0|={len(K0)}, max conflict deg={max(deg.values())} (<=1), |K_indep|={len(indep)} (>=|K_0|/2)")
    print(f"   Schur bound on (500,1000] ({len(primes)} primes): sum|S_k|^2={sq_sum} <= R*|P|={max_row*len(primes)}, rel RMS={mean_rel_rms:.4f}")
    print(f"   Private switch (k=5, N=101*103): (u+3kv)/(u-3kv) mod N = {ratio} -> -1 mod {u}, +1 mod {v}")


if __name__ == "__main__":
    print("1. Exact rational unconditional schedules (Theorem 2, zero RH, zero GRH):")
    verify_schedule(
        "Headline: Gaussian + strict B.3 + 28c + streamed",
        Fraction(629, 100), Fraction(110, 100), Fraction(22, 100), Fraction(26, 10),
        Fraction(401, 200), Fraction(45, 10), Fraction(42, 1), Fraction(625, 100),
        use_gaussian=True, include_28c=True, conservative_copy=False,
    )
    verify_schedule(
        "Pure Uniform-box (U14.1, zero B.3) + 28c + streamed",
        Fraction(729, 100), Fraction(122, 100), Fraction(26, 100), Fraction(32, 10),
        Fraction(401, 200), Fraction(55, 10), Fraction(50, 1), Fraction(101, 100),
        use_gaussian=False, include_28c=True, conservative_copy=False,
    )
    verify_schedule(
        "Ultra-conserv. Uniform + 28c + U14.1 copy (zero B.3)",
        Fraction(872, 100), Fraction(130, 100), Fraction(31, 100), Fraction(48, 10),
        Fraction(401, 200), Fraction(44, 10), Fraction(32, 1), Fraction(101, 100),
        use_gaussian=False, include_28c=True, conservative_copy=True,
    )
    print("   Separate conditional extension (assuming Cureton-Thorner 2610.00200v2):")
    verify_schedule(
        "Extension: Gaussian + strict B.3 + Cureton-Thorner",
        Fraction(532, 100), Fraction(64, 100), Fraction(44, 100), Fraction(31, 10),
        Fraction(401, 200), Fraction(38, 10), Fraction(18, 1), Fraction(255, 100),
        use_gaussian=True, include_28c=False, conservative_copy=False,
    )
    check_twisted_engine()
    print("ALL CHECKS PASSED.")
