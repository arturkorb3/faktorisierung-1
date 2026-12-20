"""Reproducible end-to-end finite checks for Preprint VI (06-quadratic-sieve).

Python 3.10+, standard library only. Deterministic, no network calls.
Verifies:
  1. Three-class root-kernel signature (dim ker E, dim ker E_tilde, Delta_N,
     single-prime witnesses) on primes, (1,1)-semiprimes, and Blum semiprimes.
  2. Symmetric sieve public decoding of c_p, pseudo-squares, and Cl(-4N)^2
     principal-genus primes on Blum semiprimes, plus sqrt(-1) mod P on primes.
  3. One-row word repair (Theorem 4a / QS-4) AND sieve-internal pseudo-square
     multiplier flip (Theorem 4b / Q-3b) on three real saturated failed Blum
     tables, plus algebraic zero-hit verification on the neighbor prime 36097.
  4. Threshold constants of Theorem 1 (sqrt(2/3), 1, 5/(2 sqrt 6), 3/(2 sqrt 2))
     and Gauss-Redei parity checks.
  5. Scope counterexamples for MPQS parities, fixed-width repair, and the
     distinction between the canonical prime sign vector and other solutions.
"""

import math


def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def jacobi(a: int, n: int) -> int:
    assert n > 0 and n % 2 == 1
    a %= n
    res = 1
    while a != 0:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                res = -res
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3:
            res = -res
        a %= n
    return res if n == 1 else 0


def factor_over_base(val: int, primes: list[int]) -> list[int] | None:
    if val <= 0:
        return None
    exps = [0] * len(primes)
    rem = val
    for idx, r in enumerate(primes):
        while rem % r == 0:
            rem //= r
            exps[idx] += 1
    return exps if rem == 1 else None


def gf2_rank(rows: list[int]) -> int:
    basis: dict[int, int] = {}
    for row in rows:
        v = row
        while v:
            b = v.bit_length() - 1
            if b in basis:
                v ^= basis[b]
            else:
                basis[b] = v
                break
    return len(basis)


def gf2_solve(rows: list[int], rhs: list[int], ncols: int) -> list[int] | None:
    """Solve E x = rhs over GF(2) where rows[i] has bit j = E[i, j]."""
    pivots: dict[int, tuple[int, int]] = {}
    for r, b in zip(rows, rhs):
        v, y = r, b & 1
        while v:
            col = v.bit_length() - 1
            if col in pivots:
                pv, py = pivots[col]
                v ^= pv
                y ^= py
            else:
                pivots[col] = (v, y)
                break
        if v == 0 and y == 1:
            return None
    x = [0] * ncols
    for col in sorted(pivots.keys()):
        pv, py = pivots[col]
        val = py
        rem = pv ^ (1 << col)
        while rem:
            j = rem.bit_length() - 1
            val ^= x[j]
            rem ^= 1 << j
        x[col] = val
    return x


def gf2_left_kernel_basis(rows: list[int]) -> list[int]:
    """Return bitmasks of row subsets summing to 0 over GF(2)."""
    pivots: dict[int, tuple[int, int]] = {}
    ker: list[int] = []
    for idx, r in enumerate(rows):
        v = r
        comb = 1 << idx
        while v:
            col = v.bit_length() - 1
            if col in pivots:
                pv, pc = pivots[col]
                v ^= pv
                comb ^= pc
            else:
                pivots[col] = (v, comb)
                break
        if v == 0:
            ker.append(comb)
    return ker


def collect_even_rows(N: int, B: int, window: int, sign: int = 1):
    """Collect even x > sqrt(N) (sign=+1) or x < sqrt(N) (sign=-1) with |x^2-N| B-smooth."""
    primes = [r for r in range(3, B + 1) if is_prime(r) and jacobi(N, r) == 1]
    s = math.isqrt(N)
    rows = []
    if sign == 1:
        x = s + 1
        if x % 2 == 1:
            x += 1
        end = s + window
        while x <= end:
            if math.gcd(x, N) == 1:
                z = x * x - N
                exps = factor_over_base(z, primes)
                if exps is not None:
                    rows.append((x, z, exps))
            x += 2
    else:
        x = s
        if x % 2 == 1:
            x -= 1
        low = max(2, s - window)
        while x >= low:
            if math.gcd(x, N) == 1:
                z = N - x * x
                exps = factor_over_base(z, primes)
                if exps is not None:
                    rows.append((x, z, exps))
            x -= 2
    return primes, rows


