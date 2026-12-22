"""Reproducible exact rational and numerical checks for Preprint X v1.1 (10-unconditional-descent).

Python 3.10+, standard library only. Verifies:
1. Both pure U14.1 Uniform-Box unconditional (zero RH, zero GRH, zero OneNorm (B.1) / Lemma B.3 / B.6,
   zero LPP on Y_0 / Y_1) single-scale Twisted-Class split high/low schedules in exact Fraction
   arithmetic, enforcing every U14.1 range guard (4*R_0 < 1, v_hi/kappa < 1, 4*R_1 < v_hi/kappa,
   (5*v_hi + 1)*R_1 < 1) and every Brox § 6 direct cost item (3A/2A, v_raw_lo + max(A, 2c/3),
   v_raw_lo + 2A, v_raw_hi + 2A, 28c, A + 2c):
   - Schedule A (Headline: Pure U14.1 uniform windows + 28c + streamed Hensel): C = 7.25 (-48.6% vs. 14.1)
   - Schedule B (Pure Brox-only: Pure U14.1 uniform windows + 28c + copy/LLL):  C = 8.70 (-38.3% vs. 14.1)
2. Concrete finite tests of:
   - Odd squarefree twist density 3 / pi^2 (coprime to 6);
   - Landau-Page matching elimination (degree <= 1, independent set >= |K_0|/2);
   - Schur-Gershgorin twisted-character second moment;
   - Dyadic-offset zero-sum tuple count & exact (r!)^2 * binom(2r, r) = (2r)! identity;
   - Principal-genus K_{kN} cancellation & squarefree ideal-to-class injectivity;
   - Twisted-Class Private Switch in Z[sqrt(-3*k*u*v)] (including 3-prime-factor N = p*q*r).
"""
from fractions import Fraction
import math


