import FiniteStrategy

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step0 : meaning (2,true) :=
  row_sound (r:=⟨2,true,[]⟩)
    (emptySound) (by decide +kernel)

theorem step1 : meaning (2730,false) :=
  row_sound (r:=⟨2730,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step2 : meaning (9588150,false) :=
  row_sound (r:=⟨9588150,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step3 : meaning (42,false) :=
  row_sound (r:=⟨42,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step4 : meaning (38,false) :=
  row_sound (r:=⟨38,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step5 : meaning (10,false) :=
  row_sound (r:=⟨10,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step6 : meaning (6,false) :=
  row_sound (r:=⟨6,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step7 : meaning (14,true) :=
  row_sound (r:=⟨14,true,[(2,0),(3,1)]⟩)
    (pushSound (k:=(6,false)) (pushSound (k:=(10,false)) (emptySound) step5) step6) (by decide +kernel)

theorem step8 : meaning (78,false) :=
  row_sound (r:=⟨78,false,[(6,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step9 : meaning (558,false) :=
  row_sound (r:=⟨558,false,[(5,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step10 : meaning (46,false) :=
  row_sound (r:=⟨46,false,[(5,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step11 : meaning (110,true) :=
  row_sound (r:=⟨110,true,[(2,0),(3,1),(5,2),(6,3)]⟩)
    (pushSound (k:=(46,false)) (pushSound (k:=(78,false)) (pushSound (k:=(38,false)) (pushSound (k:=(42,false)) (emptySound) step3) step4) step8) step10) (by decide +kernel)

theorem step12 : meaning (1134,false) :=
  row_sound (r:=⟨1134,false,[(10,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step13 : meaning (622,false) :=
  row_sound (r:=⟨622,false,[(9,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step14 : meaning (1646,true) :=
  row_sound (r:=⟨1646,true,[(2,0),(3,1),(5,2),(6,3),(9,4),(10,5)]⟩)
    (pushSound (k:=(622,false)) (pushSound (k:=(1134,false)) (pushSound (k:=(558,false)) (pushSound (k:=(78,false)) (pushSound (k:=(38,false)) (pushSound (k:=(42,false)) (emptySound) step3) step4) step8) step9) step12) step13) (by decide +kernel)

theorem step15 : meaning (143183598,false) :=
  row_sound (r:=⟨143183598,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step16 : meaning (150,false) :=
  row_sound (r:=⟨150,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step17 : meaning (142,false) :=
  row_sound (r:=⟨142,false,[(7,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step18 : meaning (206,true) :=
  row_sound (r:=⟨206,true,[(2,0),(3,1),(6,2),(7,3)]⟩)
    (pushSound (k:=(78,false)) (pushSound (k:=(142,false)) (pushSound (k:=(6,false)) (pushSound (k:=(10,false)) (emptySound) step5) step6) step17) step8) (by decide +kernel)

theorem step19 : meaning (2254,false) :=
  row_sound (r:=⟨2254,false,[(11,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step20 : meaning (798,false) :=
  row_sound (r:=⟨798,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step21 : meaning (30,false) :=
  row_sound (r:=⟨30,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step22 : meaning (158,true) :=
  row_sound (r:=⟨158,true,[(2,0),(3,1),(4,2),(7,3)]⟩)
    (pushSound (k:=(30,false)) (pushSound (k:=(142,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step5) step16) step17) step21) (by decide +kernel)

theorem step23 : meaning (670,false) :=
  row_sound (r:=⟨670,false,[(9,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step22) (by decide +kernel)

theorem step24 : meaning (414,false) :=
  row_sound (r:=⟨414,false,[(8,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step22) (by decide +kernel)

theorem step25 : meaning (926,true) :=
  row_sound (r:=⟨926,true,[(2,0),(3,1),(4,2),(7,3),(8,4),(9,5)]⟩)
    (pushSound (k:=(414,false)) (pushSound (k:=(670,false)) (pushSound (k:=(798,false)) (pushSound (k:=(142,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step5) step16) step17) step20) step23) step24) (by decide +kernel)

theorem step26 : meaning (17310,false) :=
  row_sound (r:=⟨17310,false,[(14,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step27 : meaning (22,false) :=
  row_sound (r:=⟨22,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step28 : meaning (542,false) :=
  row_sound (r:=⟨542,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step29 : meaning (94,true) :=
  row_sound (r:=⟨94,true,[(2,0),(3,1),(4,2),(6,3)]⟩)
    (pushSound (k:=(30,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step5) step27) step8) step21) (by decide +kernel)

theorem step30 : meaning (2142,false) :=
  row_sound (r:=⟨2142,false,[(11,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step29) (by decide +kernel)

theorem step31 : meaning (606,false) :=
  row_sound (r:=⟨606,false,[(9,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step29) (by decide +kernel)

theorem step32 : meaning (2654,true) :=
  row_sound (r:=⟨2654,true,[(2,0),(3,1),(4,2),(6,3),(9,4),(11,5)]⟩)
    (pushSound (k:=(606,false)) (pushSound (k:=(2142,false)) (pushSound (k:=(542,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step5) step27) step8) step28) step30) step31) (by decide +kernel)

theorem step33 : meaning (2910,false) :=
  row_sound (r:=⟨2910,false,[(8,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step34 : meaning (678622,false) :=
  row_sound (r:=⟨678622,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step35 : meaning (286,false) :=
  row_sound (r:=⟨286,false,[(4,0)]⟩)
    (pushSound (k:=(14,true)) (emptySound) step7) (by decide +kernel)

theorem step36 : meaning (350,false) :=
  row_sound (r:=⟨350,false,[(8,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step29) (by decide +kernel)

theorem step37 : meaning (2398,true) :=
  row_sound (r:=⟨2398,true,[(2,0),(3,1),(4,2),(6,3),(8,4),(11,5)]⟩)
    (pushSound (k:=(350,false)) (pushSound (k:=(2142,false)) (pushSound (k:=(286,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step5) step27) step8) step35) step30) step36) (by decide +kernel)

theorem step38 : meaning (137694,false) :=
  row_sound (r:=⟨137694,false,[(7,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step37) (by decide +kernel)

theorem step39 : meaning (676830,false) :=
  row_sound (r:=⟨676830,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step40 : meaning (19166,false) :=
  row_sound (r:=⟨19166,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step41 : meaning (2526,false) :=
  row_sound (r:=⟨2526,false,[(7,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step37) (by decide +kernel)

theorem step42 : meaning (17374,false) :=
  row_sound (r:=⟨17374,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step43 : meaning (3038,false) :=
  row_sound (r:=⟨3038,false,[(6,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step44 : meaning (19422,true) :=
  row_sound (r:=⟨19422,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(14,8)]⟩)
    (pushSound (k:=(3038,false)) (pushSound (k:=(17374,false)) (pushSound (k:=(2526,false)) (pushSound (k:=(19166,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step5) step16) step19) step26) step33) step40) step41) step42) step43) (by decide +kernel)

theorem step45 : meaning (543710,false) :=
  row_sound (r:=⟨543710,false,[(19,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step46 : meaning (138206,false) :=
  row_sound (r:=⟨138206,false,[(6,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step47 : meaning (547550,false) :=
  row_sound (r:=⟨547550,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step48 : meaning (6622,false) :=
  row_sound (r:=⟨6622,false,[(7,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step37) (by decide +kernel)

theorem step49 : meaning (545758,false) :=
  row_sound (r:=⟨545758,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step50 : meaning (7134,false) :=
  row_sound (r:=⟨7134,false,[(6,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step51 : meaning (23518,false) :=
  row_sound (r:=⟨23518,false,[(12,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step52 : meaning (547806,true) :=
  row_sound (r:=⟨547806,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(14,9),(19,10)]⟩)
    (pushSound (k:=(23518,false)) (pushSound (k:=(7134,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(547550,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step5) step16) step19) step26) step33) step47) step48) step49) step45) step50) step51) (by decide +kernel)

theorem step53 : meaning (17325022,false) :=
  row_sound (r:=⟨17325022,false,[(24,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step52) (by decide +kernel)

theorem step54 : meaning (154590,false) :=
  row_sound (r:=⟨154590,false,[(12,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step55 : meaning (678878,false) :=
  row_sound (r:=⟨678878,false,[(17,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step52) (by decide +kernel)

theorem step56 : meaning (17456094,true) :=
  row_sound (r:=⟨17456094,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(14,9),(17,10),(19,11),(24,12)]⟩)
    (pushSound (k:=(678878,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(138206,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(137694,false)) (pushSound (k:=(678622,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) step5) step16) step19) step26) step33) step34) step38) step39) step45) step46) step53) step54) step55) (by decide +kernel)

theorem step57 : meaning (155868126,false) :=
  row_sound (r:=⟨155868126,false,[(22,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step56) (by decide +kernel)

theorem step58 : meaning (2358,false) :=
  row_sound (r:=⟨2358,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step59 : meaning (54,false) :=
  row_sound (r:=⟨54,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step60 : meaning (62,true) :=
  row_sound (r:=⟨62,true,[(2,0),(3,1),(4,2),(5,3)]⟩)
    (pushSound (k:=(30,false)) (pushSound (k:=(46,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step3) step59) step10) step21) (by decide +kernel)

theorem step61 : meaning (2110,false) :=
  row_sound (r:=⟨2110,false,[(11,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step60) (by decide +kernel)

theorem step62 : meaning (1086,false) :=
  row_sound (r:=⟨1086,false,[(10,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step60) (by decide +kernel)

theorem step63 : meaning (3134,true) :=
  row_sound (r:=⟨3134,true,[(2,0),(3,1),(4,2),(5,3),(10,4),(11,5)]⟩)
    (pushSound (k:=(1086,false)) (pushSound (k:=(2110,false)) (pushSound (k:=(30,false)) (pushSound (k:=(46,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step3) step59) step10) step21) step61) step62) (by decide +kernel)

theorem step64 : meaning (134718,false) :=
  row_sound (r:=⟨134718,false,[(9,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step63) (by decide +kernel)

theorem step65 : meaning (134462,false) :=
  row_sound (r:=⟨134462,false,[(8,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step63) (by decide +kernel)

theorem step66 : meaning (574,false) :=
  row_sound (r:=⟨574,false,[(9,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step60) (by decide +kernel)

theorem step67 : meaning (2622,true) :=
  row_sound (r:=⟨2622,true,[(2,0),(3,1),(4,2),(5,3),(9,4),(11,5)]⟩)
    (pushSound (k:=(574,false)) (pushSound (k:=(2110,false)) (pushSound (k:=(542,false)) (pushSound (k:=(558,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step3) step59) step9) step28) step61) step66) (by decide +kernel)

theorem step68 : meaning (35646,false) :=
  row_sound (r:=⟨35646,false,[(8,0)]⟩)
    (pushSound (k:=(2622,true)) (emptySound) step67) (by decide +kernel)

theorem step69 : meaning (1598,true) :=
  row_sound (r:=⟨1598,true,[(2,0),(3,1),(4,2),(5,3),(9,4),(10,5)]⟩)
    (pushSound (k:=(574,false)) (pushSound (k:=(1086,false)) (pushSound (k:=(542,false)) (pushSound (k:=(558,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) step3) step59) step9) step28) step62) step66) (by decide +kernel)

theorem step70 : meaning (34622,false) :=
  row_sound (r:=⟨34622,false,[(8,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) step69) (by decide +kernel)

theorem step71 : meaning (3646,false) :=
  row_sound (r:=⟨3646,false,[(9,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step63) (by decide +kernel)

theorem step72 : meaning (3390,false) :=
  row_sound (r:=⟨3390,false,[(8,0)]⟩)
    (pushSound (k:=(3134,true)) (emptySound) step63) (by decide +kernel)

theorem step73 : meaning (2878,false) :=
  row_sound (r:=⟨2878,false,[(8,0)]⟩)
    (pushSound (k:=(2622,true)) (emptySound) step67) (by decide +kernel)

theorem step74 : meaning (1854,false) :=
  row_sound (r:=⟨1854,false,[(8,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) step69) (by decide +kernel)

theorem step75 : meaning (3902,true) :=
  row_sound (r:=⟨3902,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(9,5),(10,6),(11,7)]⟩)
    (pushSound (k:=(1854,false)) (pushSound (k:=(2878,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(3646,false)) (pushSound (k:=(798,false)) (pushSound (k:=(558,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step3) step58) step9) step20) step71) step72) step73) step74) (by decide +kernel)

theorem step76 : meaning (134974,false) :=
  row_sound (r:=⟨134974,false,[(17,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) step75) (by decide +kernel)

theorem step77 : meaning (36670,false) :=
  row_sound (r:=⟨36670,false,[(15,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) step75) (by decide +kernel)

theorem step78 : meaning (167742,true) :=
  row_sound (r:=⟨167742,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(9,5),(10,6),(11,7),(15,8),(17,9)]⟩)
    (pushSound (k:=(36670,false)) (pushSound (k:=(134974,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(35646,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(134718,false)) (pushSound (k:=(798,false)) (pushSound (k:=(558,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step3) step58) step9) step20) step64) step65) step68) step70) step76) step77) (by decide +kernel)

theorem step79 : meaning (8735870910,false) :=
  row_sound (r:=⟨8735870910,false,[(7,0)]⟩)
    (pushSound (k:=(167742,true)) (emptySound) step78) (by decide +kernel)

theorem step80 : meaning (21667710,false) :=
  row_sound (r:=⟨21667710,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step81 : meaning (1206,false) :=
  row_sound (r:=⟨1206,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step82 : meaning (139090654,false) :=
  row_sound (r:=⟨139090654,false,[(7,0)]⟩)
    (pushSound (k:=(2654,true)) (emptySound) step32) (by decide +kernel)

theorem step83 : meaning (170,false) :=
  row_sound (r:=⟨170,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step84 : meaning (174,true) :=
  row_sound (r:=⟨174,true,[(2,0),(3,1),(5,2),(7,3)]⟩)
    (pushSound (k:=(46,false)) (pushSound (k:=(142,false)) (pushSound (k:=(38,false)) (pushSound (k:=(170,false)) (emptySound) step83) step4) step17) step10) (by decide +kernel)

theorem step85 : meaning (2222,false) :=
  row_sound (r:=⟨2222,false,[(11,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step86 : meaning (686,false) :=
  row_sound (r:=⟨686,false,[(9,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step87 : meaning (2734,true) :=
  row_sound (r:=⟨2734,true,[(2,0),(3,1),(5,2),(7,3),(9,4),(11,5)]⟩)
    (pushSound (k:=(686,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(558,false)) (pushSound (k:=(142,false)) (pushSound (k:=(38,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step4) step17) step9) step85) step86) (by decide +kernel)

theorem step88 : meaning (35502,false) :=
  row_sound (r:=⟨35502,false,[(15,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step89 : meaning (3262,false) :=
  row_sound (r:=⟨3262,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step22) (by decide +kernel)

theorem step90 : meaning (35518,false) :=
  row_sound (r:=⟨35518,false,[(7,0)]⟩)
    (pushSound (k:=(2622,true)) (emptySound) step67) (by decide +kernel)

theorem step91 : meaning (34494,false) :=
  row_sound (r:=⟨34494,false,[(7,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) step69) (by decide +kernel)

theorem step92 : meaning (3774,false) :=
  row_sound (r:=⟨3774,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step93 : meaning (36542,true) :=
  row_sound (r:=⟨36542,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(9,5),(10,6),(11,7),(15,8)]⟩)
    (pushSound (k:=(3774,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(35518,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(3646,false)) (pushSound (k:=(670,false)) (pushSound (k:=(35502,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step88) step23) step71) step89) step90) step91) step92) (by decide +kernel)

theorem step94 : meaning (8556222,false) :=
  row_sound (r:=⟨8556222,false,[(17,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step95 : meaning (663166,false) :=
  row_sound (r:=⟨663166,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step96 : meaning (182,false) :=
  row_sound (r:=⟨182,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step97 : meaning (35054,false) :=
  row_sound (r:=⟨35054,false,[(7,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step98 : meaning (6366,false) :=
  row_sound (r:=⟨6366,false,[(6,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step22) (by decide +kernel)

theorem step99 : meaning (2238,false) :=
  row_sound (r:=⟨2238,false,[(5,0)]⟩)
    (pushSound (k:=(158,true)) (emptySound) step22) (by decide +kernel)

theorem step100 : meaning (6270,false) :=
  row_sound (r:=⟨6270,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step101 : meaning (238,false) :=
  row_sound (r:=⟨238,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step102 : meaning (222,false) :=
  row_sound (r:=⟨222,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step103 : meaning (190,false) :=
  row_sound (r:=⟨190,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step104 : meaning (126,false) :=
  row_sound (r:=⟨126,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step105 : meaning (254,true) :=
  row_sound (r:=⟨254,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5)]⟩)
    (pushSound (k:=(126,false)) (pushSound (k:=(190,false)) (pushSound (k:=(222,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step101) step102) step103) step104) (by decide +kernel)

theorem step106 : meaning (33022,false) :=
  row_sound (r:=⟨33022,false,[(15,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step107 : meaning (16638,false) :=
  row_sound (r:=⟨16638,false,[(14,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step108 : meaning (49406,true) :=
  row_sound (r:=⟨49406,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(14,6),(15,7)]⟩)
    (pushSound (k:=(16638,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(126,false)) (pushSound (k:=(190,false)) (pushSound (k:=(222,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step101) step102) step103) step104) step106) step107) (by decide +kernel)

theorem step109 : meaning (53502,false) :=
  row_sound (r:=⟨53502,false,[(12,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step108) (by decide +kernel)

theorem step110 : meaning (51454,false) :=
  row_sound (r:=⟨51454,false,[(11,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step108) (by decide +kernel)

theorem step111 : meaning (4318,false) :=
  row_sound (r:=⟨4318,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step112 : meaning (4222,false) :=
  row_sound (r:=⟨4222,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step113 : meaning (4350,false) :=
  row_sound (r:=⟨4350,false,[(12,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step114 : meaning (37118,true) :=
  row_sound (r:=⟨37118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(12,6),(15,7)]⟩)
    (pushSound (k:=(4350,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(4222,false)) (pushSound (k:=(190,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step101) step111) step103) step112) step106) step113) (by decide +kernel)

theorem step115 : meaning (39166,false) :=
  row_sound (r:=⟨39166,false,[(11,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step114) (by decide +kernel)

theorem step116 : meaning (20734,true) :=
  row_sound (r:=⟨20734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(12,6),(14,7)]⟩)
    (pushSound (k:=(4350,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(4222,false)) (pushSound (k:=(190,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(238,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step101) step111) step103) step112) step107) step113) (by decide +kernel)

theorem step117 : meaning (22782,false) :=
  row_sound (r:=⟨22782,false,[(11,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step116) (by decide +kernel)

theorem step118 : meaning (55550,true) :=
  row_sound (r:=⟨55550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(11,6),(12,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(22782,false)) (pushSound (k:=(39166,false)) (pushSound (k:=(51454,false)) (pushSound (k:=(53502,false)) (pushSound (k:=(6270,false)) (pushSound (k:=(2238,false)) (pushSound (k:=(6366,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(182,false)) (pushSound (k:=(170,false)) (emptySound) step83) step96) step97) step98) step99) step100) step109) step110) step115) step117) (by decide +kernel)

theorem step119 : meaning (278453502,false) :=
  row_sound (r:=⟨278453502,false,[(10,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step120 : meaning (172677886,false) :=
  row_sound (r:=⟨172677886,false,[(9,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step121 : meaning (682,false) :=
  row_sound (r:=⟨682,false,[(3,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step122 : meaning (18158,false) :=
  row_sound (r:=⟨18158,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step123 : meaning (152286,false) :=
  row_sound (r:=⟨152286,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step124 : meaning (136830,false) :=
  row_sound (r:=⟨136830,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step125 : meaning (17646,false) :=
  row_sound (r:=⟨17646,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step126 : meaning (1214,false) :=
  row_sound (r:=⟨1214,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step127 : meaning (5246,false) :=
  row_sound (r:=⟨5246,false,[(5,0)]⟩)
    (pushSound (k:=(94,true)) (emptySound) step29) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
