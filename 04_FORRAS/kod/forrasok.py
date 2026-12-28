"""Forrásjegyzék. Kulcs → leírás. Csak az marad benne, amire a szöveg hivatkozik (a linter ellenőrzi)."""

POPL = "*Proceedings of the ACM on Programming Languages*"


def k(cim, ut):
    """A Julia hivatalos kézikönyvének egy fejezete."""
    return f"Julia, kézikönyv: *{cim}.* https://docs.julialang.org/en/v1/{ut}/"


F = {
    # a nyelv saját lapjai
    "bezanson2012": "Bezanson, J. – Karpinski, S. – Shah, V. B. – Edelman, A.: *Why We Created Julia.* 2012. február 14. https://julialang.org/blog/2012/02/why-we-created-julia/",
    "egypontnulla": "Julia developers: *Announcing the release of Julia 1.0.* 2018. augusztus 8. https://julialang.org/blog/2018/08/one-point-zero/",
    "julia19": "The Julia contributors: *Julia 1.9 Highlights.* 2023. május 9. https://julialang.org/blog/2023/04/julia-1.9-highlights/",
    "julia113": "The Julia contributors: *Julia 1.13 Highlights.* 2026. szeptember 10. https://julialang.org/blog/2026/09/julia-1.13-highlights/",
    "iranyitas": "Julia: *Julia Governance.* https://julialang.org/governance/",
    "felmeres2025": "Julia: *Julia User and Developer Survey 2025.* https://julialang.org/assets/2025-julia-user-developer-survey.pdf",
    "hatokor": k("Scope of Variables", "manual/variables-and-scoping"),
    "kezikonyv": k("Multi-processing and Distributed Computing", "manual/distributed-computing"),
    "hirek115": "Julia: *Julia v1.15 Release Notes.* A fejlesztői ág jegyzete, 2026. decemberi állapot. https://github.com/JuliaLang/julia/blob/master/NEWS.md",
    "harmadik": "Julia: *THIRDPARTY.md.* A mellékelt könyvtárak feltételei. https://github.com/JuliaLang/julia/blob/master/THIRDPARTY.md",
    "juliac": "JuliaLang: *JuliaC.jl.* https://github.com/JuliaLang/JuliaC.jl",
    "juliagpu": "JuliaGPU: *JuliaGPU.* https://juliagpu.org/",
    "general": "JuliaRegistries: *General.* A csomagok nyilvános jegyzéke, saját számlálás a 2026. december 28-i állapoton. https://github.com/JuliaRegistries/General",
    "jlsec": "JuliaLang: *Security Advisories.* https://github.com/JuliaLang/SecurityAdvisories.jl",
    # a nyelv alapcikkei
    "bezanson2014": "Bezanson, J. – Chen, J. – Karpinski, S. – Shah, V. B. – Edelman, A.: Array Operators Using Multiple Dispatch. *ACM SIGPLAN ARRAY*, 2014, 56-61. doi 10.1145/2627373.2627383. A 11. fejezet táblája a szerzők későbbi kéziratából való, arXiv 1411.1607.",
    "bezanson2017": "Bezanson, J. – Edelman, A. – Karpinski, S. – Shah, V. B.: Julia: A Fresh Approach to Numerical Computing. *SIAM Review*, 59 (2017) 1, 65-98. doi 10.1137/141000671",
    "bezanson2018": f"Bezanson, J. és mtsai: Julia: Dynamism and Performance Reconciled by Design. {POPL}, 2 (2018) OOPSLA, 1-23. doi 10.1145/3276490",
    "belyakova2020": f"Belyakova, J. és mtsai: World Age in Julia. Optimizing Method Dispatch in the Presence of Eval. {POPL}, 4 (2020) OOPSLA, 1-26. doi 10.1145/3428275",
    "pelenitsyn2021": f"Pelenitsyn, A. – Belyakova, J. – Chung, B. – Tate, R. – Vitek, J.: Type Stability in Julia. Avoiding Performance Pathologies in JIT Compilation. {POPL}, 5 (2021) OOPSLA, 1-26. doi 10.1145/3485527",
    "besard2018": "Besard, T. – Foket, C. – De Sutter, B.: Effective Extensible Programming. Unleashing Julia on GPUs. *IEEE Transactions on Parallel and Distributed Systems*, 30 (2019) 4, 827-841. doi 10.1109/tpds.2018.2872064",
    "bobrow1986": "Bobrow, D. G. – Kahn, K. – Kiczales, G. – Masinter, L. – Stefik, M. – Zdybel, F.: CommonLoops. Merging Lisp and Object-Oriented Programming. *OOPSLA*, 1986, 17-29. doi 10.1145/28697.28700",
    "ingalls1986": "Ingalls, D. H. H.: A Simple Technique for Handling Multiple Polymorphism. *ACM SIGPLAN Notices*, 21 (1986) 11, 347-349. doi 10.1145/960112.28732",
    "muschevici2008": "Muschevici, R. – Potanin, A. – Tempero, E. – Noble, J.: Multiple Dispatch in Practice. *OOPSLA*, 2008, 563-582. doi 10.1145/1449764.1449808",
    # csomagok
    "dataframes": "Bouchet-Valat, M. – Kamiński, B.: DataFrames.jl. Flexible and Fast Tabular Data in Julia. *Journal of Statistical Software*, 107 (2023) 4. doi 10.18637/jss.v107.i04",
    "plots": "Christ, S. – Schwabeneder, D. – Rackauckas, C. – Borregaard, M. K. – Breloff, T.: Plots.jl. A User Extendable Plotting API for the Julia Programming Language. *Journal of Open Research Software*, 11 (2023) 5. doi 10.5334/jors.431",
    "makie": "Danisch, S. – Krumbiegel, J.: Makie.jl. Flexible High-Performance Data Visualization for Julia. *Journal of Open Source Software*, 6 (2021) 65, 3349. doi 10.21105/joss.03349",
    "rackauckas": "Rackauckas, C. – Nie, Q.: DifferentialEquations.jl. A Performant and Feature-Rich Ecosystem for Solving Differential Equations in Julia. *Journal of Open Research Software*, 5 (2017) 1, 15. doi 10.5334/jors.151",
    "lubin2023": "Lubin, M. – Dowson, O. – Garcia, J. D. – Huchette, J. – Legat, B. – Vielma, J. P.: JuMP 1.0. Recent Improvements to a Modeling Language for Mathematical Optimization. *Mathematical Programming Computation*, 15 (2023) 3, 581-589. doi 10.1007/s12532-023-00239-3",
    "turing": "Fjelde, T. E. és mtsai: Turing.jl. A General-Purpose Probabilistic Programming Language. *ACM Transactions on Probabilistic Machine Learning*, 1 (2025) 3, 1-48. doi 10.1145/3711897",
    "metropolis1953": "Metropolis, N. – Rosenbluth, A. W. – Rosenbluth, M. N. – Teller, A. H. – Teller, E.: Equation of State Calculations by Fast Computing Machines. *The Journal of Chemical Physics*, 21 (1953) 6, 1087-1092. doi 10.1063/1.1699114",
    # kik használják
    "regier2018": "Regier, J. és mtsai: Cataloging the Visible Universe Through Bayesian Inference in Julia at Petascale. *Journal of Parallel and Distributed Computing*, 127 (2019), 89-104. doi 10.1016/j.jpdc.2018.12.008",
    "acasx": "Gjersvik, A. – Moss, R. J.: A Parallel Simulation Approach to ACAS X Development. *IEEE High Performance Extreme Computing Conference*, 2019, 1-6. doi 10.1109/HPEC.2019.8916301",
    "asml2025": "Vieyra Salas, J. A. – Nuzhdin, Y.: *Adventures embedding Julia on a chip-making machine.* JuliaCon 2025. https://pretalx.com/juliacon-2025/talk/MTT73S/",
    "asml2026": "ASML: *How We Made Julia Make Microchips.* JuliaCon 2026. https://pretalx.com/juliacon-2026/talk/YNFSLT/",
    "bishnu2023": "Bishnu, S. – Strauss, R. R. – Petersen, M. R.: Comparing the Performance of Julia on CPUs versus GPUs and Julia-MPI versus Fortran-MPI. *Geoscientific Model Development*, 16 (2023), 5539–5559. doi 10.5194/gmd-16-5539-2023",
    "bustamante2020": "Bustamante Faúndez, P. A.: *Introducing the Hispanic community to Julia.* JuliaCon 2020. https://pretalx.com/juliacon2020/talk/VPUS7J/ A könyv: https://juliaintro.github.io/IntroAJulia.jl/introAjulia.pdf",
    "silvestri2023": "Silvestri, S. és mtsai: *Oceananigans.jl. A Julia Library that Achieves Breakthrough Resolution, Memory and Energy Efficiency in Global Ocean Simulations.* 2023. https://arxiv.org/abs/2309.06662",
    "frbny2015": "Del Negro, M. – Giannoni, M. – Li, P. – Moszkowski, E. – Smith, M.: The FRBNY DSGE Model Meets Julia. *Liberty Street Economics*, 2015. december 3. https://libertystreeteconomics.newyorkfed.org/2015/12/the-frbny-dsge-model-meets-julia/",
    "sienna2024": "Lara, J. D. és mtsai: *PowerSimulations.jl. A Power Systems Operations Simulation Library.* 2024. https://arxiv.org/abs/2404.03074",
    "nasa2021": "Diegelman, J.: *Modeling Spacecraft Separation Dynamics in Julia.* SIAM Conference on Computational Science and Engineering, 2021. https://ntrs.nasa.gov/citations/20210010511",
    "argonaut2026": "Capolupo, F. – Markus, F.: *Can Julia Land on the Moon? On the Development of a GNC Simulation Framework for the Argonaut Lunar Lander.* 2026. https://arxiv.org/abs/2609.03843",
    "hep2023": "Eschle, J. és mtsai: Potential of the Julia Programming Language for High Energy Physics Computing. *Computing and Software for Big Science*, 7 (2023) 1, 10. doi 10.1007/s41781-023-00104-x",
    "kopacz2022": "Kopacz A. – Tasnádi Z. – Csató L.: Számítógépes modellezés „Julia” nyelvben. *XXIII. Enelko – XXXII. SzámOkt*, Erdélyi Magyar Műszaki Tudományos Társaság, 2022. https://ojs.emt.ro/enelko-szamokt/article/view/1135",
    # bírálat, háttér
    "increment": "Stokel-Walker, C.: Julia. The Goldilocks Language. *Increment*, 5. szám, 2018. április. https://increment.com/programming-languages/goldilocks-language-history-of-julia/",
    "wikipedia": "Wikipedia: *Julia (programming language).* https://en.wikipedia.org/wiki/Julia_(programming_language)",
    "nissen": "Nissen, J. N.: *What’s Bad about Julia?* 2021. július 25., frissítve 2026. november 6-án. https://viralinstruction.com/posts/badjulia/",
    "lemondas2026": "Nissen, J. N.: *Cancellation in Julia 1.14.* 2026. november 4. https://viralinstruction.com/posts/cancellation/",
    "vishnevsky2022": "Vishnevsky, Y.: *Why I No Longer Recommend Julia.* 2022. május. https://yuri.is/not-julia/",
    "kidger2022": "Kidger, P.: *JAX vs Julia (vs PyTorch).* 2022. május 3. https://kidger.site/thoughts/jax-vs-julia/",
    "cranmer2026": "Cranmer, M.: *Modelling Julia in Lean.* https://github.com/MilesCranmer/julia-in-lean",
    "hajo2025": "Julia Discourse: *Where is Julia heading? Lack of clarity about priorities, long-term direction and governance.* 2025. november 7. https://discourse.julialang.org/t/where-is-julia-heading-lack-of-clarity-about-priorities-long-term-direction-and-governance/133734",
    "johnson": "Johnson, D.: *Firestorm SIMD and FP Instructions.* Az Apple magjainak mért utasításidői. https://dougallj.github.io/applecpu/firestorm-simd.html",
}

