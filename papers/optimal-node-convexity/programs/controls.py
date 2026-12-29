"""Each mutation must reach its designated rejection."""
from check import Reject, S, D, I, inputs, certify, curvature, solve, one, zero


def rejected(label, expected, action):
    try:
        action()
    except Reject as error:
        if str(error) != expected:
            raise
        print(label, 'rejected at', error)
        return
    raise RuntimeError('unexpected acceptance of ' + label)


data = dict(inputs())
bad = data[38].copy()
bad[0] += D//10**12
rejected('move first node by 1e-12', 'inclusion', lambda: certify(38, bad))
bad_peak = data[38].copy()
bad_peak[18] = bad_peak[0]
rejected('peak at node', 'gap order', lambda: certify(38, bad_peak))
rejected('dependent rows', 'singular division',
         lambda: solve([[one, one], [one, one]], [zero, one]))
box37, _ = certify(37, data[37])
box38, _ = certify(38, data[38])
rejected('transition at 37', 'positive endpoint', lambda: curvature(box37, 37))
rejected('all endpoints negative at 38', 'endpoint curvature', lambda: curvature(box38, 39))
rejected('extend strip through inflection', 'strip curvature',
         lambda: curvature(box38, width=S//10**6))
