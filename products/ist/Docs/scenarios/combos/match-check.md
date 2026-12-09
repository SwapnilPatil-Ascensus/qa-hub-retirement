# Combo match check

Run 2026-11-20 15:42 on QA, Startup 500,000, by `scripts\Test-ComboMatches.ps1`. 'in shape' means the payload landed on exactly one CC row of that shape. 'pick fund list in flow' means several rows matched (they differ only by fund list), and the flow asks which fund list. Pick the one named. Links are not stored.

| Key | Rep CC | Landed on CC | Also matched | Result |
| --- | --- | --- | --- | --- |
| R01 | 1 |  | 1,2 | pick fund list in flow: 401k Collective PEP - MVAE |
| R02 | 3 | 3 | 3 | in shape |
| R03 | 4 |  | 4,331,335,330,332,333,334 | pick fund list in flow: Advisor Managed PEP - Trowe |
| R04 | 14 |  | 14,297 | pick fund list in flow: American Investment & Trust PEP |
| R05 | 41 | 41 | 41 | in shape |
| R06 | 18 |  | 18,19 | pick fund list in flow: Aprio Advantage PEP - American Funds |
| R07 | 23 | 23 | 23 | in shape |
| R08 | 24 | 24 | 24 | in shape |
| R09 | 38 | 38 | 38 | in shape |
| R10 | 39 |  | 39,40 | pick fund list in flow: Ascensus - Commonwealth 3(38) - AmFunds |
| R11 | 42 | 42 | 42 | in shape |
| R12 | 43 | 43 | 43 | in shape |
| R13 | 45 |  | 45,47,49 | pick fund list in flow: Ascensus - Mesirow 3(38) 0 bps - Basic w/Money Market |
| R14 | 63 |  | 63,65,67 | pick fund list in flow: Ascensus - Mesirow 3(38) Fee Based - Basic w/Money Market |
| R15 | 69 | 69 | 69 | in shape |
| R16 | 70 |  | 70,75,76,77,78 | pick fund list in flow: Ascensus Prime Capital 3(38) - CIT A |
| R17 | 75 |  | 70,71,72,73,74,75,77 | pick fund list in flow: Ascensus Prime Capital 3(38) - Fidelity Hybrid |
| R18 | 76 |  | 70,71,72,73,74,76,78 | pick fund list in flow: Ascensus Prime Capital 3(38) - Fidelity |
| R19 | 79 | 79 | 79 | in shape |
| R20 | 80 | 80 | 80 | in shape |
| R21 | 81 | 81 | 81 | in shape |
| R22 | 85 | 85 | 85 | in shape |
| R23 | 89 | 89 | 89 | in shape |
| R24 | 90 | 90 | 90 | in shape |
| R25 | 91 |  | 91,92 | pick fund list in flow: Bell Bank 338 - with VG Money Market |
| R26 | 93 | 93 | 93 | in shape |
| R27 | 97 |  | 97,98 | pick fund list in flow: Cetera Retire - Active |
| R28 | 104 | 104 | 104 | in shape |
| R29 | 105 | 105 | 105 | in shape |
| R30 | 107 | 107 | 107 | in shape |
| R31 | 108 | 108 | 108 | in shape |
| R32 | 110 | 110 | 110 | in shape |
| R33 | 111 |  | 111,112 | pick fund list in flow: Vanguard |
| R34 | 112 |  | 111,112 | pick fund list in flow: Vanguard Focus Partners 338 CashBal |
| R35 | 115 | 115 | 115 | in shape |
| R36 | 118 |  | 118,341,342,343,344,345 | pick fund list in flow: First Citizens 338 |
| R37 | 119 |  | 119,337 | pick fund list in flow: Fisher 338 Core |
| R38 | 120 | 120 | 120 | in shape |
| R39 | 123 | 123 | 123 | in shape |
| R40 | 125 |  |  | OTHER SHAPE (multi) |
| R41 | 126 |  | 126,127,128,129,130,131 | pick fund list in flow: Goldman Internal 338 Hybrid 401k - Blackrock |
| R42 | 138 | 138 | 138 | in shape |
| R43 | 140 | 140 | 140 | in shape |
| R44 | 141 | 141 | 141 | in shape |
| R45 | 147 | 147 | 147 | in shape |
| R46 | 161 |  | 167,168,169,170,171,172,161,162,163,164,165,166 | pick fund list in flow: ML - 101 - Core Balanced w/MM |
| R47 | 167 |  | 167,168,169,170,171,172,161,162,163,164,165,166 | pick fund list in flow: ML - 103 - Core TargetDate w/MM |
| R48 | 175 |  | 176,175 | pick fund list in flow: Morgan Stanley Blended - 401k |
| R49 | 178 | 178 | 178 | in shape |
| R50 | 189 | 189 | 189 | in shape |
| R51 | 196 | 196 | 196 | in shape |
| R52 | 200 |  | 200,201 | pick fund list in flow: SaveWise PEP - Fidelity |
| R53 | 208 | 208 | 208 | in shape |
| R54 | 210 | 210 | 210 | in shape |
| R55 | 215 | 215 | 215 | in shape |
| R56 | 217 | 217 | 217 | in shape |
| R57 | 218 |  | 218,219 | pick fund list in flow: TFO Advantage PEP - MVAE |
| R58 | 238 | 238 | 238 | in shape |
| R59 | 257 |  | 260,261,262,266,267,268,259,257,258,265,263,264 | pick fund list in flow: Vanguard Mesirow 338 - Active Passive Basic MM |
| R60 | 278 | 278 | 278 | in shape |
| R61 | 279 |  | 279,280,281,282,283,284 | pick fund list in flow: Workplace Benefits PEP - ML 101 Core Balanced |
| R62 | 288 | 288 | 288 | in shape |
| R63 | 290 | 290 | 290 | in shape |
| R64 | 295 | 295 | 295 | in shape |
| R65 | 313 |  | 313,314,315,316,317,318 | pick fund list in flow: Everence PEP AmFunds |
