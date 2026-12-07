import RootExtension09
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step2560 : meaning (20682037246,true) :=
  row_sound (r:=⟨20682037246,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(28,18),(30,19),(31,20),(34,21)]⟩)
    (pushSound (k:=(3502168062,false)) (pushSound (k:=(18534553598,false)) (pushSound (k:=(19608295422,false)) (pushSound (k:=(20413601790,false)) (pushSound (k:=(3493779454,false)) (pushSound (k:=(3500070910,false)) (pushSound (k:=(18533505022,false)) (pushSound (k:=(19607771134,false)) (pushSound (k:=(1354422270,false)) (pushSound (k:=(2159859710,false)) (pushSound (k:=(17192343550,false)) (pushSound (k:=(19339843582,false)) (pushSound (k:=(3225339902,false)) (pushSound (k:=(269407230,false)) (pushSound (k:=(1353373182,false)) (pushSound (k:=(2425804542,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step554) FiniteStrategy.ThirteenCert.step555) step2483) step2484) step1914) step439) step2485) step2486) step778) step2487) step2497) step2498) step2309) step2505) step2534) step2552) step2553) step2559) (by decide +kernel)

theorem step2561 : meaning (106158467512318,false) :=
  row_sound (r:=⟨106158467512318,false,[(13,0)]⟩)
    (pushSound (k:=(20682037246,true)) (emptySound) step2560) (by decide +kernel)

theorem step2562 : meaning (2729899774,false) :=
  row_sound (r:=⟨2729899774,false,[(17,0)]⟩)
    (pushSound (k:=(2696214270,true)) (emptySound) step265) (by decide +kernel)

theorem step2563 : meaning (2799102,false) :=
  row_sound (r:=⟨2799102,false,[(12,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step2564 : meaning (11073022,false) :=
  row_sound (r:=⟨11073022,false,[(19,0)]⟩)
    (pushSound (k:=(10548734,true)) (emptySound) step344) (by decide +kernel)

theorem step2565 : meaning (11204094,true) :=
  row_sound (r:=⟨11204094,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(2815486,false)) (pushSound (k:=(9106942,false)) (pushSound (k:=(10679806,false)) (pushSound (k:=(11073022,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(2799102,false)) (pushSound (k:=(11195902,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(8581630,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(701822,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) RootLocalSteps.step495) step164) RootLocalSteps.step271) step425) FiniteStrategy.ThirteenCert.step2321) step2563) step1443) step2564) step345) step1713) step1679) (by decide +kernel)