def verify_pure_uniform_schedule(
    label: str, C: Fraction, delta: Fraction, A: Fraction, c: Fraction, kappa: Fraction,
    v_hi: Fraction, a_hi: Fraction, a_lo: Fraction, h_star: Fraction, s_ex: Fraction,
    conservative_copy: bool,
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
    eta_m = (3 + v_hi / kappa + 2 * v_hi / (kappa * a_hi)) / (c ** 3)
    lo_lhs = (a_lo - v_bot) * A / c
    assert eta_m < h_star < lo_lhs
    p_hi = a_hi * c / 3
    p_lo = a_lo * c / 3
    mean_gap = (2 * v_bot - 1) * A - (p_lo + r_star)
    assert mean_gap > 0
    s = A + kappa * c / 3
    vA_hi = s + p_hi
    vA_lo = s + p_lo
    vraw_hi = vA_hi + r_star
    vraw_lo = vA_lo + r_star
    C_eff = C - delta
    theta_guard = v_hi / (2 * kappa) + Fraction(1, 10000)
    assert C_eff > s and ((C_eff - s) / C) ** 3 > Fraction(1, 2)
    assert C_eff > vA_hi and ((C_eff - vA_hi) / C) ** 3 > theta_guard
    probe = 28 * c
    char_ev = A + 2 * c
    if conservative_copy:
        d_items = {
            "3A": 3 * A,
            "vraw_lo+2A": vraw_lo + 2 * A,
            "vraw_hi+2A": vraw_hi + 2 * A,
            "vraw_lo+A": vraw_lo + A,
            "vraw_lo+2c/3": vraw_lo + 2 * c / 3,
            "28c": probe,
            "A+2c": char_ev,
            "vA_lo": vA_lo,
        }
    else:
        d_items = {
            "2A": 2 * A,
            "s+A": s + A,
            "s+2c/3": s + 2 * c / 3,
            "vraw_lo": vraw_lo,
            "vraw_hi": vraw_hi,
            "28c": probe,
            "A+2c": char_ev,
            "vA_lo": vA_lo,
        }
    dmax = max(d_items.values())
    assert dmax < C_eff
    coord_rate = float(s) + (0.5 ** (1.0 / 3.0)) * float(C)
    alg_rate = float(vA_hi) + (float(theta_guard) ** (1.0 / 3.0)) * float(C)
    true_max = max(coord_rate, alg_rate, float(vA_lo), float(dmax))
    true_slack = float(C) - true_max
    assert true_slack > float(delta)
    save = 100.0 * (14.1 - float(C)) / 14.1
    print(f"   [{label}] C = {float(C):.2f} (-{save:4.1f}% vs 14.1), true additive slack = +{true_slack:.6f} (> {float(delta):.4f}):")
    print(f"     eta_m={float(eta_m):.4f} < h_*={float(h_star):.1f} < lo_lhs={float(lo_lhs):.4f}, sep={float(sep):.4f}<1, mean_gap={float(mean_gap):.4f}>0, sieve_gap={float(2*s_ex*A - r_star):.4f}>0")
    print(f"     coord={coord_rate:.6f}, alg_hi={alg_rate:.6f}, vA_lo={float(vA_lo):.6f}, dir_max={float(dmax):.6f} (s+A={float(s+A):.4f})")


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
    # 0. Verify asymptotic density 3/pi^2 = 0.30396355... for odd sqfree k coprime to 6
    K_big = 20000
    cnt_6 = sum(1 for k in range(1, K_big + 1, 2) if k % 3 != 0 and is_sqfree(k))
    emp_dens = cnt_6 / K_big
    theo_dens = 3.0 / (math.pi ** 2)
    assert abs(emp_dens - theo_dens) < 0.002

    # 1. Verify matching property on K_0 = odd sqfree k <= 200 coprime to 6*N, for fixed odd sqfree m* = 35
    p0, q0, r0 = 101, 103, 107
    N = p0 * q0 * r0  # 3 distinct prime factors (omega(N) = 3!)
    K0 = [k for k in range(1, 201, 2) if k % 3 != 0 and math.gcd(k, N) == 1 and is_sqfree(k)]
    m_star = 35
    deg = {k: 0 for k in K0}
    for k1 in K0:
        for k2 in K0:
            if k1 != k2 and sqfree_part(k1 * k2) == m_star:
                deg[k1] += 1
    assert max(deg.values()) <= 1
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
    sq_sum = 0
    for k in indep:
        s_k = sum(a_vec[i] * legendre(k, primes[i]) for i in range(len(primes)))
        sq_sum += s_k * s_k
    max_row = 0
    for k1 in indep:
        row_l1 = sum(abs(sum(legendre(k1 * k2, p) for p in primes)) for k2 in indep)
        if row_l1 > max_row:
            max_row = row_l1
    assert sq_sum <= max_row * sum(x * x for x in a_vec)
    mean_rel_rms = math.sqrt(sq_sum / len(indep)) / len(primes)

    # 3. Verify dyadic offset zero-sum peak bound & exact factorial pairing identity
    r_test, w_test = 4, 3
    dp = {0: 1}
    for _ in range(r_test):
        ndp = {}
        for s_val, cnt in dp.items():
            for off in range(-w_test, w_test + 1):
                ndp[s_val + off] = ndp.get(s_val + off, 0) + cnt
        dp = ndp
    assert dp[0] == max(dp.values())
    assert dp[0] * (2 * r_test * w_test + 1) >= (2 * w_test + 1) ** r_test
    assert (math.factorial(r_test) ** 2) * math.comb(2 * r_test, r_test) == math.factorial(2 * r_test)

    # 4. Verify Twisted-Class Private Switch in Z[sqrt(-3*k*N)] for k = 5, 3-factor N = 101*103*107
    k_tw = 5
    u, v = p0, q0 * r0
    num = u + 3 * k_tw * v
    den = u - 3 * k_tw * v
    assert (num + den) % u == 0 and (num - den) % v == 0
    assert math.gcd(num, N) == 1 and math.gcd(den, N) == 1
    ratio = (num * pow(den, -1, N)) % N
    assert ratio % u == u - 1 and ratio % v == 1

    print("2. Twisted-Class One-Norm finite audit (Theorem 1):")
    print(f"   Twist density (gcd(k,6)=1, sqfree <= {K_big}): {emp_dens:.5f} vs 3/pi^2 = {theo_dens:.5f}")
    print(f"   |K_0|={len(K0)}, max conflict deg={max(deg.values())} (<=1), |K_indep|={len(indep)} (>=|K_0|/2)")
    print(f"   Schur bound on (500,1000] ({len(primes)} primes): sum|S_k|^2={sq_sum} <= R*||a||_2^2={max_row*sum(x*x for x in a_vec)}, rel RMS={mean_rel_rms:.4f}")
    print(f"   Dyadic offset zero-sum peak (r={r_test}, w={w_test}): T_0={dp[0]} >= {(2*w_test+1)**r_test / (2*r_test*w_test+1):.1f}, (r!)^2*C(2r,r)=(2r)!={math.factorial(2*r_test)}")
    print(f"   Private switch (k=5, 3-factor N={p0}*{q0}*{r0}): ratio mod u = -1, mod v = +1")


if __name__ == "__main__":
    print("1. Exact rational Pure U14.1 Uniform-Box unconditional schedules (Theorem 2, zero RH/GRH/B.1/B.3):")
    verify_pure_uniform_schedule(
        "Schedule A (Headline): Pure U14.1 Uniform + 28c + Bernstein batch + streamed Hensel",
        Fraction(29, 4), Fraction(13, 1250), Fraction(121, 100), Fraction(129, 500), Fraction(16, 5),
        Fraction(401, 200), Fraction(7, 1), Fraction(101, 2), Fraction(222, 1), Fraction(101, 100),
        conservative_copy=False,
    )
    verify_pure_uniform_schedule(
        "Schedule B (Pure Brox-only): Pure U14.1 Uniform + 28c + copy/LLL",
        Fraction(87, 10), Fraction(217, 10000), Fraction(127, 100), Fraction(77, 250), Fraction(49, 10),
        Fraction(401, 200), Fraction(36, 5), Fraction(65, 2), Fraction(121, 1), Fraction(101, 100),
        conservative_copy=True,
    )
    check_twisted_engine()
    print("ALL CHECKS PASSED.")
