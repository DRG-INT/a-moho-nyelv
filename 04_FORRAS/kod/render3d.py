"""A könyv számítógépes jelenetei Blenderrel (Cycles): játék rendező pályaudvar.
Futtatás: blender -b -P render3d.py -- nev1 nev2 [--gyors]"""

import math
import os
import random
import sys

import bpy
from mathutils import Vector

KOD = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(os.path.dirname(os.path.dirname(KOD)), "03_KEPEK_RENDEREK")
ARG = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
GYORS = "--gyors" in ARG
rnd = random.Random(7)


# ---------- alapok ----------
def uj(w=1760, h=2460, minta=96):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    try:
        p = bpy.context.preferences.addons["cycles"].preferences
        p.compute_device_type = "METAL"
        p.get_devices()
        for d in p.devices:
            d.use = d.type == "METAL"
        s.cycles.device = "GPU"
    except Exception as e:
        print("CPU:", e)
    s.cycles.samples = 32 if GYORS else minta
    s.cycles.use_denoising = True
    s.cycles.max_bounces = 8
    s.cycles.transparent_max_bounces = 16
    s.cycles.volume_bounces = 1
    s.cycles.sample_clamp_indirect = 4
    s.render.resolution_x, s.render.resolution_y = w, h
    s.render.resolution_percentage = 40 if GYORS else 100
    s.render.image_settings.file_format = "JPEG"
    s.render.image_settings.quality = 94
    s.view_settings.view_transform = "AgX"
    s.view_settings.look = "AgX - Medium High Contrast"
    s.world = bpy.data.worlds.new("V")
    s.world.use_nodes = True
    rnd.seed(7)
    return s