theorem step2566 : meaning (1084945918,false) :=
  row_sound (r:=⟨1084945918,false,[(30,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2567 : meaning (579793918,false) :=
  row_sound (r:=⟨579793918,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step2568 : meaning (140826654988286,false) :=
  row_sound (r:=⟨140826654988286,false,[(17,0)]⟩)
    (pushSound (k:=(70912890878,true)) (emptySound) step787) (by decide +kernel)

theorem step2569 : meaning (35204248811518,false) :=
  row_sound (r:=⟨35204248811518,false,[(10,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step2570 : meaning (86482253822,false) :=
  row_sound (r:=⟨86482253822,false,[(17,0)]⟩)
    (pushSound (k:=(69302253566,true)) (emptySound) step1215) (by decide +kernel)

theorem step2571 : meaning (140810011867134,false) :=
  row_sound (r:=⟨140810011867134,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2572 : meaning (2202290288638,false) :=
  row_sound (r:=⟨2202290288638,false,[(10,0)]⟩)
    (pushSound (k:=(42660862,true)) (emptySound) step1693) (by decide +kernel)

theorem step2573 : meaning (88629245950,false) :=
  row_sound (r:=⟨88629245950,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2574 : meaning (37402230847486,false) :=
  row_sound (r:=⟨37402230847486,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2575 : meaning (308222,false) :=
  row_sound (r:=⟨308222,false,[(9,0)]⟩)
    (pushSound (k:=(45566,true)) (emptySound) RootLocalSteps.step205) (by decide +kernel)

theorem step2576 : meaning (291838,false) :=
  row_sound (r:=⟨291838,false,[(9,0)]⟩)
    (pushSound (k:=(29182,true)) (emptySound) RootLocalSteps.step162) (by decide +kernel)

theorem step2577 : meaning (324606,false) :=
  row_sound (r:=⟨324606,false,[(18,0)]⟩)
    (pushSound (k:=(62462,true)) (emptySound) step1552) (by decide +kernel)

theorem step2578 : meaning (33879038,true) :=
  row_sound (r:=⟨33879038,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(18,12),(25,13)]⟩)
    (pushSound (k:=(324606,false)) (pushSound (k:=(33616894,false)) (pushSound (k:=(291838,false)) (pushSound (k:=(308222,false)) (pushSound (k:=(33870846,false)) (pushSound (k:=(33874942,false)) (pushSound (k:=(61950,false)) (pushSound (k:=(62206,false)) (pushSound (k:=(45950,false)) (pushSound (k:=(58302,false)) (pushSound (k:=(291806,false)) (pushSound (k:=(8942,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step381) step964) step1550) step136) step209) RootLocalSteps.step223) step458) step1778) step2575) step2576) step1553) step2577) (by decide +kernel)

theorem step2579 : meaning (34010110,false) :=
  row_sound (r:=⟨34010110,false,[(17,0)]⟩)
    (pushSound (k:=(33879038,true)) (emptySound) step2578) (by decide +kernel)

theorem step2580 : meaning (537850878,false) :=
  row_sound (r:=⟨537850878,false,[(18,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step2581 : meaning (34534398,false) :=
  row_sound (r:=⟨34534398,false,[(14,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step2582 : meaning (571405310,true) :=
  row_sound (r:=⟨571405310,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(25,15),(29,16)]⟩)
    (pushSound (k:=(34534398,false)) (pushSound (k:=(537850878,false)) (pushSound (k:=(34010110,false)) (pushSound (k:=(34272254,false)) (pushSound (k:=(571274238,false)) (pushSound (k:=(537818110,false)) (pushSound (k:=(537834494,false)) (pushSound (k:=(34526206,false)) (pushSound (k:=(571401214,false)) (pushSound (k:=(193022,false)) (pushSound (k:=(33747710,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(34137022,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1356) step47) step115) step2027) step1670) step426) step1775) step418) step1364) step2012) step1689) step2579) step2580) step2581) (by decide +kernel)

theorem step2583 : meaning (2271538509822,false) :=
  row_sound (r:=⟨2271538509822,false,[(10,0)]⟩)
    (pushSound (k:=(571405310,true)) (emptySound) step2582) (by decide +kernel)

theorem step2584 : meaning (3340030,false) :=
  row_sound (r:=⟨3340030,false,[(17,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step2585 : meaning (11728638,true) :=
  row_sound (r:=⟨11728638,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3340030,false)) (pushSound (k:=(9631486,false)) (pushSound (k:=(10680062,false)) (pushSound (k:=(11597566,false)) (pushSound (k:=(3307262,false)) (pushSound (k:=(11712254,false)) (pushSound (k:=(9623294,false)) (pushSound (k:=(2287358,false)) (pushSound (k:=(8581886,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step1024) FiniteStrategy.ThirteenCert.step123) step37) step793) step164) step1531) step1540) FiniteStrategy.ThirteenCert.step184) step1727) step1173) step258) step1545) step2272) step2584) (by decide +kernel)

theorem step2586 : meaning (2159212286,false) :=
  row_sound (r:=⟨2159212286,false,[(31,0)]⟩)
    (pushSound (k:=(11728638,true)) (emptySound) step2585) (by decide +kernel)

theorem step2587 : meaning (3844094,false) :=
  row_sound (r:=⟨3844094,false,[(8,0)]⟩)
    (pushSound (k:=(2270974,true)) (emptySound) step658) (by decide +kernel)

theorem step2588 : meaning (3827710,false) :=
  row_sound (r:=⟨3827710,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step2589 : meaning (3860478,true) :=
  row_sound (r:=⟨3860478,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1763326,false)) (pushSound (k:=(2811902,false)) (pushSound (k:=(3336190,false)) (pushSound (k:=(3729406,false)) (pushSound (k:=(3827710,false)) (pushSound (k:=(3844094,false)) (pushSound (k:=(3852286,false)) (pushSound (k:=(713726,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(2287358,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(3729342,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) step495) step90) step423) step1540) step425) step1695) FiniteStrategy.ThirteenCert.step572) step2587) step2588) step593) step649) step522) step2069) (by decide +kernel)

theorem step2590 : meaning (2151344126,false) :=
  row_sound (r:=⟨2151344126,false,[(31,0)]⟩)
    (pushSound (k:=(3860478,true)) (emptySound) step2589) (by decide +kernel)

theorem step2592 : meaning (12220414,false) :=
  row_sound (r:=⟨12220414,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2593 : meaning (3233347582,false) :=
  row_sound (r:=⟨3233347582,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2594 : meaning (2159212542,false) :=
  row_sound (r:=⟨2159212542,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2595 : meaning (1084946430,false) :=
  row_sound (r:=⟨1084946430,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step2599 : meaning (10139646,false) :=
  row_sound (r:=⟨10139646,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2600 : meaning (10123262,false) :=
  row_sound (r:=⟨10123262,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2601 : meaning (1083766782,false) :=
  row_sound (r:=⟨1083766782,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2602 : meaning (9631742,false) :=
  row_sound (r:=⟨9631742,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2603 : meaning (1082849278,false) :=
  row_sound (r:=⟨1082849278,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2604 : meaning (1075509246,false) :=
  row_sound (r:=⟨1075509246,false,[(8,0)]⟩)
    (pushSound (k:=(1242878,true)) (emptySound) step2033) (by decide +kernel)

theorem step2605 : meaning (10156030,false) :=
  row_sound (r:=⟨10156030,false,[(13,0)]⟩)
    (pushSound (k:=(10147838,true)) (emptySound) FiniteStrategy.ThirteenCert.step3059) (by decide +kernel)

theorem step2606 : meaning (1083897854,true) :=
  row_sound (r:=⟨1083897854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(23,16),(30,17)]⟩)
    (pushSound (k:=(10156030,false)) (pushSound (k:=(1075509246,false)) (pushSound (k:=(1082849278,false)) (pushSound (k:=(9631742,false)) (pushSound (k:=(1083766782,false)) (pushSound (k:=(10123262,false)) (pushSound (k:=(10139646,false)) (pushSound (k:=(1083889662,false)) (pushSound (k:=(1763326,false)) (pushSound (k:=(9106430,false)) (pushSound (k:=(9106942,false)) (pushSound (k:=(9631486,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) RootLocalSteps.step94) step2042) step2043) step2272) step1713) step1692) step2069) FiniteStrategy.ThirteenCert.step3060) step2599) step2600) step2601) step2602) step2603) step2604) step2605) (by decide +kernel)

theorem step2607 : meaning (3231381502,false) :=
  row_sound (r:=⟨3231381502,false,[(31,0)]⟩)
    (pushSound (k:=(1083897854,true)) (emptySound) step2606) (by decide +kernel)

theorem step2608 : meaning (3225090046,false) :=
  row_sound (r:=⟨3225090046,false,[(10,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step2609 : meaning (2159736830,false) :=
  row_sound (r:=⟨2159736830,false,[(9,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2610 : meaning (1085995006,false) :=
  row_sound (r:=⟨1085995006,false,[(8,0)]⟩)
    (pushSound (k:=(11728638,true)) (emptySound) step2585) (by decide +kernel)

theorem step2611 : meaning (3233478654,true) :=
  row_sound (r:=⟨3233478654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(23,17),(30,18),(31,19)]⟩)
    (pushSound (k:=(1085995006,false)) (pushSound (k:=(2159736830,false)) (pushSound (k:=(3225090046,false)) (pushSound (k:=(3231381502,false)) (pushSound (k:=(1084946430,false)) (pushSound (k:=(2159212542,false)) (pushSound (k:=(3233347582,false)) (pushSound (k:=(12220414,false)) (pushSound (k:=(2159720446,false)) (pushSound (k:=(1085986814,false)) (pushSound (k:=(2151344126,false)) (pushSound (k:=(9106430,false)) (pushSound (k:=(1084945918,false)) (pushSound (k:=(2159212286,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(3729342,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) RootLocalSteps.step94) step90) step2043) step2586) step2566) step1692) step2590) FiniteStrategy.ThirteenCert.step3279) step1749) step2592) step2593) step2594) step2595) step2607) step2608) step2609) step2610) (by decide +kernel)

theorem step2612 : meaning (35205322569726,false) :=
  row_sound (r:=⟨35205322569726,false,[(18,0)]⟩)
    (pushSound (k:=(3233478654,true)) (emptySound) step2611) (by decide +kernel)

theorem step2613 : meaning (2159458046,false) :=
  row_sound (r:=⟨2159458046,false,[(15,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2614 : meaning (17192335358,false) :=
  row_sound (r:=⟨17192335358,false,[(8,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2615 : meaning (12367870,false) :=
  row_sound (r:=⟨12367870,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2616 : meaning (19339327486,false) :=
  row_sound (r:=⟨19339327486,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2617 : meaning (11450366,false) :=
  row_sound (r:=⟨11450366,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2618 : meaning (2151593982,false) :=
  row_sound (r:=⟨2151593982,false,[(10,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step2619 : meaning (11974398,false) :=
  row_sound (r:=⟨11974398,false,[(15,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2620 : meaning (4106238,false) :=
  row_sound (r:=⟨4106238,false,[(9,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step2621 : meaning (12236798,false) :=
  row_sound (r:=⟨12236798,false,[(15,0)]⟩)
    (pushSound (k:=(12204030,true)) (emptySound) step1438) (by decide +kernel)

theorem step2622 : meaning (11974654,false) :=
  row_sound (r:=⟨11974654,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2623 : meaning (10401790,false) :=
  row_sound (r:=⟨10401790,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2624 : meaning (4110334,false) :=
  row_sound (r:=⟨4110334,false,[(10,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step2625 : meaning (12498942,true) :=
  row_sound (r:=⟨12498942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17)]⟩)
    (pushSound (k:=(4110334,false)) (pushSound (k:=(10401790,false)) (pushSound (k:=(11450366,false)) (pushSound (k:=(11974654,false)) (pushSound (k:=(12236798,false)) (pushSound (k:=(12367870,false)) (pushSound (k:=(12466174,false)) (pushSound (k:=(12490750,false)) (pushSound (k:=(4106238,false)) (pushSound (k:=(9352190,false)) (pushSound (k:=(2799102,false)) (pushSound (k:=(11974398,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step71) step2043) step2619) step2563) step419) step2620) step2542) step1418) step2615) step2621) step2622) step2617) step2623) step2624) (by decide +kernel)

theorem step2626 : meaning (17192368126,false) :=
  row_sound (r:=⟨17192368126,false,[(34,0)]⟩)
    (pushSound (k:=(12498942,true)) (emptySound) step2625) (by decide +kernel)

theorem step2627 : meaning (2159982590,false) :=
  row_sound (r:=⟨2159982590,false,[(31,0)]⟩)
    (pushSound (k:=(12498942,true)) (emptySound) step2625) (by decide +kernel)

theorem step2628 : meaning (19339851774,true) :=
  row_sound (r:=⟨19339851774,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(31,18),(34,19)]⟩)
    (pushSound (k:=(2159982590,false)) (pushSound (k:=(17192368126,false)) (pushSound (k:=(2151593982,false)) (pushSound (k:=(19337754622,false)) (pushSound (k:=(11450366,false)) (pushSound (k:=(19339327486,false)) (pushSound (k:=(2159720446,false)) (pushSound (k:=(12367870,false)) (pushSound (k:=(17192335358,false)) (pushSound (k:=(19339843582,false)) (pushSound (k:=(2151589886,false)) (pushSound (k:=(9352190,false)) (pushSound (k:=(2799102,false)) (pushSound (k:=(2159458046,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step71) step2043) step2613) step2563) step419) step604) step2485) step2614) step2615) step1749) step2616) step2617) step2393) step2618) step2626) step2627) (by decide +kernel)

theorem step2629 : meaning (143025678252030,false) :=
  row_sound (r:=⟨143025678252030,false,[(14,0)]⟩)
    (pushSound (k:=(19339851774,true)) (emptySound) step2628) (by decide +kernel)

theorem step2630 : meaning (176010490214398,false) :=
  row_sound (r:=⟨176010490214398,false,[(9,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2631 : meaning (37470951372798,false) :=
  row_sound (r:=⟨37470951372798,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2632 : meaning (71986763774,false) :=
  row_sound (r:=⟨71986763774,false,[(17,0)]⟩)
    (pushSound (k:=(70912890878,true)) (emptySound) step787) (by decide +kernel)

theorem step2633 : meaning (2696853502,false) :=
  row_sound (r:=⟨2696853502,false,[(10,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step2634 : meaning (69302384638,false) :=
  row_sound (r:=⟨69302384638,false,[(20,0)]⟩)
    (pushSound (k:=(581859326,true)) (emptySound) step1488) (by decide +kernel)

theorem step2635 : meaning (72523511806,false) :=
  row_sound (r:=⟨72523511806,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2636 : meaning (71449376766,false) :=
  row_sound (r:=⟨71449376766,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2637 : meaning (2200678889470,false) :=
  row_sound (r:=⟨2200678889470,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2638 : meaning (2271544801278,false) :=
  row_sound (r:=⟨2271544801278,false,[(8,0)]⟩)
    (pushSound (k:=(2190931710,true)) (emptySound) step2278) (by decide +kernel)

theorem step2639 : meaning (3770611710,false) :=
  row_sound (r:=⟨3770611710,false,[(18,0)]⟩)
    (pushSound (k:=(3233478654,true)) (emptySound) step2611) (by decide +kernel)

theorem step2640 : meaning (45774846,false) :=
  row_sound (r:=⟨45774846,false,[(8,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step2641 : meaning (68764989438,false) :=
  row_sound (r:=⟨68764989438,false,[(21,0)]⟩)
    (pushSound (k:=(43415550,true)) (emptySound) step1310) (by decide +kernel)

theorem step2642 : meaning (68757125118,false) :=
  row_sound (r:=⟨68757125118,false,[(10,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step2643 : meaning (12482558,false) :=
  row_sound (r:=⟨12482558,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2644 : meaning (46036990,false) :=
  row_sound (r:=⟨46036990,false,[(17,0)]⟩)
    (pushSound (k:=(45905918,true)) (emptySound) step1212) (by decide +kernel)

theorem step2645 : meaning (68765513726,true) :=
  row_sound (r:=⟨68765513726,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(25,18),(36,19)]⟩)
    (pushSound (k:=(46036990,false)) (pushSound (k:=(12482558,false)) (pushSound (k:=(68757125118,false)) (pushSound (k:=(43939838,false)) (pushSound (k:=(44988414,false)) (pushSound (k:=(68764989438,false)) (pushSound (k:=(45774846,false)) (pushSound (k:=(68765382654,false)) (pushSound (k:=(12466174,false)) (pushSound (k:=(68765505534,false)) (pushSound (k:=(37644286,false)) (pushSound (k:=(9335806,false)) (pushSound (k:=(11171326,false)) (pushSound (k:=(37123838,false)) (pushSound (k:=(1718142,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1441) step81) step1416) step1168) step1443) step2361) step605) step819) step1418) step1213) step2640) step2641) step1487) step1505) step2642) step2643) step2644) (by decide +kernel)

theorem step2646 : meaning (2271010027518,false) :=
  row_sound (r:=⟨2271010027518,false,[(15,0)]⟩)
    (pushSound (k:=(68765513726,true)) (emptySound) step2645) (by decide +kernel)

theorem step2647 : meaning (71449901054,false) :=
  row_sound (r:=⟨71449901054,false,[(9,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2648 : meaning (2269399414782,false) :=
  row_sound (r:=⟨2269399414782,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2649 : meaning (2193028862,false) :=
  row_sound (r:=⟨2193028862,false,[(21,0)]⟩)
    (pushSound (k:=(2190931710,true)) (emptySound) step2278) (by decide +kernel)

theorem step2650 : meaning (2191316990,false) :=
  row_sound (r:=⟨2191316990,false,[(18,0)]⟩)
    (pushSound (k:=(43571198,true)) (emptySound) FiniteStrategy.ThirteenCert.step692) (by decide +kernel)

theorem step2651 : meaning (2149373950,false) :=
  row_sound (r:=⟨2149373950,false,[(18,0)]⟩)
    (pushSound (k:=(1628158,true)) (emptySound) FiniteStrategy.ThirteenCert.step2535) (by decide +kernel)

theorem step2652 : meaning (1075501054,false) :=
  row_sound (r:=⟨1075501054,false,[(17,0)]⟩)
    (pushSound (k:=(1628158,true)) (emptySound) FiniteStrategy.ThirteenCert.step2535) (by decide +kernel)

theorem step2653 : meaning (1074714622,false) :=
  row_sound (r:=⟨1074714622,false,[(17,0)]⟩)
    (pushSound (k:=(841726,true)) (emptySound) step1900) (by decide +kernel)

theorem step2654 : meaning (2149505022,false) :=
  row_sound (r:=⟨2149505022,false,[(31,0)]⟩)
    (pushSound (k:=(2021374,true)) (emptySound) step2196) (by decide +kernel)

theorem step2655 : meaning (3223246846,true) :=
  row_sound (r:=⟨3223246846,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(30,16),(31,17)]⟩)
    (pushSound (k:=(1075763198,false)) (pushSound (k:=(2149505022,false)) (pushSound (k:=(1074714622,false)) (pushSound (k:=(2148980734,false)) (pushSound (k:=(1075501054,false)) (pushSound (k:=(2149373950,false)) (pushSound (k:=(1988606,false)) (pushSound (k:=(2149488638,false)) (pushSound (k:=(3223242750,false)) (pushSound (k:=(971774,false)) (pushSound (k:=(710142,false)) (pushSound (k:=(1496830,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step555) step2194) FiniteStrategy.ThirteenCert.step2537) step1920) step2052) step2168) step1498) step2651) step2652) step2093) step2653) step2654) step2197) (by decide +kernel)

theorem step2656 : meaning (3256801278,false) :=
  row_sound (r:=⟨3256801278,false,[(25,0)]⟩)
    (pushSound (k:=(3223246846,true)) (emptySound) step2655) (by decide +kernel)

theorem step2657 : meaning (3231635454,false) :=
  row_sound (r:=⟨3231635454,false,[(15,0)]⟩)
    (pushSound (k:=(10377214,true)) (emptySound) step1499) (by decide +kernel)

theorem step2658 : meaning (3265189886,true) :=
  row_sound (r:=⟨3265189886,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(23,16),(25,17),(30,18),(31,19)]⟩)
    (pushSound (k:=(1117706238,false)) (pushSound (k:=(2191448062,false)) (pushSound (k:=(3231635454,false)) (pushSound (k:=(3256801278,false)) (pushSound (k:=(1116657662,false)) (pushSound (k:=(2190923774,false)) (pushSound (k:=(1117444094,false)) (pushSound (k:=(2191316990,false)) (pushSound (k:=(43931646,false)) (pushSound (k:=(2157877246,false)) (pushSound (k:=(3223242750,false)) (pushSound (k:=(34526206,false)) (pushSound (k:=(9098750,false)) (pushSound (k:=(2190923518,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step555) step2266) FiniteStrategy.ThirteenCert.step2886) step1775) step2052) step2283) step1500) step2650) FiniteStrategy.ThirteenCert.step3136) step2305) step2328) step2656) step2657) step2321) step2331) (by decide +kernel)

theorem step2659 : meaning (3267287038,false) :=
  row_sound (r:=⟨3267287038,false,[(21,0)]⟩)
    (pushSound (k:=(3265189886,true)) (emptySound) step2658) (by decide +kernel)

theorem step2660 : meaning (3267164158,false) :=
  row_sound (r:=⟨3267164158,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2661 : meaning (2193029118,false) :=
  row_sound (r:=⟨2193029118,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2662 : meaning (2200142018558,false) :=
  row_sound (r:=⟨2200142018558,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2663 : meaning (2202288453630,false) :=
  row_sound (r:=⟨2202288453630,false,[(8,0)]⟩)
    (pushSound (k:=(2190931710,true)) (emptySound) step2278) (by decide +kernel)

theorem step2664 : meaning (3585790,false) :=
  row_sound (r:=⟨3585790,false,[(15,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2665 : meaning (2553598,false) :=
  row_sound (r:=⟨2553598,false,[(18,0)]⟩)
    (pushSound (k:=(2291454,true)) (emptySound) step1543) (by decide +kernel)

theorem step2666 : meaning (3602174,true) :=
  row_sound (r:=⟨3602174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1505022,false)) (pushSound (k:=(2553598,false)) (pushSound (k:=(3340030,false)) (pushSound (k:=(3471102,false)) (pushSound (k:=(3569406,false)) (pushSound (k:=(3585790,false)) (pushSound (k:=(1496830,false)) (pushSound (k:=(2549502,false)) (pushSound (k:=(193278,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step629) FiniteStrategy.ThirteenCert.step123) step37) step793) step208) step1539) step630) step2194) step2664) step1337) step261) step2584) step2665) step2274) (by decide +kernel)

theorem step2667 : meaning (37156606,false) :=
  row_sound (r:=⟨37156606,false,[(25,0)]⟩)
    (pushSound (k:=(3602174,true)) (emptySound) step2666) (by decide +kernel)

theorem step2668 : meaning (1076557310,false) :=
  row_sound (r:=⟨1076557310,false,[(19,0)]⟩)
    (pushSound (k:=(2291198,true)) (emptySound) step1673) (by decide +kernel)

theorem step2669 : meaning (35051262,false) :=
  row_sound (r:=⟨35051262,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) FiniteStrategy.ThirteenCert.step131) (by decide +kernel)

theorem step2670 : meaning (1480446,false) :=
  row_sound (r:=⟨1480446,false,[(17,0)]⟩)
    (pushSound (k:=(1349374,true)) (emptySound) step2169) (by decide +kernel)

theorem step2671 : meaning (4098046,false) :=
  row_sound (r:=⟨4098046,false,[(10,0)]⟩)
    (pushSound (k:=(951294,true)) (emptySound) step377) (by decide +kernel)

theorem step2672 : meaning (3971070,false) :=
  row_sound (r:=⟨3971070,false,[(8,0)]⟩)
    (pushSound (k:=(1349374,true)) (emptySound) step2169) (by decide +kernel)

theorem step2674 : meaning (4102142,true) :=
  row_sound (r:=⟨4102142,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(15,10),(17,11),(18,12),(19,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(2004990,false)) (pushSound (k:=(3053566,false)) (pushSound (k:=(3577854,false)) (pushSound (k:=(3839998,false)) (pushSound (k:=(3971070,false)) (pushSound (k:=(4069374,false)) (pushSound (k:=(4098046,false)) (pushSound (k:=(955390,false)) (pushSound (k:=(2790910,false)) (pushSound (k:=(1480446,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(2131902,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step573) FiniteStrategy.ThirteenCert.step819) FiniteStrategy.ThirteenCert.step555) step2670) step1801) step378) step2671) step2501) step2672) FiniteStrategy.ThirteenCert.step1236) step2527) step1811) step2189) (by decide +kernel)

theorem step2675 : meaning (2151585790,false) :=
  row_sound (r:=⟨2151585790,false,[(31,0)]⟩)
    (pushSound (k:=(4102142,true)) (emptySound) step2674) (by decide +kernel)

theorem step2676 : meaning (37640190,false) :=
  row_sound (r:=⟨37640190,false,[(25,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step2678 : meaning (2184632318,false) :=
  row_sound (r:=⟨2184632318,false,[(20,0)]⟩)
    (pushSound (k:=(36100094,true)) (emptySound) step1972) (by decide +kernel)

theorem step2679 : meaning (2151602174,false) :=
  row_sound (r:=⟨2151602174,false,[(15,0)]⟩)
    (pushSound (k:=(4085758,true)) (emptySound) step2504) (by decide +kernel)

theorem step2680 : meaning (37672958,false) :=
  row_sound (r:=⟨37672958,false,[(14,0)]⟩)
    (pushSound (k:=(4102142,true)) (emptySound) step2674) (by decide +kernel)

theorem step2681 : meaning (2185156606,true) :=
  row_sound (r:=⟨2185156606,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(31,18)]⟩)
    (pushSound (k:=(37672958,false)) (pushSound (k:=(2151602174,false)) (pushSound (k:=(2183059454,false)) (pushSound (k:=(36624382,false)) (pushSound (k:=(2184632318,false)) (pushSound (k:=(37410814,false)) (pushSound (k:=(2185025534,false)) (pushSound (k:=(37640190,false)) (pushSound (k:=(2151585790,false)) (pushSound (k:=(2151598078,false)) (pushSound (k:=(34526206,false)) (pushSound (k:=(2807294,false)) (pushSound (k:=(35051262,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step554) FiniteStrategy.ThirteenCert.step555) step2669) FiniteStrategy.ThirteenCert.step2523) step1775) step603) step2675) step2676) step765) FiniteStrategy.ThirteenCert.step2581) step2678) step1979) step2179) step2679) step2680) (by decide +kernel)

theorem step2682 : meaning (3258898430,false) :=
  row_sound (r:=⟨3258898430,false,[(30,0)]⟩)
    (pushSound (k:=(2185156606,true)) (emptySound) step2681) (by decide +kernel)

theorem step2683 : meaning (37648382,false) :=
  row_sound (r:=⟨37648382,false,[(10,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step2684 : meaning (3258775550,false) :=
  row_sound (r:=⟨3258775550,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2685 : meaning (36894462,false) :=
  row_sound (r:=⟨36894462,false,[(17,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step2686 : meaning (3323646,false) :=
  row_sound (r:=⟨3323646,false,[(12,0)]⟩)
    (pushSound (k:=(2270974,true)) (emptySound) step658) (by decide +kernel)

theorem step2687 : meaning (3717118,false) :=
  row_sound (r:=⟨3717118,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2688 : meaning (3323902,false) :=
  row_sound (r:=⟨3323902,false,[(10,0)]⟩)
    (pushSound (k:=(177150,true)) (emptySound) step1599) (by decide +kernel)

theorem step2689 : meaning (1751038,false) :=
  row_sound (r:=⟨1751038,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2690 : meaning (3848190,true) :=
  row_sound (r:=⟨3848190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(19,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1751038,false)) (pushSound (k:=(2799614,false)) (pushSound (k:=(3323902,false)) (pushSound (k:=(3717118,false)) (pushSound (k:=(3815422,false)) (pushSound (k:=(3839998,false)) (pushSound (k:=(3844094,false)) (pushSound (k:=(701438,false)) (pushSound (k:=(2799102,false)) (pushSound (k:=(3323646,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(144350,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step1419) step71) step2043) step2686) step2563) step415) step2587) FiniteStrategy.ThirteenCert.step1236) step1437) step2687) step2688) step1624) step2689) (by decide +kernel)

theorem step2691 : meaning (2151331838,false) :=
  row_sound (r:=⟨2151331838,false,[(31,0)]⟩)
    (pushSound (k:=(3848190,true)) (emptySound) step2690) (by decide +kernel)

theorem step2692 : meaning (37386238,false) :=
  row_sound (r:=⟨37386238,false,[(8,0)]⟩)
    (pushSound (k:=(36861694,true)) (emptySound) step1174) (by decide +kernel)

theorem step2693 : meaning (2184771582,false) :=
  row_sound (r:=⟨2184771582,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2694 : meaning (2184378366,false) :=
  row_sound (r:=⟨2184378366,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2695 : meaning (36370430,false) :=
  row_sound (r:=⟨36370430,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2696 : meaning (2182805502,false) :=
  row_sound (r:=⟨2182805502,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2697 : meaning (2151348222,false) :=
  row_sound (r:=⟨2151348222,false,[(10,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step2698 : meaning (37419006,false) :=
  row_sound (r:=⟨37419006,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2699 : meaning (2184902654,true) :=
  row_sound (r:=⟨2184902654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(25,17),(31,18)]⟩)
    (pushSound (k:=(37419006,false)) (pushSound (k:=(2151348222,false)) (pushSound (k:=(2182805502,false)) (pushSound (k:=(36370430,false)) (pushSound (k:=(2184378366,false)) (pushSound (k:=(2184771582,false)) (pushSound (k:=(37386238,false)) (pushSound (k:=(2151331838,false)) (pushSound (k:=(37410814,false)) (pushSound (k:=(2184898558,false)) (pushSound (k:=(34272254,false)) (pushSound (k:=(2815486,false)) (pushSound (k:=(36894462,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step94) step92) step2043) step2685) step1679) step1689) step524) FiniteStrategy.ThirteenCert.step2581) step2691) step2692) step2693) step2694) step2695) step2696) step2697) step2698) (by decide +kernel)

theorem step2700 : meaning (3258644478,false) :=
  row_sound (r:=⟨3258644478,false,[(30,0)]⟩)
    (pushSound (k:=(2184902654,true)) (emptySound) step2699) (by decide +kernel)

theorem step2701 : meaning (2184640510,false) :=
  row_sound (r:=⟨2184640510,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2702 : meaning (1110374398,false) :=
  row_sound (r:=⟨1110374398,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2703 : meaning (3225352190,false) :=
  row_sound (r:=⟨3225352190,false,[(8,0)]⟩)
    (pushSound (k:=(3602174,true)) (emptySound) step2666) (by decide +kernel)

theorem step2704 : meaning (2185164798,false) :=
  row_sound (r:=⟨2185164798,false,[(12,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step2705 : meaning (1111422974,false) :=
  row_sound (r:=⟨1111422974,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2706 : meaning (3258906622,true) :=
  row_sound (r:=⟨3258906622,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(25,18),(30,19),(31,20)]⟩)
    (pushSound (k:=(1111422974,false)) (pushSound (k:=(2185164798,false)) (pushSound (k:=(3225352190,false)) (pushSound (k:=(3256809470,false)) (pushSound (k:=(1110374398,false)) (pushSound (k:=(2184640510,false)) (pushSound (k:=(3258644478,false)) (pushSound (k:=(3258775550,false)) (pushSound (k:=(37648382,false)) (pushSound (k:=(2151593982,false)) (pushSound (k:=(3258898430,false)) (pushSound (k:=(3258902526,false)) (pushSound (k:=(34534398,false)) (pushSound (k:=(1076557310,false)) (pushSound (k:=(37156606,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1356) step92) step2043) step2667) step2668) step2581) step667) step2682) step2618) step2683) step2684) step2700) step2701) step2702) step2218) step2703) step2704) step2705) (by decide +kernel)

theorem step2707 : meaning (2202282162174,false) :=
  row_sound (r:=⟨2202282162174,false,[(41,0)]⟩)
    (pushSound (k:=(3258906622,true)) (emptySound) step2706) (by decide +kernel)

theorem step2708 : meaning (3233740798,false) :=
  row_sound (r:=⟨3233740798,false,[(18,0)]⟩)
    (pushSound (k:=(3233478654,true)) (emptySound) step2611) (by decide +kernel)

theorem step2709 : meaning (2193553406,false) :=
  row_sound (r:=⟨2193553406,false,[(9,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2710 : meaning (2200143067134,false) :=
  row_sound (r:=⟨2200143067134,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2711 : meaning (3267295230,false) :=
  row_sound (r:=⟨3267295230,false,[(23,0)]⟩)
    (pushSound (k:=(3258906622,true)) (emptySound) step2706) (by decide +kernel)

theorem step2712 : meaning (2202290550782,true) :=
  row_sound (r:=⟨2202290550782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(30,20),(31,21),(41,22)]⟩)
    (pushSound (k:=(3267295230,false)) (pushSound (k:=(2200143067134,false)) (pushSound (k:=(2193553406,false)) (pushSound (k:=(3233740798,false)) (pushSound (k:=(2202282162174,false)) (pushSound (k:=(2202288453630,false)) (pushSound (k:=(2200142018558,false)) (pushSound (k:=(2193029118,false)) (pushSound (k:=(2202290288638,false)) (pushSound (k:=(3267164158,false)) (pushSound (k:=(46036990,false)) (pushSound (k:=(2159982590,false)) (pushSound (k:=(3267287038,false)) (pushSound (k:=(3258902526,false)) (pushSound (k:=(42923006,false)) (pushSound (k:=(1084945918,false)) (pushSound (k:=(2193028862,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1441) step92) step2043) step2649) step2566) step1786) step667) step2659) step2627) step2644) step2660) step2572) step2661) step2662) step2663) step2707) step2708) step2709) step2710) step2711) (by decide +kernel)

theorem step2713 : meaning (2202827421694,false) :=
  row_sound (r:=⟨2202827421694,false,[(29,0)]⟩)
    (pushSound (k:=(2202290550782,true)) (emptySound) step2712) (by decide +kernel)

theorem step2714 : meaning (72523642878,false) :=
  row_sound (r:=⟨72523642878,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step2715 : meaning (2271546898430,true) :=
  row_sound (r:=⟨2271546898430,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(29,20),(30,21),(31,22),(36,23),(41,24)]⟩)
    (pushSound (k:=(72523642878,false)) (pushSound (k:=(2202827421694,false)) (pushSound (k:=(2269399414782,false)) (pushSound (k:=(71449901054,false)) (pushSound (k:=(2271010027518,false)) (pushSound (k:=(3770611710,false)) (pushSound (k:=(2271538509822,false)) (pushSound (k:=(2271544801278,false)) (pushSound (k:=(2200678889470,false)) (pushSound (k:=(71449376766,false)) (pushSound (k:=(2202290288638,false)) (pushSound (k:=(72523511806,false)) (pushSound (k:=(69302384638,false)) (pushSound (k:=(2696853502,false)) (pushSound (k:=(71986763774,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(579793918,false)) (pushSound (k:=(1084945918,false)) (pushSound (k:=(2729899774,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1441) step92) step2043) step2562) step2566) step2567) step671) step2632) step2633) step2634) step2635) step2572) step2636) step2637) step2638) step2583) step2639) step2646) step2647) step2648) step2713) step2714) (by decide +kernel)

theorem step2716 : meaning (143009035253758,false) :=
  row_sound (r:=⟨143009035253758,false,[(47,0)]⟩)
    (pushSound (k:=(2271546898430,true)) (emptySound) step2715) (by decide +kernel)

theorem step2717 : meaning (20447156222,false) :=
  row_sound (r:=⟨20447156222,false,[(21,0)]⟩)
    (pushSound (k:=(3265189886,true)) (emptySound) step2658) (by decide +kernel)

theorem step2718 : meaning (19876722686,false) :=
  row_sound (r:=⟨19876722686,false,[(10,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step2719 : meaning (17762777086,false) :=
  row_sound (r:=⟨17762777086,false,[(19,0)]⟩)
    (pushSound (k:=(582383614,true)) (emptySound) step1253) (by decide +kernel)

theorem step2720 : meaning (3804035070,false) :=
  row_sound (r:=⟨3804035070,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2721 : meaning (19909769214,false) :=
  row_sound (r:=⟨19909769214,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2722 : meaning (2217858758654,false) :=
  row_sound (r:=⟨2217858758654,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2723 : meaning (2220005193726,false) :=
  row_sound (r:=⟨2220005193726,false,[(8,0)]⟩)
    (pushSound (k:=(2190931710,true)) (emptySound) step2278) (by decide +kernel)

theorem step2724 : meaning (2202819033086,false) :=
  row_sound (r:=⟨2202819033086,false,[(10,0)]⟩)
    (pushSound (k:=(571405310,true)) (emptySound) step2582) (by decide +kernel)

theorem step2725 : meaning (20950480894,false) :=
  row_sound (r:=⟨20950480894,false,[(18,0)]⟩)
    (pushSound (k:=(3233478654,true)) (emptySound) step2611) (by decide +kernel)

theorem step2726 : meaning (2219470419966,false) :=
  row_sound (r:=⟨2219470419966,false,[(14,0)]⟩)
    (pushSound (k:=(19339851774,true)) (emptySound) step2628) (by decide +kernel)

theorem step2727 : meaning (19910293502,false) :=
  row_sound (r:=⟨19910293502,false,[(9,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2728 : meaning (2217859807230,false) :=
  row_sound (r:=⟨2217859807230,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2729 : meaning (20984035326,false) :=
  row_sound (r:=⟨20984035326,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step2730 : meaning (2220007290878,true) :=
  row_sound (r:=⟨2220007290878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(29,20),(30,21),(31,22),(34,23),(41,24)]⟩)
    (pushSound (k:=(20984035326,false)) (pushSound (k:=(2202827421694,false)) (pushSound (k:=(2217859807230,false)) (pushSound (k:=(19910293502,false)) (pushSound (k:=(2219470419966,false)) (pushSound (k:=(20950480894,false)) (pushSound (k:=(2202819033086,false)) (pushSound (k:=(2220005193726,false)) (pushSound (k:=(2217858758654,false)) (pushSound (k:=(19909769214,false)) (pushSound (k:=(2202290288638,false)) (pushSound (k:=(3804035070,false)) (pushSound (k:=(17762777086,false)) (pushSound (k:=(19876722686,false)) (pushSound (k:=(20447156222,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(579793918,false)) (pushSound (k:=(1084945918,false)) (pushSound (k:=(2729899774,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1441) step92) step2043) step2562) step2566) step2567) step671) step2717) step2718) step2719) step2720) step2572) step2721) step2722) step2723) step2724) step2725) step2726) step2727) step2728) step2713) step2729) (by decide +kernel)

theorem step2731 : meaning (37404379379710,false) :=
  row_sound (r:=⟨37404379379710,false,[(45,0)]⟩)
    (pushSound (k:=(2220007290878,true)) (emptySound) step2730) (by decide +kernel)

theorem step2732 : meaning (176011563956222,false) :=
  row_sound (r:=⟨176011563956222,false,[(12,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step2733 : meaning (143026215122942,false) :=
  row_sound (r:=⟨143026215122942,false,[(36,0)]⟩)
    (pushSound (k:=(2220007290878,true)) (emptySound) step2730) (by decide +kernel)

theorem step2734 : meaning (37473098856446,false) :=
  row_sound (r:=⟨37473098856446,false,[(34,0)]⟩)
    (pushSound (k:=(2271546898430,true)) (emptySound) step2715) (by decide +kernel)

theorem step2735 : meaning (178210587211774,true) :=
  row_sound (r:=⟨178210587211774,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(29,20),(30,21),(31,22),(34,23),(36,24),(41,25),(45,26),(47,27)]⟩)
    (pushSound (k:=(37473098856446,false)) (pushSound (k:=(143026215122942,false)) (pushSound (k:=(176011563956222,false)) (pushSound (k:=(37404379379710,false)) (pushSound (k:=(143009035253758,false)) (pushSound (k:=(37470951372798,false)) (pushSound (k:=(176010490214398,false)) (pushSound (k:=(143025678252030,false)) (pushSound (k:=(35205322569726,false)) (pushSound (k:=(2271538509822,false)) (pushSound (k:=(2288724670462,false)) (pushSound (k:=(37402230847486,false)) (pushSound (k:=(88629245950,false)) (pushSound (k:=(2202290288638,false)) (pushSound (k:=(140810011867134,false)) (pushSound (k:=(86482253822,false)) (pushSound (k:=(35204248811518,false)) (pushSound (k:=(140826654988286,false)) (pushSound (k:=(2202819028990,false)) (pushSound (k:=(579793918,false)) (pushSound (k:=(1084945918,false)) (pushSound (k:=(2729899774,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(9335774,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1441) step92) step2043) step2562) step2566) step2567) step671) step2568) step2569) step2570) step2571) step2572) step2573) step2574) step2391) step2583) step2612) step2629) step2630) step2631) step2716) step2731) step2732) step2733) step2734) (by decide +kernel)

theorem step2736 : meaning (144363801783760894,false) :=
  row_sound (r:=⟨144363801783760894,false,[(24,0)]⟩)
    (pushSound (k:=(178210587211774,true)) (emptySound) step2735) (by decide +kernel)

theorem step2737 : meaning (145455066805893118,false) :=
  row_sound (r:=⟨145455066805893118,false,[(20,0)]⟩)
    (pushSound (k:=(1128701629495294,true)) (emptySound) step2004) (by decide +kernel)

theorem step2738 : meaning (279639550,false) :=
  row_sound (r:=⟨279639550,false,[(28,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2739 : meaning (140825849681918,false) :=
  row_sound (r:=⟨140825849681918,false,[(18,0)]⟩)
    (pushSound (k:=(314234878,true)) (emptySound) FiniteStrategy.ThirteenCert.step728) (by decide +kernel)

theorem step2740 : meaning (86750689278,false) :=
  row_sound (r:=⟨86750689278,false,[(17,0)]⟩)
    (pushSound (k:=(69302253566,true)) (emptySound) step1215) (by decide +kernel)

theorem step2741 : meaning (71449769982,false) :=
  row_sound (r:=⟨71449769982,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2742 : meaning (552217540606,false) :=
  row_sound (r:=⟨552217540606,false,[(10,0)]⟩)
    (pushSound (k:=(42660862,true)) (emptySound) step1693) (by decide +kernel)

theorem step2743 : meaning (141376141850622,false) :=
  row_sound (r:=⟨141376141850622,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2744 : meaning (35752158099454,false) :=
  row_sound (r:=⟨35752158099454,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2745 : meaning (540456702,false) :=
  row_sound (r:=⟨540456702,false,[(15,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2746 : meaning (4077566,false) :=
  row_sound (r:=⟨4077566,false,[(8,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2747 : meaning (540850174,false) :=
  row_sound (r:=⟨540850174,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2748 : meaning (2687940606,false) :=
  row_sound (r:=⟨2687940606,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2749 : meaning (539932670,false) :=
  row_sound (r:=⟨539932670,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2750 : meaning (540981246,false) :=
  row_sound (r:=⟨540981246,false,[(13,0)]⟩)
    (pushSound (k:=(4102142,true)) (emptySound) step2674) (by decide +kernel)

theorem step2751 : meaning (2688464894,true) :=
  row_sound (r:=⟨2688464894,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(29,17),(31,18)]⟩)
    (pushSound (k:=(540981246,false)) (pushSound (k:=(2151593982,false)) (pushSound (k:=(2686367742,false)) (pushSound (k:=(539932670,false)) (pushSound (k:=(2687940606,false)) (pushSound (k:=(2151331838,false)) (pushSound (k:=(540850174,false)) (pushSound (k:=(4077566,false)) (pushSound (k:=(2151585790,false)) (pushSound (k:=(2688460798,false)) (pushSound (k:=(537834494,false)) (pushSound (k:=(2799102,false)) (pushSound (k:=(540456702,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(406494,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step410) step71) step2043) step2745) step2563) step418) step449) step2675) step2746) step2747) step2691) step2748) step2749) step2097) step2618) step2750) (by decide +kernel)

theorem step2752 : meaning (71709947902,false) :=
  row_sound (r:=⟨71709947902,false,[(14,0)]⟩)
    (pushSound (k:=(2688464894,true)) (emptySound) step2751) (by decide +kernel)

theorem step2754 : meaning (2425550590,false) :=
  row_sound (r:=⟨2425550590,false,[(20,0)]⟩)
    (pushSound (k:=(8582910,true)) (emptySound) step1537) (by decide +kernel)

theorem step2755 : meaning (271775486,false) :=
  row_sound (r:=⟨271775486,false,[(17,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step2756 : meaning (280164094,false) :=
  row_sound (r:=⟨280164094,false,[(28,0)]⟩)
    (pushSound (k:=(11728638,true)) (emptySound) step2585) (by decide +kernel)

theorem step2757 : meaning (2427647742,true) :=
  row_sound (r:=⟨2427647742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(20,13),(21,14),(23,15),(28,16),(31,17)]⟩)
    (pushSound (k:=(280164094,false)) (pushSound (k:=(2159212286,false)) (pushSound (k:=(271775486,false)) (pushSound (k:=(2425550590,false)) (pushSound (k:=(10680062,false)) (pushSound (k:=(2159081214,false)) (pushSound (k:=(271742718,false)) (pushSound (k:=(2159195902,false)) (pushSound (k:=(278058750,false)) (pushSound (k:=(2287358,false)) (pushSound (k:=(8581886,false)) (pushSound (k:=(10548478,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step1024) FiniteStrategy.ThirteenCert.step123) step37) step793) step164) step1531) step1540) FiniteStrategy.ThirteenCert.step342) step1720) step1096) step236) step1545) step2754) step2755) step2586) step2756) (by decide +kernel)

theorem step2758 : meaning (552183461630,false) :=
  row_sound (r:=⟨552183461630,false,[(39,0)]⟩)
    (pushSound (k:=(2427647742,true)) (emptySound) step2757) (by decide +kernel)

theorem step2759 : meaning (280655870,false) :=
  row_sound (r:=⟨280655870,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2760 : meaning (2159605758,false) :=
  row_sound (r:=⟨2159605758,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2761 : meaning (552183461886,false) :=
  row_sound (r:=⟨552183461886,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2762 : meaning (550035453950,false) :=
  row_sound (r:=⟨550035453950,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step2763 : meaning (278066942,false) :=
  row_sound (r:=⟨278066942,false,[(20,0)]⟩)
    (pushSound (k:=(8582910,true)) (emptySound) step1537) (by decide +kernel)

theorem step2765 : meaning (278558718,false) :=
  row_sound (r:=⟨278558718,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2766 : meaning (10024958,false) :=
  row_sound (r:=⟨10024958,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2767 : meaning (278067198,false) :=
  row_sound (r:=⟨278067198,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2768 : meaning (277542910,false) :=
  row_sound (r:=⟨277542910,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2769 : meaning (278591486,true) :=
  row_sound (r:=⟨278591486,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(23,16),(28,17)]⟩)
    (pushSound (k:=(10156030,false)) (pushSound (k:=(270202878,false)) (pushSound (k:=(277542910,false)) (pushSound (k:=(278067198,false)) (pushSound (k:=(10024958,false)) (pushSound (k:=(278558718,false)) (pushSound (k:=(10139646,false)) (pushSound (k:=(278583294,false)) (pushSound (k:=(1763326,false)) (pushSound (k:=(9106430,false)) (pushSound (k:=(277542398,false)) (pushSound (k:=(278066942,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) RootLocalSteps.step94) step2042) step2043) step2763) step2280) step1692) step2069) FiniteStrategy.ThirteenCert.step3061) step2599) step2765) step2766) step2767) step2768) step2235) step2605) (by decide +kernel)

theorem step2770 : meaning (2426075134,false) :=
  row_sound (r:=⟨2426075134,false,[(31,0)]⟩)
    (pushSound (k:=(278591486,true)) (emptySound) step2769) (by decide +kernel)

theorem step2771 : meaning (2419783678,false) :=
  row_sound (r:=⟨2419783678,false,[(10,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step2772 : meaning (550036502526,false) :=
  row_sound (r:=⟨550036502526,false,[(12,0)]⟩)
    (pushSound (k:=(3860478,true)) (emptySound) step2589) (by decide +kernel)

theorem step2773 : meaning (2428172286,false) :=
  row_sound (r:=⟨2428172286,false,[(8,0)]⟩)
    (pushSound (k:=(2427647742,true)) (emptySound) step2757) (by decide +kernel)

theorem step2774 : meaning (552183986174,true) :=
  row_sound (r:=⟨552183986174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(23,17),(28,18),(31,19),(39,20)]⟩)
    (pushSound (k:=(2428172286,false)) (pushSound (k:=(550036502526,false)) (pushSound (k:=(2159736830,false)) (pushSound (k:=(2419783678,false)) (pushSound (k:=(2426075134,false)) (pushSound (k:=(550035453950,false)) (pushSound (k:=(552183461886,false)) (pushSound (k:=(2159605758,false)) (pushSound (k:=(280655870,false)) (pushSound (k:=(2159720446,false)) (pushSound (k:=(280680446,false)) (pushSound (k:=(2151344126,false)) (pushSound (k:=(9106430,false)) (pushSound (k:=(279639550,false)) (pushSound (k:=(552183461630,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(3729342,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) RootLocalSteps.step94) step90) step2043) step2758) step2738) step1692) step2590) FiniteStrategy.ThirteenCert.step726) step1749) step2759) step2760) step2761) step2762) step2770) step2771) step2609) step2772) step2773) (by decide +kernel)

theorem step2775 : meaning (35754273077246,false) :=
  row_sound (r:=⟨35754273077246,false,[(18,0)]⟩)
    (pushSound (k:=(552183986174,true)) (emptySound) step2774) (by decide +kernel)

theorem step2776 : meaning (141375605503998,false) :=
  row_sound (r:=⟨141375605503998,false,[(12,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step2777 : meaning (35820878624766,false) :=
  row_sound (r:=⟨35820878624766,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2778 : meaning (141358962505726,false) :=
  row_sound (r:=⟨141358962505726,false,[(21,0)]⟩)
    (pushSound (k:=(621472053246,true)) (emptySound) step2461) (by decide +kernel)

theorem step2779 : meaning (35754306631678,false) :=
  row_sound (r:=⟨35754306631678,false,[(21,0)]⟩)
    (pushSound (k:=(569932445694,true)) (emptySound) step2470) (by decide +kernel)

theorem step2780 : meaning (176010758649854,false) :=
  row_sound (r:=⟨176010758649854,false,[(21,0)]⟩)
    (pushSound (k:=(88896108542,true)) (emptySound) step2478) (by decide +kernel)

theorem step2781 : meaning (621473625854,false) :=
  row_sound (r:=⟨621473625854,false,[(17,0)]⟩)
    (pushSound (k:=(2696214270,true)) (emptySound) step265) (by decide +kernel)

theorem step2782 : meaning (88361326590,false) :=
  row_sound (r:=⟨88361326590,false,[(18,0)]⟩)
    (pushSound (k:=(314234878,true)) (emptySound) FiniteStrategy.ThirteenCert.step728) (by decide +kernel)

theorem step2783 : meaning (638653495294,false) :=
  row_sound (r:=⟨638653495294,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2784 : meaning (567786010622,false) :=
  row_sound (r:=⟨567786010622,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2785 : meaning (569900988414,false) :=
  row_sound (r:=⟨569900988414,false,[(18,0)]⟩)
    (pushSound (k:=(552183986174,true)) (emptySound) step2774) (by decide +kernel)

theorem step2786 : meaning (88629770238,false) :=
  row_sound (r:=⟨88629770238,false,[(9,0)]⟩)
    (pushSound (k:=(11204094,true)) (emptySound) step2565) (by decide +kernel)

theorem step2787 : meaning (638117148670,false) :=
  row_sound (r:=⟨638117148670,false,[(12,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step2788 : meaning (636506535934,false) :=
  row_sound (r:=⟨636506535934,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2789 : meaning (621474150398,false) :=
  row_sound (r:=⟨621474150398,false,[(21,0)]⟩)
    (pushSound (k:=(621472053246,true)) (emptySound) step2461) (by decide +kernel)

theorem step2790 : meaning (569934542846,false) :=
  row_sound (r:=⟨569934542846,false,[(21,0)]⟩)
    (pushSound (k:=(569932445694,true)) (emptySound) step2470) (by decide +kernel)

theorem step2791 : meaning (88898205694,false) :=
  row_sound (r:=⟨88898205694,false,[(21,0)]⟩)
    (pushSound (k:=(88896108542,true)) (emptySound) step2478) (by decide +kernel)

theorem step2792 : meaning (638654019582,true) :=
  row_sound (r:=⟨638654019582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(28,20),(29,21),(31,22),(34,23),(36,24),(39,25)]⟩)
    (pushSound (k:=(88898205694,false)) (pushSound (k:=(569934542846,false)) (pushSound (k:=(621474150398,false)) (pushSound (k:=(636506535934,false)) (pushSound (k:=(638117148670,false)) (pushSound (k:=(88629770238,false)) (pushSound (k:=(569900988414,false)) (pushSound (k:=(71709947902,false)) (pushSound (k:=(638651922430,false)) (pushSound (k:=(567786010622,false)) (pushSound (k:=(638653495294,false)) (pushSound (k:=(552217540606,false)) (pushSound (k:=(71449769982,false)) (pushSound (k:=(86750689278,false)) (pushSound (k:=(19876722686,false)) (pushSound (k:=(88361326590,false)) (pushSound (k:=(2722031614,false)) (pushSound (k:=(550604043262,false)) (pushSound (k:=(279639550,false)) (pushSound (k:=(621473625854,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(277771230,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1415) step92) step2043) step2781) step2738) step2281) step668) step2782) step2718) step2740) step2741) step2742) step2783) step2784) step2435) step2752) step2785) step2786) step2787) step2788) step2789) step2790) step2791) (by decide +kernel)

theorem step2793 : meaning (141376142374910,false) :=
  row_sound (r:=⟨141376142374910,false,[(47,0)]⟩)
    (pushSound (k:=(638654019582,true)) (emptySound) step2792) (by decide +kernel)

theorem step2794 : meaning (35823026108414,false) :=
  row_sound (r:=⟨35823026108414,false,[(45,0)]⟩)
    (pushSound (k:=(638654019582,true)) (emptySound) step2792) (by decide +kernel)

theorem step2795 : meaning (176560514463742,true) :=
  row_sound (r:=⟨176560514463742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(21,17),(23,18),(25,19),(28,20),(29,21),(31,22),(34,23),(36,24),(39,25),(45,26),(47,27)]⟩)
    (pushSound (k:=(35823026108414,false)) (pushSound (k:=(141376142374910,false)) (pushSound (k:=(176010758649854,false)) (pushSound (k:=(35754306631678,false)) (pushSound (k:=(141358962505726,false)) (pushSound (k:=(35820878624766,false)) (pushSound (k:=(141375605503998,false)) (pushSound (k:=(176010490214398,false)) (pushSound (k:=(35754273077246,false)) (pushSound (k:=(71709947902,false)) (pushSound (k:=(638651922430,false)) (pushSound (k:=(35752158099454,false)) (pushSound (k:=(141376141850622,false)) (pushSound (k:=(552217540606,false)) (pushSound (k:=(71449769982,false)) (pushSound (k:=(86750689278,false)) (pushSound (k:=(35204248811518,false)) (pushSound (k:=(140825849681918,false)) (pushSound (k:=(2722031614,false)) (pushSound (k:=(550604043262,false)) (pushSound (k:=(279639550,false)) (pushSound (k:=(141358961981182,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(277771230,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step1415) step92) step2043) step266) step2738) step2281) step668) step2739) step2569) step2740) step2741) step2742) step2743) step2744) step2435) step2752) step2775) step2630) step2776) step2777) step2778) step2779) step2780) step2793) step2794) (by decide +kernel)

theorem step2796 : meaning (2307145504011515902,false) :=
  row_sound (r:=⟨2307145504011515902,false,[(24,0)]⟩)
    (pushSound (k:=(176560514463742,true)) (emptySound) step2795) (by decide +kernel)

theorem step2797 : meaning (2307077333216851966,false) :=
  row_sound (r:=⟨2307077333216851966,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step2798 : meaning (144329150256052222,false) :=
  row_sound (r:=⟨144329150256052222,false,[(15,0)]⟩)
    (pushSound (k:=(653703149566,true)) (emptySound) step1514) (by decide +kernel)

theorem step2799 : meaning (567767102462,false) :=
  row_sound (r:=⟨567767102462,false,[(9,0)]⟩)
    (pushSound (k:=(8548862,true)) (emptySound) RootLocalSteps.step165) (by decide +kernel)

theorem step2800 : meaning (85945374718,false) :=
  row_sound (r:=⟨85945374718,false,[(9,0)]⟩)
    (pushSound (k:=(11163134,true)) (emptySound) step818) (by decide +kernel)

theorem step2801 : meaning (17209112574,false) :=
  row_sound (r:=⟨17209112574,false,[(8,0)]⟩)
    (pushSound (k:=(3553022,true)) (emptySound) step806) (by decide +kernel)

theorem step2802 : meaning (550086801406,false) :=
  row_sound (r:=⟨550086801406,false,[(17,0)]⟩)
    (pushSound (k:=(62420990,true)) (emptySound) step910) (by decide +kernel)

theorem step2803 : meaning (567802755070,false) :=
  row_sound (r:=⟨567802755070,false,[(7,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step2804 : meaning (567801706494,false) :=
  row_sound (r:=⟨567801706494,false,[(23,0)]⟩)
    (pushSound (k:=(857634814,true)) (emptySound) step1392) (by decide +kernel)

theorem step2805 : meaning (567770249214,false) :=
  row_sound (r:=⟨567770249214,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2806 : meaning (86499031038,false) :=
  row_sound (r:=⟨86499031038,false,[(19,0)]⟩)
    (pushSound (k:=(69318637566,true)) (emptySound) step1258) (by decide +kernel)

theorem step2807 : meaning (635986409470,false) :=
  row_sound (r:=⟨635986409470,false,[(19,0)]⟩)
    (pushSound (k:=(618806015998,true)) (emptySound) step1346) (by decide +kernel)

theorem step2808 : meaning (17225897982,false) :=
  row_sound (r:=⟨17225897982,false,[(9,0)]⟩)
    (pushSound (k:=(11163134,true)) (emptySound) step818) (by decide +kernel)

theorem step2809 : meaning (567264835582,false) :=
  row_sound (r:=⟨567264835582,false,[(17,0)]⟩)
    (pushSound (k:=(60585982,true)) (emptySound) step1085) (by decide +kernel)

theorem step2810 : meaning (17494341630,false) :=
  row_sound (r:=⟨17494341630,false,[(17,0)]⟩)
    (pushSound (k:=(45905918,true)) (emptySound) step1212) (by decide +kernel)

theorem step2811 : meaning (567233378302,false) :=
  row_sound (r:=⟨567233378302,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2812 : meaning (17242683390,false) :=
  row_sound (r:=⟨17242683390,false,[(19,0)]⟩)
    (pushSound (k:=(62289918,true)) (emptySound) step1408) (by decide +kernel)

theorem step2813 : meaning (550087063550,false) :=
  row_sound (r:=⟨550087063550,false,[(39,0)]⟩)
    (pushSound (k:=(331249662,true)) (emptySound) step1410) (by decide +kernel)

theorem step2814 : meaning (17511118846,false) :=
  row_sound (r:=⟨17511118846,false,[(34,0)]⟩)
    (pushSound (k:=(331249662,true)) (emptySound) step1410) (by decide +kernel)

theorem step2815 : meaning (567266932734,true) :=
  row_sound (r:=⟨567266932734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(28,20),(34,21),(39,22)]⟩)
    (pushSound (k:=(17511118846,false)) (pushSound (k:=(550087063550,false)) (pushSound (k:=(17242683390,false)) (pushSound (k:=(567233378302,false)) (pushSound (k:=(17494341630,false)) (pushSound (k:=(322861054,false)) (pushSound (k:=(567264835582,false)) (pushSound (k:=(567265884158,false)) (pushSound (k:=(550086539262,false)) (pushSound (k:=(550086801406,false)) (pushSound (k:=(62683134,false)) (pushSound (k:=(17209112574,false)) (pushSound (k:=(17225897982,false)) (pushSound (k:=(37644286,false)) (pushSound (k:=(17474417662,false)) (pushSound (k:=(279606782,false)) (pushSound (k:=(305559294,false)) (pushSound (k:=(18495358,false)) (pushSound (k:=(35153854,false)) (pushSound (k:=(294548446,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step1397) step81) step791) step1314) step808) step1936) step605) step2808) step2801) step1400) step2802) step1344) step1815) step2809) step1404) step2810) step2811) step2812) step2813) step2814) (by decide +kernel)

end Sylver.RootExtensions
