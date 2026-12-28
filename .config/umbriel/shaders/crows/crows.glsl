// Crows: every crow lands and becomes one piece of the window. On close the pieces take off again.
const int COLS = 16;
const int ROWS = 12;
const float CROW = 0.048; // crow size relative to the window's shorter side

float hash(vec2 p) {
    vec3 q = fract(vec3(p.xyx) * 0.1031);
    q += dot(q, q.yzx + 33.33);
    return fract((q.x + q.y) * q.z);
}
float noise(vec2 p) {
    vec2 i = floor(p), f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
               mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0)), f.x), f.y);
}
// one polygon edge: keeps the nearest distance and flips the inside sign
void edge(vec2 p, vec2 a, vec2 b, inout float d, inout float side) {
    vec2 e = b - a, w = p - a;
    vec2 n = w - e * clamp(dot(w, e) / dot(e, e), 0.0, 1.0);
    d = min(d, dot(n, n));
    bvec3 c = bvec3(p.y >= a.y, p.y < b.y, e.x * w.y > e.y * w.x);
    if (all(c) || all(not(c))) side = -side;
}
// a crow seen from above, facing +x; flap is the visible wingspan
float crow(vec2 p, float flap) {
    float body = (length(p / vec2(0.40, 0.13)) - 1.0) * 0.13;
    float head = length(p - vec2(0.40, 0.0)) - 0.11;
    float beak = max(abs(p.y) - (0.68 - p.x) * 0.32, max(0.46 - p.x, p.x - 0.68));
    float tail = max(abs(p.y) - 0.05 - (-0.25 - p.x) * 0.32, max(p.x + 0.25, -0.78 - p.x));

    vec2 w = vec2(p.x + (1.0 - flap) * abs(p.y) * 0.5, abs(p.y));
    float d = 10.0, side = 1.0;
    vec2 a = vec2(0.22, 0.04), b = vec2(0.24, 0.55 * flap), c = vec2(-0.02, 1.02 * flap),
    e = vec2(-0.34, 1.05 * flap), f = vec2(-0.22, 0.48 * flap), g = vec2(-0.2, 0.04);
    edge(w, a, b, d, side);
    edge(w, b, c, d, side);
    edge(w, c, e, d, side);
    edge(w, e, f, d, side);
    edge(w, f, g, d, side);
    edge(w, g, a, d, side);
    float wing = side * sqrt(d);
    // splayed flight feathers
    wing += smoothstep(0.55, 1.0, w.y / flap) * 0.045 * (0.5 + 0.5 * sin(w.x * 48.0));
    return min(min(body, head), min(min(beak, tail), wing));
}
vec4 pick(vec2 id) {
    vec2 p = id + umbriel_random_seed.xy * 41.0;
    vec4 q = fract(p.xyxy * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    q += dot(q, q.wzxy + 33.33);
    return fract((q.xxyz + q.yzzw) * q.zywx);
}
// where crow "id" lands, and when it sets off (x) and how long it flies (y)
vec2 homeOf(vec2 id, vec4 r, vec2 cell) {
    return (id + 0.5 + 0.8 * (r.xy - 0.5)) * cell;
}
vec2 timing(vec2 id, vec4 r) {
    float bottomUp = 1.0 - (id.y + 0.5) / float(ROWS);
    return vec2(0.22 * bottomUp + 0.2 * r.z, 0.36 + 0.12 * r.w);
}
vec4 animation(vec2 uv) {
    float t = clamp(umbriel_linear_progress, 0.0, 1.0);
    float v = umbriel_direction > 0.0 ? t : 1.0 - t; // 0 gone, 1 whole
    if (v >= 1.0) return umbriel_sample(uv);
    if (v <= 0.0) return vec4(0.0);
    float facing = umbriel_direction > 0.0 ? 1.0 : -1.0; // crows never fly backwards

    float unit = min(umbriel_size.x, umbriel_size.y);
    float wide = max(umbriel_size.x, umbriel_size.y);
    vec2 px = uv * umbriel_size;
    vec2 centre = umbriel_size * 0.5;
    vec2 cell = umbriel_size / vec2(float(COLS), float(ROWS));

    // the window fades in softly where crows have landed: no hard-edged patches
    vec2 g = px / cell - 0.5;
    vec2 corner = floor(g), f = fract(g);
    f = f * f * (3.0 - 2.0 * f);
    vec4 there; // how solid each of the four nearest crows' areas is
    for (int i = 0; i < 4; i++) {
        vec2 off = vec2(mod(float(i), 2.0), floor(float(i) / 2.0));
        vec2 id = clamp(corner + off, vec2(0.0), vec2(float(COLS), float(ROWS)) - 1.0);
        vec2 when = timing(id, pick(id));
        float landed = when.x + when.y * 0.9;
        float here = smoothstep(landed - 0.14, landed + 0.14, v);
        if (i == 0) there.x = here;
        else if (i == 1) there.y = here;
        else if (i == 2) there.z = here;
        else there.w = here;
    }
    float solid = mix(mix(there.x, there.y, f.x), mix(there.z, there.w, f.x), f.y);
    solid = mix(solid, 1.0, smoothstep(0.92, 1.0, v));
    vec4 col = umbriel_sample(uv) * solid;

    float ink = 0.0, sheen = 0.0;
    for (int y = 0; y < ROWS; y++) {
        for (int x = 0; x < COLS; x++) {
            vec2 id = vec2(float(x), float(y));
            vec4 r = pick(id);
            vec2 time = timing(id, r);
            float k = (v - time.x) / time.y;
            if (k <= 0.0 || k >= 1.0) continue;

            vec4 r2 = fract(r.wzyx * 17.31 + r * 5.77);
            vec2 home = homeOf(id, r, cell);
            vec2 start = centre + normalize(home - centre + (r2.xy - 0.5) * unit * 1.6) * wide * (0.58 + 0.45 * r2.z);
            vec2 span = start - home;
            vec2 across = vec2(-span.y, span.x);
            vec2 bend = home + span * (0.25 + 0.5 * r2.w) + across * (1.2 * r2.x - 0.35);

            float size = unit * CROW * (0.65 + 0.9 * r2.y * r2.y) * (1.0 - 0.3 * smoothstep(0.7, 1.0, k));
            float sway = unit * (0.02 + 0.05 * r2.z);
            // skip pixels nowhere near this flight path
            vec2 lo = min(min(start, bend), home) - size * 1.4 - sway;
            vec2 hi = max(max(start, bend), home) + size * 1.4 + sway;
            if (px.x < lo.x || px.y < lo.y || px.x > hi.x || px.y > hi.y) continue;

            float e = k * k * (3.0 - 2.0 * k) * 0.55 + k * 0.45;
            vec2 pos = mix(mix(start, bend, e), mix(bend, home, e), e);
            vec2 vel = mix(bend - start, home - bend, e);
            float beat = 7.0 + 10.0 * r2.w, phase = r2.x * 6.2832;
            vec2 side = normalize(across);
            pos += side * sin(k * beat + phase) * sway * (1.0 - k);
            vel += side * (cos(k * beat + phase) * beat * (1.0 - k) - sin(k * beat + phase)) * sway;

            vec2 d = px - pos;
            if (dot(d, d) > size * size * 1.8) continue;
            vec2 dir = normalize(vel * facing);
            vec2 q = vec2(dot(d, dir), dot(d, vec2(-dir.y, dir.x))) / size;
            float flap = 0.25 + 0.75 * abs(cos(v * (30.0 + 30.0 * r2.y) + r2.z * 6.28));
            float sd = crow(q, flap) * size;

            float alive = 1.0 - smoothstep(0.9, 1.0, k);
            float shape = (1.0 - smoothstep(-0.6, 0.6, sd)) * alive;
            float glow = (1.0 - smoothstep(0.0, 1.8, sd)) * alive;
            sheen = max(sheen * (1.0 - shape), glow - shape);
            ink = max(ink, shape);
        }
    }

    // a few small feathers shaken loose
    float air = sin(3.14159 * v);
    for (int i = 0; i < 30; i++) {
        vec4 r = pick(vec2(float(i), 77.0));
        vec2 at = r.xy * umbriel_size;
        at.y += (v - 0.5) * unit * 0.3 * facing;
        at.x += sin(v * 8.0 + r.z * 6.28) * unit * 0.025;
        vec2 d = px - at;
        if (dot(d, d) > unit * unit * 0.0008) continue;
        float a = sin(v * 6.0 + r.w * 6.28) * 0.9 + r.z * 6.28;
        vec2 q = vec2(cos(a) * d.x + sin(a) * d.y, cos(a) * d.y - sin(a) * d.x) / (unit * 0.018);
        float leaf = (length(vec2(q.x, q.y * 3.6 + q.x * q.x * 0.5)) - 1.0) * unit * 0.005;
        ink = max(ink, (1.0 - smoothstep(-0.5, 0.7, leaf)) * air);
    }

    col = vec4(vec3(0.22, 0.23, 0.3) * sheen, sheen) * 0.7 + col * (1.0 - sheen * 0.7);
    return vec4(vec3(0.015, 0.015, 0.025) * ink, ink) + col * (1.0 - ink);
}
