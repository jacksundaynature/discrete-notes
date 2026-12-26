chk201.cpp: independent check of report 201 (written without looking at the author's programs).
usage: chk201 nmax variant
 0: H = G0 + s,t + p_v (s,v) + q_v (v,t): cover(G0) <=> H has an st-orientation (s unique source, t unique sink) without transitive arcs; also diameter of H
 1,2: controls omit p_v / q_v (v joined to s / t directly)
 3: stage-1 gadget for diameter 3: for each ordered pair u!=w new a~u, b~w, edge ab; y_A ~ all a, y_B ~ all b: cover(G0) <=> cover(S); diameter of S
 4: control with pairs u=w included (triangle u,a,b); 5: control without y_B edges (disconnected); 6: control without edges ab
final_*.txt are the outputs for all connected graphs with at most 7 vertices (one isomorphism class each).