def anyag(nev, szin, durva=0.85, zaj=0.0, skala=3.0, szin2=None, bump=0.0, fem=0.0, emi=None, ero=0.0, nyujt=(1, 1, 1), tav=0.1):
    """Fizikai anyag zajos színnel és domborzattal; nyujt: a zaj tengelyenkénti sűrűsége."""
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*szin, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["Metallic"].default_value = fem
    if emi:
        b.inputs["Emission Color"].default_value = (*emi, 1)
        b.inputs["Emission Strength"].default_value = ero
    if zaj or bump:
        tc, mp = n.new("ShaderNodeTexCoord"), n.new("ShaderNodeMapping")
        mp.inputs["Scale"].default_value = nyujt
        li.new(tc.outputs["Object"], mp.inputs["Vector"])
    if zaj:
        t = n.new("ShaderNodeTexNoise")
        t.inputs["Scale"].default_value = skala
        t.inputs["Detail"].default_value = 9
        t.inputs["Roughness"].default_value = 0.65
        li.new(mp.outputs["Vector"], t.inputs["Vector"])
        r = n.new("ShaderNodeValToRGB")
        r.color_ramp.elements[0].position = 0.5 - zaj / 2
        r.color_ramp.elements[1].position = 0.5 + zaj / 2
        r.color_ramp.elements[0].color = (*(szin2 or [c * 0.5 for c in szin]), 1)
        r.color_ramp.elements[1].color = (*szin, 1)
        li.new(t.outputs["Fac"], r.inputs["Fac"])
        li.new(r.outputs["Color"], b.inputs["Base Color"])
    if bump:
        t2 = n.new("ShaderNodeTexNoise")
        t2.inputs["Scale"].default_value = skala * 5
        t2.inputs["Detail"].default_value = 8
        li.new(mp.outputs["Vector"], t2.inputs["Vector"])
        bu = n.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        bu.inputs["Distance"].default_value = tav
        li.new(t2.outputs["Fac"], bu.inputs["Height"])
        li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def halo(nev, v, f, m, sima=False):
    me = bpy.data.meshes.new(nev)
    me.from_pydata([tuple(map(float, x)) for x in v], [], f)
    me.update()
    if sima:
        for p in me.polygons:
            p.use_smooth = True
    o = bpy.data.objects.new(nev, me)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def kocka(x, y, z, a, b, h, m, w=0.0):
    v = [(x + s * a / 2, y + t * b / 2, zz) for zz in (z, z + h) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    o = halo("kocka", v, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m)
    if w:
        k = o.modifiers.new("b", "BEVEL")
        k.width, k.segments = w, 2
    return o


def henger(x, y, z, r, h, m, r2=None, n=32, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h, location=(x, y, z + h / 2), rotation=rot)
    o = bpy.context.object
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = len(p.vertices) == 4
    return o


def rudak(nev, vonalak, r, m):
    """Sok vékony rúd egyetlen görbeként."""
    c = bpy.data.curves.new(nev, "CURVE")
    c.dimensions, c.bevel_depth, c.bevel_resolution = "3D", r, 1
    for L in vonalak:
        s = c.splines.new("POLY")
        s.points.add(len(L) - 1)
        for p, q in zip(s.points, L, strict=True):
            p.co = (*q, 1)
    o = bpy.data.objects.new(nev, c)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def nap(az, mag, ero=4.0, szin=(1, 0.95, 0.85), szog=0.5):
    """az: azimut a +y iránytól jobbra, fok; mag: magasság, fok."""
    d = bpy.data.lights.new("nap", "SUN")
    d.energy, d.color, d.angle = ero, szin, math.radians(szog)
    o = bpy.data.objects.new("nap", d)
    a, e = math.radians(az), math.radians(mag)
    v = Vector((math.sin(a) * math.cos(e), math.cos(a) * math.cos(e), math.sin(e)))
    o.rotation_euler = v.to_track_quat("Z", "Y").to_euler()
    o.visible_glossy = szog < 20  # a széles kitöltő fény ne látsszon korongként az üvegen
    bpy.context.scene.collection.objects.link(o)


def pont(x, y, z, w, szin=(1, 0.6, 0.3), r=0.1, tukor=True):
    d = bpy.data.lights.new("l", "POINT")
    d.energy, d.color, d.shadow_soft_size = w, szin, r
    o = bpy.data.objects.new("l", d)
    o.location = (x, y, z)
    o.visible_camera, o.visible_transmission, o.visible_glossy = False, False, tukor
    bpy.context.scene.collection.objects.link(o)


def kamera(hely, cel, mm=35, fst=None, tav=None, fel=0.0, old=0.0):
    d = bpy.data.cameras.new("k")
    d.lens, d.clip_end, d.sensor_fit, d.shift_y, d.shift_x = mm, 200000, "HORIZONTAL", fel, old
    if fst:
        d.dof.use_dof = True
        d.dof.aperture_fstop = fst
        d.dof.focus_distance = tav or (Vector(hely) - Vector(cel)).length
    o = bpy.data.objects.new("k", d)
    o.location = hely
    o.rotation_euler = (Vector(hely) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o


# ---------- a pályaudvar ----------
VEG = 21.0  # itt végződnek a vágányok
KOZ, DOMB, TALP = 2.15, 1.25, 0.34  # vágányköz, a domb magassága, a talpfák köze


def sima(t):
    t = min(1.0, max(0.0, t))
    return t * t * (3 - 2 * t)


def magas(y):
    """A gurítódomb hosszmetszete."""
    return DOMB * sima((y + 19) / 6) * (1 - sima((y + 10.5) / 6.5))


def vagany(k):
    """A k. vágány (0–6) középvonala a dombtól a vágányvégig: két hármas váltó, aztán egyenes."""
    fo = -2 if k < 3 else 2 if k > 3 else 0  # a csoport közepe, vágányközben
    ki = []
    y = -26.0
    while y <= VEG:
        x = KOZ * (fo * sima((y + 4.5) / 6.0) + ((k - 3) - fo) * sima((y - 2.2) / 4.6))
        ki.append((x, y, magas(y)))
        y += 0.2
    return ki


def palyahely(k, y):
    """Hely, irány és lejtés a k. vágány y pontján."""
    P = vagany(k)
    i = min(len(P) - 2, max(0, int((y + 26) / 0.2)))
    a, b = Vector(P[i]), Vector(P[i + 1])
    d = (b - a).normalized()
    return a.lerp(b, (y + 26) / 0.2 - i), math.atan2(d.y, d.x) - math.pi / 2, math.asin(d.z)


def palya(M):
    """Sínek és talpfák; a közös szakaszon minden elem csak egyszer készül el."""
    sinek, volt = [], []
    for k in (3, 0, 1, 2, 4, 5, 6):
        P = vagany(k)
        for old in (-1, 1):
            L = []
            for i, p in enumerate(P):
                q = P[min(i + 1, len(P) - 1)]
                r = P[max(i - 1, 0)]
                d = Vector((q[0] - r[0], q[1] - r[1], 0)).normalized()
                L.append((p[0] + old * 0.31 * d.y, p[1] - old * 0.31 * d.x, p[2] + 0.17))
            kezd = 0 if k == 3 else 108 if k in (1, 5) else 138  # ott indul, ahol leválik a szomszédjáról
            sinek.append(L[kezd:])
        ut = 0.0
        for a, b in zip(P, P[1:], strict=False):
            ut += (Vector(b) - Vector(a)).length
            if ut < TALP:
                continue
            ut = 0.0
            if any(abs(a[1] - v[1]) < 0.17 and abs(a[0] - v[0]) < 0.62 for v in volt):
                continue
            volt.append(a)
            szog = math.atan2(b[1] - a[1], b[0] - a[0]) - math.pi / 2
            o = kocka(0, 0, 0, 1.02, 0.15, 0.09, M["talp"], 0.012)
            o.location, o.rotation_euler = (a[0], a[1], a[2] + 0.02), (math.asin((b[2] - a[2]) / 0.2), 0, szog)
    rudak("sin", sinek, 0.032, M["sin"])
    for k in range(7):  # ütközőbak a vágányvégen
        x = KOZ * (k - 3)
        kocka(x, VEG, 0.0, 1.0, 0.34, 0.52, M["fa2"], 0.04)
        kocka(x, VEG - 0.19, 0.3, 0.86, 0.05, 0.13, M["mozdony"], 0.015)


def domb(M):
    """A felhajtó: faragott ék a sínek alatt."""
    v, f = [], []
    n = 90
    for i in range(n + 1):
        y = -26 + i * 21.6 / n
        h = magas(y)
        for x, z in ((-0.85 - 0.9 * h, -0.02), (-0.72, h), (0.72, h), (0.85 + 0.9 * h, -0.02)):
            v.append((x, y, z))
    for i in range(n):
        for q in range(3):
            a = i * 4 + q
            f.append((a, a + 1, a + 5, a + 4))
    halo("domb", v, f, M["domb"])


def rakomany(fajta, m):
    """Hét test, hétféle típus. Mindegyik a kocsi padlóján áll, z = 0.42."""
    z = 0.42
    if fajta == 0:
        bpy.ops.mesh.primitive_uv_sphere_add(segments=48, ring_count=24, radius=0.44, location=(0, 0, z + 0.42))
    elif fajta == 1:
        return kocka(0, 0, z, 0.72, 0.72, 0.72, m, 0.045)
    elif fajta == 2:
        o = henger(0, 0, z, 0.4, 0.78, m, n=48)
        k = o.modifiers.new("b", "BEVEL")
        k.width, k.segments = 0.04, 3
        return o
    elif fajta == 3:
        return henger(0, 0, z, 0.46, 0.92, m, 0.02, n=48)
    elif fajta == 4:
        bpy.ops.mesh.primitive_torus_add(major_radius=0.31, minor_radius=0.145, major_segments=48, minor_segments=20, location=(0, 0, z + 0.45), rotation=(math.pi / 2, 0, 0.5))
    elif fajta == 5:
        o = henger(0, 0, z, 0.46, 0.62, m, n=6)
        for p in o.data.polygons:
            p.use_smooth = False
        k = o.modifiers.new("b", "BEVEL")
        k.width, k.segments = 0.035, 2
        return o
    else:
        o = henger(0, 0, z, 0.56, 0.78, m, 0.0, n=4, rot=(0, 0, math.pi / 4))
        for p in o.data.polygons:
            p.use_smooth = False
        return o
    o = bpy.context.object
    for p in o.data.polygons:
        p.use_smooth = True
    o.data.materials.append(m)
    return o


def helyre(L, k, y):
    """A megadott testeket közös szülővel a vágányra állítja."""
    p, szog, lejt = palyahely(k, y)
    u = bpy.data.objects.new("kocsi", None)
    bpy.context.scene.collection.objects.link(u)
    for o in L:
        o.parent = u
    u.location, u.rotation_euler = (p.x, p.y, p.z + 0.19), (lejt, 0, szog)


def kerekek(M, L, tav=(-0.55, 0.55)):
    for y in tav:
        for x in (-0.33, 0.33):
            L.append(henger(x, y, 0.155 - 0.05, 0.16, 0.1, M["kerek"], n=28, rot=(0, math.pi / 2, 0)))
            L.append(henger(x * 1.18, y, 0.155 - 0.03, 0.045, 0.06, M["reztengely"], n=16, rot=(0, math.pi / 2, 0)))


def kocsi(M, fajta, k, y):
    """Teherkocsi alacsony oldalfallal és egyetlen rakománnyal."""
    L = [kocka(0, 0, 0.26, 0.98, 1.72, 0.13, M["fa"], 0.03)]
    for x in (-0.46, 0.46):
        L.append(kocka(x, 0, 0.39, 0.06, 1.72, 0.17, M["fa2"], 0.015))
    for q in (-0.83, 0.83):
        L.append(kocka(0, q, 0.39, 0.86, 0.06, 0.17, M["fa2"], 0.015))
    for q in (-0.95, 0.95):
        L.append(henger(0, q, 0.27, 0.05, 0.1, M["reztengely"], n=16, rot=(math.pi / 2, 0, 0)))
    kerekek(M, L)
    L.append(rakomany(fajta, M["teher"][fajta]))
    helyre(L, k, y)


def mozdony(M, k, y):
    m, r = M["mozdony"], M["reztengely"]
    L = [kocka(0, 0, 0.26, 0.94, 2.5, 0.16, M["kerek"], 0.03)]
    L.append(henger(0, 0.35, 0.42, 0.36, 1.55, m, n=40, rot=(math.pi / 2, 0, 0)))
    L[-1].location.z = 0.80
    L.append(henger(0, 1.14, 0.42, 0.37, 0.08, r, n=40, rot=(math.pi / 2, 0, 0)))
    L[-1].location.z = 0.80
    L.append(henger(0, 0.86, 1.08, 0.11, 0.42, M["kerek"], 0.17, n=28))
    L.append(henger(0, 0.32, 1.08, 0.15, 0.2, r, 0.10, n=28))
    L.append(kocka(0, -0.82, 0.42, 0.9, 0.82, 0.86, m, 0.03))
    L.append(kocka(0, -0.82, 1.32, 1.06, 1.02, 0.09, M["kerek"], 0.03))
    for x in (-0.455, 0.455):
        L.append(kocka(x, -0.82, 0.86, 0.02, 0.42, 0.28, M["ablak"], 0.01))
    kerekek(M, L, (-0.8, 0.0, 0.8))
    helyre(L, k, y)


TEHER = ((0.045, 0.30, 0.13), (0.045, 0.105, 0.42), (0.74, 0.36, 0.03), (0.30, 0.012, 0.055), (0.80, 0.74, 0.60), (0.03, 0.22, 0.26), (0.62, 0.17, 0.05))


def szinpad(w, h, minta):
    uj(w, h, minta)
    w = bpy.context.scene.world.node_tree.nodes["Background"]
    w.inputs[0].default_value, w.inputs[1].default_value = (0.10, 0.14, 0.26, 1), 0.62
    M = {
        "asztal": anyag("asztal", (0.030, 0.042, 0.095), 0.9, 0.7, 0.35, (0.019, 0.027, 0.066), 0.25, tav=0.03),
        "domb": anyag("domb", (0.050, 0.070, 0.15), 0.9, 0.5, 0.8, (0.032, 0.046, 0.105), 0.2, tav=0.03),
        "talp": anyag("talp", (0.44, 0.27, 0.13), 0.7, 0.6, 2.4, (0.26, 0.145, 0.065), 0.15, nyujt=(1, 9, 9), tav=0.01),
        "sin": anyag("sin", (0.80, 0.56, 0.28), 0.28, fem=1.0),
        "fa": anyag("fa", (0.60, 0.40, 0.21), 0.5, 0.6, 1.6, (0.45, 0.28, 0.135), 0.08, nyujt=(9, 1, 9), tav=0.01),
        "fa2": anyag("fa2", (0.68, 0.48, 0.27), 0.5, 0.5, 1.6, (0.54, 0.35, 0.18), 0.08, nyujt=(9, 1, 9), tav=0.01),
        "kerek": anyag("kerek", (0.018, 0.018, 0.026), 0.35),
        "reztengely": anyag("reztengely", (0.86, 0.60, 0.28), 0.25, fem=1.0),
        "mozdony": anyag("mozdony", (0.34, 0.014, 0.06), 0.22),
        "ablak": anyag("ablak", (0.9, 0.6, 0.25), 0.4, emi=(1.0, 0.55, 0.18), ero=1.6),
        "teher": [anyag(f"teher{i}", c, 0.24) for i, c in enumerate(TEHER)],
    }
    kocka(0, 0, -0.5, 900, 900, 0.5, M["asztal"])
    domb(M)
    palya(M)
    return M


def szerelvenyek(M):
    """A vágányokon már összegyűltek az egyforma rakományok."""
    for k, (elso, db) in enumerate(((9.6, 4), (8.2, 5), (11.4, 3), (8.8, 5), (7.9, 5), (10.6, 4), (9.2, 4))):
        for i in range(db):
            kocsi(M, k, k, elso + i * 2.02)


def boritokep():
    M = szinpad(1760, 2460, 128)
    szerelvenyek(M)
    mozdony(M, 3, -13.3)
    for i, t in enumerate((5, 0, 3)):
        kocsi(M, t, 3, -10.95 + i * 2.02)
    kocsi(M, 1, 1, -3.4)
    kocsi(M, 4, 4, 1.0)
    kocsi(M, 2, 2, 5.2)
    nap(-62, 34, 5.4, (1.0, 0.80, 0.58), 1.2)
    nap(70, 50, 0.75, (0.55, 0.70, 1.0), 40)
    kamera((-5.4, -26.0, 25.0), (-0.35, 0.9, 0.0), 57, 9.0, 36, 0.066)


def hatkep():
    """Hátsó borító: a vágányvégek felülről, hosszú árnyékokkal."""
    M = szinpad(1760, 2460, 112)
    szerelvenyek(M)
    nap(-70, 24, 4.4, (1.0, 0.76, 0.52), 1.0)
    nap(70, 50, 0.5, (0.55, 0.70, 1.0), 40)
    kamera((0.4, 17.2, 38), (0.4, 17.9, 0), 62)


def cimkep():
    """Címoldal: egy kocsi a váltón, szemmagasságból."""
    M = szinpad(1760, 2460, 112)
    szerelvenyek(M)
    kocsi(M, 4, 4, -1.6)
    kocsi(M, 1, 1, 3.8)
    kocsi(M, 0, 3, -6.4)
    nap(-50, 26, 4.8, (1.0, 0.78, 0.55), 1.0)
    nap(80, 45, 0.6, (0.55, 0.70, 1.0), 40)
    kamera((-3.4, -10.6, 8.4), (0.75, 0.15, 0.0), 40, 2.8, 10.2, 0.035)


for nev in [a for a in ARG if not a.startswith("--")]:
    globals()[nev]()
    ut = os.path.join(KI, nev + ("_proba" if GYORS else "") + ".jpg")
    bpy.context.scene.render.filepath = ut
    bpy.ops.render.render(write_still=True)
    print("KESZ", ut)
