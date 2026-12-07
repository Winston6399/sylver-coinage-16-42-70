import RootExtension00
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step256 : meaning (11843326,false) :=
  row_sound (r:=⟨11843326,false,[(12,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step257 : meaning (3438334,false) :=
  row_sound (r:=⟨3438334,false,[(12,0)]⟩)
    (pushSound (k:=(2385662,true)) (emptySound) step206) (by decide +kernel)

theorem step258 : meaning (11597566,false) :=
  row_sound (r:=⟨11597566,false,[(23,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step259 : meaning (10811134,false) :=
  row_sound (r:=⟨10811134,false,[(21,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step260 : meaning (9762558,false) :=
  row_sound (r:=⟨9762558,false,[(20,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step261 : meaning (3471102,false) :=
  row_sound (r:=⟨3471102,false,[(18,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step262 : meaning (11859710,true) :=
  row_sound (r:=⟨11859710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(18,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3471102,false)) (pushSound (k:=(9762558,false)) (pushSound (k:=(10811134,false)) (pushSound (k:=(11597566,false)) (pushSound (k:=(3438334,false)) (pushSound (k:=(11843326,false)) (pushSound (k:=(9754366,false)) (pushSound (k:=(2418430,false)) (pushSound (k:=(8450814,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(1062526,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step144) FiniteStrategy.ThirteenCert.step134) step37) step104) step164) step165) step166) step255) step256) step257) step258) step259) step260) step261) (by decide +kernel)

theorem step263 : meaning (2159343358,false) :=
  row_sound (r:=⟨2159343358,false,[(31,0)]⟩)
    (pushSound (k:=(11859710,true)) (emptySound) step262) (by decide +kernel)

theorem step264 : meaning (548730622,false) :=
  row_sound (r:=⟨548730622,false,[(29,0)]⟩)
    (pushSound (k:=(11859710,true)) (emptySound) step262) (by decide +kernel)

theorem step265 : meaning (2696214270,true) :=
  row_sound (r:=⟨2696214270,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(18,12),(20,13),(21,14),(23,15),(29,16),(31,17)]⟩)
    (pushSound (k:=(548730622,false)) (pushSound (k:=(2159343358,false)) (pushSound (k:=(540342014,false)) (pushSound (k:=(2157246206,false)) (pushSound (k:=(547682046,false)) (pushSound (k:=(2159081214,false)) (pushSound (k:=(540309246,false)) (pushSound (k:=(548714238,false)) (pushSound (k:=(2157238014,false)) (pushSound (k:=(2418430,false)) (pushSound (k:=(8450814,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(1062526,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step144) FiniteStrategy.ThirteenCert.step134) step37) step104) step164) step165) step166) step177) step196) step207) step236) step252) step253) step254) step263) step264) (by decide +kernel)

theorem step266 : meaning (141358961981182,false) :=
  row_sound (r:=⟨141358961981182,false,[(17,0)]⟩)
    (pushSound (k:=(2696214270,true)) (emptySound) step265) (by decide +kernel)

theorem step268 : meaning (26046,false) :=
  row_sound (r:=⟨26046,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) FiniteStrategy.ThirteenCert.step84) (by decide +kernel)

theorem step286 : meaning (189950,false) :=
  row_sound (r:=⟨189950,false,[(8,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step303 : meaning (19052030,false) :=
  row_sound (r:=⟨19052030,false,[(13,0)]⟩)
    (pushSound (k:=(2266622,true)) (emptySound) FiniteStrategy.ThirteenCert.step1673) (by decide +kernel)

theorem step304 : meaning (10647038,false) :=
  row_sound (r:=⟨10647038,false,[(10,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step310 : meaning (58878,false) :=
  row_sound (r:=⟨58878,false,[(8,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step313 : meaning (8418814,false) :=
  row_sound (r:=⟨8418814,false,[(8,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step317 : meaning (30206,false) :=
  row_sound (r:=⟨30206,false,[(8,0)]⟩)
    (pushSound (k:=(29950,true)) (emptySound) step247) (by decide +kernel)

theorem step318 : meaning (62974,true) :=
  row_sound (r:=⟨62974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11)]⟩)
    (pushSound (k:=(30206,false)) (pushSound (k:=(46590,false)) (pushSound (k:=(54782,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(61950,false)) (pushSound (k:=(62718,false)) (pushSound (k:=(46462,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step158) step268) RootLocalSteps.step407) step227) RootLocalSteps.step223) step310) FiniteStrategy.ThirteenCert.step620) RootLocalSteps.step429) step317) (by decide +kernel)

theorem step319 : meaning (16840190,false) :=
  row_sound (r:=⟨16840190,false,[(24,0)]⟩)
    (pushSound (k:=(62974,true)) (emptySound) step318) (by decide +kernel)

theorem step320 : meaning (8451582,false) :=
  row_sound (r:=⟨8451582,false,[(23,0)]⟩)
    (pushSound (k:=(62974,true)) (emptySound) step318) (by decide +kernel)

theorem step321 : meaning (25228798,true) :=
  row_sound (r:=⟨25228798,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(23,12),(24,13)]⟩)
    (pushSound (k:=(8451582,false)) (pushSound (k:=(16840190,false)) (pushSound (k:=(8418814,false)) (pushSound (k:=(16823806,false)) (pushSound (k:=(8443390,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(25227774,false)) (pushSound (k:=(8451326,false)) (pushSound (k:=(46462,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step158) step268) RootLocalSteps.step407) step237) RootLocalSteps.step199) step310) FiniteStrategy.ThirteenCert.step615) RootLocalSteps.step424) step313) step319) step320) (by decide +kernel)

theorem step322 : meaning (27325950,false) :=
  row_sound (r:=⟨27325950,false,[(21,0)]⟩)
    (pushSound (k:=(25228798,true)) (emptySound) step321) (by decide +kernel)

theorem step323 : meaning (25359870,false) :=
  row_sound (r:=⟨25359870,false,[(17,0)]⟩)
    (pushSound (k:=(25228798,true)) (emptySound) step321) (by decide +kernel)

theorem step331 : meaning (2127358,false) :=
  row_sound (r:=⟨2127358,false,[(10,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step332 : meaning (2160126,false) :=
  row_sound (r:=⟨2160126,false,[(21,0)]⟩)
    (pushSound (k:=(62974,true)) (emptySound) step318) (by decide +kernel)

theorem step333 : meaning (18937342,true) :=
  row_sound (r:=⟨18937342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(21,12),(24,13)]⟩)
    (pushSound (k:=(2160126,false)) (pushSound (k:=(16840190,false)) (pushSound (k:=(2127358,false)) (pushSound (k:=(18920958,false)) (pushSound (k:=(2151934,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(16839166,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(46462,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step158) step268) RootLocalSteps.step407) step208) RootLocalSteps.step234) step310) FiniteStrategy.ThirteenCert.step631) RootLocalSteps.step482) step331) step319) step332) (by decide +kernel)

theorem step334 : meaning (19068414,false) :=
  row_sound (r:=⟨19068414,false,[(17,0)]⟩)
    (pushSound (k:=(18937342,true)) (emptySound) step333) (by decide +kernel)

theorem step342 : meaning (26110,true) :=
  row_sound (r:=⟨26110,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(13,8),(14,9)]⟩)
    (pushSound (k:=(9726,false)) (pushSound (k:=(17918,false)) (pushSound (k:=(25086,false)) (pushSound (k:=(25854,false)) (pushSound (k:=(9598,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step57) step268) RootLocalSteps.step324) step162) RootLocalSteps.step159) FiniteStrategy.ThirteenCert.step565) RootLocalSteps.step392) (by decide +kernel)

theorem step343 : meaning (10515966,false) :=
  row_sound (r:=⟨10515966,false,[(12,0)]⟩)
    (pushSound (k:=(26110,true)) (emptySound) step342) (by decide +kernel)

theorem step344 : meaning (10548734,true) :=
  row_sound (r:=⟨10548734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(21,12),(23,13)]⟩)
    (pushSound (k:=(2160126,false)) (pushSound (k:=(8451582,false)) (pushSound (k:=(10515966,false)) (pushSound (k:=(2143742,false)) (pushSound (k:=(10540542,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(8450558,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(46462,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(12766,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step158) step268) RootLocalSteps.step407) step164) RootLocalSteps.step241) step310) FiniteStrategy.ThirteenCert.step608) RootLocalSteps.step474) step343) step320) step332) (by decide +kernel)

theorem step345 : meaning (10679806,false) :=
  row_sound (r:=⟨10679806,false,[(17,0)]⟩)
    (pushSound (k:=(10548734,true)) (emptySound) step344) (by decide +kernel)

theorem step346 : meaning (27457022,true) :=
  row_sound (r:=⟨27457022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(21,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(10679806,false)) (pushSound (k:=(19068414,false)) (pushSound (k:=(25359870,false)) (pushSound (k:=(27325950,false)) (pushSound (k:=(10647038,false)) (pushSound (k:=(19052030,false)) (pushSound (k:=(10671614,false)) (pushSound (k:=(189950,false)) (pushSound (k:=(25358846,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(16954750,false)) (pushSound (k:=(26046,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step268) RootLocalSteps.step319) step164) RootLocalSteps.step166) step286) FiniteStrategy.ThirteenCert.step1688) step303) step304) step322) step323) step334) step345) (by decide +kernel)

theorem step347 : meaning (551125972478,false) :=
  row_sound (r:=⟨551125972478,false,[(19,0)]⟩)
    (pushSound (k:=(27457022,true)) (emptySound) step346) (by decide +kernel)

theorem step348 : meaning (140014,false) :=
  row_sound (r:=⟨140014,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step349 : meaning (8795102,false) :=
  row_sound (r:=⟨8795102,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step350 : meaning (8565502,false) :=
  row_sound (r:=⟨8565502,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step351 : meaning (176638,false) :=
  row_sound (r:=⟨176638,false,[(17,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) RootLocalSteps.step205) (by decide +kernel)

theorem step352 : meaning (537830398,false) :=
  row_sound (r:=⟨537830398,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step366 : meaning (263166,false) :=
  row_sound (r:=⟨263166,false,[(18,0)]⟩)
    (pushSound (k:=(1022,true)) (emptySound) FiniteStrategy.ThirteenCert.step580) (by decide +kernel)

theorem step367 : meaning (787454,true) :=
  row_sound (r:=⟨787454,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(18,8),(19,9)]⟩)
    (pushSound (k:=(263166,false)) (pushSound (k:=(525310,false)) (pushSound (k:=(510,false)) (pushSound (k:=(766,false)) (pushSound (k:=(894,false)) (pushSound (k:=(958,false)) (pushSound (k:=(990,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step133) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step576) FiniteStrategy.ThirteenCert.step534) FiniteStrategy.ThirteenCert.step205) FiniteStrategy.ThirteenCert.step579) FiniteStrategy.ThirteenCert.step581) step366) (by decide +kernel)

theorem step368 : meaning (918526,false) :=
  row_sound (r:=⟨918526,false,[(17,0)]⟩)
    (pushSound (k:=(787454,true)) (emptySound) step367) (by decide +kernel)

theorem step369 : meaning (820222,false) :=
  row_sound (r:=⟨820222,false,[(9,0)]⟩)
    (pushSound (k:=(33278,true)) (emptySound) FiniteStrategy.ThirteenCert.step743) (by decide +kernel)

theorem step375 : meaning (394238,true) :=
  row_sound (r:=⟨394238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(17,8),(18,9)]⟩)
    (pushSound (k:=(132094,false)) (pushSound (k:=(263166,false)) (pushSound (k:=(131582,false)) (pushSound (k:=(131838,false)) (pushSound (k:=(894,false)) (pushSound (k:=(958,false)) (pushSound (k:=(990,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step133) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step576) FiniteStrategy.ThirteenCert.step534) FiniteStrategy.ThirteenCert.step577) FiniteStrategy.ThirteenCert.step578) step366) FiniteStrategy.ThirteenCert.step582) (by decide +kernel)

theorem step376 : meaning (427006,false) :=
  row_sound (r:=⟨427006,false,[(15,0)]⟩)
    (pushSound (k:=(394238,true)) (emptySound) step375) (by decide +kernel)

theorem step377 : meaning (951294,true) :=
  row_sound (r:=⟨951294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(15,8),(17,9),(18,10),(19,11)]⟩)
    (pushSound (k:=(427006,false)) (pushSound (k:=(689150,false)) (pushSound (k:=(820222,false)) (pushSound (k:=(918526,false)) (pushSound (k:=(164350,false)) (pushSound (k:=(164606,false)) (pushSound (k:=(33662,false)) (pushSound (k:=(33726,false)) (pushSound (k:=(990,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step133) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step551) FiniteStrategy.ThirteenCert.step972) FiniteStrategy.ThirteenCert.step973) FiniteStrategy.ThirteenCert.step974) step368) step369) FiniteStrategy.ThirteenCert.step584) step376) (by decide +kernel)

theorem step378 : meaning (955390,false) :=
  row_sound (r:=⟨955390,false,[(12,0)]⟩)
    (pushSound (k:=(951294,true)) (emptySound) step377) (by decide +kernel)

theorem step379 : meaning (271326,false) :=
  row_sound (r:=⟨271326,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step380 : meaning (533438,false) :=
  row_sound (r:=⟨533438,false,[(7,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) FiniteStrategy.ThirteenCert.step548) (by decide +kernel)

theorem step381 : meaning (8942,false) :=
  row_sound (r:=⟨8942,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step382 : meaning (8958,true) :=
  row_sound (r:=⟨8958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(13,7)]⟩)
    (pushSound (k:=(766,false)) (pushSound (k:=(8446,false)) (pushSound (k:=(8830,false)) (pushSound (k:=(8894,false)) (pushSound (k:=(734,false)) (pushSound (k:=(8942,false)) (pushSound (k:=(182,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step96) step381) FiniteStrategy.ThirteenCert.step208) step45) step112) RootLocalSteps.step151) FiniteStrategy.ThirteenCert.step205) (by decide +kernel)

theorem step383 : meaning (140030,false) :=
  row_sound (r:=⟨140030,false,[(17,0)]⟩)
    (pushSound (k:=(8958,true)) (emptySound) step382) (by decide +kernel)

theorem step384 : meaning (8574,false) :=
  row_sound (r:=⟨8574,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) FiniteStrategy.ThirteenCert.step11) (by decide +kernel)

theorem step385 : meaning (8702,true) :=
  row_sound (r:=⟨8702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(13,7)]⟩)
    (pushSound (k:=(510,false)) (pushSound (k:=(8446,false)) (pushSound (k:=(8574,false)) (pushSound (k:=(8638,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step101) RootLocalSteps.step57) RootLocalSteps.step202) step384) RootLocalSteps.step151) FiniteStrategy.ThirteenCert.step579) (by decide +kernel)

theorem step386 : meaning (139774,false) :=
  row_sound (r:=⟨139774,false,[(17,0)]⟩)
    (pushSound (k:=(8702,true)) (emptySound) step385) (by decide +kernel)

theorem step387 : meaning (795646,false) :=
  row_sound (r:=⟨795646,false,[(8,0)]⟩)
    (pushSound (k:=(8958,true)) (emptySound) step382) (by decide +kernel)

theorem step388 : meaning (664574,false) :=
  row_sound (r:=⟨664574,false,[(13,0)]⟩)
    (pushSound (k:=(656382,true)) (emptySound) FiniteStrategy.ThirteenCert.step583) (by decide +kernel)

theorem step389 : meaning (402430,false) :=
  row_sound (r:=⟨402430,false,[(13,0)]⟩)
    (pushSound (k:=(394238,true)) (emptySound) step375) (by decide +kernel)

theorem step390 : meaning (926718,true) :=
  row_sound (r:=⟨926718,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(13,8),(17,9),(18,10),(19,11)]⟩)
    (pushSound (k:=(402430,false)) (pushSound (k:=(664574,false)) (pushSound (k:=(795646,false)) (pushSound (k:=(918526,false)) (pushSound (k:=(139774,false)) (pushSound (k:=(140030,false)) (pushSound (k:=(9086,false)) (pushSound (k:=(533438,false)) (pushSound (k:=(271326,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step379) step380) step118) step383) step386) step368) step387) step388) step389) (by decide +kernel)

theorem step391 : meaning (9319422,false) :=
  row_sound (r:=⟨9319422,false,[(12,0)]⟩)
    (pushSound (k:=(926718,true)) (emptySound) step390) (by decide +kernel)

theorem step392 : meaning (546092030,false) :=
  row_sound (r:=⟨546092030,false,[(9,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) RootLocalSteps.step205) (by decide +kernel)

theorem step405 : meaning (9090046,false) :=
  row_sound (r:=⟨9090046,false,[(13,0)]⟩)
    (pushSound (k:=(693246,true)) (emptySound) FiniteStrategy.ThirteenCert.step593) (by decide +kernel)

theorem step406 : meaning (398334,false) :=
  row_sound (r:=⟨398334,false,[(12,0)]⟩)
    (pushSound (k:=(394238,true)) (emptySound) step375) (by decide +kernel)

theorem step407 : meaning (300030,false) :=
  row_sound (r:=⟨300030,false,[(18,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) FiniteStrategy.ThirteenCert.step590) (by decide +kernel)

theorem step408 : meaning (431102,true) :=
  row_sound (r:=⟨431102,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(15,9),(17,10),(18,11)]⟩)
    (pushSound (k:=(168958,false)) (pushSound (k:=(300030,false)) (pushSound (k:=(398334,false)) (pushSound (k:=(427006,false)) (pushSound (k:=(168446,false)) (pushSound (k:=(168702,false)) (pushSound (k:=(37758,false)) (pushSound (k:=(33726,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) FiniteStrategy.ThirteenCert.step133) FiniteStrategy.ThirteenCert.step573) FiniteStrategy.ThirteenCert.step551) FiniteStrategy.ThirteenCert.step538) FiniteStrategy.ThirteenCert.step177) FiniteStrategy.ThirteenCert.step574) step376) step406) step407) FiniteStrategy.ThirteenCert.step592) (by decide +kernel)

theorem step409 : meaning (8827902,false) :=
  row_sound (r:=⟨8827902,false,[(13,0)]⟩)
    (pushSound (k:=(431102,true)) (emptySound) step408) (by decide +kernel)

theorem step410 : meaning (406494,false) :=
  row_sound (r:=⟨406494,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step411 : meaning (176894,false) :=
  row_sound (r:=⟨176894,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step412 : meaning (959486,false) :=
  row_sound (r:=⟨959486,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step413 : meaning (930814,false) :=
  row_sound (r:=⟨930814,false,[(12,0)]⟩)
    (pushSound (k:=(926718,true)) (emptySound) step390) (by decide +kernel)

theorem step414 : meaning (832510,false) :=
  row_sound (r:=⟨832510,false,[(9,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) RootLocalSteps.step205) (by decide +kernel)

theorem step415 : meaning (701438,false) :=
  row_sound (r:=⟨701438,false,[(13,0)]⟩)
    (pushSound (k:=(693246,true)) (emptySound) FiniteStrategy.ThirteenCert.step593) (by decide +kernel)

theorem step416 : meaning (439294,false) :=
  row_sound (r:=⟨439294,false,[(13,0)]⟩)
    (pushSound (k:=(431102,true)) (emptySound) step408) (by decide +kernel)

theorem step417 : meaning (963582,true) :=
  row_sound (r:=⟨963582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(15,10),(17,11),(18,12),(19,13)]⟩)
    (pushSound (k:=(439294,false)) (pushSound (k:=(701438,false)) (pushSound (k:=(832510,false)) (pushSound (k:=(930814,false)) (pushSound (k:=(955390,false)) (pushSound (k:=(959486,false)) (pushSound (k:=(176638,false)) (pushSound (k:=(176894,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(566206,false)) (pushSound (k:=(406494,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step410) step60) step115) step411) step351) step412) step378) step413) step414) step415) step416) (by decide +kernel)

theorem step418 : meaning (537834494,false) :=
  row_sound (r:=⟨537834494,false,[(29,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step419 : meaning (9352190,false) :=
  row_sound (r:=⟨9352190,false,[(23,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step420 : meaning (546223102,true) :=
  row_sound (r:=⟨546223102,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(15,10),(17,11),(18,12),(19,13),(23,14),(29,15)]⟩)
    (pushSound (k:=(9352190,false)) (pushSound (k:=(537834494,false)) (pushSound (k:=(8827902,false)) (pushSound (k:=(9090046,false)) (pushSound (k:=(546092030,false)) (pushSound (k:=(9319422,false)) (pushSound (k:=(955390,false)) (pushSound (k:=(537830398,false)) (pushSound (k:=(176638,false)) (pushSound (k:=(8565502,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(566206,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step349) step60) step115) step350) step351) step352) step378) step391) step392) step405) step409) step418) step419) (by decide +kernel)

theorem step421 : meaning (35786532516862,false) :=
  row_sound (r:=⟨35786532516862,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step422 : meaning (811998,false) :=
  row_sound (r:=⟨811998,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step423 : meaning (1222526,false) :=
  row_sound (r:=⟨1222526,false,[(10,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step424 : meaning (572974846,false) :=
  row_sound (r:=⟨572974846,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step425 : meaning (714238,false) :=
  row_sound (r:=⟨714238,false,[(8,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step426 : meaning (571401214,false) :=
  row_sound (r:=⟨571401214,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step427 : meaning (280302,false) :=
  row_sound (r:=⟨280302,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step429 : meaning (132734,false) :=
  row_sound (r:=⟨132734,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step430 : meaning (180990,false) :=
  row_sound (r:=⟨180990,false,[(7,0)]⟩)
    (pushSound (k:=(638,true)) (emptySound) FiniteStrategy.ThirteenCert.step137) (by decide +kernel)

theorem step431 : meaning (427774,false) :=
  row_sound (r:=⟨427774,false,[(9,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) FiniteStrategy.ThirteenCert.step149) (by decide +kernel)

theorem step432 : meaning (411390,false) :=
  row_sound (r:=⟨411390,false,[(9,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) FiniteStrategy.ThirteenCert.step151) (by decide +kernel)

theorem step436 : meaning (313086,false) :=
  row_sound (r:=⟨313086,false,[(18,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) FiniteStrategy.ThirteenCert.step153) (by decide +kernel)

theorem step438 : meaning (444158,true) :=
  row_sound (r:=⟨444158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(14,8),(15,9),(17,10),(18,11)]⟩)
    (pushSound (k:=(182014,false)) (pushSound (k:=(313086,false)) (pushSound (k:=(411390,false)) (pushSound (k:=(427774,false)) (pushSound (k:=(180990,false)) (pushSound (k:=(50430,false)) (pushSound (k:=(132734,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(17118,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step81) step427) FiniteStrategy.ThirteenCert.step144) FiniteStrategy.ThirteenCert.step91) step429) FiniteStrategy.ThirteenCert.step128) step430) step431) step432) step436) FiniteStrategy.ThirteenCert.step154) (by decide +kernel)

theorem step439 : meaning (3225339902,false) :=
  row_sound (r:=⟨3225339902,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step449 : meaning (2688460798,false) :=
  row_sound (r:=⟨2688460798,false,[(9,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step450 : meaning (140910,false) :=
  row_sound (r:=⟨140910,false,[(13,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step451 : meaning (140926,false) :=
  row_sound (r:=⟨140926,false,[(6,0)]⟩)
    (pushSound (k:=(1598,true)) (emptySound) FiniteStrategy.ThirteenCert.step69) (by decide +kernel)

theorem step454 : meaning (141182,false) :=
  row_sound (r:=⟨141182,false,[(17,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step455 : meaning (1189758,true) :=
  row_sound (r:=⟨1189758,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(10,7),(13,8),(17,9),(20,10)]⟩)
    (pushSound (k:=(141182,false)) (pushSound (k:=(1058686,false)) (pushSound (k:=(132990,false)) (pushSound (k:=(9086,false)) (pushSound (k:=(140670,false)) (pushSound (k:=(140926,false)) (pushSound (k:=(1854,false)) (pushSound (k:=(9054,false)) (pushSound (k:=(140910,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step547) step450) step103) FiniteStrategy.ThirteenCert.step74) step451) RootLocalSteps.step322) step118) FiniteStrategy.ThirteenCert.step900) step128) step454) (by decide +kernel)

theorem step456 : meaning (574515198,false) :=
  row_sound (r:=⟨574515198,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step457 : meaning (287710,false) :=
  row_sound (r:=⟨287710,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step458 : meaning (33874942,false) :=
  row_sound (r:=⟨33874942,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step461 : meaning (3459070,false) :=
  row_sound (r:=⟨3459070,false,[(9,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) FiniteStrategy.ThirteenCert.step566) (by decide +kernel)

theorem step462 : meaning (3450878,false) :=
  row_sound (r:=⟨3450878,false,[(9,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) RootLocalSteps.step393) (by decide +kernel)

theorem step463 : meaning (36988926,false) :=
  row_sound (r:=⟨36988926,false,[(9,0)]⟩)
    (pushSound (k:=(26110,true)) (emptySound) step342) (by decide +kernel)

theorem step464 : meaning (25566,false) :=
  row_sound (r:=⟨25566,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step465 : meaning (33612798,false) :=
  row_sound (r:=⟨33612798,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step467 : meaning (2140158,false) :=
  row_sound (r:=⟨2140158,false,[(9,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) RootLocalSteps.step393) (by decide +kernel)

theorem step468 : meaning (35678206,false) :=
  row_sound (r:=⟨35678206,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step469 : meaning (59326,false) :=
  row_sound (r:=⟨59326,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step470 : meaning (58366,false) :=
  row_sound (r:=⟨58366,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step472 : meaning (43006,false) :=
  row_sound (r:=⟨43006,false,[(8,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step473 : meaning (26622,false) :=
  row_sound (r:=⟨26622,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step474 : meaning (59390,true) :=
  row_sound (r:=⟨59390,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11)]⟩)
    (pushSound (k:=(26622,false)) (pushSound (k:=(43006,false)) (pushSound (k:=(51198,false)) (pushSound (k:=(58366,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(59326,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step469) step137) step228) step310) step470) FiniteStrategy.ThirteenCert.step616) step472) step473) (by decide +kernel)

theorem step475 : meaning (33613822,false) :=
  row_sound (r:=⟨33613822,false,[(25,0)]⟩)
    (pushSound (k:=(59390,true)) (emptySound) step474) (by decide +kernel)

theorem step476 : meaning (2156542,false) :=
  row_sound (r:=⟨2156542,false,[(21,0)]⟩)
    (pushSound (k:=(59390,true)) (emptySound) step474) (by decide +kernel)

theorem step477 : meaning (35710974,true) :=
  row_sound (r:=⟨35710974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(21,12),(25,13)]⟩)
    (pushSound (k:=(2156542,false)) (pushSound (k:=(33613822,false)) (pushSound (k:=(35678206,false)) (pushSound (k:=(2140158,false)) (pushSound (k:=(2148350,false)) (pushSound (k:=(33612798,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(2156286,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step85) step137) step210) step310) step465) FiniteStrategy.ThirteenCert.step632) step467) step468) step475) step476) (by decide +kernel)

theorem step478 : meaning (36759550,false) :=
  row_sound (r:=⟨36759550,false,[(20,0)]⟩)
    (pushSound (k:=(35710974,true)) (emptySound) step477) (by decide +kernel)

theorem step479 : meaning (35973118,false) :=
  row_sound (r:=⟨35973118,false,[(18,0)]⟩)
    (pushSound (k:=(35710974,true)) (emptySound) step477) (by decide +kernel)

theorem step480 : meaning (1107902,false) :=
  row_sound (r:=⟨1107902,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step482 : meaning (1091582,false) :=
  row_sound (r:=⟨1091582,false,[(8,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step483 : meaning (34629630,false) :=
  row_sound (r:=⟨34629630,false,[(8,0)]⟩)
    (pushSound (k:=(26366,true)) (emptySound) step203) (by decide +kernel)

theorem step484 : meaning (1107966,false) :=
  row_sound (r:=⟨1107966,false,[(20,0)]⟩)
    (pushSound (k:=(59390,true)) (emptySound) step474) (by decide +kernel)

theorem step485 : meaning (34662398,true) :=
  row_sound (r:=⟨34662398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(20,12),(25,13)]⟩)
    (pushSound (k:=(1107966,false)) (pushSound (k:=(33613822,false)) (pushSound (k:=(34629630,false)) (pushSound (k:=(1091582,false)) (pushSound (k:=(1099774,false)) (pushSound (k:=(33612798,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(1107902,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step480) step120) step228) step310) step465) FiniteStrategy.ThirteenCert.step682) step482) step483) step475) step484) (by decide +kernel)

theorem step486 : meaning (34924542,false) :=
  row_sound (r:=⟨34924542,false,[(18,0)]⟩)
    (pushSound (k:=(34662398,true)) (emptySound) step485) (by decide +kernel)

theorem step488 : meaning (3188734,false) :=
  row_sound (r:=⟨3188734,false,[(9,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) RootLocalSteps.step393) (by decide +kernel)

theorem step489 : meaning (3172350,false) :=
  row_sound (r:=⟨3172350,false,[(9,0)]⟩)
    (pushSound (k:=(26110,true)) (emptySound) step342) (by decide +kernel)

theorem step490 : meaning (3205118,true) :=
  row_sound (r:=⟨3205118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1107966,false)) (pushSound (k:=(2156542,false)) (pushSound (k:=(3172350,false)) (pushSound (k:=(3188734,false)) (pushSound (k:=(3196926,false)) (pushSound (k:=(58366,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(2156286,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(3205054,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step464) step82) step120) step210) step310) step470) FiniteStrategy.ThirteenCert.step610) step488) step489) step476) step484) (by decide +kernel)

theorem step491 : meaning (3467262,false) :=
  row_sound (r:=⟨3467262,false,[(18,0)]⟩)
    (pushSound (k:=(3205118,true)) (emptySound) step490) (by decide +kernel)

theorem step492 : meaning (37021694,true) :=
  row_sound (r:=⟨37021694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(20,13),(21,14),(25,15)]⟩)
    (pushSound (k:=(3467262,false)) (pushSound (k:=(34924542,false)) (pushSound (k:=(35973118,false)) (pushSound (k:=(36759550,false)) (pushSound (k:=(36988926,false)) (pushSound (k:=(3450878,false)) (pushSound (k:=(3459070,false)) (pushSound (k:=(33874942,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(2418430,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(3205054,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step82) step120) step166) step310) step458) step461) step462) step463) step478) step479) step486) step491) (by decide +kernel)

theorem step493 : meaning (3258771454,false) :=
  row_sound (r:=⟨3258771454,false,[(19,0)]⟩)
    (pushSound (k:=(37021694,true)) (emptySound) step492) (by decide +kernel)

theorem step494 : meaning (35809006,false) :=
  row_sound (r:=⟨35809006,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step495 : meaning (549854,false) :=
  row_sound (r:=⟨549854,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step496 : meaning (173950,false) :=
  row_sound (r:=⟨173950,false,[(10,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step497 : meaning (35841790,false) :=
  row_sound (r:=⟨35841790,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step498 : meaning (34268158,false) :=
  row_sound (r:=⟨34268158,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step506 : meaning (2795518,false) :=
  row_sound (r:=⟨2795518,false,[(9,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step507 : meaning (550398,false) :=
  row_sound (r:=⟨550398,false,[(19,0)]⟩)
    (pushSound (k:=(26110,true)) (emptySound) step342) (by decide +kernel)

theorem step508 : meaning (157182,false) :=
  row_sound (r:=⟨157182,false,[(17,0)]⟩)
    (pushSound (k:=(26110,true)) (emptySound) step342) (by decide +kernel)

theorem step509 : meaning (681470,true) :=
  row_sound (r:=⟨681470,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(13,8),(14,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(157182,false)) (pushSound (k:=(550398,false)) (pushSound (k:=(665086,false)) (pushSound (k:=(673278,false)) (pushSound (k:=(156158,false)) (pushSound (k:=(25854,false)) (pushSound (k:=(140670,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(8670,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step57) step38) RootLocalSteps.step322) step162) RootLocalSteps.step153) FiniteStrategy.ThirteenCert.step561) RootLocalSteps.step389) step507) step508) (by decide +kernel)

theorem step510 : meaning (36333566,false) :=
  row_sound (r:=⟨36333566,false,[(9,0)]⟩)
    (pushSound (k:=(681470,true)) (emptySound) step509) (by decide +kernel)

theorem step511 : meaning (36235262,false) :=
  row_sound (r:=⟨36235262,false,[(19,0)]⟩)
    (pushSound (k:=(35710974,true)) (emptySound) step477) (by decide +kernel)

end Sylver.RootExtensions
