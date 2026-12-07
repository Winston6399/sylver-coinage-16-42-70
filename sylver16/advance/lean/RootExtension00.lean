import WinThirteen
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step9 : meaning (572942062,false) :=
  row_sound (r:=⟨572942062,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step10 : meaning (567767102430,false) :=
  row_sound (r:=⟨567767102430,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step15 : meaning (8878,false) :=
  row_sound (r:=⟨8878,false,[(9,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) FiniteStrategy.ThirteenCert.step84) (by decide +kernel)

theorem step37 : meaning (2139838,false) :=
  row_sound (r:=⟨2139838,false,[(7,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step38 : meaning (550334,false) :=
  row_sound (r:=⟨550334,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) FiniteStrategy.ThirteenCert.step84) (by decide +kernel)

theorem step45 : meaning (8894,false) :=
  row_sound (r:=⟨8894,false,[(13,0)]⟩)
    (pushSound (k:=(702,true)) (emptySound) FiniteStrategy.ThirteenCert.step135) (by decide +kernel)

theorem step46 : meaning (41662,true) :=
  row_sound (r:=⟨41662,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(9,5),(13,6),(15,7)]⟩)
    (pushSound (k:=(8894,false)) (pushSound (k:=(33470,false)) (pushSound (k:=(8382,false)) (pushSound (k:=(574,false)) (pushSound (k:=(670,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(182,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step96) step15) FiniteStrategy.ThirteenCert.step23) FiniteStrategy.ThirteenCert.step66) RootLocalSteps.step149) FiniteStrategy.ThirteenCert.step136) step45) (by decide +kernel)

theorem step47 : meaning (34137022,false) :=
  row_sound (r:=⟨34137022,false,[(8,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step58 : meaning (42686,false) :=
  row_sound (r:=⟨42686,false,[(7,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step60 : meaning (566206,false) :=
  row_sound (r:=⟨566206,false,[(8,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step63 : meaning (9918,false) :=
  row_sound (r:=⟨9918,false,[(7,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step65 : meaning (9150,false) :=
  row_sound (r:=⟨9150,false,[(7,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) FiniteStrategy.ThirteenCert.step548) (by decide +kernel)

theorem step67 : meaning (10174,true) :=
  row_sound (r:=⟨10174,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(13,8)]⟩)
    (pushSound (k:=(1982,false)) (pushSound (k:=(9150,false)) (pushSound (k:=(9662,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(1854,false)) (pushSound (k:=(9118,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step15) RootLocalSteps.step42) FiniteStrategy.ThirteenCert.step74) step63) RootLocalSteps.step307) step65) FiniteStrategy.ThirteenCert.step709) (by decide +kernel)

theorem step68 : meaning (534462,false) :=
  row_sound (r:=⟨534462,false,[(19,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step69 : meaning (42942,false) :=
  row_sound (r:=⟨42942,false,[(15,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step70 : meaning (567230,true) :=
  row_sound (r:=⟨567230,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(13,8),(15,9),(19,10)]⟩)
    (pushSound (k:=(42942,false)) (pushSound (k:=(534462,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(566206,false)) (pushSound (k:=(533950,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(9118,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step15) RootLocalSteps.step42) FiniteStrategy.ThirteenCert.step70) step58) RootLocalSteps.step376) step60) FiniteStrategy.ThirteenCert.step822) step68) step69) (by decide +kernel)

theorem step71 : meaning (2664382,false) :=
  row_sound (r:=⟨2664382,false,[(21,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step72 : meaning (549822,false) :=
  row_sound (r:=⟨549822,false,[(7,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) FiniteStrategy.ThirteenCert.step548) (by decide +kernel)

theorem step78 : meaning (1075134,false) :=
  row_sound (r:=⟨1075134,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step79 : meaning (550846,false) :=
  row_sound (r:=⟨550846,false,[(13,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step80 : meaning (1599422,true) :=
  row_sound (r:=⟨1599422,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(13,8),(14,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(550846,false)) (pushSound (k:=(1075134,false)) (pushSound (k:=(534462,false)) (pushSound (k:=(1066942,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(1854,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step15) RootLocalSteps.step44) FiniteStrategy.ThirteenCert.step74) step63) step38) step72) FiniteStrategy.ThirteenCert.step711) step68) step78) step79) (by decide +kernel)

theorem step81 : meaning (35153854,false) :=
  row_sound (r:=⟨35153854,false,[(25,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step82 : meaning (3205054,false) :=
  row_sound (r:=⟨3205054,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step83 : meaning (582590,false) :=
  row_sound (r:=⟨582590,false,[(8,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step85 : meaning (2156478,false) :=
  row_sound (r:=⟨2156478,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step86 : meaning (583614,false) :=
  row_sound (r:=⟨583614,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step87 : meaning (2680766,true) :=
  row_sound (r:=⟨2680766,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(13,8),(14,9),(15,10),(19,11),(21,12)]⟩)
    (pushSound (k:=(583614,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(550846,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(582590,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step15) RootLocalSteps.step44) FiniteStrategy.ThirteenCert.step70) step37) step38) step83) FiniteStrategy.ThirteenCert.step630) step71) step79) step85) step86) (by decide +kernel)

theorem step88 : meaning (36235198,false) :=
  row_sound (r:=⟨36235198,false,[(25,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step89 : meaning (35186622,false) :=
  row_sound (r:=⟨35186622,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step90 : meaning (3729342,false) :=
  row_sound (r:=⟨3729342,false,[(15,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step91 : meaning (37283774,true) :=
  row_sound (r:=⟨37283774,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(13,8),(14,9),(15,10),(19,11),(20,12),(21,13),(25,14)]⟩)
    (pushSound (k:=(3729342,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(3205054,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(34137022,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(8878,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step15) RootLocalSteps.step44) FiniteStrategy.ThirteenCert.step70) step37) step38) step47) FiniteStrategy.ThirteenCert.step554) step71) step81) step82) step88) step89) step90) (by decide +kernel)

theorem step92 : meaning (2184767422,false) :=
  row_sound (r:=⟨2184767422,false,[(31,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step97 : meaning (9838,false) :=
  row_sound (r:=⟨9838,false,[(13,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step103 : meaning (9054,false) :=
  row_sound (r:=⟨9054,false,[(13,0)]⟩)
    (pushSound (k:=(862,true)) (emptySound) FiniteStrategy.ThirteenCert.step531) (by decide +kernel)

theorem step104 : meaning (1062526,false) :=
  row_sound (r:=⟨1062526,false,[(6,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step108 : meaning (8814,false) :=
  row_sound (r:=⟨8814,false,[(9,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) FiniteStrategy.ThirteenCert.step11) (by decide +kernel)

theorem step112 : meaning (8830,false) :=
  row_sound (r:=⟨8830,false,[(13,0)]⟩)
    (pushSound (k:=(638,true)) (emptySound) FiniteStrategy.ThirteenCert.step137) (by decide +kernel)

theorem step114 : meaning (12926,true) :=
  row_sound (r:=⟨12926,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(9,5),(12,6),(13,7)]⟩)
    (pushSound (k:=(4734,false)) (pushSound (k:=(8830,false)) (pushSound (k:=(12414,false)) (pushSound (k:=(574,false)) (pushSound (k:=(606,false)) (pushSound (k:=(8814,false)) (pushSound (k:=(54,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step59) step108) FiniteStrategy.ThirteenCert.step31) FiniteStrategy.ThirteenCert.step66) RootLocalSteps.step155) step112) FiniteStrategy.ThirteenCert.step138) (by decide +kernel)

theorem step115 : meaning (570238,false) :=
  row_sound (r:=⟨570238,false,[(8,0)]⟩)
    (pushSound (k:=(12926,true)) (emptySound) step114) (by decide +kernel)

theorem step118 : meaning (9086,false) :=
  row_sound (r:=⟨9086,false,[(6,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) FiniteStrategy.ThirteenCert.step548) (by decide +kernel)

theorem step119 : meaning (41854,true) :=
  row_sound (r:=⟨41854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(13,7),(15,8)]⟩)
    (pushSound (k:=(9086,false)) (pushSound (k:=(33662,false)) (pushSound (k:=(41342,false)) (pushSound (k:=(8830,false)) (pushSound (k:=(33598,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(8814,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step108) step103) FiniteStrategy.ThirteenCert.step549) step112) RootLocalSteps.step193) FiniteStrategy.ThirteenCert.step972) step118) (by decide +kernel)

theorem step120 : meaning (1091454,false) :=
  row_sound (r:=⟨1091454,false,[(10,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step123 : meaning (13182,false) :=
  row_sound (r:=⟨13182,false,[(6,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) FiniteStrategy.ThirteenCert.step548) (by decide +kernel)

theorem step124 : meaning (9854,false) :=
  row_sound (r:=⟨9854,false,[(6,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step127 : meaning (10110,true) :=
  row_sound (r:=⟨10110,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(13,8)]⟩)
    (pushSound (k:=(1918,false)) (pushSound (k:=(9086,false)) (pushSound (k:=(9598,false)) (pushSound (k:=(9854,false)) (pushSound (k:=(1854,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(9838,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step97) step103) FiniteStrategy.ThirteenCert.step74) step124) RootLocalSteps.step324) step118) FiniteStrategy.ThirteenCert.step712) (by decide +kernel)

theorem step128 : meaning (1058686,false) :=
  row_sound (r:=⟨1058686,false,[(20,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step130 : meaning (14206,false) :=
  row_sound (r:=⟨14206,false,[(12,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step131 : meaning (1062782,true) :=
  row_sound (r:=⟨1062782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(12,8),(13,9),(20,10)]⟩)
    (pushSound (k:=(14206,false)) (pushSound (k:=(6014,false)) (pushSound (k:=(1058686,false)) (pushSound (k:=(13182,false)) (pushSound (k:=(13694,false)) (pushSound (k:=(1062526,false)) (pushSound (k:=(1854,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(9838,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step97) step103) FiniteStrategy.ThirteenCert.step74) step104) RootLocalSteps.step334) step123) step128) FiniteStrategy.ThirteenCert.step1054) step130) (by decide +kernel)

theorem step132 : meaning (1587070,false) :=
  row_sound (r:=⟨1587070,false,[(19,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step133 : meaning (1095550,false) :=
  row_sound (r:=⟨1095550,false,[(15,0)]⟩)
    (pushSound (k:=(1062782,true)) (emptySound) step131) (by decide +kernel)

theorem step134 : meaning (13950,false) :=
  row_sound (r:=⟨13950,false,[(6,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step136 : meaning (45950,false) :=
  row_sound (r:=⟨45950,false,[(8,0)]⟩)
    (pushSound (k:=(12926,true)) (emptySound) step114) (by decide +kernel)

theorem step137 : meaning (42878,false) :=
  row_sound (r:=⟨42878,false,[(10,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step139 : meaning (46974,true) :=
  row_sound (r:=⟨46974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(12,8),(13,9),(15,10)]⟩)
    (pushSound (k:=(14206,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(45950,false)) (pushSound (k:=(46462,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(9838,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step97) step103) FiniteStrategy.ThirteenCert.step70) step134) RootLocalSteps.step407) step136) step137) FiniteStrategy.ThirteenCert.step607) step130) (by decide +kernel)

theorem step140 : meaning (571262,false) :=
  row_sound (r:=⟨571262,false,[(19,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step141 : meaning (1619838,true) :=
  row_sound (r:=⟨1619838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(12,8),(13,9),(15,10),(19,11),(20,12)]⟩)
    (pushSound (k:=(571262,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(1587070,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(570750,false)) (pushSound (k:=(1062526,false)) (pushSound (k:=(34622,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(9838,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step97) step103) FiniteStrategy.ThirteenCert.step70) step104) RootLocalSteps.step403) step115) step120) FiniteStrategy.ThirteenCert.step645) step132) step133) step140) (by decide +kernel)

theorem step142 : meaning (2166011774,false) :=
  row_sound (r:=⟨2166011774,false,[(17,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step144 : meaning (288494,false) :=
  row_sound (r:=⟨288494,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step162 : meaning (25854,false) :=
  row_sound (r:=⟨25854,false,[(10,0)]⟩)
    (pushSound (k:=(24830,true)) (emptySound) RootLocalSteps.step152) (by decide +kernel)

theorem step163 : meaning (58622,true) :=
  row_sound (r:=⟨58622,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(13,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(25854,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(50430,false)) (pushSound (k:=(57598,false)) (pushSound (k:=(9342,false)) (pushSound (k:=(9406,false)) (pushSound (k:=(222,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step385) FiniteStrategy.ThirteenCert.step125) FiniteStrategy.ThirteenCert.step102) RootLocalSteps.step386) RootLocalSteps.step387) RootLocalSteps.step194) FiniteStrategy.ThirteenCert.step128) RootLocalSteps.step378) step162) (by decide +kernel)

theorem step164 : meaning (10548478,false) :=
  row_sound (r:=⟨10548478,false,[(12,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step165 : meaning (8450814,false) :=
  row_sound (r:=⟨8450814,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step166 : meaning (2418430,false) :=
  row_sound (r:=⟨2418430,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step177 : meaning (2157238014,false) :=
  row_sound (r:=⟨2157238014,false,[(10,0)]⟩)
    (pushSound (k:=(54014,true)) (emptySound) FiniteStrategy.ThirteenCert.step142) (by decide +kernel)

theorem step178 : meaning (9966,false) :=
  row_sound (r:=⟨9966,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step180 : meaning (41726,false) :=
  row_sound (r:=⟨41726,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step187 : meaning (296702,false) :=
  row_sound (r:=⟨296702,false,[(9,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) FiniteStrategy.ThirteenCert.step149) (by decide +kernel)

theorem step189 : meaning (2369278,false) :=
  row_sound (r:=⟨2369278,false,[(9,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) RootLocalSteps.step388) (by decide +kernel)

theorem step191 : meaning (9982,false) :=
  row_sound (r:=⟨9982,false,[(9,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) RootLocalSteps.step388) (by decide +kernel)

theorem step192 : meaning (42750,true) :=
  row_sound (r:=⟨42750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(15,9)]⟩)
    (pushSound (k:=(9982,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(41726,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(9854,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(734,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step178) FiniteStrategy.ThirteenCert.step208) step58) step124) RootLocalSteps.step378) step180) FiniteStrategy.ThirteenCert.step150) step191) (by decide +kernel)

theorem step193 : meaning (2139902,false) :=
  row_sound (r:=⟨2139902,false,[(21,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step194 : meaning (304894,false) :=
  row_sound (r:=⟨304894,false,[(18,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step195 : meaning (2402046,true) :=
  row_sound (r:=⟨2402046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(15,9),(18,10),(21,11)]⟩)
    (pushSound (k:=(304894,false)) (pushSound (k:=(2139902,false)) (pushSound (k:=(2369278,false)) (pushSound (k:=(296702,false)) (pushSound (k:=(41726,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(9854,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(734,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step178) FiniteStrategy.ThirteenCert.step208) step37) step124) RootLocalSteps.step378) step180) step187) step189) step193) step194) (by decide +kernel)

theorem step196 : meaning (548714238,false) :=
  row_sound (r:=⟨548714238,false,[(12,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step198 : meaning (25342,false) :=
  row_sound (r:=⟨25342,false,[(9,0)]⟩)
    (pushSound (k:=(24830,true)) (emptySound) RootLocalSteps.step152) (by decide +kernel)

theorem step200 : meaning (280318,false) :=
  row_sound (r:=⟨280318,false,[(9,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) FiniteStrategy.ThirteenCert.step151) (by decide +kernel)

theorem step201 : meaning (26350,false) :=
  row_sound (r:=⟨26350,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step203 : meaning (26366,true) :=
  row_sound (r:=⟨26366,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(14,9)]⟩)
    (pushSound (k:=(9982,false)) (pushSound (k:=(18174,false)) (pushSound (k:=(25342,false)) (pushSound (k:=(25854,false)) (pushSound (k:=(9854,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(17118,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step201) FiniteStrategy.ThirteenCert.step144) step63) step124) step162) step198) FiniteStrategy.ThirteenCert.step152) step191) (by decide +kernel)

theorem step204 : meaning (2123518,false) :=
  row_sound (r:=⟨2123518,false,[(21,0)]⟩)
    (pushSound (k:=(26366,true)) (emptySound) step203) (by decide +kernel)

theorem step205 : meaning (288510,false) :=
  row_sound (r:=⟨288510,false,[(18,0)]⟩)
    (pushSound (k:=(26366,true)) (emptySound) step203) (by decide +kernel)

theorem step206 : meaning (2385662,true) :=
  row_sound (r:=⟨2385662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(14,9),(18,10),(21,11)]⟩)
    (pushSound (k:=(288510,false)) (pushSound (k:=(2123518,false)) (pushSound (k:=(2369278,false)) (pushSound (k:=(280318,false)) (pushSound (k:=(25342,false)) (pushSound (k:=(25854,false)) (pushSound (k:=(9854,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(17118,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step144) FiniteStrategy.ThirteenCert.step144) step63) step124) step162) step198) step200) step189) step204) step205) (by decide +kernel)

theorem step207 : meaning (540309246,false) :=
  row_sound (r:=⟨540309246,false,[(12,0)]⟩)
    (pushSound (k:=(2385662,true)) (emptySound) step206) (by decide +kernel)

theorem step208 : meaning (2159870,false) :=
  row_sound (r:=⟨2159870,false,[(12,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step209 : meaning (62206,false) :=
  row_sound (r:=⟨62206,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step210 : meaning (2156286,false) :=
  row_sound (r:=⟨2156286,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step213 : meaning (2110718,false) :=
  row_sound (r:=⟨2110718,false,[(12,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) RootLocalSteps.step388) (by decide +kernel)

theorem step214 : meaning (13054,false) :=
  row_sound (r:=⟨13054,false,[(7,0)]⟩)
    (pushSound (k:=(12926,true)) (emptySound) step114) (by decide +kernel)

theorem step215 : meaning (2107134,false) :=
  row_sound (r:=⟨2107134,false,[(9,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) RootLocalSteps.step388) (by decide +kernel)

theorem step221 : meaning (14078,true) :=
  row_sound (r:=⟨14078,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9)]⟩)
    (pushSound (k:=(5886,false)) (pushSound (k:=(9982,false)) (pushSound (k:=(13054,false)) (pushSound (k:=(13566,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(4830,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step178) FiniteStrategy.ThirteenCert.step156) step63) step134) RootLocalSteps.step417) step214) step191) FiniteStrategy.ThirteenCert.step160) (by decide +kernel)

theorem step222 : meaning (2111230,false) :=
  row_sound (r:=⟨2111230,false,[(21,0)]⟩)
    (pushSound (k:=(14078,true)) (emptySound) step221) (by decide +kernel)

theorem step223 : meaning (1062654,false) :=
  row_sound (r:=⟨1062654,false,[(20,0)]⟩)
    (pushSound (k:=(14078,true)) (emptySound) step221) (by decide +kernel)

theorem step224 : meaning (3159806,true) :=
  row_sound (r:=⟨3159806,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(20,10),(21,11)]⟩)
    (pushSound (k:=(1062654,false)) (pushSound (k:=(2111230,false)) (pushSound (k:=(1054462,false)) (pushSound (k:=(2107134,false)) (pushSound (k:=(13054,false)) (pushSound (k:=(2110718,false)) (pushSound (k:=(1062526,false)) (pushSound (k:=(9918,false)) (pushSound (k:=(4830,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step178) FiniteStrategy.ThirteenCert.step156) step63) step104) step213) step214) step215) FiniteStrategy.ThirteenCert.step159) step222) step223) (by decide +kernel)

theorem step225 : meaning (3192574,false) :=
  row_sound (r:=⟨3192574,false,[(15,0)]⟩)
    (pushSound (k:=(3159806,true)) (emptySound) step224) (by decide +kernel)

theorem step226 : meaning (3176190,false) :=
  row_sound (r:=⟨3176190,false,[(14,0)]⟩)
    (pushSound (k:=(3159806,true)) (emptySound) step224) (by decide +kernel)

theorem step227 : meaning (62718,false) :=
  row_sound (r:=⟨62718,false,[(12,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step228 : meaning (59134,false) :=
  row_sound (r:=⟨59134,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step230 : meaning (46846,false) :=
  row_sound (r:=⟨46846,false,[(12,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step231 : meaning (30462,false) :=
  row_sound (r:=⟨30462,false,[(12,0)]⟩)
    (pushSound (k:=(26366,true)) (emptySound) step203) (by decide +kernel)

theorem step232 : meaning (63230,true) :=
  row_sound (r:=⟨63230,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11)]⟩)
    (pushSound (k:=(30462,false)) (pushSound (k:=(46846,false)) (pushSound (k:=(55038,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(62206,false)) (pushSound (k:=(62718,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step201) FiniteStrategy.ThirteenCert.step134) step58) step134) step227) step209) step228) FiniteStrategy.ThirteenCert.step619) step230) step231) (by decide +kernel)

theorem step233 : meaning (2160382,false) :=
  row_sound (r:=⟨2160382,false,[(21,0)]⟩)
    (pushSound (k:=(63230,true)) (emptySound) step232) (by decide +kernel)

theorem step234 : meaning (1111806,false) :=
  row_sound (r:=⟨1111806,false,[(20,0)]⟩)
    (pushSound (k:=(63230,true)) (emptySound) step232) (by decide +kernel)

theorem step235 : meaning (3208958,true) :=
  row_sound (r:=⟨3208958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1111806,false)) (pushSound (k:=(2160382,false)) (pushSound (k:=(3176190,false)) (pushSound (k:=(3192574,false)) (pushSound (k:=(1103614,false)) (pushSound (k:=(2156286,false)) (pushSound (k:=(62206,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(1062526,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step201) FiniteStrategy.ThirteenCert.step134) step37) step104) step208) step209) step210) FiniteStrategy.ThirteenCert.step681) step225) step226) step233) step234) (by decide +kernel)

theorem step236 : meaning (2159081214,false) :=
  row_sound (r:=⟨2159081214,false,[(23,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step237 : meaning (8451326,false) :=
  row_sound (r:=⟨8451326,false,[(12,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step238 : meaning (321278,false) :=
  row_sound (r:=⟨321278,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step239 : meaning (8705790,false) :=
  row_sound (r:=⟨8705790,false,[(10,0)]⟩)
    (pushSound (k:=(54014,true)) (emptySound) FiniteStrategy.ThirteenCert.step142) (by decide +kernel)

theorem step244 : meaning (8697598,false) :=
  row_sound (r:=⟨8697598,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step247 : meaning (29950,true) :=
  row_sound (r:=⟨29950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(10,6),(12,7),(13,8),(14,9)]⟩)
    (pushSound (k:=(13566,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(25854,false)) (pushSound (k:=(28926,false)) (pushSound (k:=(13438,false)) (pushSound (k:=(9406,false)) (pushSound (k:=(4318,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step385) FiniteStrategy.ThirteenCert.step125) FiniteStrategy.ThirteenCert.step111) RootLocalSteps.step386) RootLocalSteps.step416) RootLocalSteps.step148) step162) FiniteStrategy.ThirteenCert.step130) RootLocalSteps.step417) (by decide +kernel)

theorem step248 : meaning (292606,false) :=
  row_sound (r:=⟨292606,false,[(9,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step249 : meaning (8451838,false) :=
  row_sound (r:=⟨8451838,false,[(23,0)]⟩)
    (pushSound (k:=(63230,true)) (emptySound) step232) (by decide +kernel)

theorem step250 : meaning (325374,false) :=
  row_sound (r:=⟨325374,false,[(18,0)]⟩)
    (pushSound (k:=(63230,true)) (emptySound) step232) (by decide +kernel)

theorem step251 : meaning (8713982,true) :=
  row_sound (r:=⟨8713982,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(18,12),(23,13)]⟩)
    (pushSound (k:=(325374,false)) (pushSound (k:=(8451838,false)) (pushSound (k:=(292606,false)) (pushSound (k:=(8697598,false)) (pushSound (k:=(8705790,false)) (pushSound (k:=(321278,false)) (pushSound (k:=(8450814,false)) (pushSound (k:=(8451326,false)) (pushSound (k:=(13950,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step144) FiniteStrategy.ThirteenCert.step134) step58) step134) step237) step165) step238) step239) step244) step248) step249) step250) (by decide +kernel)

theorem step252 : meaning (547682046,false) :=
  row_sound (r:=⟨547682046,false,[(21,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step253 : meaning (2157246206,false) :=
  row_sound (r:=⟨2157246206,false,[(20,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step254 : meaning (540342014,false) :=
  row_sound (r:=⟨540342014,false,[(18,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step255 : meaning (9754366,false) :=
  row_sound (r:=⟨9754366,false,[(10,0)]⟩)
    (pushSound (k:=(54014,true)) (emptySound) FiniteStrategy.ThirteenCert.step142) (by decide +kernel)

end Sylver.RootExtensions