def check_three_class_signature() -> None:
    print("== Check 1: Three-class root-kernel signature (Theorem 2 / QS-1 & PB-2) ==")
    cases = [
        ("Prime 1 mod 8", 1000033, 80, 6000, 0, 1, 0),
        ("Prime 5 mod 8", 1000037, 80, 6000, 0, 2, 0),
        ("Blum 1019*1031", 1019 * 1031, 80, 6000, 1, 1, 1),
        ("Semiprime (1,1) 1009*1033", 1009 * 1033, 80, 6000, 1, 2, 0),
    ]
    for label, N, B, win, exp_kE, exp_kEt, exp_delta in cases:
        primes, rows = collect_even_rows(N, B, win, sign=1)
        active = [j for j in range(len(primes)) if any(e[j] % 2 == 1 for _, _, e in rows)]
        act_primes = [primes[j] for j in active]
        # Use active primes and retain both branch columns of each split prime.
        E_rows = []
        y_bits = []
        # Map active primes into split columns
        split_cols = []
        col_map = {}
        for j, r in enumerate(act_primes):
            if r % 4 == 1:
                col_map[(j, 0)] = len(split_cols)
                split_cols.append((r, 0))
            else:
                col_map[(j, 1)] = len(split_cols)
                split_cols.append((r, 1))
                col_map[(j, -1)] = len(split_cols)
                split_cols.append((r, -1))
        Et_rows = []
        for x, z, exps in rows:
            rmask = 0
            tmask = 0
            for idx_a, orig_j in enumerate(active):
                bit = exps[orig_j] & 1
                if bit:
                    rmask |= 1 << idx_a
                    r = act_primes[idx_a]
                    if r % 4 == 1:
                        tmask |= 1 << col_map[(idx_a, 0)]
                    else:
                        sgn = jacobi(x, r)
                        tmask |= 1 << col_map[(idx_a, sgn)]
            E_rows.append(rmask)
            Et_rows.append(tmask)
            y_bits.append(1 if jacobi(x, N) == -1 else 0)
        rk_E = gf2_rank(E_rows)
        rk_Et = gf2_rank(Et_rows)
        dim_ker_E = len(act_primes) - rk_E
        dim_ker_Et = len(split_cols) - rk_Et
        sol = gf2_solve(E_rows, y_bits, len(act_primes))
        delta = 0 if sol is not None else 1
        # Verify single-prime witnesses e_(l,+) + e_(l,-) in row space of E_tilde
        nonzero_cols = {c for c in range(len(split_cols)) if any((m >> c) & 1 for m in Et_rows)}
        p3_both = [
            j for j, r in enumerate(act_primes)
            if r % 4 == 3 and col_map[(j, 1)] in nonzero_cols and col_map[(j, -1)] in nonzero_cols
        ]
        witnesses = 0
        for j in p3_both:
            pair_vec = (1 << col_map[(j, 1)]) | (1 << col_map[(j, -1)])
            if gf2_rank(Et_rows + [pair_vec]) == rk_Et:
                witnesses += 1
        assert dim_ker_E == exp_kE and dim_ker_Et == exp_kEt and delta == exp_delta
        if exp_delta == 1:
            assert witnesses == len(p3_both) and witnesses > 0
        else:
            assert witnesses == 0
        print(
            f"  {label:26s}: rows={len(rows):2d}, dim_kerE={dim_ker_E}, dim_kerEt={dim_ker_Et}, "
            f"Delta={delta}, witnesses={witnesses}/{len(p3_both)}, zero branches={len(split_cols)-len(nonzero_cols)}"
        )