AJANLOTT = [
    "Zappa Nardelli, F. és mtsai: Julia Subtyping. A Rational Reconstruction. *Proceedings of the ACM on Programming Languages*, 2 (2018) OOPSLA, 1-27. doi 10.1145/3276483. Mit jelent pontosan, hogy egyik típus a másik alá tartozik. A szerzők hatmillió próbával vetették össze az elméletet a géppel.",
    "Goldberg, D.: What Every Computer Scientist Should Know About Floating-Point Arithmetic. *ACM Computing Surveys*, 23 (1991) 1, 5-48. doi 10.1145/103162.103163. A 4. fejezet nagyapja.",
    "Revels, J. – Lubin, M. – Papamarkou, T.: *Forward-Mode Automatic Differentiation in Julia.* 2016. https://arxiv.org/abs/1607.07892. A 12. fejezet duális számai, éles kivitelben.",
    "Chen, J. – Revels, J.: *Robust Benchmarking in Noisy Environments.* 2016. https://arxiv.org/abs/1608.04295. Miért a legkisebb idő a legjobb becslés, és mikor nem az.",
    "Besard, T. – Churavy, V. – Edelman, A. – De Sutter, B.: Rapid Software Prototyping for Heterogeneous and Distributed Platforms. *Advances in Engineering Software*, 132 (2019), 29-46. doi 10.1016/j.advengsoft.2019.02.002. Hogyan fut ugyanaz a kód processzoron és kártyán.",
    "Roesch, E. és mtsai: Julia for Biologists. *Nature Methods*, 20 (2023) 5, 655-664. doi 10.1038/s41592-023-01832-z. Rövid bemutató annak, aki nem programozónak készült.",
    "Ramadhan, A. és mtsai: Oceananigans.jl. Fast and Friendly Geophysical Fluid Dynamics on GPUs. *Journal of Open Source Software*, 5 (2020) 53, 2018. doi 10.21105/joss.02018. Olvasható forráskód egy valódi, nagy programhoz.",
    "A Julia hivatalos kézikönyvének teljesítménytanácsai. Minden kiadásnál érdemes újraolvasni. https://docs.julialang.org/en/v1/manual/performance-tips/",
]

# az ábrákhoz használt nyilvános adatok: melyik ábra, mi, honnan
ADATOK = [
    ["első előzék, 10. fejezet", "a Julia típusainak fája", "a futó Julia 1.13.5 saját jegyzéke, saját kiolvasás"],
    [
        "hátsó előzék, a 29., 31. fejezet és a Homero példái",
        "Budapest, Szeged, Sopron és Nyíregyháza napi középhőmérséklete, 1870–2025",
        "Adatbázis: Meteorológiai Adattár, HungaroMet Nonprofit Zrt.",
    ],
    ["kiadások (2. fejezet)", "a kiadások napja", "github.com/JuliaLang/julia, nyilvános adat"],
    ["csomagtár (24. fejezet)", "csomagok, változatok, függőségek", "JuliaRegistries/General, saját számlálás, 2026. december 28."],
    ["metódusok (11. fejezet)", "hány metódusa van egy függvénynek", "saját számlálás, az összehasonlító sorok a megjelölt cikkből"],
    ["sebesség, memória, szálak, kártya", "a könyv mérései", "saját mérés, E függelék"],
]
