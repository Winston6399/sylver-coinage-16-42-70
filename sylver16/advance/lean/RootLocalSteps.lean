import FiniteStrategy

namespace Sylver.RootLocalSteps
open FiniteStrategy

theorem step0 : meaning (2,true) :=
  row_sound (r:=⟨2,true,[]⟩)
    (emptySound) (by decide +kernel)

theorem step1 : meaning (42,false) :=
  row_sound (r:=⟨42,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step2 : meaning (2358,false) :=
  row_sound (r:=⟨2358,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step3 : meaning (10,false) :=
  row_sound (r:=⟨10,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step4 : meaning (6,false) :=
  row_sound (r:=⟨6,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step5 : meaning (14,true) :=
  row_sound (r:=⟨14,true,[(2,0),(3,1)]⟩)
    (pushSound (k:=(6,false)) (pushSound (k:=(10,false)) (emptySound) step3) step4) (by decide +kernel)

theorem step6 : meaning (558,false) :=
  row_sound (r:=⟨558,false,[(5,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step7 : meaning (798,false) :=
  row_sound (r:=⟨798,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step8 : meaning (54,false) :=
  row_sound (r:=⟨54,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step9 : meaning (46,false) :=
  row_sound (r:=⟨46,false,[(5,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step10 : meaning (30,false) :=
  row_sound (r:=⟨30,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step11 : meaning (62,true) :=
  row_sound (r:=⟨62,true,[(2,0),(3,1),(4,2),(5,3)]⟩)
    (pushSound (k:=(30,false)) (pushSound (k:=(46,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step1) step8) step9) step10) (by decide +kernel)

theorem step12 : meaning (2110,false) :=
  row_sound (r:=⟨2110,false,[(11,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step11) (by decide +kernel)

theorem step13 : meaning (1086,false) :=
  row_sound (r:=⟨1086,false,[(10,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step11) (by decide +kernel)

theorem step14 : meaning (3134,true) :=
  row_sound (r:=⟨3134,true,[(2,0),(3,1),(4,2),(5,3),(10,4),(11,5)]⟩)
    (pushSound (k:=(1086,false)) (pushSound (k:=(2110,false)) (pushSound (k:=(30,false)) (pushSound (k:=(46,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step1) step8) step9) step10) step12) step13) (by decide +kernel)

theorem step15 : meaning (134718,false) :=
  row_sound (r:=⟨134718,false,[(9,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step16 : meaning (134462,false) :=
  row_sound (r:=⟨134462,false,[(8,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step17 : meaning (542,false) :=
  row_sound (r:=⟨542,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step18 : meaning (574,false) :=
  row_sound (r:=⟨574,false,[(9,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step11) (by decide +kernel)

theorem step19 : meaning (2622,true) :=
  row_sound (r:=⟨2622,true,[(2,0),(3,1),(4,2),(5,3),(9,4),(11,5)]⟩)
    (pushSound (k:=(574,false)) (pushSound (k:=(2110,false)) (pushSound (k:=(542,false)) (pushSound (k:=(558,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step1) step8) step6) step17) step12) step18) (by decide +kernel)

theorem step20 : meaning (35646,false) :=
  row_sound (r:=⟨35646,false,[(8,0)]⟩)
    (pushSound (k:=(2622,true)) (emptySound) step19) (by decide +kernel)

theorem step21 : meaning (1598,true) :=
  row_sound (r:=⟨1598,true,[(2,0),(3,1),(4,2),(5,3),(9,4),(10,5)]⟩)
    (pushSound (k:=(574,false)) (pushSound (k:=(1086,false)) (pushSound (k:=(542,false)) (pushSound (k:=(558,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step1) step8) step6) step17) step13) step18) (by decide +kernel)

theorem step22 : meaning (34622,false) :=
  row_sound (r:=⟨34622,false,[(8,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) step21) (by decide +kernel)

theorem step23 : meaning (3646,false) :=
  row_sound (r:=⟨3646,false,[(9,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step24 : meaning (3390,false) :=
  row_sound (r:=⟨3390,false,[(8,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step25 : meaning (2878,false) :=
  row_sound (r:=⟨2878,false,[(8,0)]⟩)
    (pushSound (k:=(2622,true)) (emptySound) step19) (by decide +kernel)

theorem step26 : meaning (1854,false) :=
  row_sound (r:=⟨1854,false,[(8,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) step21) (by decide +kernel)

theorem step27 : meaning (3902,true) :=
  row_sound (r:=⟨3902,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(9,5),(10,6),(11,7)]⟩)
    (pushSound (k:=(1854,false)) (pushSound (k:=(2878,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(3646,false)) (pushSound (k:=(798,false)) (pushSound (k:=(558,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step6) step7) step23) step24) step25) step26) (by decide +kernel)

theorem step28 : meaning (134974,false) :=
  row_sound (r:=⟨134974,false,[(17,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) step27) (by decide +kernel)

theorem step29 : meaning (36670,false) :=
  row_sound (r:=⟨36670,false,[(15,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) step27) (by decide +kernel)

theorem step30 : meaning (167742,true) :=
  row_sound (r:=⟨167742,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(9,5),(10,6),(11,7),(15,8),(17,9)]⟩)
    (pushSound (k:=(36670,false)) (pushSound (k:=(134974,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(35646,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(134718,false)) (pushSound (k:=(798,false)) (pushSound (k:=(558,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step6) step7) step15) step16) step20) step22) step28) step29) (by decide +kernel)

theorem step31 : meaning (150,false) :=
  row_sound (r:=⟨150,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step32 : meaning (142,false) :=
  row_sound (r:=⟨142,false,[(7,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step33 : meaning (78,false) :=
  row_sound (r:=⟨78,false,[(6,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step34 : meaning (206,true) :=
  row_sound (r:=⟨206,true,[(2,0),(3,1),(6,2),(7,3)]⟩)
    (pushSound (k:=(78,false)) (pushSound (k:=(142,false)) (pushSound (k:=(6,false)) (pushSound (k:=(10,false)) (emptySound) step3) step4) step32) step33) (by decide +kernel)

theorem step35 : meaning (2254,false) :=
  row_sound (r:=⟨2254,false,[(11,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step36 : meaning (158,true) :=
  row_sound (r:=⟨158,true,[(2,0),(3,1),(4,2),(7,3)]⟩)
    (pushSound (k:=(30,false)) (pushSound (k:=(142,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step32) step10) (by decide +kernel)

theorem step37 : meaning (670,false) :=
  row_sound (r:=⟨670,false,[(9,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step38 : meaning (8606,false) :=
  row_sound (r:=⟨8606,false,[(8,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step39 : meaning (414,false) :=
  row_sound (r:=⟨414,false,[(8,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step40 : meaning (926,true) :=
  row_sound (r:=⟨926,true,[(2,0),(3,1),(4,2),(7,3),(8,4),(9,5)]⟩)
    (pushSound (k:=(414,false)) (pushSound (k:=(670,false)) (pushSound (k:=(798,false)) (pushSound (k:=(142,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step32) step7) step37) step39) (by decide +kernel)

theorem step41 : meaning (17310,false) :=
  row_sound (r:=⟨17310,false,[(14,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step40) (by decide +kernel)

theorem step42 : meaning (9118,false) :=
  row_sound (r:=⟨9118,false,[(13,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step40) (by decide +kernel)

theorem step43 : meaning (25502,true) :=
  row_sound (r:=⟨25502,true,[(2,0),(3,1),(4,2),(7,3),(8,4),(9,5),(13,6),(14,7)]⟩)
    (pushSound (k:=(9118,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(8606,false)) (pushSound (k:=(670,false)) (pushSound (k:=(798,false)) (pushSound (k:=(142,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step32) step7) step37) step38) step41) step42) (by decide +kernel)

theorem step44 : meaning (549790,false) :=
  row_sound (r:=⟨549790,false,[(19,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) step43) (by decide +kernel)

theorem step45 : meaning (22,false) :=
  row_sound (r:=⟨22,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step46 : meaning (94,true) :=
  row_sound (r:=⟨94,true,[(2,0),(3,1),(4,2),(6,3)]⟩)
    (pushSound (k:=(30,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step3) step45) step33) step10) (by decide +kernel)

theorem step47 : meaning (2142,false) :=
  row_sound (r:=⟨2142,false,[(11,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step46) (by decide +kernel)

theorem step48 : meaning (606,false) :=
  row_sound (r:=⟨606,false,[(9,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step46) (by decide +kernel)

theorem step49 : meaning (2654,true) :=
  row_sound (r:=⟨2654,true,[(2,0),(3,1),(4,2),(6,3),(9,4),(11,5)]⟩)
    (pushSound (k:=(606,false)) (pushSound (k:=(2142,false)) (pushSound (k:=(542,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step3) step45) step33) step17) step47) step48) (by decide +kernel)

theorem step50 : meaning (11102,false) :=
  row_sound (r:=⟨11102,false,[(8,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step51 : meaning (139090654,false) :=
  row_sound (r:=⟨139090654,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step52 : meaning (286,false) :=
  row_sound (r:=⟨286,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step5) (by decide +kernel)

theorem step53 : meaning (350,false) :=
  row_sound (r:=⟨350,false,[(8,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step46) (by decide +kernel)

theorem step54 : meaning (2398,true) :=
  row_sound (r:=⟨2398,true,[(2,0),(3,1),(4,2),(6,3),(8,4),(11,5)]⟩)
    (pushSound (k:=(350,false)) (pushSound (k:=(2142,false)) (pushSound (k:=(286,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step3) step45) step33) step52) step47) step53) (by decide +kernel)

theorem step55 : meaning (10590,false) :=
  row_sound (r:=⟨10590,false,[(13,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step56 : meaning (2270,false) :=
  row_sound (r:=⟨2270,false,[(6,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step57 : meaning (8670,false) :=
  row_sound (r:=⟨8670,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step58 : meaning (2526,false) :=
  row_sound (r:=⟨2526,false,[(7,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step59 : meaning (10718,true) :=
  row_sound (r:=⟨10718,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(11,6),(13,7)]⟩)
    (pushSound (k:=(2526,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(2270,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(8606,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step38) step55) step56) step57) step58) (by decide +kernel)

theorem step60 : meaning (4340190,false) :=
  row_sound (r:=⟨4340190,false,[(12,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step61 : meaning (17462238,false) :=
  row_sound (r:=⟨17462238,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step62 : meaning (551902,false) :=
  row_sound (r:=⟨551902,false,[(9,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step63 : meaning (2910,false) :=
  row_sound (r:=⟨2910,false,[(8,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step64 : meaning (678622,false) :=
  row_sound (r:=⟨678622,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step65 : meaning (137694,false) :=
  row_sound (r:=⟨137694,false,[(7,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step66 : meaning (676830,false) :=
  row_sound (r:=⟨676830,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step67 : meaning (19166,false) :=
  row_sound (r:=⟨19166,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step68 : meaning (17374,false) :=
  row_sound (r:=⟨17374,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step69 : meaning (3038,false) :=
  row_sound (r:=⟨3038,false,[(6,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step40) (by decide +kernel)

theorem step70 : meaning (19422,true) :=
  row_sound (r:=⟨19422,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(14,8)]⟩)
    (pushSound (k:=(3038,false)) (pushSound (k:=(17374,false)) (pushSound (k:=(2526,false)) (pushSound (k:=(19166,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step41) step63) step67) step58) step68) step69) (by decide +kernel)

theorem step71 : meaning (543710,false) :=
  row_sound (r:=⟨543710,false,[(19,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step70) (by decide +kernel)

theorem step72 : meaning (138206,false) :=
  row_sound (r:=⟨138206,false,[(6,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step40) (by decide +kernel)

theorem step73 : meaning (547550,false) :=
  row_sound (r:=⟨547550,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step74 : meaning (6622,false) :=
  row_sound (r:=⟨6622,false,[(7,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step75 : meaning (545758,false) :=
  row_sound (r:=⟨545758,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step76 : meaning (7134,false) :=
  row_sound (r:=⟨7134,false,[(6,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step40) (by decide +kernel)

theorem step77 : meaning (23518,false) :=
  row_sound (r:=⟨23518,false,[(12,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step70) (by decide +kernel)

theorem step78 : meaning (547806,true) :=
  row_sound (r:=⟨547806,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(14,9),(19,10)]⟩)
    (pushSound (k:=(23518,false)) (pushSound (k:=(7134,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step41) step63) step73) step74) step75) step71) step76) step77) (by decide +kernel)

theorem step79 : meaning (17325022,false) :=
  row_sound (r:=⟨17325022,false,[(24,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step78) (by decide +kernel)

theorem step80 : meaning (154590,false) :=
  row_sound (r:=⟨154590,false,[(12,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step70) (by decide +kernel)

theorem step81 : meaning (678878,false) :=
  row_sound (r:=⟨678878,false,[(17,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step78) (by decide +kernel)

theorem step82 : meaning (17456094,true) :=
  row_sound (r:=⟨17456094,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(14,9),(17,10),(19,11),(24,12)]⟩)
    (pushSound (k:=(678878,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(138206,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(137694,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step41) step63) step64) step65) step66) step71) step72) step79) step80) step81) (by decide +kernel)

theorem step83 : meaning (155868126,false) :=
  row_sound (r:=⟨155868126,false,[(22,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step82) (by decide +kernel)

theorem step84 : meaning (6878,false) :=
  row_sound (r:=⟨6878,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step85 : meaning (14814,false) :=
  row_sound (r:=⟨14814,false,[(12,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step86 : meaning (13278,false) :=
  row_sound (r:=⟨13278,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step87 : meaning (11230,false) :=
  row_sound (r:=⟨11230,false,[(9,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step88 : meaning (15326,true) :=
  row_sound (r:=⟨15326,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(13,9)]⟩)
    (pushSound (k:=(7134,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(13278,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(6878,false)) (pushSound (k:=(11102,false)) (pushSound (k:=(9118,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step42) step50) step84) step85) step86) step87) step76) (by decide +kernel)

theorem step89 : meaning (138558430,false) :=
  row_sound (r:=⟨138558430,false,[(17,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) step88) (by decide +kernel)

theorem step90 : meaning (554204126,false) :=
  row_sound (r:=⟨554204126,false,[(14,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) step88) (by decide +kernel)

theorem step91 : meaning (138574814,false) :=
  row_sound (r:=⟨138574814,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) step43) (by decide +kernel)

theorem step92 : meaning (554335198,false) :=
  row_sound (r:=⟨554335198,false,[(13,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step82) (by decide +kernel)

theorem step93 : meaning (145886,false) :=
  row_sound (r:=⟨145886,false,[(12,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step94 : meaning (685022,false) :=
  row_sound (r:=⟨685022,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step95 : meaning (146398,false) :=
  row_sound (r:=⟨146398,false,[(17,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) step88) (by decide +kernel)

theorem step96 : meaning (555998,false) :=
  row_sound (r:=⟨555998,false,[(14,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) step88) (by decide +kernel)

theorem step97 : meaning (162782,false) :=
  row_sound (r:=⟨162782,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) step43) (by decide +kernel)

theorem step98 : meaning (687070,true) :=
  row_sound (r:=⟨687070,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(13,9),(14,10),(17,11),(19,12)]⟩)
    (pushSound (k:=(162782,false)) (pushSound (k:=(555998,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(551902,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(11102,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step44) step50) step64) step93) step94) step62) step81) step95) step96) step97) (by decide +kernel)

theorem step99 : meaning (139099102,false) :=
  row_sound (r:=⟨139099102,false,[(22,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) step98) (by decide +kernel)

theorem step100 : meaning (4872926,false) :=
  row_sound (r:=⟨4872926,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step49) (by decide +kernel)

theorem step101 : meaning (21650398,false) :=
  row_sound (r:=⟨21650398,false,[(22,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step82) (by decide +kernel)

theorem step102 : meaning (4340702,false) :=
  row_sound (r:=⟨4340702,false,[(17,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) step88) (by decide +kernel)

theorem step103 : meaning (17333214,false) :=
  row_sound (r:=⟨17333214,false,[(14,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) step88) (by decide +kernel)

theorem step104 : meaning (4357086,false) :=
  row_sound (r:=⟨4357086,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) step43) (by decide +kernel)

theorem step105 : meaning (17464286,false) :=
  row_sound (r:=⟨17464286,false,[(13,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step82) (by decide +kernel)

theorem step106 : meaning (4881374,false) :=
  row_sound (r:=⟨4881374,false,[(22,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) step98) (by decide +kernel)

theorem step107 : meaning (21658590,true) :=
  row_sound (r:=⟨21658590,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(13,9),(14,10),(17,11),(19,12),(22,13),(24,14)]⟩)
    (pushSound (k:=(4881374,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(4357086,false)) (pushSound (k:=(17333214,false)) (pushSound (k:=(4340702,false)) (pushSound (k:=(21650398,false)) (pushSound (k:=(551902,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(4872926,false)) (pushSound (k:=(11102,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step44) step50) step100) step60) step61) step62) step101) step102) step103) step104) step105) step106) (by decide +kernel)

theorem step108 : meaning (558529502,false) :=
  row_sound (r:=⟨558529502,false,[(29,0)]⟩)
    (pushSound (k:=(21658590,true)) (emptySound) step107) (by decide +kernel)

theorem step109 : meaning (155876318,false) :=
  row_sound (r:=⟨155876318,false,[(27,0)]⟩)
    (pushSound (k:=(21658590,true)) (emptySound) step107) (by decide +kernel)

theorem step110 : meaning (692747230,true) :=
  row_sound (r:=⟨692747230,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(13,9),(14,10),(17,11),(19,12),(22,13),(24,14),(27,15),(29,16)]⟩)
    (pushSound (k:=(155876318,false)) (pushSound (k:=(558529502,false)) (pushSound (k:=(139099102,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(138574814,false)) (pushSound (k:=(554204126,false)) (pushSound (k:=(138558430,false)) (pushSound (k:=(155868126,false)) (pushSound (k:=(551902,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(139090654,false)) (pushSound (k:=(11102,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step3) step31) step35) step44) step50) step51) step60) step61) step62) step83) step89) step90) step91) step92) step99) step108) step109) (by decide +kernel)

theorem step111 : meaning (170,false) :=
  row_sound (r:=⟨170,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step112 : meaning (149942,false) :=
  row_sound (r:=⟨149942,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step113 : meaning (38,false) :=
  row_sound (r:=⟨38,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step114 : meaning (110,true) :=
  row_sound (r:=⟨110,true,[(2,0),(3,1),(5,2),(6,3)]⟩)
    (pushSound (k:=(46,false)) (pushSound (k:=(78,false)) (pushSound (k:=(38,false)) (pushSound (k:=(42,false)) (emptySound) step1) step113) step33) step9) (by decide +kernel)

theorem step115 : meaning (35054,false) :=
  row_sound (r:=⟨35054,false,[(7,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step116 : meaning (318,false) :=
  row_sound (r:=⟨318,false,[(8,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step11) (by decide +kernel)

theorem step117 : meaning (2366,true) :=
  row_sound (r:=⟨2366,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(11,5)]⟩)
    (pushSound (k:=(318,false)) (pushSound (k:=(2110,false)) (pushSound (k:=(286,false)) (pushSound (k:=(46,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step9) step52) step12) step116) (by decide +kernel)

theorem step118 : meaning (8546750,false) :=
  row_sound (r:=⟨8546750,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step119 : meaning (4241790,false) :=
  row_sound (r:=⟨4241790,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step120 : meaning (182,false) :=
  row_sound (r:=⟨182,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step121 : meaning (6366,false) :=
  row_sound (r:=⟨6366,false,[(6,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step122 : meaning (2238,false) :=
  row_sound (r:=⟨2238,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step123 : meaning (6270,false) :=
  row_sound (r:=⟨6270,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step124 : meaning (238,false) :=
  row_sound (r:=⟨238,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step125 : meaning (222,false) :=
  row_sound (r:=⟨222,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step126 : meaning (190,false) :=
  row_sound (r:=⟨190,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step127 : meaning (126,false) :=
  row_sound (r:=⟨126,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step128 : meaning (254,true) :=
  row_sound (r:=⟨254,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5)]⟩)
    (pushSound (k:=(126,false)) (pushSound (k:=(190,false)) (pushSound (k:=(222,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step125) step126) step127) (by decide +kernel)

theorem step129 : meaning (33022,false) :=
  row_sound (r:=⟨33022,false,[(15,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step128) (by decide +kernel)

theorem step130 : meaning (16638,false) :=
  row_sound (r:=⟨16638,false,[(14,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step128) (by decide +kernel)

theorem step131 : meaning (49406,true) :=
  row_sound (r:=⟨49406,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(14,6),(15,7)]⟩)
    (pushSound (k:=(16638,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(126,false)) (pushSound (k:=(190,false)) (pushSound (k:=(222,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step125) step126) step127) step129) step130) (by decide +kernel)

theorem step132 : meaning (53502,false) :=
  row_sound (r:=⟨53502,false,[(12,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step131) (by decide +kernel)

theorem step133 : meaning (51454,false) :=
  row_sound (r:=⟨51454,false,[(11,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step131) (by decide +kernel)

theorem step134 : meaning (4318,false) :=
  row_sound (r:=⟨4318,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step135 : meaning (4222,false) :=
  row_sound (r:=⟨4222,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step136 : meaning (4350,false) :=
  row_sound (r:=⟨4350,false,[(12,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step128) (by decide +kernel)

theorem step137 : meaning (37118,true) :=
  row_sound (r:=⟨37118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(12,6),(15,7)]⟩)
    (pushSound (k:=(4350,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(4222,false)) (pushSound (k:=(190,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step134) step126) step135) step129) step136) (by decide +kernel)

theorem step138 : meaning (39166,false) :=
  row_sound (r:=⟨39166,false,[(11,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step137) (by decide +kernel)

theorem step139 : meaning (20734,true) :=
  row_sound (r:=⟨20734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(12,6),(14,7)]⟩)
    (pushSound (k:=(4350,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(4222,false)) (pushSound (k:=(190,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step134) step126) step135) step130) step136) (by decide +kernel)

theorem step140 : meaning (22782,false) :=
  row_sound (r:=⟨22782,false,[(11,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step139) (by decide +kernel)

theorem step141 : meaning (55550,true) :=
  row_sound (r:=⟨55550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(22782,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(51454,false)) (pushSound (k:=(53502,false)) (pushSound (k:=(6270,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step115) step121) step122) step123) step132) step133) step138) step140) (by decide +kernel)

theorem step142 : meaning (2162227454,false) :=
  row_sound (r:=⟨2162227454,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step143 : meaning (438,false) :=
  row_sound (r:=⟨438,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step144 : meaning (143838,false) :=
  row_sound (r:=⟨143838,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step145 : meaning (174,true) :=
  row_sound (r:=⟨174,true,[(2,0),(3,1),(5,2),(7,3)]⟩)
    (pushSound (k:=(46,false)) (pushSound (k:=(142,false)) (pushSound (k:=(38,false)) (pushSound (k:=(170,false)) (emptySound) step111) step113) step32) step9) (by decide +kernel)

theorem step146 : meaning (25022,false) :=
  row_sound (r:=⟨25022,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step147 : meaning (12670,false) :=
  row_sound (r:=⟨12670,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step148 : meaning (28926,false) :=
  row_sound (r:=⟨28926,false,[(13,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step139) (by decide +kernel)

theorem step149 : meaning (8382,false) :=
  row_sound (r:=⟨8382,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step150 : meaning (8318,false) :=
  row_sound (r:=⟨8318,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step151 : meaning (8446,false) :=
  row_sound (r:=⟨8446,false,[(13,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step128) (by decide +kernel)

theorem step152 : meaning (24830,true) :=
  row_sound (r:=⟨24830,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(13,6),(14,7)]⟩)
    (pushSound (k:=(8446,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(8318,false)) (pushSound (k:=(8382,false)) (pushSound (k:=(222,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step125) step149) step150) step130) step151) (by decide +kernel)

theorem step153 : meaning (156158,false) :=
  row_sound (r:=⟨156158,false,[(8,0)]⟩)
    (pushSound (k:=(24830,true)) (emptySound) step152) (by decide +kernel)

theorem step154 : meaning (152062,false) :=
  row_sound (r:=⟨152062,false,[(8,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step139) (by decide +kernel)

theorem step155 : meaning (12414,false) :=
  row_sound (r:=⟨12414,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step156 : meaning (12542,true) :=
  row_sound (r:=⟨12542,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(12,6),(13,7)]⟩)
    (pushSound (k:=(4350,false)) (pushSound (k:=(8446,false)) (pushSound (k:=(12414,false)) (pushSound (k:=(8382,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step134) step149) step155) step151) step136) (by decide +kernel)

theorem step157 : meaning (143870,false) :=
  row_sound (r:=⟨143870,false,[(8,0)]⟩)
    (pushSound (k:=(12542,true)) (emptySound) step156) (by decide +kernel)

theorem step158 : meaning (12766,false) :=
  row_sound (r:=⟨12766,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step159 : meaning (25086,false) :=
  row_sound (r:=⟨25086,false,[(8,0)]⟩)
    (pushSound (k:=(24830,true)) (emptySound) step152) (by decide +kernel)

theorem step160 : meaning (20990,false) :=
  row_sound (r:=⟨20990,false,[(8,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step139) (by decide +kernel)

theorem step161 : meaning (12798,false) :=
  row_sound (r:=⟨12798,false,[(8,0)]⟩)
    (pushSound (k:=(12542,true)) (emptySound) step156) (by decide +kernel)

theorem step162 : meaning (29182,true) :=
  row_sound (r:=⟨29182,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(12,7),(13,8),(14,9)]⟩)
    (pushSound (k:=(12798,false)) (pushSound (k:=(20990,false)) (pushSound (k:=(25086,false)) (pushSound (k:=(28926,false)) (pushSound (k:=(12670,false)) (pushSound (k:=(25022,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step111) step143) step124) step158) step146) step147) step148) step159) step160) step161) (by decide +kernel)

theorem step163 : meaning (8417790,false) :=
  row_sound (r:=⟨8417790,false,[(23,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) step162) (by decide +kernel)

theorem step164 : meaning (160254,false) :=
  row_sound (r:=⟨160254,false,[(17,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) step162) (by decide +kernel)

theorem step165 : meaning (8548862,true) :=
  row_sound (r:=⟨8548862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(12,7),(13,8),(14,9),(17,10),(23,11)]⟩)
    (pushSound (k:=(160254,false)) (pushSound (k:=(8417790,false)) (pushSound (k:=(143870,false)) (pushSound (k:=(152062,false)) (pushSound (k:=(156158,false)) (pushSound (k:=(28926,false)) (pushSound (k:=(12670,false)) (pushSound (k:=(25022,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step111) step143) step124) step144) step146) step147) step148) step153) step154) step157) step163) step164) (by decide +kernel)

theorem step166 : meaning (25358846,false) :=
  row_sound (r:=⟨25358846,false,[(15,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) step165) (by decide +kernel)

theorem step167 : meaning (8579582,false) :=
  row_sound (r:=⟨8579582,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step168 : meaning (19061246,false) :=
  row_sound (r:=⟨19061246,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step169 : meaning (2486,false) :=
  row_sound (r:=⟨2486,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step170 : meaning (133566,false) :=
  row_sound (r:=⟨133566,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step171 : meaning (39294,false) :=
  row_sound (r:=⟨39294,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step172 : meaning (168446,false) :=
  row_sound (r:=⟨168446,false,[(8,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step137) (by decide +kernel)

theorem step173 : meaning (2174,false) :=
  row_sound (r:=⟨2174,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step174 : meaning (2302,false) :=
  row_sound (r:=⟨2302,false,[(11,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step128) (by decide +kernel)

theorem step175 : meaning (35070,true) :=
  row_sound (r:=⟨35070,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(15,7)]⟩)
    (pushSound (k:=(2302,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(2174,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(2270,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step115) step56) step122) step173) step129) step174) (by decide +kernel)

theorem step176 : meaning (166398,false) :=
  row_sound (r:=⟨166398,false,[(8,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step175) (by decide +kernel)

theorem step177 : meaning (2286,false) :=
  row_sound (r:=⟨2286,false,[(7,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step178 : meaning (6398,true) :=
  row_sound (r:=⟨6398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7)]⟩)
    (pushSound (k:=(2302,false)) (pushSound (k:=(4350,false)) (pushSound (k:=(6270,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step177) step121) step122) step123) step136) step174) (by decide +kernel)

theorem step179 : meaning (2234878,false) :=
  row_sound (r:=⟨2234878,false,[(8,0)]⟩)
    (pushSound (k:=(6398,true)) (emptySound) step178) (by decide +kernel)

theorem step180 : meaning (2494,false) :=
  row_sound (r:=⟨2494,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step181 : meaning (37374,false) :=
  row_sound (r:=⟨37374,false,[(8,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step137) (by decide +kernel)

theorem step182 : meaning (35326,false) :=
  row_sound (r:=⟨35326,false,[(8,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step175) (by decide +kernel)

theorem step183 : meaning (6654,false) :=
  row_sound (r:=⟨6654,false,[(8,0)]⟩)
    (pushSound (k:=(6398,true)) (emptySound) step178) (by decide +kernel)

theorem step184 : meaning (39422,true) :=
  row_sound (r:=⟨39422,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(6654,false)) (pushSound (k:=(35326,false)) (pushSound (k:=(37374,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(39294,false)) (pushSound (k:=(2494,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(170,false)) (emptySound) step111) step169) step115) step74) step180) step171) step138) step181) step182) step183) (by decide +kernel)

theorem step185 : meaning (2136574,false) :=
  row_sound (r:=⟨2136574,false,[(21,0)]⟩)
    (pushSound (k:=(39422,true)) (emptySound) step184) (by decide +kernel)

theorem step186 : meaning (170494,false) :=
  row_sound (r:=⟨170494,false,[(17,0)]⟩)
    (pushSound (k:=(39422,true)) (emptySound) step184) (by decide +kernel)

theorem step187 : meaning (2267646,true) :=
  row_sound (r:=⟨2267646,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(15,9),(17,10),(21,11)]⟩)
    (pushSound (k:=(170494,false)) (pushSound (k:=(2136574,false)) (pushSound (k:=(2234878,false)) (pushSound (k:=(166398,false)) (pushSound (k:=(168446,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(39294,false)) (pushSound (k:=(133566,false)) (pushSound (k:=(137694,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(170,false)) (emptySound) step111) step169) step115) step65) step170) step171) step138) step172) step176) step179) step185) step186) (by decide +kernel)

theorem step188 : meaning (2153953790,false) :=
  row_sound (r:=⟨2153953790,false,[(13,0)]⟩)
    (pushSound (k:=(2267646,true)) (emptySound) step187) (by decide +kernel)

theorem step189 : meaning (14842366,false) :=
  row_sound (r:=⟨14842366,false,[(11,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) step165) (by decide +kernel)

theorem step190 : meaning (18870,false) :=
  row_sound (r:=⟨18870,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step191 : meaning (27070,false) :=
  row_sound (r:=⟨27070,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step192 : meaning (14743806,false) :=
  row_sound (r:=⟨14743806,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step193 : meaning (41342,false) :=
  row_sound (r:=⟨41342,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step194 : meaning (57598,false) :=
  row_sound (r:=⟨57598,false,[(13,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step131) (by decide +kernel)

theorem step195 : meaning (49662,false) :=
  row_sound (r:=⟨49662,false,[(8,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step131) (by decide +kernel)

theorem step196 : meaning (41214,true) :=
  row_sound (r:=⟨41214,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(13,6),(15,7)]⟩)
    (pushSound (k:=(8446,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(8318,false)) (pushSound (k:=(8382,false)) (pushSound (k:=(222,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step125) step149) step150) step129) step151) (by decide +kernel)

theorem step197 : meaning (41470,false) :=
  row_sound (r:=⟨41470,false,[(8,0)]⟩)
    (pushSound (k:=(41214,true)) (emptySound) step196) (by decide +kernel)

theorem step198 : meaning (57854,true) :=
  row_sound (r:=⟨57854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(13,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(25086,false)) (pushSound (k:=(41470,false)) (pushSound (k:=(49662,false)) (pushSound (k:=(57598,false)) (pushSound (k:=(41342,false)) (pushSound (k:=(25022,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step111) step143) step124) step57) step146) step193) step194) step195) step197) step159) (by decide +kernel)

theorem step199 : meaning (25227774,false) :=
  row_sound (r:=⟨25227774,false,[(12,0)]⟩)
    (pushSound (k:=(57854,true)) (emptySound) step198) (by decide +kernel)

theorem step200 : meaning (8448510,false) :=
  row_sound (r:=⟨8448510,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step201 : meaning (18930174,false) :=
  row_sound (r:=⟨18930174,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step202 : meaning (8638,false) :=
  row_sound (r:=⟨8638,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step203 : meaning (45438,false) :=
  row_sound (r:=⟨45438,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step204 : meaning (45310,false) :=
  row_sound (r:=⟨45310,false,[(12,0)]⟩)
    (pushSound (k:=(41214,true)) (emptySound) step196) (by decide +kernel)

theorem step205 : meaning (45566,true) :=
  row_sound (r:=⟨45566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(12,7),(13,8),(15,9)]⟩)
    (pushSound (k:=(12798,false)) (pushSound (k:=(37374,false)) (pushSound (k:=(41470,false)) (pushSound (k:=(45310,false)) (pushSound (k:=(45438,false)) (pushSound (k:=(8638,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step111) step143) step124) step158) step202) step203) step204) step197) step181) step161) (by decide +kernel)

theorem step206 : meaning (6339070,false) :=
  row_sound (r:=⟨6339070,false,[(11,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step207 : meaning (10430,false) :=
  row_sound (r:=⟨10430,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step208 : meaning (14462,false) :=
  row_sound (r:=⟨14462,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step209 : meaning (26878,false) :=
  row_sound (r:=⟨26878,false,[(11,0)]⟩)
    (pushSound (k:=(24830,true)) (emptySound) step152) (by decide +kernel)

theorem step210 : meaning (2111742,false) :=
  row_sound (r:=⟨2111742,false,[(11,0)]⟩)
    (pushSound (k:=(12542,true)) (emptySound) step156) (by decide +kernel)

theorem step211 : meaning (14590,false) :=
  row_sound (r:=⟨14590,false,[(11,0)]⟩)
    (pushSound (k:=(12542,true)) (emptySound) step156) (by decide +kernel)

theorem step212 : meaning (30974,true) :=
  row_sound (r:=⟨30974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7),(13,8),(14,9)]⟩)
    (pushSound (k:=(14590,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(26878,false)) (pushSound (k:=(28926,false)) (pushSound (k:=(14462,false)) (pushSound (k:=(10430,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step177) step121) step207) step208) step148) step209) step140) step211) (by decide +kernel)

theorem step213 : meaning (4225278,false) :=
  row_sound (r:=⟨4225278,false,[(22,0)]⟩)
    (pushSound (k:=(30974,true)) (emptySound) step212) (by decide +kernel)

theorem step214 : meaning (2128126,false) :=
  row_sound (r:=⟨2128126,false,[(21,0)]⟩)
    (pushSound (k:=(30974,true)) (emptySound) step212) (by decide +kernel)

theorem step215 : meaning (6322430,true) :=
  row_sound (r:=⟨6322430,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7),(13,8),(14,9),(21,10),(22,11)]⟩)
    (pushSound (k:=(2128126,false)) (pushSound (k:=(4225278,false)) (pushSound (k:=(2111742,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(26878,false)) (pushSound (k:=(28926,false)) (pushSound (k:=(14462,false)) (pushSound (k:=(10430,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step177) step121) step207) step208) step148) step209) step140) step210) step213) step214) (by decide +kernel)

theorem step216 : meaning (14711294,false) :=
  row_sound (r:=⟨14711294,false,[(8,0)]⟩)
    (pushSound (k:=(6322430,true)) (emptySound) step215) (by decide +kernel)

theorem step217 : meaning (47486,false) :=
  row_sound (r:=⟨47486,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step218 : meaning (8452350,false) :=
  row_sound (r:=⟨8452350,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step219 : meaning (16833022,false) :=
  row_sound (r:=⟨16833022,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step220 : meaning (47614,false) :=
  row_sound (r:=⟨47614,false,[(11,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step221 : meaning (8419838,false) :=
  row_sound (r:=⟨8419838,false,[(8,0)]⟩)
    (pushSound (k:=(30974,true)) (emptySound) step212) (by decide +kernel)

theorem step222 : meaning (63742,false) :=
  row_sound (r:=⟨63742,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step223 : meaning (61950,false) :=
  row_sound (r:=⟨61950,false,[(12,0)]⟩)
    (pushSound (k:=(57854,true)) (emptySound) step198) (by decide +kernel)

theorem step224 : meaning (59902,false) :=
  row_sound (r:=⟨59902,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step225 : meaning (55806,false) :=
  row_sound (r:=⟨55806,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step226 : meaning (31230,false) :=
  row_sound (r:=⟨31230,false,[(8,0)]⟩)
    (pushSound (k:=(30974,true)) (emptySound) step212) (by decide +kernel)

theorem step227 : meaning (63998,true) :=
  row_sound (r:=⟨63998,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11)]⟩)
    (pushSound (k:=(31230,false)) (pushSound (k:=(47614,false)) (pushSound (k:=(55806,false)) (pushSound (k:=(59902,false)) (pushSound (k:=(61950,false)) (pushSound (k:=(63742,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step217) step222) step223) step224) step225) step220) step226) (by decide +kernel)

theorem step228 : meaning (16841214,false) :=
  row_sound (r:=⟨16841214,false,[(24,0)]⟩)
    (pushSound (k:=(63998,true)) (emptySound) step227) (by decide +kernel)

theorem step229 : meaning (8452606,false) :=
  row_sound (r:=⟨8452606,false,[(23,0)]⟩)
    (pushSound (k:=(63998,true)) (emptySound) step227) (by decide +kernel)

theorem step230 : meaning (25229822,true) :=
  row_sound (r:=⟨25229822,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(23,12),(24,13)]⟩)
    (pushSound (k:=(8452606,false)) (pushSound (k:=(16841214,false)) (pushSound (k:=(8419838,false)) (pushSound (k:=(47614,false)) (pushSound (k:=(16833022,false)) (pushSound (k:=(8448510,false)) (pushSound (k:=(25227774,false)) (pushSound (k:=(8452350,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step217) step218) step199) step200) step219) step220) step221) step228) step229) (by decide +kernel)

theorem step231 : meaning (29424126,false) :=
  row_sound (r:=⟨29424126,false,[(22,0)]⟩)
    (pushSound (k:=(25229822,true)) (emptySound) step230) (by decide +kernel)

theorem step232 : meaning (27326974,false) :=
  row_sound (r:=⟨27326974,false,[(21,0)]⟩)
    (pushSound (k:=(25229822,true)) (emptySound) step230) (by decide +kernel)

theorem step233 : meaning (4258046,false) :=
  row_sound (r:=⟨4258046,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step234 : meaning (16839166,false) :=
  row_sound (r:=⟨16839166,false,[(12,0)]⟩)
    (pushSound (k:=(57854,true)) (emptySound) step198) (by decide +kernel)

theorem step235 : meaning (4241918,false) :=
  row_sound (r:=⟨4241918,false,[(11,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step236 : meaning (4225534,false) :=
  row_sound (r:=⟨4225534,false,[(11,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) step162) (by decide +kernel)

theorem step237 : meaning (4258302,false) :=
  row_sound (r:=⟨4258302,false,[(22,0)]⟩)
    (pushSound (k:=(63998,true)) (emptySound) step227) (by decide +kernel)

theorem step238 : meaning (21035518,true) :=
  row_sound (r:=⟨21035518,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(22,12),(24,13)]⟩)
    (pushSound (k:=(4258302,false)) (pushSound (k:=(16841214,false)) (pushSound (k:=(4225534,false)) (pushSound (k:=(4241918,false)) (pushSound (k:=(16833022,false)) (pushSound (k:=(59902,false)) (pushSound (k:=(16839166,false)) (pushSound (k:=(4258046,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step119) step233) step234) step224) step219) step235) step236) step228) step237) (by decide +kernel)

theorem step239 : meaning (23132670,false) :=
  row_sound (r:=⟨23132670,false,[(21,0)]⟩)
    (pushSound (k:=(21035518,true)) (emptySound) step238) (by decide +kernel)

theorem step240 : meaning (12646654,false) :=
  row_sound (r:=⟨12646654,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step241 : meaning (8450558,false) :=
  row_sound (r:=⟨8450558,false,[(12,0)]⟩)
    (pushSound (k:=(57854,true)) (emptySound) step198) (by decide +kernel)

theorem step242 : meaning (18878,false) :=
  row_sound (r:=⟨18878,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step243 : meaning (6526,false) :=
  row_sound (r:=⟨6526,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step244 : meaning (18686,true) :=
  row_sound (r:=⟨18686,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(14,7)]⟩)
    (pushSound (k:=(2302,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(2174,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(2270,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step177) step56) step122) step173) step130) step174) (by decide +kernel)

theorem step245 : meaning (18942,false) :=
  row_sound (r:=⟨18942,false,[(8,0)]⟩)
    (pushSound (k:=(18686,true)) (emptySound) step244) (by decide +kernel)

theorem step246 : meaning (23038,true) :=
  row_sound (r:=⟨23038,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(14,9)]⟩)
    (pushSound (k:=(6654,false)) (pushSound (k:=(18942,false)) (pushSound (k:=(20990,false)) (pushSound (k:=(22782,false)) (pushSound (k:=(6526,false)) (pushSound (k:=(18878,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step177) step74) step242) step243) step140) step160) step245) step183) (by decide +kernel)

theorem step247 : meaning (12614142,false) :=
  row_sound (r:=⟨12614142,false,[(13,0)]⟩)
    (pushSound (k:=(23038,true)) (emptySound) step246) (by decide +kernel)

theorem step248 : meaning (12646910,true) :=
  row_sound (r:=⟨12646910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(22,12),(23,13)]⟩)
    (pushSound (k:=(4258302,false)) (pushSound (k:=(8452606,false)) (pushSound (k:=(12614142,false)) (pushSound (k:=(4241918,false)) (pushSound (k:=(55806,false)) (pushSound (k:=(8448510,false)) (pushSound (k:=(8450558,false)) (pushSound (k:=(12646654,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step119) step240) step241) step200) step225) step235) step247) step229) step237) (by decide +kernel)

theorem step249 : meaning (14744062,false) :=
  row_sound (r:=⟨14744062,false,[(21,0)]⟩)
    (pushSound (k:=(12646910,true)) (emptySound) step248) (by decide +kernel)

theorem step250 : meaning (31521278,true) :=
  row_sound (r:=⟨31521278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(21,12),(22,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(14744062,false)) (pushSound (k:=(23132670,false)) (pushSound (k:=(27326974,false)) (pushSound (k:=(29424126,false)) (pushSound (k:=(14711294,false)) (pushSound (k:=(6339070,false)) (pushSound (k:=(18930174,false)) (pushSound (k:=(8448510,false)) (pushSound (k:=(25227774,false)) (pushSound (k:=(14743806,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step119) step192) step199) step200) step201) step206) step216) step231) step232) step239) step249) (by decide +kernel)

theorem step251 : meaning (2179004926,false) :=
  row_sound (r:=⟨2179004926,false,[(31,0)]⟩)
    (pushSound (k:=(31521278,true)) (emptySound) step250) (by decide +kernel)

theorem step252 : meaning (16964094,false) :=
  row_sound (r:=⟨16964094,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step253 : meaning (43262,false) :=
  row_sound (r:=⟨43262,false,[(11,0)]⟩)
    (pushSound (k:=(41214,true)) (emptySound) step196) (by decide +kernel)

theorem step254 : meaning (47358,true) :=
  row_sound (r:=⟨47358,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7),(13,8),(15,9)]⟩)
    (pushSound (k:=(14590,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(43262,false)) (pushSound (k:=(45310,false)) (pushSound (k:=(14462,false)) (pushSound (k:=(10430,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step115) step121) step207) step208) step204) step253) step138) step211) (by decide +kernel)

theorem step255 : meaning (4372990,false) :=
  row_sound (r:=⟨4372990,false,[(8,0)]⟩)
    (pushSound (k:=(47358,true)) (emptySound) step254) (by decide +kernel)

theorem step256 : meaning (12745214,false) :=
  row_sound (r:=⟨12745214,false,[(11,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) step165) (by decide +kernel)

theorem step257 : meaning (25360894,false) :=
  row_sound (r:=⟨25360894,false,[(17,0)]⟩)
    (pushSound (k:=(25229822,true)) (emptySound) step230) (by decide +kernel)

theorem step258 : meaning (21166590,false) :=
  row_sound (r:=⟨21166590,false,[(17,0)]⟩)
    (pushSound (k:=(21035518,true)) (emptySound) step238) (by decide +kernel)

theorem step259 : meaning (12777982,false) :=
  row_sound (r:=⟨12777982,false,[(17,0)]⟩)
    (pushSound (k:=(12646910,true)) (emptySound) step248) (by decide +kernel)

theorem step260 : meaning (29555198,true) :=
  row_sound (r:=⟨29555198,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(17,12),(22,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(12777982,false)) (pushSound (k:=(21166590,false)) (pushSound (k:=(25360894,false)) (pushSound (k:=(29424126,false)) (pushSound (k:=(12745214,false)) (pushSound (k:=(4372990,false)) (pushSound (k:=(16964094,false)) (pushSound (k:=(8579582,false)) (pushSound (k:=(25358846,false)) (pushSound (k:=(12646654,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(8546750,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(170,false)) (emptySound) step111) step112) step115) step60) step118) step119) step240) step166) step167) step252) step255) step256) step231) step257) step258) step259) (by decide +kernel)

theorem step261 : meaning (8619489790,false) :=
  row_sound (r:=⟨8619489790,false,[(33,0)]⟩)
    (pushSound (k:=(29555198,true)) (emptySound) step260) (by decide +kernel)

theorem step262 : meaning (10549502,false) :=
  row_sound (r:=⟨10549502,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step263 : meaning (2275838,false) :=
  row_sound (r:=⟨2275838,false,[(13,0)]⟩)
    (pushSound (k:=(2267646,true)) (emptySound) step187) (by decide +kernel)

theorem step264 : meaning (10648062,false) :=
  row_sound (r:=⟨10648062,false,[(11,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) step165) (by decide +kernel)

theorem step265 : meaning (2160894,false) :=
  row_sound (r:=⟨2160894,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step266 : meaning (2144766,false) :=
  row_sound (r:=⟨2144766,false,[(11,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step267 : meaning (2128382,false) :=
  row_sound (r:=⟨2128382,false,[(11,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) step162) (by decide +kernel)

theorem step268 : meaning (2161150,false) :=
  row_sound (r:=⟨2161150,false,[(21,0)]⟩)
    (pushSound (k:=(63998,true)) (emptySound) step227) (by decide +kernel)

theorem step269 : meaning (18938366,true) :=
  row_sound (r:=⟨18938366,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(21,12),(24,13)]⟩)
    (pushSound (k:=(2161150,false)) (pushSound (k:=(16841214,false)) (pushSound (k:=(2128382,false)) (pushSound (k:=(2144766,false)) (pushSound (k:=(18930174,false)) (pushSound (k:=(59902,false)) (pushSound (k:=(16839166,false)) (pushSound (k:=(2160894,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step217) step265) step234) step224) step201) step266) step267) step228) step268) (by decide +kernel)

theorem step270 : meaning (19069438,false) :=
  row_sound (r:=⟨19069438,false,[(17,0)]⟩)
    (pushSound (k:=(18938366,true)) (emptySound) step269) (by decide +kernel)

theorem step271 : meaning (8581630,false) :=
  row_sound (r:=⟨8581630,false,[(15,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) step165) (by decide +kernel)

theorem step272 : meaning (186878,false) :=
  row_sound (r:=⟨186878,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step273 : meaning (178686,false) :=
  row_sound (r:=⟨178686,false,[(8,0)]⟩)
    (pushSound (k:=(47358,true)) (emptySound) step254) (by decide +kernel)

theorem step274 : meaning (8550910,false) :=
  row_sound (r:=⟨8550910,false,[(8,0)]⟩)
    (pushSound (k:=(30974,true)) (emptySound) step212) (by decide +kernel)

theorem step275 : meaning (195070,false) :=
  row_sound (r:=⟨195070,false,[(17,0)]⟩)
    (pushSound (k:=(63998,true)) (emptySound) step227) (by decide +kernel)

theorem step276 : meaning (8583678,true) :=
  row_sound (r:=⟨8583678,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(17,12),(23,13)]⟩)
    (pushSound (k:=(195070,false)) (pushSound (k:=(8452606,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(178686,false)) (pushSound (k:=(186878,false)) (pushSound (k:=(8579582,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(8452350,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(8546750,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(170,false)) (emptySound) step111) step112) step115) step93) step118) step217) step218) step271) step167) step272) step273) step274) step229) step275) (by decide +kernel)

theorem step277 : meaning (10680830,false) :=
  row_sound (r:=⟨10680830,false,[(21,0)]⟩)
    (pushSound (k:=(8583678,true)) (emptySound) step276) (by decide +kernel)

theorem step278 : meaning (27458046,true) :=
  row_sound (r:=⟨27458046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(17,12),(21,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(10680830,false)) (pushSound (k:=(19069438,false)) (pushSound (k:=(25360894,false)) (pushSound (k:=(27326974,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(2275838,false)) (pushSound (k:=(19061246,false)) (pushSound (k:=(8579582,false)) (pushSound (k:=(25358846,false)) (pushSound (k:=(10549502,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(8546750,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(170,false)) (emptySound) step111) step112) step115) step93) step118) step217) step262) step166) step167) step168) step263) step264) step232) step257) step270) step277) (by decide +kernel)

theorem step279 : meaning (8617392638,false) :=
  row_sound (r:=⟨8617392638,false,[(33,0)]⟩)
    (pushSound (k:=(27458046,true)) (emptySound) step278) (by decide +kernel)

theorem step280 : meaning (158142,false) :=
  row_sound (r:=⟨158142,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step281 : meaning (6355198,false) :=
  row_sound (r:=⟨6355198,false,[(13,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step282 : meaning (61694,true) :=
  row_sound (r:=⟨61694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(12,6),(13,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(28926,false)) (pushSound (k:=(45310,false)) (pushSound (k:=(53502,false)) (pushSound (k:=(57598,false)) (pushSound (k:=(12414,false)) (pushSound (k:=(8382,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step111) step120) step124) step134) step149) step155) step194) step132) step204) step148) (by decide +kernel)

theorem step283 : meaning (16970238,false) :=
  row_sound (r:=⟨16970238,false,[(8,0)]⟩)
    (pushSound (k:=(61694,true)) (emptySound) step282) (by decide +kernel)

theorem step284 : meaning (190974,false) :=
  row_sound (r:=⟨190974,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step285 : meaning (6470142,false) :=
  row_sound (r:=⟨6470142,false,[(13,0)]⟩)
    (pushSound (k:=(2267646,true)) (emptySound) step187) (by decide +kernel)

theorem step286 : meaning (6453758,false) :=
  row_sound (r:=⟨6453758,false,[(8,0)]⟩)
    (pushSound (k:=(6322430,true)) (emptySound) step215) (by decide +kernel)

theorem step287 : meaning (2152958,false) :=
  row_sound (r:=⟨2152958,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step288 : meaning (6322686,false) :=
  row_sound (r:=⟨6322686,false,[(11,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) step162) (by decide +kernel)

theorem step289 : meaning (6355454,true) :=
  row_sound (r:=⟨6355454,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(21,12),(22,13)]⟩)
    (pushSound (k:=(2161150,false)) (pushSound (k:=(4258302,false)) (pushSound (k:=(6322686,false)) (pushSound (k:=(6339070,false)) (pushSound (k:=(2152958,false)) (pushSound (k:=(59902,false)) (pushSound (k:=(61950,false)) (pushSound (k:=(6355198,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step111) step190) step115) step85) step191) step119) step281) step223) step224) step287) step206) step288) step237) step268) (by decide +kernel)

theorem step290 : meaning (6486526,false) :=
  row_sound (r:=⟨6486526,false,[(17,0)]⟩)
    (pushSound (k:=(6355454,true)) (emptySound) step289) (by decide +kernel)

theorem step291 : meaning (23263742,true) :=
  row_sound (r:=⟨23263742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(17,12),(21,13),(22,14),(24,15)]⟩)
    (pushSound (k:=(6486526,false)) (pushSound (k:=(19069438,false)) (pushSound (k:=(21166590,false)) (pushSound (k:=(23132670,false)) (pushSound (k:=(6453758,false)) (pushSound (k:=(6470142,false)) (pushSound (k:=(19061246,false)) (pushSound (k:=(190974,false)) (pushSound (k:=(16970238,false)) (pushSound (k:=(6355198,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(158142,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(170,false)) (emptySound) step111) step112) step115) step60) step280) step119) step281) step283) step284) step168) step285) step286) step239) step258) step270) step290) (by decide +kernel)

theorem step292 : meaning (2170747390,false) :=
  row_sound (r:=⟨2170747390,false,[(31,0)]⟩)
    (pushSound (k:=(23263742,true)) (emptySound) step291) (by decide +kernel)

theorem step293 : meaning (2284030,false) :=
  row_sound (r:=⟨2284030,false,[(8,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step141) (by decide +kernel)

theorem step294 : meaning (14875134,true) :=
  row_sound (r:=⟨14875134,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(17,12),(21,13),(22,14),(23,15)]⟩)
    (pushSound (k:=(6486526,false)) (pushSound (k:=(10680830,false)) (pushSound (k:=(12777982,false)) (pushSound (k:=(14744062,false)) (pushSound (k:=(14842366,false)) (pushSound (k:=(6470142,false)) (pushSound (k:=(2284030,false)) (pushSound (k:=(8579582,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(14743806,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(8546750,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(170,false)) (emptySound) step111) step112) step115) step60) step118) step119) step192) step271) step167) step293) step285) step189) step249) step259) step277) step290) (by decide +kernel)

theorem step295 : meaning (2162358782,false) :=
  row_sound (r:=⟨2162358782,false,[(31,0)]⟩)
    (pushSound (k:=(14875134,true)) (emptySound) step294) (by decide +kernel)

theorem step296 : meaning (8621586942,false) :=
  row_sound (r:=⟨8621586942,false,[(17,0)]⟩)
    (pushSound (k:=(31521278,true)) (emptySound) step250) (by decide +kernel)

theorem step297 : meaning (2179135998,false) :=
  row_sound (r:=⟨2179135998,false,[(21,0)]⟩)
    (pushSound (k:=(29555198,true)) (emptySound) step260) (by decide +kernel)

theorem step298 : meaning (10769070590,true) :=
  row_sound (r:=⟨10769070590,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(14,10),(15,11),(17,12),(21,13),(22,14),(23,15),(24,16),(31,17),(33,18)]⟩)
    (pushSound (k:=(2179135998,false)) (pushSound (k:=(8621586942,false)) (pushSound (k:=(2162358782,false)) (pushSound (k:=(2170747390,false)) (pushSound (k:=(8617392638,false)) (pushSound (k:=(8619489790,false)) (pushSound (k:=(2179004926,false)) (pushSound (k:=(14842366,false)) (pushSound (k:=(2153953790,false)) (pushSound (k:=(19061246,false)) (pushSound (k:=(8579582,false)) (pushSound (k:=(25358846,false)) (pushSound (k:=(2162227454,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(8546750,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(170,false)) (emptySound) step111) step112) step115) step60) step118) step119) step142) step166) step167) step168) step188) step189) step251) step261) step279) step292) step295) step296) step297) (by decide +kernel)

theorem step299 : meaning (11702,false) :=
  row_sound (r:=⟨11702,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step300 : meaning (2222,false) :=
  row_sound (r:=⟨2222,false,[(11,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step301 : meaning (1134,false) :=
  row_sound (r:=⟨1134,false,[(10,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step302 : meaning (1262,false) :=
  row_sound (r:=⟨1262,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step34) (by decide +kernel)

theorem step303 : meaning (3310,true) :=
  row_sound (r:=⟨3310,true,[(2,0),(3,1),(5,2),(6,3),(7,4),(10,5),(11,6)]⟩)
    (pushSound (k:=(1262,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(38,false)) (pushSound (k:=(170,false)) (emptySound) step111) step113) step35) step300) step301) step177) step302) (by decide +kernel)

theorem step304 : meaning (560366,false) :=
  row_sound (r:=⟨560366,false,[(15,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step305 : meaning (11454,false) :=
  row_sound (r:=⟨11454,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step306 : meaning (141758,false) :=
  row_sound (r:=⟨141758,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step117) (by decide +kernel)

theorem step307 : meaning (9662,false) :=
  row_sound (r:=⟨9662,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step308 : meaning (3510,false) :=
  row_sound (r:=⟨3510,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step309 : meaning (3262,false) :=
  row_sound (r:=⟨3262,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step310 : meaning (1470,false) :=
  row_sound (r:=⟨1470,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step311 : meaning (3518,true) :=
  row_sound (r:=⟨3518,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(10,6),(11,7)]⟩)
    (pushSound (k:=(1470,false)) (pushSound (k:=(2494,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(414,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(170,false)) (emptySound) step111) step308) step300) step39) step24) step309) step180) step310) (by decide +kernel)

theorem step312 : meaning (134590,false) :=
  row_sound (r:=⟨134590,false,[(17,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step313 : meaning (11710,false) :=
  row_sound (r:=⟨11710,false,[(13,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step314 : meaning (142782,true) :=
  row_sound (r:=⟨142782,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(10,6),(11,7),(13,8),(17,9)]⟩)
    (pushSound (k:=(11710,false)) (pushSound (k:=(134590,false)) (pushSound (k:=(9662,false)) (pushSound (k:=(141758,false)) (pushSound (k:=(11454,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(8606,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step300) step38) step16) step305) step306) step307) step312) step313) (by decide +kernel)

theorem step315 : meaning (667070,false) :=
  row_sound (r:=⟨667070,false,[(19,0)]⟩)
    (pushSound (k:=(142782,true)) (emptySound) step314) (by decide +kernel)

theorem step316 : meaning (1064062,false) :=
  row_sound (r:=⟨1064062,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step317 : meaning (310,false) :=
  row_sound (r:=⟨310,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step318 : meaning (1342,true) :=
  row_sound (r:=⟨1342,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(10,5)]⟩)
    (pushSound (k:=(318,false)) (pushSound (k:=(1086,false)) (pushSound (k:=(286,false)) (pushSound (k:=(46,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) step1) step317) step9) step52) step13) step116) (by decide +kernel)

theorem step319 : meaning (16954750,false) :=
  row_sound (r:=⟨16954750,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step320 : meaning (11390,false) :=
  row_sound (r:=⟨11390,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step321 : meaning (10622,false) :=
  row_sound (r:=⟨10622,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step322 : meaning (140670,false) :=
  row_sound (r:=⟨140670,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step323 : meaning (134526,false) :=
  row_sound (r:=⟨134526,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step324 : meaning (9598,false) :=
  row_sound (r:=⟨9598,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step325 : meaning (3454,false) :=
  row_sound (r:=⟨3454,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step326 : meaning (11646,true) :=
  row_sound (r:=⟨11646,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(13,8)]⟩)
    (pushSound (k:=(3454,false)) (pushSound (k:=(9598,false)) (pushSound (k:=(10622,false)) (pushSound (k:=(11390,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step24) step320) step321) step324) step325) (by decide +kernel)

theorem step327 : meaning (1060222,false) :=
  row_sound (r:=⟨1060222,false,[(20,0)]⟩)
    (pushSound (k:=(11646,true)) (emptySound) step326) (by decide +kernel)

theorem step328 : meaning (142718,false) :=
  row_sound (r:=⟨142718,false,[(17,0)]⟩)
    (pushSound (k:=(11646,true)) (emptySound) step326) (by decide +kernel)

theorem step329 : meaning (1191294,true) :=
  row_sound (r:=⟨1191294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(13,8),(17,9),(20,10)]⟩)
    (pushSound (k:=(142718,false)) (pushSound (k:=(1060222,false)) (pushSound (k:=(134526,false)) (pushSound (k:=(140670,false)) (pushSound (k:=(10622,false)) (pushSound (k:=(11390,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step320) step321) step322) step323) step327) step328) (by decide +kernel)

theorem step330 : meaning (542289278,false) :=
  row_sound (r:=⟨542289278,false,[(15,0)]⟩)
    (pushSound (k:=(1191294,true)) (emptySound) step329) (by decide +kernel)

theorem step331 : meaning (16948606,false) :=
  row_sound (r:=⟨16948606,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step332 : meaning (1195390,false) :=
  row_sound (r:=⟨1195390,false,[(12,0)]⟩)
    (pushSound (k:=(1191294,true)) (emptySound) step329) (by decide +kernel)

theorem step333 : meaning (14718,false) :=
  row_sound (r:=⟨14718,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step334 : meaning (13694,false) :=
  row_sound (r:=⟨13694,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step335 : meaning (7550,false) :=
  row_sound (r:=⟨7550,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step336 : meaning (15742,false) :=
  row_sound (r:=⟨15742,false,[(12,0)]⟩)
    (pushSound (k:=(11646,true)) (emptySound) step326) (by decide +kernel)

theorem step337 : meaning (1064318,true) :=
  row_sound (r:=⟨1064318,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(20,10)]⟩)
    (pushSound (k:=(15742,false)) (pushSound (k:=(7550,false)) (pushSound (k:=(1060222,false)) (pushSound (k:=(13694,false)) (pushSound (k:=(14718,false)) (pushSound (k:=(1064062,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step24) step316) step333) step334) step327) step335) step336) (by decide +kernel)

theorem step338 : meaning (542162302,false) :=
  row_sound (r:=⟨542162302,false,[(15,0)]⟩)
    (pushSound (k:=(1064318,true)) (emptySound) step337) (by decide +kernel)

theorem step339 : meaning (15486,false) :=
  row_sound (r:=⟨15486,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step340 : meaning (144766,false) :=
  row_sound (r:=⟨144766,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step341 : meaning (138622,false) :=
  row_sound (r:=⟨138622,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step342 : meaning (146814,true) :=
  row_sound (r:=⟨146814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(17,10)]⟩)
    (pushSound (k:=(15742,false)) (pushSound (k:=(138622,false)) (pushSound (k:=(142718,false)) (pushSound (k:=(144766,false)) (pushSound (k:=(14718,false)) (pushSound (k:=(15486,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step339) step333) step340) step328) step341) step336) (by decide +kernel)

theorem step343 : meaning (2168634750,false) :=
  row_sound (r:=⟨2168634750,false,[(15,0)]⟩)
    (pushSound (k:=(146814,true)) (emptySound) step342) (by decide +kernel)

theorem step344 : meaning (177534,false) :=
  row_sound (r:=⟨177534,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step345 : meaning (1224062,false) :=
  row_sound (r:=⟨1224062,false,[(15,0)]⟩)
    (pushSound (k:=(1191294,true)) (emptySound) step329) (by decide +kernel)

theorem step346 : meaning (171390,false) :=
  row_sound (r:=⟨171390,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step347 : meaning (1097086,false) :=
  row_sound (r:=⟨1097086,false,[(15,0)]⟩)
    (pushSound (k:=(1064318,true)) (emptySound) step337) (by decide +kernel)

theorem step348 : meaning (179582,false) :=
  row_sound (r:=⟨179582,false,[(15,0)]⟩)
    (pushSound (k:=(146814,true)) (emptySound) step342) (by decide +kernel)

theorem step349 : meaning (1228158,true) :=
  row_sound (r:=⟨1228158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(17,11),(20,12)]⟩)
    (pushSound (k:=(179582,false)) (pushSound (k:=(1097086,false)) (pushSound (k:=(1195390,false)) (pushSound (k:=(171390,false)) (pushSound (k:=(1224062,false)) (pushSound (k:=(177534,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(1064062,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step316) step217) step344) step345) step346) step332) step347) step348) (by decide +kernel)

theorem step350 : meaning (18005374,false) :=
  row_sound (r:=⟨18005374,false,[(24,0)]⟩)
    (pushSound (k:=(1228158,true)) (emptySound) step349) (by decide +kernel)

theorem step351 : meaning (542293374,false) :=
  row_sound (r:=⟨542293374,false,[(22,0)]⟩)
    (pushSound (k:=(1228158,true)) (emptySound) step349) (by decide +kernel)

theorem step352 : meaning (5418366,false) :=
  row_sound (r:=⟨5418366,false,[(15,0)]⟩)
    (pushSound (k:=(1191294,true)) (emptySound) step329) (by decide +kernel)

theorem step353 : meaning (5291390,false) :=
  row_sound (r:=⟨5291390,false,[(15,0)]⟩)
    (pushSound (k:=(1064318,true)) (emptySound) step337) (by decide +kernel)

theorem step354 : meaning (21151102,false) :=
  row_sound (r:=⟨21151102,false,[(15,0)]⟩)
    (pushSound (k:=(146814,true)) (emptySound) step342) (by decide +kernel)

theorem step355 : meaning (5422462,false) :=
  row_sound (r:=⟨5422462,false,[(22,0)]⟩)
    (pushSound (k:=(1228158,true)) (emptySound) step349) (by decide +kernel)

theorem step356 : meaning (22199678,true) :=
  row_sound (r:=⟨22199678,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(17,11),(20,12),(22,13),(24,14)]⟩)
    (pushSound (k:=(5422462,false)) (pushSound (k:=(18005374,false)) (pushSound (k:=(21151102,false)) (pushSound (k:=(5291390,false)) (pushSound (k:=(1195390,false)) (pushSound (k:=(16948606,false)) (pushSound (k:=(5418366,false)) (pushSound (k:=(16954750,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(1064062,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step316) step119) step319) step352) step331) step332) step353) step354) step350) step355) (by decide +kernel)

theorem step357 : meaning (2169683326,false) :=
  row_sound (r:=⟨2169683326,false,[(31,0)]⟩)
    (pushSound (k:=(22199678,true)) (emptySound) step356) (by decide +kernel)

theorem step358 : meaning (559070590,false) :=
  row_sound (r:=⟨559070590,false,[(29,0)]⟩)
    (pushSound (k:=(22199678,true)) (emptySound) step356) (by decide +kernel)

theorem step359 : meaning (2706554238,true) :=
  row_sound (r:=⟨2706554238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(17,11),(20,12),(22,13),(24,14),(29,15),(31,16)]⟩)
    (pushSound (k:=(559070590,false)) (pushSound (k:=(2169683326,false)) (pushSound (k:=(542293374,false)) (pushSound (k:=(18005374,false)) (pushSound (k:=(2168634750,false)) (pushSound (k:=(542162302,false)) (pushSound (k:=(1195390,false)) (pushSound (k:=(16948606,false)) (pushSound (k:=(542289278,false)) (pushSound (k:=(16954750,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(1064062,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step316) step119) step319) step330) step331) step332) step338) step343) step350) step351) step357) step358) (by decide +kernel)

theorem step360 : meaning (286242028926,false) :=
  row_sound (r:=⟨286242028926,false,[(19,0)]⟩)
    (pushSound (k:=(2706554238,true)) (emptySound) step359) (by decide +kernel)

theorem step361 : meaning (1206,false) :=
  row_sound (r:=⟨1206,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step362 : meaning (531582,false) :=
  row_sound (r:=⟨531582,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step363 : meaning (38142,false) :=
  row_sound (r:=⟨38142,false,[(10,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step137) (by decide +kernel)

theorem step364 : meaning (560382,false) :=
  row_sound (r:=⟨560382,false,[(10,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step175) (by decide +kernel)

theorem step365 : meaning (1580286,false) :=
  row_sound (r:=⟨1580286,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step366 : meaning (36078,false) :=
  row_sound (r:=⟨36078,false,[(15,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step367 : meaning (7294,false) :=
  row_sound (r:=⟨7294,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step368 : meaning (36094,false) :=
  row_sound (r:=⟨36094,false,[(10,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step175) (by decide +kernel)

theorem step369 : meaning (7422,false) :=
  row_sound (r:=⟨7422,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step370 : meaning (40190,true) :=
  row_sound (r:=⟨40190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(7422,false)) (pushSound (k:=(36094,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(7294,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step111) step361) step366) step121) step309) step367) step138) step363) step368) step369) (by decide +kernel)

theorem step371 : meaning (1088766,false) :=
  row_sound (r:=⟨1088766,false,[(20,0)]⟩)
    (pushSound (k:=(40190,true)) (emptySound) step370) (by decide +kernel)

theorem step372 : meaning (564478,false) :=
  row_sound (r:=⟨564478,false,[(19,0)]⟩)
    (pushSound (k:=(40190,true)) (emptySound) step370) (by decide +kernel)

theorem step373 : meaning (1613054,true) :=
  row_sound (r:=⟨1613054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(15,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(564478,false)) (pushSound (k:=(1088766,false)) (pushSound (k:=(1580286,false)) (pushSound (k:=(560382,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(531582,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step111) step361) step304) step121) step309) step362) step138) step363) step364) step365) step371) step372) (by decide +kernel)

theorem step374 : meaning (540589310,false) :=
  row_sound (r:=⟨540589310,false,[(13,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step373) (by decide +kernel)

theorem step375 : meaning (9654,false) :=
  row_sound (r:=⟨9654,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step376 : meaning (533950,false) :=
  row_sound (r:=⟨533950,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step377 : meaning (173438,false) :=
  row_sound (r:=⟨173438,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step378 : meaning (42238,false) :=
  row_sound (r:=⟨42238,false,[(10,0)]⟩)
    (pushSound (k:=(41214,true)) (emptySound) step196) (by decide +kernel)

theorem step379 : meaning (172542,false) :=
  row_sound (r:=⟨172542,false,[(8,0)]⟩)
    (pushSound (k:=(41214,true)) (emptySound) step196) (by decide +kernel)

theorem step380 : meaning (1214,false) :=
  row_sound (r:=⟨1214,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step381 : meaning (1150,false) :=
  row_sound (r:=⟨1150,false,[(5,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step46) (by decide +kernel)

theorem step382 : meaning (1278,false) :=
  row_sound (r:=⟨1278,false,[(10,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step128) (by decide +kernel)

theorem step383 : meaning (34046,true) :=
  row_sound (r:=⟨34046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(15,7)]⟩)
    (pushSound (k:=(1278,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(1150,false)) (pushSound (k:=(1214,false)) (pushSound (k:=(222,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(170,false)) (emptySound) step111) step361) step302) step125) step380) step381) step129) step382) (by decide +kernel)

theorem step384 : meaning (689662,false) :=
  row_sound (r:=⟨689662,false,[(8,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step383) (by decide +kernel)

theorem step385 : meaning (9398,false) :=
  row_sound (r:=⟨9398,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step386 : meaning (9406,false) :=
  row_sound (r:=⟨9406,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step145) (by decide +kernel)

theorem step387 : meaning (9342,false) :=
  row_sound (r:=⟨9342,false,[(5,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step46) (by decide +kernel)

theorem step388 : meaning (9470,true) :=
  row_sound (r:=⟨9470,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(13,7)]⟩)
    (pushSound (k:=(1278,false)) (pushSound (k:=(8446,false)) (pushSound (k:=(9342,false)) (pushSound (k:=(9406,false)) (pushSound (k:=(222,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(170,false)) (emptySound) step111) step385) step302) step125) step386) step387) step151) step382) (by decide +kernel)

theorem step389 : meaning (665086,false) :=
  row_sound (r:=⟨665086,false,[(8,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) step388) (by decide +kernel)

theorem step390 : meaning (42366,false) :=
  row_sound (r:=⟨42366,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step391 : meaning (34302,false) :=
  row_sound (r:=⟨34302,false,[(8,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step383) (by decide +kernel)

theorem step392 : meaning (9726,false) :=
  row_sound (r:=⟨9726,false,[(8,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) step388) (by decide +kernel)

theorem step393 : meaning (42494,true) :=
  row_sound (r:=⟨42494,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(13,8),(15,9)]⟩)
    (pushSound (k:=(9726,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(41470,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(42366,false)) (pushSound (k:=(9662,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) step111) step375) step302) step57) step307) step390) step378) step197) step391) step392) (by decide +kernel)

theorem step394 : meaning (566782,false) :=
  row_sound (r:=⟨566782,false,[(19,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) step393) (by decide +kernel)

theorem step395 : meaning (173566,false) :=
  row_sound (r:=⟨173566,false,[(17,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) step393) (by decide +kernel)

theorem step396 : meaning (697854,true) :=
  row_sound (r:=⟨697854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(13,8),(15,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(173566,false)) (pushSound (k:=(566782,false)) (pushSound (k:=(665086,false)) (pushSound (k:=(689662,false)) (pushSound (k:=(172542,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(173438,false)) (pushSound (k:=(533950,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) step111) step375) step302) step57) step376) step377) step378) step379) step384) step389) step394) step395) (by decide +kernel)

theorem step397 : meaning (34446423550,false) :=
  row_sound (r:=⟨34446423550,false,[(12,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) step396) (by decide +kernel)

theorem step398 : meaning (2690297342,false) :=
  row_sound (r:=⟨2690297342,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step399 : meaning (8610553342,false) :=
  row_sound (r:=⟨8610553342,false,[(8,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step373) (by decide +kernel)

theorem step400 : meaning (34434858494,false) :=
  row_sound (r:=⟨34434858494,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step401 : meaning (535998,false) :=
  row_sound (r:=⟨535998,false,[(13,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step402 : meaning (539774,false) :=
  row_sound (r:=⟨539774,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step403 : meaning (570750,false) :=
  row_sound (r:=⟨570750,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step404 : meaning (4238718,false) :=
  row_sound (r:=⟨4238718,false,[(15,0)]⟩)
    (pushSound (k:=(11646,true)) (emptySound) step326) (by decide +kernel)

theorem step405 : meaning (564606,false) :=
  row_sound (r:=⟨564606,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step406 : meaning (540030,false) :=
  row_sound (r:=⟨540030,false,[(12,0)]⟩)
    (pushSound (k:=(11646,true)) (emptySound) step326) (by decide +kernel)

theorem step407 : meaning (46462,false) :=
  row_sound (r:=⟨46462,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step408 : meaning (44414,false) :=
  row_sound (r:=⟨44414,false,[(15,0)]⟩)
    (pushSound (k:=(11646,true)) (emptySound) step326) (by decide +kernel)

theorem step409 : meaning (40318,false) :=
  row_sound (r:=⟨40318,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step410 : meaning (48510,true) :=
  row_sound (r:=⟨48510,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10)]⟩)
    (pushSound (k:=(15742,false)) (pushSound (k:=(40318,false)) (pushSound (k:=(44414,false)) (pushSound (k:=(46462,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(15486,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step24) step339) step217) step407) step408) step409) step336) (by decide +kernel)

theorem step411 : meaning (4242814,false) :=
  row_sound (r:=⟨4242814,false,[(22,0)]⟩)
    (pushSound (k:=(48510,true)) (emptySound) step410) (by decide +kernel)

theorem step412 : meaning (572798,false) :=
  row_sound (r:=⟨572798,false,[(19,0)]⟩)
    (pushSound (k:=(48510,true)) (emptySound) step410) (by decide +kernel)

theorem step413 : meaning (4767102,true) :=
  row_sound (r:=⟨4767102,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(19,11),(22,12)]⟩)
    (pushSound (k:=(572798,false)) (pushSound (k:=(4242814,false)) (pushSound (k:=(540030,false)) (pushSound (k:=(564606,false)) (pushSound (k:=(4238718,false)) (pushSound (k:=(570750,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(539774,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step24) step402) step119) step403) step404) step405) step406) step411) step412) (by decide +kernel)

theorem step414 : meaning (542686590,false) :=
  row_sound (r:=⟨542686590,false,[(20,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step415 : meaning (1621246,false) :=
  row_sound (r:=⟨1621246,false,[(13,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step373) (by decide +kernel)

theorem step416 : meaning (13438,false) :=
  row_sound (r:=⟨13438,false,[(5,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step46) (by decide +kernel)

theorem step417 : meaning (13566,false) :=
  row_sound (r:=⟨13566,false,[(12,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) step388) (by decide +kernel)

theorem step418 : meaning (46334,true) :=
  row_sound (r:=⟨46334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(12,7),(13,8),(15,9)]⟩)
    (pushSound (k:=(13566,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(45310,false)) (pushSound (k:=(13438,false)) (pushSound (k:=(9406,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(170,false)) (emptySound) step111) step385) step302) step134) step386) step416) step204) step378) step363) step417) (by decide +kernel)

theorem step419 : meaning (17348094,false) :=
  row_sound (r:=⟨17348094,false,[(8,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) step418) (by decide +kernel)

theorem step420 : meaning (5811710,false) :=
  row_sound (r:=⟨5811710,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step421 : meaning (18390526,false) :=
  row_sound (r:=⟨18390526,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step422 : meaning (5783038,false) :=
  row_sound (r:=⟨5783038,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step423 : meaning (1096958,false) :=
  row_sound (r:=⟨1096958,false,[(11,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) step418) (by decide +kernel)

theorem step424 : meaning (16823806,false) :=
  row_sound (r:=⟨16823806,false,[(8,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) step418) (by decide +kernel)

theorem step425 : meaning (1093118,false) :=
  row_sound (r:=⟨1093118,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step426 : meaning (17866238,false) :=
  row_sound (r:=⟨17866238,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step427 : meaning (1064446,false) :=
  row_sound (r:=⟨1064446,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step428 : meaning (16825854,false) :=
  row_sound (r:=⟨16825854,false,[(7,0)]⟩)
    (pushSound (k:=(48510,true)) (emptySound) step410) (by decide +kernel)

theorem step429 : meaning (46590,false) :=
  row_sound (r:=⟨46590,false,[(8,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) step418) (by decide +kernel)

theorem step430 : meaning (1089022,false) :=
  row_sound (r:=⟨1089022,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step431 : meaning (48638,false) :=
  row_sound (r:=⟨48638,false,[(7,0)]⟩)
    (pushSound (k:=(48510,true)) (emptySound) step410) (by decide +kernel)

theorem step432 : meaning (1097214,true) :=
  row_sound (r:=⟨1097214,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(20,12)]⟩)
    (pushSound (k:=(48638,false)) (pushSound (k:=(1064446,false)) (pushSound (k:=(1089022,false)) (pushSound (k:=(1093118,false)) (pushSound (k:=(46590,false)) (pushSound (k:=(47614,false)) (pushSound (k:=(1096958,false)) (pushSound (k:=(1097086,false)) (pushSound (k:=(11710,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step366) step85) step313) step347) step423) step220) step429) step425) step430) step427) step431) (by decide +kernel)

theorem step433 : meaning (537968126,false) :=
  row_sound (r:=⟨537968126,false,[(29,0)]⟩)
    (pushSound (k:=(1097214,true)) (emptySound) step432) (by decide +kernel)

theorem step434 : meaning (17874430,false) :=
  row_sound (r:=⟨17874430,false,[(24,0)]⟩)
    (pushSound (k:=(1097214,true)) (emptySound) step432) (by decide +kernel)

theorem step435 : meaning (554745342,true) :=
  row_sound (r:=⟨554745342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(20,12),(24,13),(29,14)]⟩)
    (pushSound (k:=(17874430,false)) (pushSound (k:=(537968126,false)) (pushSound (k:=(16825854,false)) (pushSound (k:=(1064446,false)) (pushSound (k:=(17866238,false)) (pushSound (k:=(1093118,false)) (pushSound (k:=(16823806,false)) (pushSound (k:=(47614,false)) (pushSound (k:=(1096958,false)) (pushSound (k:=(1097086,false)) (pushSound (k:=(11710,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step366) step85) step313) step347) step423) step220) step424) step425) step426) step427) step428) step433) step434) (by decide +kernel)

theorem step436 : meaning (558939646,false) :=
  row_sound (r:=⟨558939646,false,[(22,0)]⟩)
    (pushSound (k:=(554745342,true)) (emptySound) step435) (by decide +kernel)

theorem step437 : meaning (21544446,false) :=
  row_sound (r:=⟨21544446,false,[(7,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step438 : meaning (555269630,false) :=
  row_sound (r:=⟨555269630,false,[(19,0)]⟩)
    (pushSound (k:=(554745342,true)) (emptySound) step435) (by decide +kernel)

theorem step439 : meaning (5815678,false) :=
  row_sound (r:=⟨5815678,false,[(20,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step440 : meaning (570878,false) :=
  row_sound (r:=⟨570878,false,[(8,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) step418) (by decide +kernel)

theorem step441 : meaning (1613310,false) :=
  row_sound (r:=⟨1613310,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step442 : meaning (5291518,false) :=
  row_sound (r:=⟨5291518,false,[(22,0)]⟩)
    (pushSound (k:=(1097214,true)) (emptySound) step432) (by decide +kernel)

theorem step443 : meaning (4767230,false) :=
  row_sound (r:=⟨4767230,false,[(7,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step444 : meaning (1621502,false) :=
  row_sound (r:=⟨1621502,false,[(19,0)]⟩)
    (pushSound (k:=(1097214,true)) (emptySound) step432) (by decide +kernel)

theorem step445 : meaning (5815806,true) :=
  row_sound (r:=⟨5815806,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(19,12),(20,13),(22,14)]⟩)
    (pushSound (k:=(1621502,false)) (pushSound (k:=(4767230,false)) (pushSound (k:=(5291518,false)) (pushSound (k:=(5783038,false)) (pushSound (k:=(1613310,false)) (pushSound (k:=(5811710,false)) (pushSound (k:=(570878,false)) (pushSound (k:=(4241918,false)) (pushSound (k:=(1621246,false)) (pushSound (k:=(5815678,false)) (pushSound (k:=(535998,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step85) step401) step439) step415) step235) step440) step420) step441) step422) step442) step443) step444) (by decide +kernel)

theorem step446 : meaning (542686718,false) :=
  row_sound (r:=⟨542686718,false,[(29,0)]⟩)
    (pushSound (k:=(5815806,true)) (emptySound) step445) (by decide +kernel)

theorem step447 : meaning (22593022,false) :=
  row_sound (r:=⟨22593022,false,[(24,0)]⟩)
    (pushSound (k:=(5815806,true)) (emptySound) step445) (by decide +kernel)

theorem step448 : meaning (559463934,true) :=
  row_sound (r:=⟨559463934,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(19,12),(20,13),(22,14),(24,15),(29,16)]⟩)
    (pushSound (k:=(22593022,false)) (pushSound (k:=(542686718,false)) (pushSound (k:=(555269630,false)) (pushSound (k:=(21544446,false)) (pushSound (k:=(558939646,false)) (pushSound (k:=(5783038,false)) (pushSound (k:=(18390526,false)) (pushSound (k:=(5811710,false)) (pushSound (k:=(17348094,false)) (pushSound (k:=(4241918,false)) (pushSound (k:=(1621246,false)) (pushSound (k:=(542686590,false)) (pushSound (k:=(535998,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step85) step401) step414) step415) step235) step419) step420) step421) step422) step436) step437) step438) step446) step447) (by decide +kernel)

theorem step449 : meaning (275439468030,false) :=
  row_sound (r:=⟨275439468030,false,[(21,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step450 : meaning (2775760382,false) :=
  row_sound (r:=⟨2775760382,false,[(6,0)]⟩)
    (pushSound (k:=(142782,true)) (emptySound) step314) (by decide +kernel)

theorem step451 : meaning (535742,false) :=
  row_sound (r:=⟨535742,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step36) (by decide +kernel)

theorem step452 : meaning (2144510,false) :=
  row_sound (r:=⟨2144510,false,[(21,0)]⟩)
    (pushSound (k:=(47358,true)) (emptySound) step254) (by decide +kernel)

theorem step453 : meaning (2143486,false) :=
  row_sound (r:=⟨2143486,false,[(21,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) step418) (by decide +kernel)

theorem step454 : meaning (11518,false) :=
  row_sound (r:=⟨11518,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step455 : meaning (44286,true) :=
  row_sound (r:=⟨44286,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(13,8),(15,9)]⟩)
    (pushSound (k:=(11518,false)) (pushSound (k:=(36094,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(43262,false)) (pushSound (k:=(11390,false)) (pushSound (k:=(11454,false)) (pushSound (k:=(2270,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(170,false)) (emptySound) step111) step385) step366) step56) step305) step320) step253) step378) step368) step454) (by decide +kernel)

theorem step456 : meaning (568574,false) :=
  row_sound (r:=⟨568574,false,[(19,0)]⟩)
    (pushSound (k:=(44286,true)) (emptySound) step455) (by decide +kernel)

theorem step457 : meaning (2637054,false) :=
  row_sound (r:=⟨2637054,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step458 : meaning (2145534,false) :=
  row_sound (r:=⟨2145534,false,[(12,0)]⟩)
    (pushSound (k:=(44286,true)) (emptySound) step455) (by decide +kernel)

theorem step459 : meaning (572670,false) :=
  row_sound (r:=⟨572670,false,[(10,0)]⟩)
    (pushSound (k:=(47358,true)) (emptySound) step254) (by decide +kernel)

theorem step460 : meaning (2669822,true) :=
  row_sound (r:=⟨2669822,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(11,7),(12,8),(13,9),(15,10),(19,11),(21,12)]⟩)
    (pushSound (k:=(572670,false)) (pushSound (k:=(2145534,false)) (pushSound (k:=(2637054,false)) (pushSound (k:=(564478,false)) (pushSound (k:=(568574,false)) (pushSound (k:=(2143486,false)) (pushSound (k:=(2144510,false)) (pushSound (k:=(539774,false)) (pushSound (k:=(535742,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(170,false)) (emptySound) step111) step385) step304) step121) step451) step402) step452) step453) step456) step372) step457) step458) step459) (by decide +kernel)

theorem step461 : meaning (45188038142,false) :=
  row_sound (r:=⟨45188038142,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step462 : meaning (141023730384382,false) :=
  row_sound (r:=⟨141023730384382,false,[(17,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step463 : meaning (43390,false) :=
  row_sound (r:=⟨43390,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step114) (by decide +kernel)

theorem step464 : meaning (36222,false) :=
  row_sound (r:=⟨36222,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step465 : meaning (1092990,true) :=
  row_sound (r:=⟨1092990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(13,8),(15,9),(20,10)]⟩)
    (pushSound (k:=(44414,false)) (pushSound (k:=(1060222,false)) (pushSound (k:=(36222,false)) (pushSound (k:=(42366,false)) (pushSound (k:=(43390,false)) (pushSound (k:=(11390,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step24) step320) step463) step390) step464) step327) step408) (by decide +kernel)

theorem step466 : meaning (1621374,false) :=
  row_sound (r:=⟨1621374,false,[(12,0)]⟩)
    (pushSound (k:=(1092990,true)) (emptySound) step465) (by decide +kernel)

theorem step467 : meaning (19445246,false) :=
  row_sound (r:=⟨19445246,false,[(10,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step468 : meaning (1617406,false) :=
  row_sound (r:=⟨1617406,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step469 : meaning (20487678,false) :=
  row_sound (r:=⟨20487678,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step470 : meaning (3685886,false) :=
  row_sound (r:=⟨3685886,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step471 : meaning (556842494,false) :=
  row_sound (r:=⟨556842494,false,[(21,0)]⟩)
    (pushSound (k:=(554745342,true)) (emptySound) step435) (by decide +kernel)

theorem step472 : meaning (19447294,false) :=
  row_sound (r:=⟨19447294,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step473 : meaning (540065022,false) :=
  row_sound (r:=⟨540065022,false,[(12,0)]⟩)
    (pushSound (k:=(44286,true)) (emptySound) step455) (by decide +kernel)

theorem step474 : meaning (2143742,false) :=
  row_sound (r:=⟨2143742,false,[(10,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step475 : meaning (3186174,false) :=
  row_sound (r:=⟨3186174,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step476 : meaning (3161598,false) :=
  row_sound (r:=⟨3161598,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step477 : meaning (2145790,false) :=
  row_sound (r:=⟨2145790,false,[(7,0)]⟩)
    (pushSound (k:=(48510,true)) (emptySound) step410) (by decide +kernel)

theorem step478 : meaning (3194366,false) :=
  row_sound (r:=⟨3194366,false,[(21,0)]⟩)
    (pushSound (k:=(1097214,true)) (emptySound) step432) (by decide +kernel)

theorem step479 : meaning (540065278,true) :=
  row_sound (r:=⟨540065278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(20,12),(21,13),(29,14)]⟩)
    (pushSound (k:=(3194366,false)) (pushSound (k:=(537968126,false)) (pushSound (k:=(2145790,false)) (pushSound (k:=(3161598,false)) (pushSound (k:=(3186174,false)) (pushSound (k:=(1093118,false)) (pushSound (k:=(2143742,false)) (pushSound (k:=(2144766,false)) (pushSound (k:=(540065022,false)) (pushSound (k:=(1097086,false)) (pushSound (k:=(11710,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step366) step85) step313) step347) step473) step266) step474) step425) step475) step476) step477) step433) step478) (by decide +kernel)

theorem step480 : meaning (540589566,false) :=
  row_sound (r:=⟨540589566,false,[(19,0)]⟩)
    (pushSound (k:=(540065278,true)) (emptySound) step479) (by decide +kernel)

theorem step481 : meaning (3194110,false) :=
  row_sound (r:=⟨3194110,false,[(12,0)]⟩)
    (pushSound (k:=(44286,true)) (emptySound) step455) (by decide +kernel)

theorem step482 : meaning (18920958,false) :=
  row_sound (r:=⟨18920958,false,[(10,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step483 : meaning (19963390,false) :=
  row_sound (r:=⟨19963390,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step484 : meaning (18923006,false) :=
  row_sound (r:=⟨18923006,false,[(7,0)]⟩)
    (pushSound (k:=(48510,true)) (emptySound) step410) (by decide +kernel)

theorem step485 : meaning (19971582,true) :=
  row_sound (r:=⟨19971582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(20,12),(21,13),(24,14)]⟩)
    (pushSound (k:=(3194366,false)) (pushSound (k:=(17874430,false)) (pushSound (k:=(18923006,false)) (pushSound (k:=(3161598,false)) (pushSound (k:=(19963390,false)) (pushSound (k:=(1093118,false)) (pushSound (k:=(18920958,false)) (pushSound (k:=(2144766,false)) (pushSound (k:=(3194110,false)) (pushSound (k:=(1097086,false)) (pushSound (k:=(11710,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(36078,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step366) step85) step313) step347) step481) step266) step482) step425) step483) step476) step484) step434) step478) (by decide +kernel)

theorem step486 : meaning (20495870,false) :=
  row_sound (r:=⟨20495870,false,[(19,0)]⟩)
    (pushSound (k:=(19971582,true)) (emptySound) step485) (by decide +kernel)

theorem step487 : meaning (557366782,true) :=
  row_sound (r:=⟨557366782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(19,12),(20,13),(21,14),(24,15),(29,16)]⟩)
    (pushSound (k:=(20495870,false)) (pushSound (k:=(540589566,false)) (pushSound (k:=(555269630,false)) (pushSound (k:=(19447294,false)) (pushSound (k:=(556842494,false)) (pushSound (k:=(3685886,false)) (pushSound (k:=(20487678,false)) (pushSound (k:=(1617406,false)) (pushSound (k:=(19445246,false)) (pushSound (k:=(2144766,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(1621374,false)) (pushSound (k:=(535998,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step85) step401) step466) step374) step266) step467) step468) step469) step470) step471) step472) step438) step480) step486) (by decide +kernel)

theorem step488 : meaning (43574279678,false) :=
  row_sound (r:=⟨43574279678,false,[(17,0)]⟩)
    (pushSound (k:=(557366782,true)) (emptySound) step487) (by decide +kernel)

theorem step489 : meaning (1588350,false) :=
  row_sound (r:=⟨1588350,false,[(6,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step14) (by decide +kernel)

theorem step490 : meaning (67810686,false) :=
  row_sound (r:=⟨67810686,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step491 : meaning (695678,false) :=
  row_sound (r:=⟨695678,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step492 : meaning (68828542,false) :=
  row_sound (r:=⟨68828542,false,[(12,0)]⟩)
    (pushSound (k:=(1191294,true)) (emptySound) step329) (by decide +kernel)

theorem step493 : meaning (72007038,false) :=
  row_sound (r:=⟨72007038,false,[(17,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step494 : meaning (68861310,false) :=
  row_sound (r:=⟨68861310,false,[(19,0)]⟩)
    (pushSound (k:=(1228158,true)) (emptySound) step349) (by decide +kernel)

theorem step495 : meaning (701822,false) :=
  row_sound (r:=⟨701822,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step496 : meaning (1719678,false) :=
  row_sound (r:=⟨1719678,false,[(12,0)]⟩)
    (pushSound (k:=(1191294,true)) (emptySound) step329) (by decide +kernel)

theorem step497 : meaning (4898174,false) :=
  row_sound (r:=⟨4898174,false,[(17,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step498 : meaning (1752446,false) :=
  row_sound (r:=⟨1752446,false,[(19,0)]⟩)
    (pushSound (k:=(1228158,true)) (emptySound) step349) (by decide +kernel)

theorem step499 : meaning (5946750,true) :=
  row_sound (r:=⟨5946750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(17,11),(19,12),(20,13),(22,14)]⟩)
    (pushSound (k:=(1752446,false)) (pushSound (k:=(4898174,false)) (pushSound (k:=(5422462,false)) (pushSound (k:=(5815678,false)) (pushSound (k:=(1719678,false)) (pushSound (k:=(695678,false)) (pushSound (k:=(5418366,false)) (pushSound (k:=(701822,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(1588350,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step489) step119) step495) step352) step491) step496) step439) step355) step497) step498) (by decide +kernel)

theorem step500 : meaning (542817662,false) :=
  row_sound (r:=⟨542817662,false,[(29,0)]⟩)
    (pushSound (k:=(5946750,true)) (emptySound) step499) (by decide +kernel)

theorem step501 : meaning (73055614,false) :=
  row_sound (r:=⟨73055614,false,[(26,0)]⟩)
    (pushSound (k:=(5946750,true)) (emptySound) step499) (by decide +kernel)

theorem step502 : meaning (609926526,true) :=
  row_sound (r:=⟨609926526,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(17,11),(19,12),(20,13),(22,14),(26,15),(29,16)]⟩)
    (pushSound (k:=(73055614,false)) (pushSound (k:=(542817662,false)) (pushSound (k:=(68861310,false)) (pushSound (k:=(72007038,false)) (pushSound (k:=(542293374,false)) (pushSound (k:=(542686590,false)) (pushSound (k:=(68828542,false)) (pushSound (k:=(695678,false)) (pushSound (k:=(542289278,false)) (pushSound (k:=(67810686,false)) (pushSound (k:=(4241790,false)) (pushSound (k:=(1588350,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step489) step119) step490) step330) step491) step492) step414) step351) step493) step494) step500) step501) (by decide +kernel)

theorem step503 : meaning (37119245822,false) :=
  row_sound (r:=⟨37119245822,false,[(7,0)]⟩)
    (pushSound (k:=(609926526,true)) (emptySound) step502) (by decide +kernel)

theorem step504 : meaning (17479038,false) :=
  row_sound (r:=⟨17479038,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step318) (by decide +kernel)

theorem step505 : meaning (17472894,false) :=
  row_sound (r:=⟨17472894,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step506 : meaning (167294,false) :=
  row_sound (r:=⟨167294,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step54) (by decide +kernel)

theorem step507 : meaning (175486,true) :=
  row_sound (r:=⟨175486,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(13,8),(15,9),(17,10)]⟩)
    (pushSound (k:=(44414,false)) (pushSound (k:=(142718,false)) (pushSound (k:=(167294,false)) (pushSound (k:=(173438,false)) (pushSound (k:=(43390,false)) (pushSound (k:=(11390,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step320) step463) step377) step506) step328) step408) (by decide +kernel)

theorem step508 : meaning (17481086,false) :=
  row_sound (r:=⟨17481086,false,[(12,0)]⟩)
    (pushSound (k:=(175486,true)) (emptySound) step507) (by decide +kernel)

theorem step509 : meaning (18529662,true) :=
  row_sound (r:=⟨18529662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(10,6),(11,7),(12,8),(13,9),(15,10),(17,11),(19,12),(20,13),(24,14)]⟩)
    (pushSound (k:=(1752446,false)) (pushSound (k:=(17481086,false)) (pushSound (k:=(18005374,false)) (pushSound (k:=(1621374,false)) (pushSound (k:=(1719678,false)) (pushSound (k:=(17472894,false)) (pushSound (k:=(1224062,false)) (pushSound (k:=(17479038,false)) (pushSound (k:=(47486,false)) (pushSound (k:=(1588350,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(10590,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step1) step2) step301) step55) step16) step489) step217) step504) step345) step505) step496) step466) step350) step508) step498) (by decide +kernel)

theorem step510 : meaning (559594878,false) :=
  row_sound (r:=⟨559594878,false,[(22,0)]⟩)
    (pushSound (k:=(18529662,true)) (emptySound) step509) (by decide +kernel)

theorem step511 : meaning (19576318,false) :=
  row_sound (r:=⟨19576318,false,[(12,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) step396) (by decide +kernel)

theorem step512 : meaning (542813694,false) :=
  row_sound (r:=⟨542813694,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) step59) (by decide +kernel)

theorem step513 : meaning (8011262,false) :=
  row_sound (r:=⟨8011262,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step514 : meaning (561167870,false) :=
  row_sound (r:=⟨561167870,false,[(6,0)]⟩)
    (pushSound (k:=(142782,true)) (emptySound) step314) (by decide +kernel)

theorem step515 : meaning (8613707262,false) :=
  row_sound (r:=⟨8613707262,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step516 : meaning (284027436542,false) :=
  row_sound (r:=⟨284027436542,false,[(17,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step517 : meaning (9147432446,false) :=
  row_sound (r:=⟨9147432446,false,[(7,0)]⟩)
    (pushSound (k:=(18529662,true)) (emptySound) step509) (by decide +kernel)

theorem step518 : meaning (2668030,false) :=
  row_sound (r:=⟨2668030,false,[(10,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) step205) (by decide +kernel)

theorem step519 : meaning (3710462,false) :=
  row_sound (r:=⟨3710462,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step311) (by decide +kernel)

theorem step520 : meaning (7880190,false) :=
  row_sound (r:=⟨7880190,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step521 : meaning (544259582,false) :=
  row_sound (r:=⟨544259582,false,[(22,0)]⟩)
    (pushSound (k:=(540065278,true)) (emptySound) step479) (by decide +kernel)

theorem step522 : meaning (6864382,false) :=
  row_sound (r:=⟨6864382,false,[(7,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step523 : meaning (7912958,false) :=
  row_sound (r:=⟨7912958,false,[(21,0)]⟩)
    (pushSound (k:=(5815806,true)) (emptySound) step445) (by decide +kernel)

theorem step524 : meaning (544783870,true) :=
  row_sound (r:=⟨544783870,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(19,12),(20,13),(21,14),(22,15),(29,16)]⟩)
    (pushSound (k:=(7912958,false)) (pushSound (k:=(540589566,false)) (pushSound (k:=(542686718,false)) (pushSound (k:=(6864382,false)) (pushSound (k:=(544259582,false)) (pushSound (k:=(7880190,false)) (pushSound (k:=(3710462,false)) (pushSound (k:=(5811710,false)) (pushSound (k:=(2668030,false)) (pushSound (k:=(6339070,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(542686590,false)) (pushSound (k:=(535998,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step85) step401) step414) step374) step206) step518) step420) step519) step520) step521) step522) step446) step480) step523) (by decide +kernel)

theorem step525 : meaning (544914942,false) :=
  row_sound (r:=⟨544914942,false,[(17,0)]⟩)
    (pushSound (k:=(544783870,true)) (emptySound) step524) (by decide +kernel)

theorem step526 : meaning (3718398,false) :=
  row_sound (r:=⟨3718398,false,[(13,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step373) (by decide +kernel)

theorem step527 : meaning (24165886,false) :=
  row_sound (r:=⟨24165886,false,[(22,0)]⟩)
    (pushSound (k:=(19971582,true)) (emptySound) step485) (by decide +kernel)

theorem step528 : meaning (23641598,false) :=
  row_sound (r:=⟨23641598,false,[(7,0)]⟩)
    (pushSound (k:=(4767102,true)) (emptySound) step413) (by decide +kernel)

theorem step529 : meaning (24690174,true) :=
  row_sound (r:=⟨24690174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(19,12),(20,13),(21,14),(22,15),(24,16)]⟩)
    (pushSound (k:=(7912958,false)) (pushSound (k:=(20495870,false)) (pushSound (k:=(22593022,false)) (pushSound (k:=(23641598,false)) (pushSound (k:=(24165886,false)) (pushSound (k:=(7880190,false)) (pushSound (k:=(20487678,false)) (pushSound (k:=(5811710,false)) (pushSound (k:=(19445246,false)) (pushSound (k:=(6339070,false)) (pushSound (k:=(3718398,false)) (pushSound (k:=(5815678,false)) (pushSound (k:=(535998,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step85) step401) step439) step526) step206) step467) step420) step469) step520) step527) step528) step447) step486) step523) (by decide +kernel)

theorem step530 : meaning (8614755838,false) :=
  row_sound (r:=⟨8614755838,false,[(17,0)]⟩)
    (pushSound (k:=(24690174,true)) (emptySound) step529) (by decide +kernel)

theorem step531 : meaning (20618750,false) :=
  row_sound (r:=⟨20618750,false,[(8,0)]⟩)
    (pushSound (k:=(1613054,true)) (emptySound) step373) (by decide +kernel)

theorem step532 : meaning (561561086,false) :=
  row_sound (r:=⟨561561086,false,[(21,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step533 : meaning (23772670,false) :=
  row_sound (r:=⟨23772670,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step534 : meaning (559595006,false) :=
  row_sound (r:=⟨559595006,false,[(17,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step535 : meaning (557497854,false) :=
  row_sound (r:=⟨557497854,false,[(7,0)]⟩)
    (pushSound (k:=(18529662,true)) (emptySound) step509) (by decide +kernel)

theorem step536 : meaning (24821246,false) :=
  row_sound (r:=⟨24821246,false,[(17,0)]⟩)
    (pushSound (k:=(24690174,true)) (emptySound) step529) (by decide +kernel)

theorem step537 : meaning (561692158,true) :=
  row_sound (r:=⟨561692158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15),(22,16),(24,17),(29,18)]⟩)
    (pushSound (k:=(24821246,false)) (pushSound (k:=(544914942,false)) (pushSound (k:=(557497854,false)) (pushSound (k:=(559595006,false)) (pushSound (k:=(23772670,false)) (pushSound (k:=(561167870,false)) (pushSound (k:=(561561086,false)) (pushSound (k:=(8011262,false)) (pushSound (k:=(20618750,false)) (pushSound (k:=(542813694,false)) (pushSound (k:=(19576318,false)) (pushSound (k:=(6470142,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(559594878,false)) (pushSound (k:=(667070,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step60) step315) step510) step374) step285) step511) step512) step531) step513) step532) step514) step533) step534) step535) step525) step536) (by decide +kernel)

theorem step538 : meaning (275439599102,false) :=
  row_sound (r:=⟨275439599102,false,[(38,0)]⟩)
    (pushSound (k:=(561692158,true)) (emptySound) step537) (by decide +kernel)

theorem step539 : meaning (9151626750,false) :=
  row_sound (r:=⟨9151626750,false,[(33,0)]⟩)
    (pushSound (k:=(561692158,true)) (emptySound) step537) (by decide +kernel)

theorem step540 : meaning (284029533694,true) :=
  row_sound (r:=⟨284029533694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15),(22,16),(24,17),(29,18),(33,19),(38,20)]⟩)
    (pushSound (k:=(9151626750,false)) (pushSound (k:=(275439599102,false)) (pushSound (k:=(8614755838,false)) (pushSound (k:=(544914942,false)) (pushSound (k:=(9147432446,false)) (pushSound (k:=(284027436542,false)) (pushSound (k:=(8613707262,false)) (pushSound (k:=(561167870,false)) (pushSound (k:=(275439468030,false)) (pushSound (k:=(8011262,false)) (pushSound (k:=(8610553342,false)) (pushSound (k:=(542813694,false)) (pushSound (k:=(19576318,false)) (pushSound (k:=(6470142,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(559594878,false)) (pushSound (k:=(667070,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step60) step315) step510) step374) step285) step511) step512) step399) step513) step449) step514) step515) step516) step517) step525) step530) step538) step539) (by decide +kernel)

theorem step541 : meaning (141023665372670,false) :=
  row_sound (r:=⟨141023665372670,false,[(31,0)]⟩)
    (pushSound (k:=(284029533694,true)) (emptySound) step540) (by decide +kernel)

theorem step542 : meaning (45189086718,false) :=
  row_sound (r:=⟨45189086718,false,[(17,0)]⟩)
    (pushSound (k:=(24690174,true)) (emptySound) step529) (by decide +kernel)

theorem step543 : meaning (318456380926,false) :=
  row_sound (r:=⟨318456380926,false,[(26,0)]⟩)
    (pushSound (k:=(284029533694,true)) (emptySound) step540) (by decide +kernel)

theorem step544 : meaning (277584985470,false) :=
  row_sound (r:=⟨277584985470,false,[(22,0)]⟩)
    (pushSound (k:=(18529662,true)) (emptySound) step509) (by decide +kernel)

theorem step545 : meaning (2708651518,false) :=
  row_sound (r:=⟨2708651518,false,[(6,0)]⟩)
    (pushSound (k:=(142782,true)) (emptySound) step314) (by decide +kernel)

theorem step546 : meaning (2171256318,false) :=
  row_sound (r:=⟨2171256318,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step547 : meaning (277584985598,false) :=
  row_sound (r:=⟨277584985598,false,[(17,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step548 : meaning (2692398590,false) :=
  row_sound (r:=⟨2692398590,false,[(17,0)]⟩)
    (pushSound (k:=(544783870,true)) (emptySound) step524) (by decide +kernel)

theorem step549 : meaning (2172304894,false) :=
  row_sound (r:=⟨2172304894,false,[(17,0)]⟩)
    (pushSound (k:=(24690174,true)) (emptySound) step529) (by decide +kernel)

theorem step550 : meaning (2709175806,false) :=
  row_sound (r:=⟨2709175806,false,[(31,0)]⟩)
    (pushSound (k:=(561692158,true)) (emptySound) step537) (by decide +kernel)

theorem step551 : meaning (277587082750,true) :=
  row_sound (r:=⟨277587082750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15),(22,16),(24,17),(29,18),(31,19),(38,20)]⟩)
    (pushSound (k:=(2709175806,false)) (pushSound (k:=(275439599102,false)) (pushSound (k:=(2172304894,false)) (pushSound (k:=(2692398590,false)) (pushSound (k:=(557497854,false)) (pushSound (k:=(277584985598,false)) (pushSound (k:=(2171256318,false)) (pushSound (k:=(2708651518,false)) (pushSound (k:=(275439468030,false)) (pushSound (k:=(8011262,false)) (pushSound (k:=(20618750,false)) (pushSound (k:=(2690297342,false)) (pushSound (k:=(19576318,false)) (pushSound (k:=(2153953790,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(277584985470,false)) (pushSound (k:=(667070,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step60) step315) step544) step374) step188) step511) step398) step531) step513) step449) step545) step546) step547) step535) step548) step549) step538) step550) (by decide +kernel)

theorem step552 : meaning (312013929982,false) :=
  row_sound (r:=⟨312013929982,false,[(26,0)]⟩)
    (pushSound (k:=(277587082750,true)) (emptySound) step551) (by decide +kernel)

theorem step553 : meaning (86685182,false) :=
  row_sound (r:=⟨86685182,false,[(12,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) step396) (by decide +kernel)

theorem step554 : meaning (75120126,false) :=
  row_sound (r:=⟨75120126,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step303) (by decide +kernel)

theorem step555 : meaning (10828299774,false) :=
  row_sound (r:=⟨10828299774,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step556 : meaning (286242029054,false) :=
  row_sound (r:=⟨286242029054,false,[(17,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step557 : meaning (9214541310,false) :=
  row_sound (r:=⟨9214541310,false,[(17,0)]⟩)
    (pushSound (k:=(557366782,true)) (emptySound) step487) (by decide +kernel)

theorem step558 : meaning (2759507454,false) :=
  row_sound (r:=⟨2759507454,false,[(7,0)]⟩)
    (pushSound (k:=(609926526,true)) (emptySound) step502) (by decide +kernel)

theorem step559 : meaning (286177017342,false) :=
  row_sound (r:=⟨286177017342,false,[(31,0)]⟩)
    (pushSound (k:=(284029533694,true)) (emptySound) step540) (by decide +kernel)

theorem step560 : meaning (10829348350,false) :=
  row_sound (r:=⟨10829348350,false,[(17,0)]⟩)
    (pushSound (k:=(24690174,true)) (emptySound) step529) (by decide +kernel)

theorem step561 : meaning (284096642558,false) :=
  row_sound (r:=⟨284096642558,false,[(26,0)]⟩)
    (pushSound (k:=(284029533694,true)) (emptySound) step540) (by decide +kernel)

theorem step562 : meaning (277654191614,false) :=
  row_sound (r:=⟨277654191614,false,[(26,0)]⟩)
    (pushSound (k:=(277587082750,true)) (emptySound) step551) (by decide +kernel)

theorem step563 : meaning (2707078526,false) :=
  row_sound (r:=⟨2707078526,false,[(22,0)]⟩)
    (pushSound (k:=(18529662,true)) (emptySound) step509) (by decide +kernel)

theorem step564 : meaning (10761190910,false) :=
  row_sound (r:=⟨10761190910,false,[(8,0)]⟩)
    (pushSound (k:=(2669822,true)) (emptySound) step460) (by decide +kernel)

theorem step565 : meaning (11297013246,false) :=
  row_sound (r:=⟨11297013246,false,[(17,0)]⟩)
    (pushSound (k:=(559463934,true)) (emptySound) step448) (by decide +kernel)

theorem step566 : meaning (10762239486,false) :=
  row_sound (r:=⟨10762239486,false,[(17,0)]⟩)
    (pushSound (k:=(24690174,true)) (emptySound) step529) (by decide +kernel)

theorem step567 : meaning (11299110398,true) :=
  row_sound (r:=⟨11299110398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15),(22,16),(24,17),(29,18),(31,19),(33,20)]⟩)
    (pushSound (k:=(2709175806,false)) (pushSound (k:=(9151626750,false)) (pushSound (k:=(10762239486,false)) (pushSound (k:=(2692398590,false)) (pushSound (k:=(9147432446,false)) (pushSound (k:=(11297013246,false)) (pushSound (k:=(10761190910,false)) (pushSound (k:=(2708651518,false)) (pushSound (k:=(561561086,false)) (pushSound (k:=(8011262,false)) (pushSound (k:=(8610553342,false)) (pushSound (k:=(2690297342,false)) (pushSound (k:=(19576318,false)) (pushSound (k:=(2153953790,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(2707078526,false)) (pushSound (k:=(667070,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step60) step315) step563) step374) step188) step511) step398) step399) step513) step532) step545) step564) step565) step517) step548) step566) step539) step550) (by decide +kernel)

theorem step568 : meaning (11366219262,false) :=
  row_sound (r:=⟨11366219262,false,[(26,0)]⟩)
    (pushSound (k:=(11299110398,true)) (emptySound) step567) (by decide +kernel)

theorem step569 : meaning (286244126206,true) :=
  row_sound (r:=⟨286244126206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15),(22,16),(24,17),(26,18),(29,19),(31,20),(33,21),(38,22)]⟩)
    (pushSound (k:=(11366219262,false)) (pushSound (k:=(277654191614,false)) (pushSound (k:=(284096642558,false)) (pushSound (k:=(10829348350,false)) (pushSound (k:=(286177017342,false)) (pushSound (k:=(2759507454,false)) (pushSound (k:=(9214541310,false)) (pushSound (k:=(286242029054,false)) (pushSound (k:=(10828299774,false)) (pushSound (k:=(2775760382,false)) (pushSound (k:=(275439468030,false)) (pushSound (k:=(75120126,false)) (pushSound (k:=(8610553342,false)) (pushSound (k:=(2690297342,false)) (pushSound (k:=(86685182,false)) (pushSound (k:=(2153953790,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(286242028926,false)) (pushSound (k:=(667070,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step60) step315) step360) step374) step188) step553) step398) step399) step554) step449) step450) step555) step556) step557) step558) step559) step560) step561) step562) step568) (by decide +kernel)

theorem step570 : meaning (141023732481534,false) :=
  row_sound (r:=⟨141023732481534,false,[(47,0)]⟩)
    (pushSound (k:=(286244126206,true)) (emptySound) step569) (by decide +kernel)

theorem step571 : meaning (45725957630,false) :=
  row_sound (r:=⟨45725957630,false,[(26,0)]⟩)
    (pushSound (k:=(11299110398,true)) (emptySound) step567) (by decide +kernel)

theorem step572 : meaning (320603864574,false) :=
  row_sound (r:=⟨320603864574,false,[(35,0)]⟩)
    (pushSound (k:=(286244126206,true)) (emptySound) step569) (by decide +kernel)

theorem step573 : meaning (141058092219902,true) :=
  row_sound (r:=⟨141058092219902,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15),(22,16),(24,17),(26,18),(29,19),(31,20),(33,21),(35,22),(38,23),(47,24)]⟩)
    (pushSound (k:=(320603864574,false)) (pushSound (k:=(45725957630,false)) (pushSound (k:=(141023732481534,false)) (pushSound (k:=(312013929982,false)) (pushSound (k:=(318456380926,false)) (pushSound (k:=(45189086718,false)) (pushSound (k:=(141023665372670,false)) (pushSound (k:=(37119245822,false)) (pushSound (k:=(43574279678,false)) (pushSound (k:=(141023730384382,false)) (pushSound (k:=(45188038142,false)) (pushSound (k:=(2775760382,false)) (pushSound (k:=(275439468030,false)) (pushSound (k:=(34434858494,false)) (pushSound (k:=(8610553342,false)) (pushSound (k:=(2690297342,false)) (pushSound (k:=(34446423550,false)) (pushSound (k:=(2153953790,false)) (pushSound (k:=(540589310,false)) (pushSound (k:=(286242028926,false)) (pushSound (k:=(667070,false)) (pushSound (k:=(4340190,false)) (pushSound (k:=(560366,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(170,false)) (emptySound) step111) step299) step304) step60) step315) step360) step374) step188) step397) step398) step399) step400) step449) step450) step461) step462) step488) step503) step541) step542) step543) step552) step570) step571) step572) (by decide +kernel)

end Sylver.RootLocalSteps
