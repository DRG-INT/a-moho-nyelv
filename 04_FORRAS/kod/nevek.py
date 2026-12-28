"""A név- és tárgymutató szócikkei: megjelenített alak = keresőminta; minta nélkül a szó maga."""

import re

_E = r"""Amdahl törvénye=Amdahl
Apple M2
Breszt=\bBreszt
Cori szuperszámítógép=\bCori\b
Cranmer, Miles=Cranmer
Európai Űrügynökség=Európai Űrügynökség|\bESA\b
Gehry, Frank=Gehry
Holy-féle jelző=\bHoly\b
Kidger, Patrick=Kidger
Lean
Lincoln Laboratórium=Lincoln Laborat
Makie
MethodError
Nissen, Jakob Nybo=Nybo Nissen
Numba=\bNumb[aá]
Oceananigans
OffsetArrays=OffsetArray
ParseError
Petőfi Sándor=Petőfi
Plots=\bPlots\b
PrecompileTools
Turing=\bTuring\b
Wikipédia
Electrologica
Ferencváros
Galton-deszka
Helsingborg
Jacquard-szövőszék=Jacquard
Montparnasse
Pascal, Blaise=\bPascal(?! szám)?\b
Sloan égboltfelmérés=Sloan
@allocated
@code_typed=@code_typed
@code_warntype=@code_warntype
@inbounds
@inferred
@simd
@spawn
@threads
Absztrakt típus=[Ee]lvont típus|[Aa]bsztrakt típus|abstract type
Any=\bAny\b
Argonaut
Kulcsszavas argumentum=[Kk]ulcsszavas
ASML
Átállás=[Áá]tállás
Atomikus művelet=[Aa]tomic|[Aa]tomi
Automatikus deriválás=[Dd]uális szám|ForwardDiff|[Dd]erivál
BenchmarkTools=BenchmarkTools|@btime|@benchmark
Bejáró=[Bb]ejáró|\biterate\b
Bezanson, Jeff=Bezanson
BigFloat, BigInt=BigFloat|BigInt
Bináris fájl (juliac)=\bjuliac\b|--trim
BLAS, LAPACK=\bBLAS\b|LAPACK
C nyelv=@ccall|\bccall\b|C-függvény
Celeste
Collatz-sejtés=[Cc]ollatz
CommonLoops
Cray
CSV
CUDA
Csatorna=\bChannel\b|[Cc]satorn
Vágányfék=[Vv]ágányfék
Csomag=\bPkg\b|[Cc]somagkezelő
Csonkítás (trim)=--trim
DataFrames
DifferentialEquations=DifferentialEquations|OrdinaryDiffEq
Distributed=\bDistributed\b|addprocs|pmap
Do-blokk=\bdo[ -]blokk|`do`
Dolgozó folyamat=[Dd]olgozó
Dylan nyelv=\bDylan\b
Edelman, Alan=Edelman
Elágazásjóslás=[Jj]óslás|jósol
Előfordítás=[Ee]lőfordít|precompile
Elosztó=\b[Ee]losztó
Versenyhelyzet=[Vv]erseny
Érvénytelenítés=[Éé]rvénytelen
FemtoLisp
Feladat (Task)=\bTask\b|@async|@spawn
Fordító=\bLLVM\b
Fortran
GC (szemétgyűjtő)=[Ss]zemétgyűjt|\bGC\b|[Tt]akarító
Generált függvény=@generated
Globális változó=[Gg]lobális
GPU=[Gg]rafikus kárty|\bGPU
Hatókör=[Hh]atókör
NamedTuple=NamedTuple|[Nn]evesített
Hibakezelés=\btry\b|\bcatch\b
Homero (mintacsomag)=\bHomero\b
HungaroMet
Unió (Union)=Union\{
Ingalls, Daniel=Ingalls
Invariancia=[Ii]nvarian|Vector\{Real\}
Jegyzettömb (Pluto, Jupyter)=Pluto|Jupyter
JET=\bJET\b
JuliaHub
juliaup
JuMP
Karpinski, Stefan=Karpinski
Kerekítés=[Kk]erekít
Két nyelv gondja=[Kk]ét nyelv|[Kk]étszer (?:kell )?megír
Kifejezés (Expr)=\bExpr\b
Kivétel=[Kk]ivétel|\bthrow\b
Környezet=Project\.toml|[Kk]örnyezet
LinearAlgebra
Lisp
LLVM
Lusta számítás=\b[Ll]ust[aá]
Makró=[Mm]akró
Manifest.toml=Manifest
MATLAB=MATLAB|Matlab
Memóriafoglalás=[Ff]oglalás
Mérés=[Mm]érés
Metal
Metódus=[Mm]etódus
Metropolis-módszer=Metropolis
missing=\bmissing\b
MPI=\bMPI\b
Munkamenet (REPL)=\bREPL\b
NaN=\bNaN\b
nothing=\bnothing\b
NREL
NumFOCUS
NumPy
Óceánmodell=[Óó]ceán
Optimalizálás=[Oo]ptimaliz
Oszlopfolytonos tárolás=[Oo]szlopfolytonos|[Oo]szloponként
OpenBLAS
PackageCompiler
Paraméteres típus=[Pp]araméteres
Perl
Pont (elemenkénti művelet)=[Ee]lemenként
Proviso
PyCall, PythonCall=PyCall|PythonCall
Python
R nyelv=\bRCall\b|\bR-(?:ben|ből|ről)\b
Ragasztókód=[Rr]agasztókód
Regisztrált csomag=General|[Nn]yilvántartás
Próba (@test)=@test|[Pp]róbacsomag
Reguláris kifejezés=[Rr]eguláris|\br"
Rendező pályaudvar=[Rr]endező pályaudvar
Revise
Ruby
Rust
C++=C\+\+
Shah, Viral=Shah
SIMD=\bSIMD\b
Többszörös elosztás=[Tt]öbbszörös elosztás
StaticArrays
Struktúra=\bstruct\b
Szál=\b[Ss]zál(?:ak|on|at|ra|nak|akon|akat)?\b
Szimbólum=\bSymbol\b|[Ss]zimbólum
Szótár=\bDict\b|[Ss]zótár
Típusfa=[Tt]ípusfa|supertype|subtypes
Típuskalózkodás=[Kk]alóz
Típusstabilitás=[Tt]ípusstabil
Tömb=\bVector\b|\bMatrix\b
Broadcast=broadcast
Tuple=\bTuple\b|[Tt]uple|[Ee]lemsor
Unicode, UTF-8=Unicode|UTF-8
Vágánykiosztás=[Vv]álogatás|[Vv]ágánykiosztás
Várakozás az első hívásra=TTFX|[Ee]lső hívás
Verem=\b[Vv]erem\b|\b[Vv]erm(?:et|ek)
VS Code
Világkor=[Vv]ilágkor|world age
Vishnevsky, Yuri=Vishnevsky
"""


def _kulcs(n):
    """Magyar betűrend, közelítőleg: ékezet és jel nem számít."""
    return re.sub(r"[^a-z0-9 ]", "", n.lower().translate(str.maketrans("áéíóöőúüű", "aeiooouuu")))


NEVEK = sorted(((n, m or re.escape(n)) for n, _, m in (q.partition("=") for q in _E.strip().split("\n"))), key=lambda x: _kulcs(x[0]))