def check_symmetric_decoder() -> None:
    print("== Check 2: Symmetric sieve public genus/pseudo-square decoder (Theorem 3) ==")
    for p, q in ((151, 239), (179, 239), (163, 271)):
        N = p * q
        primes, pos_rows = collect_even_rows(N, 70, 2000, sign=1)
        _, neg_rows = collect_even_rows(N, 70, 2000, sign=-1)
        all_rows = pos_rows + neg_rows
        masks = []
        rhs = []
        for idx, (_, _, exps) in enumerate(all_rows):
            masks.append(sum((e & 1) << j for j, e in enumerate(exps)))
            rhs.append(0 if idx < len(pos_rows) else 1)
        assert gf2_rank(masks) == len(primes), "Expected full column rank"
        cp_pub = gf2_solve(masks, rhs, len(primes))
        assert cp_pub is not None
        cp_true = [1 if jacobi(r, p) == -1 else 0 for r in primes]
        assert cp_pub == cp_true
        cl_hits = sum(r % 4 == 1 for r in primes)
        print(
            f"  Blum N={N:5d} ({p}*{q}): full rank on {len(primes)} primes -> "
            f"100% pseudo-square & Cl(-4N)^2 match ({cl_hits} primes 1 mod 4)."
        )

    for P in (1000033, 1000037):
        primes, pos_rows = collect_even_rows(P, 80, 6000, sign=1)
        _, neg_rows = collect_even_rows(P, 80, 6000, sign=-1)
        all_rows = pos_rows + neg_rows
        masks = []
        rhs = []
        for idx, (_, _, exps) in enumerate(all_rows):
            m = 0
            for j, e in enumerate(exps):
                if e & 1:
                    m |= 1 << j
            masks.append(m)
            rhs.append(0 if idx < len(pos_rows) else 1)
        assert gf2_solve(masks, rhs, len(primes)) is None
        ker = gf2_left_kernel_basis(masks)
        found_i = False
        for comb in ker:
            neg_cnt = 0
            A = 1
            tot_e = [0] * len(primes)
            for i in range(len(all_rows)):
                if (comb >> i) & 1:
                    A = (A * all_rows[i][0]) % P
                    for j, e in enumerate(all_rows[i][2]):
                        tot_e[j] += e
                    if i >= len(pos_rows):
                        neg_cnt += 1
            if neg_cnt % 2 == 1:
                W = 1
                for j, e in enumerate(tot_e):
                    assert e % 2 == 0
                    W = (W * pow(primes[j], e // 2, P)) % P
                root_m1 = (A * pow(W, -1, P)) % P
                assert (root_m1 * root_m1) % P == P - 1
                print(f"  Prime P={P}: E_sym c = 1_- unsolvable -> extracted sqrt(-1) = {root_m1} mod {P}.")
                found_i = True
                break
        assert found_i


def build_saturated_failed_blum_table(N: int, B: int):
    """Build the smallest prefix of even k=1 rows reaching dim ker E = 1, nu >= 1, Delta_N = 0."""
    primes, rows = collect_even_rows(N, B, 2000, sign=1)
    # Keep a saturated failing prefix: collect rows that maintain Delta = 0 until dim ker E = 1 and nu = 2.
    chosen = []
    for row in rows:
        cand = chosen + [row]
        masks = []
        y = []
        for x, _, exps in cand:
            m = 0
            for j, e in enumerate(exps):
                if e & 1:
                    m |= 1 << j
            masks.append(m)
            y.append(1 if jacobi(x, N) == -1 else 0)
        if gf2_solve(masks, y, len(primes)) is not None:
            chosen = cand
            active = [j for j in range(len(primes)) if any(e[j] & 1 for _, _, e in chosen)]
            rk = gf2_rank(masks)
            nu = len(chosen) - rk
            if len(active) == len(primes) and len(primes) - rk == 1 and nu >= 2:
                return primes, chosen, masks, y
    raise RuntimeError(f"Could not build saturated failed table for {N}")


def check_one_row_repairs() -> None:
    print("== Check 3: One-row word repair (Thm 4a) & multiplier flip (Thm 4b) ==")
    for p, q, B in ((179, 239, 47), (151, 239, 47), (163, 271, 59)):
        N = p * q
        primes, chosen, masks, y = build_saturated_failed_blum_table(N, B)
        d = len(primes)
        s = gf2_solve(masks, y, d)
        assert s is not None
        # Majority half U
        U0 = [j for j in range(d) if s[j] == 0]
        U1 = [j for j in range(d) if s[j] == 1]
        U = U0 if len(U0) >= len(U1) else U1
        assert 2 * len(U) >= d

        # 3A: Find a single 2-prime squarefree word congruence r0^2 = u1*u2 (mod N) with (r0/N) = -1
        word_hit = None
        for idx1 in range(len(U)):
            for idx2 in range(idx1 + 1, len(U)):
                j1, j2 = U[idx1], U[idx2]
                w0 = primes[j1] * primes[j2]
                # Check if w0 is a square mod p and mod q
                if jacobi(w0, p) == 1 and jacobi(w0, q) == 1:
                    rp = pow(w0, (p + 1) // 4, p)
                    rq = pow(w0, (q + 1) // 4, q)
                    for sp in (rp, p - rp):
                        for sq in (rq, q - rq):
                            # CRT
                            r0 = (sp * q * pow(q, -1, p) + sq * p * pow(p, -1, q)) % N
                            if jacobi(r0, N) == -1:
                                v0 = (1 << j1) | (1 << j2)
                                if gf2_solve(masks + [v0], y + [1], d) is None:
                                    word_hit = (r0, primes[j1], primes[j2], v0)
                                    break
                        if word_hit:
                            break
                if word_hit:
                    break
            if word_hit:
                break
        assert word_hit is not None
        r0, u1, u2, v0 = word_hit
        # Verify factor extraction from extended left kernel
        ker = gf2_left_kernel_basis(masks + [v0])
        fact_word = None
        for comb in ker:
            A = 1
            tot = [0] * d
            for i in range(len(chosen)):
                if (comb >> i) & 1:
                    A = (A * chosen[i][0]) % N
                    for j, e in enumerate(chosen[i][2]):
                        tot[j] += e
            if (comb >> len(chosen)) & 1:
                A = (A * r0) % N
                tot[primes.index(u1)] += 1
                tot[primes.index(u2)] += 1
            W = 1
            for j, e in enumerate(tot):
                assert e % 2 == 0
                W = (W * pow(primes[j], e // 2, N)) % N
            g = math.gcd((A - W) % N, N)
            if 1 < g < N:
                fact_word = g
                break
        assert fact_word in (p, q)

        # 3B: Sieve-internal multiplier flip (Theorem 4b / Q-3b) using a pseudo-square k in P
        mult_hit = None
        for k in primes:
            if jacobi(k, p) != -1:
                continue  # focus on pseudo-squares (k/N) = +1, (k/p) = -1
            sk = math.isqrt(k * N) + 1
            for xk in range(sk, sk + 2000):
                if math.gcd(xk, N) != 1:
                    continue
                zk = xk * xk - k * N
                exps = factor_over_base(zk, primes)
                if exps is None:
                    continue
                vk = 0
                for j, e in enumerate(exps):
                    if e & 1:
                        vk |= 1 << j
                yk = 1 if jacobi(xk, N) == -1 else 0
                if gf2_solve(masks + [vk], y + [yk], d) is None:
                    # Extract factor from left kernel!
                    ker_m = gf2_left_kernel_basis(masks + [vk])
                    for comb in ker_m:
                        A = 1
                        tot = [0] * d
                        for i in range(len(chosen)):
                            if (comb >> i) & 1:
                                A = (A * chosen[i][0]) % N
                                for j, e in enumerate(chosen[i][2]):
                                    tot[j] += e
                        if (comb >> len(chosen)) & 1:
                            A = (A * xk) % N
                            for j, e in enumerate(exps):
                                tot[j] += e
                        W = 1
                        for j, e in enumerate(tot):
                            assert e % 2 == 0
                            W = (W * pow(primes[j], e // 2, N)) % N
                        g = math.gcd((A - W) % N, N)
                        if 1 < g < N:
                            mult_hit = (k, xk, g)
                            break
                    if mult_hit:
                        break
            if mult_hit:
                break
        assert mult_hit is not None
        print(
            f"  Blum N={N:5d} (rows={len(chosen)}, d={d}, nu={len(chosen)-gf2_rank(masks)}, Delta=0): "
            f"1-word ({u1}*{u2}) -> factor {fact_word}; 1-mult (k={mult_hit[0]}) -> factor {mult_hit[2]}."
        )

    # Countercheck on neighbor prime P = 36097 ≡ 1 (mod 4): PB-2 holds across ALL multipliers k in P
    P = 36097
    primes_P = [r for r in range(3, 98) if is_prime(r) and jacobi(P, r) == 1]
    sigma_P = [1 if pow(r, (P - 1) // 4, P) != 1 else 0 for r in primes_P]
    checked_rows = 0
    for k in [1] + primes_P:
        sk = math.isqrt(k * P) + 1
        for x in range(sk, sk + 1000):
            if math.gcd(x, P) != 1:
                continue
            z = x * x - k * P
            exps = factor_over_base(z, primes_P)
            if exps is None:
                continue
            lhs = sum((e & 1) * sigma_P[j] for j, e in enumerate(exps)) % 2
            rhs = 1 if jacobi(x, P) == -1 else 0
            assert lhs == rhs
            checked_rows += 1
    print(f"  Prime countercheck P={P}: {checked_rows} rows across k=1 and all {len(primes_P)} multipliers 100% annihilated by sigma_P.")


def check_thresholds_and_redei() -> None:
    print("== Check 4: Sieve threshold constants (Theorem 1) & Gauss-Redei parity ==")
    lam_no = math.sqrt(2.0 / 3.0)
    lam_star = 5.0 / (2.0 * math.sqrt(6.0))
    b_star = math.sqrt(3.0 / 8.0)
    c_w1 = 3.0 / (2.0 * math.sqrt(2.0))
    assert abs((lam_star + math.sqrt(lam_star**2 - 1.0)) / 2.0 - b_star) < 1e-15
    assert abs(3.0 * lam_star - 2.0 * b_star - 3.0 / (4.0 * b_star) - b_star) < 1e-15
    assert abs(c_w1 - 1.0 / (4.0 * (c_w1 / 3.0)) - (c_w1 / 3.0)) < 1e-15
    print(
        f"  sqrt(2/3)={lam_no:.6f}, lam_*=5/(2*sqrt(6))={lam_star:.6f}, "
        f"b_*=sqrt(3/8)={b_star:.6f}, W1=3/(2*sqrt(2))={c_w1:.6f}"
    )
    for p, q in ((43, 47), (43, 83), (67, 71), (151, 239)):
        assert p % 4 == 3 and q % 4 == 3
        redei_prod = jacobi(-p, q) * jacobi(-q, p)
        assert redei_prod == -1
    print("  Gauss-Redei product (-p/q)(-q/p) = -1 verified on all Blum test pairs.")


def check_scope_counterexamples() -> None:
    print("== Check 5: Parity and fixed-base scope counterexamples ==")
    p = 29
    for a, b, x, z in ((5, 3, 1, 7), (5, 2, 2, 23)):
        root = a * x + b
        assert root * root == p + a * z and jacobi(root, p) == -1
        assert pow(z, (p - 1) // 4, p) == 1
        assert pow(a * z, (p - 1) // 4, p) == p - 1
    print("  MPQS P=29: z-only rows fail; including the parity of A fixes both examples.")

    n = 1457
    primes, rows = collect_even_rows(n, 30, 2)
    assert primes == [7, 11, 13, 23, 29] and len(rows) == 1
    x, z, exps = rows[0]
    assert (x, z) == (40, 11 * 13) and jacobi(x, n) == -1
    old = sum((e & 1) << j for j, e in enumerate(exps))
    assert old.bit_count() - gf2_rank([old]) == 1
    assert len(primes) - gf2_rank([old]) == 4
    assert 68**2 % n == 11 * 23 and jacobi(68, n) == -1
    append = (1 << primes.index(11)) | (1 << primes.index(23))
    assert gf2_solve([old, append], [1, 1], len(primes)) == [0, 0, 1, 1, 0]
    print("  Blum N=1457: active nullity 1, full nullity 4; adding the word does not split.")

    primes = [5, 7, 13]
    assert 22**2 - p == math.prod(primes) and jacobi(22, p) == 1
    assert 8**2 % p == (5 * 7) % p and jacobi(8, p) == -1
    sigma = [int(pow(r, (p - 1) // 4, p) == p - 1) for r in primes]
    assert gf2_solve([0b111], [0], len(primes)) == [0, 0, 0]
    assert sum(sigma) % 2 == 0 and sum(sigma[:2]) % 2 == 1
    print("  Prime P=29: a word rejects the zero solution but preserves the canonical solution.")


def main() -> None:
    check_three_class_signature()
    check_symmetric_decoder()
    check_one_row_repairs()
    check_thresholds_and_redei()
    check_scope_counterexamples()
    print("All end-to-end quadratic-sieve checks passed.")


if __name__ == "__main__":
    main()
