# Adapted from maxilism, g12-return/scalar.py, CC BY 4.0. See ../CREDITS.md.
def single(state, fn):
    h, z, j, a, b = state
    if fn == 'ow':
        assert h == 0 and a
        p, d = a
        return fresh(2*p+d), z, j-1, b, None
    if fn == 'oz':
        assert h % 2 and z and a
        p, d = a
        return fresh(2*p+d)-1, False, j-1, (j-1, 6), (j-1, 4)
    act, x = fn.split()
    x = int(x)
    if act == 'ov':
        assert h > 0 and h % 2 == 0
        return h+x-2, not z, j+(not z), a, b
    assert act == 'op1' and h % 2 and not z
    return h+x-1, z, j, (b[0], 6) if b else None, (j, 4)


def applyall(state, seq):
    for step in seq:
        state = op(state, step)
    return state


def repeat(st, s, n):
    """Evaluate a regular or reset block using its last two visits."""
    h, z, j, a, b = st
    assert n >= 1
    if n == 1:
        return applyall(st, s)
    assert 'ow' not in s
    visits = []
    k = 0
    if 'oz' in s:
        assert not z and h % 2 == 0 and h >= 4
        i = 0
        while i < len(s):
            if s[i:i+2] == ['ov 2', 'ov 2']:
                k += 1
                i += 2
            else:
                assert s[i:i+4] == ['ov 1', 'oz', 'op1 1', 'op1 0']
                visits.append(k)
                i += 4
        assert len(visits) >= 2 and a
        v = j + (n-1)*k
        last = v + visits[-1]
        pen = v + visits[-2]
        return fresh(2*pen+6)-2, False, j+n*k, (last, 6), (last, 4)

    # Bound all visits by the two endpoints of the arithmetic progression.
    delta = guard = 0
    flag = z
    parity = h % 2
    for action in s:
        fn, v = action.split()
        v = int(v)
        if fn == 'ov':
            assert (parity+delta) % 2 == 0
            guard = max(guard, 2-delta)
            k += int(not flag)
            flag = not flag
            delta += v-2
        else:
            assert fn == 'op1' and (parity+delta) % 2 == 1 and not flag
            guard = max(guard, 1-delta)
            visits.append(k)
            delta += v-1
    assert z == flag and delta % 2 == 0
    assert min(h, h+(n-1)*delta) >= guard
    if visits:
        last = j + (n-1)*k + visits[-1]
        pen = j + (n-1)*k + visits[-2] if len(visits) > 1 else j + (n-2)*k + visits[0]
        a, b = (pen, 6), (last, 4)
    return h+n*delta, z, j+n*k, a, b



op = single
runmany = repeat
