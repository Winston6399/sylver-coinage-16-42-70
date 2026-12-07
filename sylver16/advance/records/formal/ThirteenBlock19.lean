import ThirteenBlock18

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step2432 : meaning (135290878,true) :=
  row_sound (r:=⟨135290878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(20,12),(27,13)]⟩)
    (pushSound (k:=(1073150,false)) (pushSound (k:=(134242302,false)) (pushSound (k:=(1056766,false)) (pushSound (k:=(1069054,false)) (pushSound (k:=(1071102,false)) (pushSound (k:=(23550,false)) (pushSound (k:=(1072638,false)) (pushSound (k:=(1072894,false)) (pushSound (k:=(8062,false)) (pushSound (k:=(1068990,false)) (pushSound (k:=(23518,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step249) step51) step1435) step1118) step1443) step1812) step1457) step2430) step2376) step2431) step1461) step1902) (by decide +kernel)

theorem step2433 : meaning (135421950,false) :=
  row_sound (r:=⟨135421950,false,[(17,0)]⟩)
    (pushSound (k:=(135290878,true)) (emptySound) step2432) (by decide +kernel)

theorem step2434 : meaning (1728510,false) :=
  row_sound (r:=⟨1728510,false,[(20,0)]⟩)
    (pushSound (k:=(679934,true)) (emptySound) step2420) (by decide +kernel)

theorem step2435 : meaning (135946238,true) :=
  row_sound (r:=⟨135946238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(19,13),(20,14),(27,15)]⟩)
    (pushSound (k:=(1728510,false)) (pushSound (k:=(134897662,false)) (pushSound (k:=(135421950,false)) (pushSound (k:=(135815166,false)) (pushSound (k:=(1712126,false)) (pushSound (k:=(1724414,false)) (pushSound (k:=(1726462,false)) (pushSound (k:=(134896638,false)) (pushSound (k:=(1727998,false)) (pushSound (k:=(135945982,false)) (pushSound (k:=(663422,false)) (pushSound (k:=(1200062,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(1199542,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step891) step249) step55) step892) step2398) step345) step2425) step2400) step2426) step2427) step2428) step2429) step2433) step2421) step2434) (by decide +kernel)

theorem step2436 : meaning (144334846,false) :=
  row_sound (r:=⟨144334846,false,[(23,0)]⟩)
    (pushSound (k:=(135946238,true)) (emptySound) step2435) (by decide +kernel)

theorem step2437 : meaning (35280894,false) :=
  row_sound (r:=⟨35280894,false,[(10,0)]⟩)
    (pushSound (k:=(676862,true)) (emptySound) step605) (by decide +kernel)

theorem step2438 : meaning (35266558,false) :=
  row_sound (r:=⟨35266558,false,[(10,0)]⟩)
    (pushSound (k:=(662526,true)) (emptySound) step1139) (by decide +kernel)

theorem step2439 : meaning (35151870,false) :=
  row_sound (r:=⟨35151870,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step52) (by decide +kernel)

theorem step2440 : meaning (35282942,true) :=
  row_sound (r:=⟨35282942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(19,13),(20,14),(25,15)]⟩)
    (pushSound (k:=(1728510,false)) (pushSound (k:=(34234366,false)) (pushSound (k:=(34758654,false)) (pushSound (k:=(35151870,false)) (pushSound (k:=(35266558,false)) (pushSound (k:=(1724414,false)) (pushSound (k:=(35280894,false)) (pushSound (k:=(678910,false)) (pushSound (k:=(1727998,false)) (pushSound (k:=(35282686,false)) (pushSound (k:=(663422,false)) (pushSound (k:=(1200062,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(1199542,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step891) step249) step55) step892) step2398) step431) step2425) step2416) step2437) step2427) step2438) step2439) step1867) step2422) step2434) (by decide +kernel)

theorem step2441 : meaning (43671550,false) :=
  row_sound (r:=⟨43671550,false,[(23,0)]⟩)
    (pushSound (k:=(35282942,true)) (emptySound) step2440) (by decide +kernel)

theorem step2442 : meaning (177889278,true) :=
  row_sound (r:=⟨177889278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(19,13),(20,14),(23,15),(25,16),(27,17)]⟩)
    (pushSound (k:=(43671550,false)) (pushSound (k:=(144334846,false)) (pushSound (k:=(169500670,false)) (pushSound (k:=(176840702,false)) (pushSound (k:=(177364990,false)) (pushSound (k:=(177758206,false)) (pushSound (k:=(43655166,false)) (pushSound (k:=(10113022,false)) (pushSound (k:=(43669502,false)) (pushSound (k:=(134896638,false)) (pushSound (k:=(10116606,false)) (pushSound (k:=(169500414,false)) (pushSound (k:=(663422,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(678878,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step249) step55) step1819) step2398) step2399) step2363) step2400) step2365) step2401) step2402) step2403) step2404) step2411) step2424) step2436) step2441) (by decide +kernel)

theorem step2443 : meaning (309419728894,false) :=
  row_sound (r:=⟨309419728894,false,[(22,0)]⟩)
    (pushSound (k:=(177889278,true)) (emptySound) step2442) (by decide +kernel)

theorem step2444 : meaning (9985534,false) :=
  row_sound (r:=⟨9985534,false,[(10,0)]⟩)
    (pushSound (k:=(23038,true)) (emptySound) step1810) (by decide +kernel)

theorem step2445 : meaning (9983998,false) :=
  row_sound (r:=⟨9983998,false,[(9,0)]⟩)
    (pushSound (k:=(8934910,true)) (emptySound) step679) (by decide +kernel)

theorem step2446 : meaning (14176254,false) :=
  row_sound (r:=⟨14176254,false,[(8,0)]⟩)
    (pushSound (k:=(4738814,true)) (emptySound) step274) (by decide +kernel)

theorem step2447 : meaning (30941182,false) :=
  row_sound (r:=⟨30941182,false,[(8,0)]⟩)
    (pushSound (k:=(1580798,true)) (emptySound) step1102) (by decide +kernel)

theorem step2448 : meaning (164651006,false) :=
  row_sound (r:=⟨164651006,false,[(8,0)]⟩)
    (pushSound (k:=(5267198,true)) (emptySound) step1444) (by decide +kernel)

theorem step2449 : meaning (9981438,false) :=
  row_sound (r:=⟨9981438,false,[(20,0)]⟩)
    (pushSound (k:=(8932862,true)) (emptySound) step764) (by decide +kernel)

theorem step2450 : meaning (9457662,false) :=
  row_sound (r:=⟨9457662,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2451 : meaning (1593342,false) :=
  row_sound (r:=⟨1593342,false,[(9,0)]⟩)
    (pushSound (k:=(1592830,true)) (emptySound) step894) (by decide +kernel)

theorem step2452 : meaning (9981950,true) :=
  row_sound (r:=⟨9981950,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(14,10),(19,11),(20,12),(23,13)]⟩)
    (pushSound (k:=(1593342,false)) (pushSound (k:=(8933374,false)) (pushSound (k:=(9457662,false)) (pushSound (k:=(9965566,false)) (pushSound (k:=(1591294,false)) (pushSound (k:=(543742,false)) (pushSound (k:=(9981438,false)) (pushSound (k:=(544510,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(1068990,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step249) step45) step1435) step769) step273) step2449) step876) step722) step834) step2450) step873) step2451) (by decide +kernel)

theorem step2453 : meaning (160980990,false) :=
  row_sound (r:=⟨160980990,false,[(12,0)]⟩)
    (pushSound (k:=(9981950,true)) (emptySound) step2452) (by decide +kernel)

theorem step2454 : meaning (148398078,false) :=
  row_sound (r:=⟨148398078,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step52) (by decide +kernel)

theorem step2455 : meaning (8935422,false) :=
  row_sound (r:=⟨8935422,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step2456 : meaning (25714686,false) :=
  row_sound (r:=⟨25714686,false,[(19,0)]⟩)
    (pushSound (k:=(25190398,true)) (emptySound) step1496) (by decide +kernel)

theorem step2457 : meaning (13131774,false) :=
  row_sound (r:=⟨13131774,false,[(5,0)]⟩)
    (pushSound (k:=(547806,true)) (emptySound) step52) (by decide +kernel)

theorem step2458 : meaning (29908990,true) :=
  row_sound (r:=⟨29908990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(19,12),(22,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(13131774,false)) (pushSound (k:=(21520382,false)) (pushSound (k:=(25714686,false)) (pushSound (k:=(29384702,false)) (pushSound (k:=(29892606,false)) (pushSound (k:=(13127678,false)) (pushSound (k:=(8935422,false)) (pushSound (k:=(21519358,false)) (pushSound (k:=(8936958,false)) (pushSound (k:=(4742910,false)) (pushSound (k:=(532350,false)) (pushSound (k:=(20414,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step249) step53) step875) step1260) step287) step1505) step1506) step2455) step1508) step1071) step1497) step2456) step2388) step2457) (by decide +kernel)

theorem step2459 : meaning (30957566,false) :=
  row_sound (r:=⟨30957566,false,[(20,0)]⟩)
    (pushSound (k:=(29908990,true)) (emptySound) step2458) (by decide +kernel)

theorem step2460 : meaning (165175294,true) :=
  row_sound (r:=⟨165175294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(19,12),(20,13),(22,14),(23,15),(24,16),(27,17)]⟩)
    (pushSound (k:=(30957566,false)) (pushSound (k:=(148398078,false)) (pushSound (k:=(156786686,false)) (pushSound (k:=(160980990,false)) (pushSound (k:=(164126718,false)) (pushSound (k:=(164651006,false)) (pushSound (k:=(30941182,false)) (pushSound (k:=(14176254,false)) (pushSound (k:=(9983998,false)) (pushSound (k:=(21519358,false)) (pushSound (k:=(9985534,false)) (pushSound (k:=(140009214,false)) (pushSound (k:=(532350,false)) (pushSound (k:=(1068990,false)) (pushSound (k:=(17325022,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step249) step53) step1435) step1260) step1436) step2444) step1506) step2445) step2446) step2447) step2448) step1513) step2453) step2390) step2454) step2459) (by decide +kernel)

theorem step2461 : meaning (34525044734,false) :=
  row_sound (r:=⟨34525044734,false,[(17,0)]⟩)
    (pushSound (k:=(165175294,true)) (emptySound) step2460) (by decide +kernel)

theorem step2462 : meaning (309302288382,false) :=
  row_sound (r:=⟨309302288382,false,[(19,0)]⟩)
    (pushSound (k:=(64118782,true)) (emptySound) step2155) (by decide +kernel)

theorem step2463 : meaning (14307326,false) :=
  row_sound (r:=⟨14307326,false,[(11,0)]⟩)
    (pushSound (k:=(1722366,true)) (emptySound) step904) (by decide +kernel)

theorem step2464 : meaning (64626686,false) :=
  row_sound (r:=⟨64626686,false,[(11,0)]⟩)
    (pushSound (k:=(10098686,true)) (emptySound) step1368) (by decide +kernel)

theorem step2465 : meaning (190472190,false) :=
  row_sound (r:=⟨190472190,false,[(17,0)]⟩)
    (pushSound (k:=(190341118,true)) (emptySound) step2396) (by decide +kernel)

theorem step2466 : meaning (182083582,false) :=
  row_sound (r:=⟨182083582,false,[(22,0)]⟩)
    (pushSound (k:=(177889278,true)) (emptySound) step2442) (by decide +kernel)

theorem step2467 : meaning (165306366,false) :=
  row_sound (r:=⟨165306366,false,[(17,0)]⟩)
    (pushSound (k:=(165175294,true)) (emptySound) step2460) (by decide +kernel)

theorem step2468 : meaning (64643070,false) :=
  row_sound (r:=⟨64643070,false,[(19,0)]⟩)
    (pushSound (k:=(64118782,true)) (emptySound) step2155) (by decide +kernel)

theorem step2469 : meaning (198860798,true) :=
  row_sound (r:=⟨198860798,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(19,13),(20,14),(22,15),(23,16),(24,17),(25,18),(27,19)]⟩)
    (pushSound (k:=(64643070,false)) (pushSound (k:=(165306366,false)) (pushSound (k:=(182083582,false)) (pushSound (k:=(190472190,false)) (pushSound (k:=(194666494,false)) (pushSound (k:=(197812222,false)) (pushSound (k:=(198336510,false)) (pushSound (k:=(198729726,false)) (pushSound (k:=(64626686,false)) (pushSound (k:=(14307326,false)) (pushSound (k:=(43669502,false)) (pushSound (k:=(155868158,false)) (pushSound (k:=(10116606,false)) (pushSound (k:=(173694718,false)) (pushSound (k:=(17440638,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(155868126,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step249) step57) step1819) step1099) step244) step2363) step2364) step2365) step2463) step2464) step1516) step2368) step2369) step2370) step2465) step2466) step2467) step2468) (by decide +kernel)

theorem step2470 : meaning (275076767742,false) :=
  row_sound (r:=⟨275076767742,false,[(38,0)]⟩)
    (pushSound (k:=(198860798,true)) (emptySound) step2469) (by decide +kernel)

theorem step2471 : meaning (34558599166,false) :=
  row_sound (r:=⟨34558599166,false,[(35,0)]⟩)
    (pushSound (k:=(198860798,true)) (emptySound) step2469) (by decide +kernel)

theorem step2472 : meaning (309436506110,true) :=
  row_sound (r:=⟨309436506110,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(19,13),(20,14),(22,15),(23,16),(24,17),(25,18),(27,19),(35,20),(38,21)]⟩)
    (pushSound (k:=(34558599166,false)) (pushSound (k:=(275076767742,false)) (pushSound (k:=(309302288382,false)) (pushSound (k:=(34525044734,false)) (pushSound (k:=(309419728894,false)) (pushSound (k:=(34550210558,false)) (pushSound (k:=(194666494,false)) (pushSound (k:=(197812222,false)) (pushSound (k:=(198336510,false)) (pushSound (k:=(198729726,false)) (pushSound (k:=(274942533630,false)) (pushSound (k:=(34374045694,false)) (pushSound (k:=(43669502,false)) (pushSound (k:=(155868158,false)) (pushSound (k:=(10116606,false)) (pushSound (k:=(34533433086,false)) (pushSound (k:=(17440638,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(155868126,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step249) step57) step1819) step1099) step2362) step2363) step2364) step2365) step2366) step2367) step1516) step2368) step2369) step2370) step2397) step2443) step2461) step2462) step2470) step2471) (by decide +kernel)

theorem step2473 : meaning (578794235346214910,false) :=
  row_sound (r:=⟨578794235346214910,false,[(15,0)]⟩)
    (pushSound (k:=(309436506110,true)) (emptySound) step2472) (by decide +kernel)

theorem step2474 : meaning (576542263731740670,false) :=
  row_sound (r:=⟨576542263731740670,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step56) (by decide +kernel)

theorem step2475 : meaning (34532416254,false) :=
  row_sound (r:=⟨34532416254,false,[(9,0)]⟩)
    (pushSound (k:=(55550,true)) (emptySound) step118) (by decide +kernel)

theorem step2476 : meaning (9702661886,false) :=
  row_sound (r:=⟨9702661886,false,[(20,0)]⟩)
    (pushSound (k:=(1111678718,true)) (emptySound) step398) (by decide +kernel)

theorem step2477 : meaning (35606159102,false) :=
  row_sound (r:=⟨35606159102,false,[(19,0)]⟩)
    (pushSound (k:=(1111678718,true)) (emptySound) step398) (by decide +kernel)

theorem step2478 : meaning (8759467774,false) :=
  row_sound (r:=⟨8759467774,false,[(20,0)]⟩)
    (pushSound (k:=(168484606,true)) (emptySound) step324) (by decide +kernel)

theorem step2479 : meaning (35573653246,false) :=
  row_sound (r:=⟨35573653246,false,[(19,0)]⟩)
    (pushSound (k:=(1079172862,true)) (emptySound) step417) (by decide +kernel)

theorem step2480 : meaning (1112203006,false) :=
  row_sound (r:=⟨1112203006,false,[(15,0)]⟩)
    (pushSound (k:=(38428414,true)) (emptySound) step295) (by decide +kernel)

theorem step2481 : meaning (8625250046,false) :=
  row_sound (r:=⟨8625250046,false,[(33,0)]⟩)
    (pushSound (k:=(35315454,true)) (emptySound) step434) (by decide +kernel)

theorem step2482 : meaning (8629444350,false) :=
  row_sound (r:=⟨8629444350,false,[(25,0)]⟩)
    (pushSound (k:=(5955326,true)) (emptySound) step422) (by decide +kernel)

theorem step2483 : meaning (9703186174,true) :=
  row_sound (r:=⟨9703186174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(22,15),(25,16),(30,17),(33,18)]⟩)
    (pushSound (k:=(1113251582,false)) (pushSound (k:=(8629444350,false)) (pushSound (k:=(1079697150,false)) (pushSound (k:=(8625250046,false)) (pushSound (k:=(1112203006,false)) (pushSound (k:=(9702661886,false)) (pushSound (k:=(5824254,false)) (pushSound (k:=(39476990,false)) (pushSound (k:=(8625233662,false)) (pushSound (k:=(4902654,false)) (pushSound (k:=(34789118,false)) (pushSound (k:=(38460158,false)) (pushSound (k:=(1629438,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(4872926,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step250) step216) step95) step364) step454) step183) step410) step496) step455) step421) step2476) step2480) step2481) step420) step2482) step435) (by decide +kernel)

theorem step2484 : meaning (284581093118,false) :=
  row_sound (r:=⟨284581093118,false,[(38,0)]⟩)
    (pushSound (k:=(9703186174,true)) (emptySound) step2483) (by decide +kernel)

theorem step2485 : meaning (8763662078,true) :=
  row_sound (r:=⟨8763662078,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(22,15),(25,16),(27,17),(33,18)]⟩)
    (pushSound (k:=(173727486,false)) (pushSound (k:=(8629444350,false)) (pushSound (k:=(140173054,false)) (pushSound (k:=(8759467774,false)) (pushSound (k:=(172678910,false)) (pushSound (k:=(8628920062,false)) (pushSound (k:=(140041982,false)) (pushSound (k:=(173694718,false)) (pushSound (k:=(8625233662,false)) (pushSound (k:=(139120382,false)) (pushSound (k:=(34789118,false)) (pushSound (k:=(172677886,false)) (pushSound (k:=(1629438,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(139090654,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step82) step216) step95) step364) step120) step183) step384) step496) step244) step426) step469) step326) step2478) step447) step2482) step442) (by decide +kernel)

theorem step2486 : meaning (43123400446,false) :=
  row_sound (r:=⟨43123400446,false,[(35,0)]⟩)
    (pushSound (k:=(8763662078,true)) (emptySound) step2485) (by decide +kernel)

theorem step2487 : meaning (275991158526,false) :=
  row_sound (r:=⟨275991158526,false,[(22,0)]⟩)
    (pushSound (k:=(35315454,true)) (emptySound) step434) (by decide +kernel)

theorem step2488 : meaning (34533465854,false) :=
  row_sound (r:=⟨34533465854,false,[(19,0)]⟩)
    (pushSound (k:=(38985470,true)) (emptySound) step441) (by decide +kernel)

theorem step2489 : meaning (35607207678,false) :=
  row_sound (r:=⟨35607207678,false,[(35,0)]⟩)
    (pushSound (k:=(1247469310,true)) (emptySound) step443) (by decide +kernel)

theorem step2490 : meaning (310485114622,true) :=
  row_sound (r:=⟨310485114622,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(22,15),(25,16),(27,17),(30,18),(35,19),(38,20)]⟩)
    (pushSound (k:=(35607207678,false)) (pushSound (k:=(276125376254,false)) (pushSound (k:=(34533465854,false)) (pushSound (k:=(275991158526,false)) (pushSound (k:=(35573653246,false)) (pushSound (k:=(169533182,false)) (pushSound (k:=(35606159102,false)) (pushSound (k:=(1112727294,false)) (pushSound (k:=(140041982,false)) (pushSound (k:=(34533433086,false)) (pushSound (k:=(35299070,false)) (pushSound (k:=(139120382,false)) (pushSound (k:=(34789118,false)) (pushSound (k:=(34532416254,false)) (pushSound (k:=(1629438,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(139090654,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step82) step216) step95) step364) step2475) step183) step384) step385) step2362) step426) step427) step2477) step428) step2479) step2487) step2488) step444) step2489) (by decide +kernel)

theorem step2491 : meaning (9106578136830,false) :=
  row_sound (r:=⟨9106578136830,false,[(43,0)]⟩)
    (pushSound (k:=(310485114622,true)) (emptySound) step2490) (by decide +kernel)

theorem step2492 : meaning (284715310846,false) :=
  row_sound (r:=⟨284715310846,false,[(30,0)]⟩)
    (pushSound (k:=(8763662078,true)) (emptySound) step2485) (by decide +kernel)

theorem step2493 : meaning (8840290164478,false) :=
  row_sound (r:=⟨8840290164478,false,[(27,0)]⟩)
    (pushSound (k:=(9703186174,true)) (emptySound) step2483) (by decide +kernel)

theorem step2494 : meaning (319075049214,false) :=
  row_sound (r:=⟨319075049214,false,[(33,0)]⟩)
    (pushSound (k:=(310485114622,true)) (emptySound) step2490) (by decide +kernel)

theorem step2495 : meaning (9115168071422,true) :=
  row_sound (r:=⟨9115168071422,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(11,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(22,15),(25,16),(27,17),(30,18),(33,19),(35,20),(38,21),(43,22)]⟩)
    (pushSound (k:=(319075049214,false)) (pushSound (k:=(8840290164478,false)) (pushSound (k:=(284715310846,false)) (pushSound (k:=(9106578136830,false)) (pushSound (k:=(43123400446,false)) (pushSound (k:=(284581093118,false)) (pushSound (k:=(35573653246,false)) (pushSound (k:=(8759467774,false)) (pushSound (k:=(35606159102,false)) (pushSound (k:=(9702661886,false)) (pushSound (k:=(140041982,false)) (pushSound (k:=(34533433086,false)) (pushSound (k:=(8625233662,false)) (pushSound (k:=(139120382,false)) (pushSound (k:=(34789118,false)) (pushSound (k:=(34532416254,false)) (pushSound (k:=(1629438,false)) (pushSound (k:=(663166,false)) (pushSound (k:=(167614,false)) (pushSound (k:=(139090654,false)) (pushSound (k:=(577262,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step81) step299) step82) step216) step95) step364) step2475) step183) step384) step496) step2362) step426) step2476) step2477) step2478) step2479) step2484) step2486) step2491) step2492) step2493) step2494) (by decide +kernel)

theorem step2496 : meaning (2260915250192126,false) :=
  row_sound (r:=⟨2260915250192126,false,[(28,0)]⟩)
    (pushSound (k:=(9115168071422,true)) (emptySound) step2495) (by decide +kernel)

theorem step2497 : meaning (1625598,false) :=
  row_sound (r:=⟨1625598,false,[(10,0)]⟩)
    (pushSound (k:=(51710,true)) (emptySound) step854) (by decide +kernel)

theorem step2498 : meaning (20487678,false) :=
  row_sound (r:=⟨20487678,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step520) (by decide +kernel)

theorem step2499 : meaning (3694078,false) :=
  row_sound (r:=⟨3694078,false,[(8,0)]⟩)
    (pushSound (k:=(1596670,true)) (emptySound) step243) (by decide +kernel)

theorem step2500 : meaning (19979774,false) :=
  row_sound (r:=⟨19979774,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step2501 : meaning (286842366,false) :=
  row_sound (r:=⟨286842366,false,[(20,0)]⟩)
    (pushSound (k:=(285793790,true)) (emptySound) step2214) (by decide +kernel)

theorem step2502 : meaning (2153982,false) :=
  row_sound (r:=⟨2153982,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step2503 : meaning (271113726,true) :=
  row_sound (r:=⟨271113726,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(14,10),(15,11),(19,12),(21,13),(28,14)]⟩)
    (pushSound (k:=(2678270,false)) (pushSound (k:=(269016574,false)) (pushSound (k:=(2153982,false)) (pushSound (k:=(2645502,false)) (pushSound (k:=(2661886,false)) (pushSound (k:=(577022,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(2152958,false)) (pushSound (k:=(580862,false)) (pushSound (k:=(564606,false)) (pushSound (k:=(19902,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(576750,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(170,false)) (emptySound) step83) step756) step2204) step48) step524) step2201) step300) step2286) step694) step2207) step1250) step1543) step2502) step2212) step2287) (by decide +kernel)

theorem step2504 : meaning (272162302,false) :=
  row_sound (r:=⟨272162302,false,[(20,0)]⟩)
    (pushSound (k:=(271113726,true)) (emptySound) step2503) (by decide +kernel)

theorem step2505 : meaning (18931198,false) :=
  row_sound (r:=⟨18931198,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step2506 : meaning (19455486,true) :=
  row_sound (r:=⟨19455486,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(14,10),(15,11),(19,12),(21,13),(24,14)]⟩)
    (pushSound (k:=(2678270,false)) (pushSound (k:=(17358334,false)) (pushSound (k:=(18931198,false)) (pushSound (k:=(2645502,false)) (pushSound (k:=(19439102,false)) (pushSound (k:=(577022,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(18930174,false)) (pushSound (k:=(580862,false)) (pushSound (k:=(564606,false)) (pushSound (k:=(19902,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(576750,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(170,false)) (emptySound) step83) step756) step2204) step48) step524) step2201) step300) step2202) step694) step2207) step994) step1543) step2505) step2213) step2287) (by decide +kernel)

theorem step2507 : meaning (20504062,false) :=
  row_sound (r:=⟨20504062,false,[(20,0)]⟩)
    (pushSound (k:=(19455486,true)) (emptySound) step2506) (by decide +kernel)

theorem step2508 : meaning (288939518,true) :=
  row_sound (r:=⟨288939518,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(14,10),(15,11),(19,12),(20,13),(21,14),(24,15),(28,16)]⟩)
    (pushSound (k:=(20504062,false)) (pushSound (k:=(272162302,false)) (pushSound (k:=(286842366,false)) (pushSound (k:=(287890942,false)) (pushSound (k:=(19979774,false)) (pushSound (k:=(3694078,false)) (pushSound (k:=(20487678,false)) (pushSound (k:=(1625598,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(18930174,false)) (pushSound (k:=(270064894,false)) (pushSound (k:=(564606,false)) (pushSound (k:=(1068478,false)) (pushSound (k:=(6622,false)) (pushSound (k:=(576750,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(170,false)) (emptySound) step83) step756) step2204) step48) step522) step2201) step382) step2202) step694) step2497) step2498) step2499) step2500) step2216) step2501) step2504) step2507) (by decide +kernel)

theorem step2509 : meaning (9952747006,false) :=
  row_sound (r:=⟨9952747006,false,[(17,0)]⟩)
    (pushSound (k:=(288939518,true)) (emptySound) step2508) (by decide +kernel)

theorem step2510 : meaning (34551290878,false) :=
  row_sound (r:=⟨34551290878,false,[(7,0)]⟩)
    (pushSound (k:=(4758398,true)) (emptySound) step543) (by decide +kernel)

theorem step2511 : meaning (1379588094,false) :=
  row_sound (r:=⟨1379588094,false,[(17,0)]⟩)
    (pushSound (k:=(37279742,true)) (emptySound) step704) (by decide +kernel)

theorem step2512 : meaning (8732200958,false) :=
  row_sound (r:=⟨8732200958,false,[(15,0)]⟩)
    (pushSound (k:=(8015870,true)) (emptySound) step907) (by decide +kernel)

theorem step2513 : meaning (34552307710,false) :=
  row_sound (r:=⟨34552307710,false,[(12,0)]⟩)
    (pushSound (k:=(8015870,true)) (emptySound) step907) (by decide +kernel)

theorem step2514 : meaning (275338813438,false) :=
  row_sound (r:=⟨275338813438,false,[(11,0)]⟩)
    (pushSound (k:=(37279742,true)) (emptySound) step704) (by decide +kernel)

theorem step2515 : meaning (1344984574,false) :=
  row_sound (r:=⟨1344984574,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step2516 : meaning (36329470,false) :=
  row_sound (r:=⟨36329470,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step2517 : meaning (579582,false) :=
  row_sound (r:=⟨579582,false,[(19,0)]⟩)
    (pushSound (k:=(55294,true)) (emptySound) step624) (by decide +kernel)

theorem step2518 : meaning (34134014,true) :=
  row_sound (r:=⟨34134014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(25,13)]⟩)
    (pushSound (k:=(579582,false)) (pushSound (k:=(33609726,false)) (pushSound (k:=(34101246,false)) (pushSound (k:=(563198,false)) (pushSound (k:=(575486,false)) (pushSound (k:=(34132990,false)) (pushSound (k:=(579070,false)) (pushSound (k:=(55038,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(51134,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step613) step645) step619) step2206) step650) step871) step1258) step2391) step625) step2517) (by decide +kernel)

theorem step2519 : meaning (1376442366,false) :=
  row_sound (r:=⟨1376442366,false,[(17,0)]⟩)
    (pushSound (k:=(34134014,true)) (emptySound) step2518) (by decide +kernel)

theorem step2520 : meaning (2643966,false) :=
  row_sound (r:=⟨2643966,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step2521 : meaning (2676734,true) :=
  row_sound (r:=⟨2676734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(579582,false)) (pushSound (k:=(2152446,false)) (pushSound (k:=(2643966,false)) (pushSound (k:=(2660350,false)) (pushSound (k:=(2672638,false)) (pushSound (k:=(578558,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(55038,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step630) step645) step619) step694) step706) step651) step1251) step2520) step635) step2517) (by decide +kernel)

theorem step2522 : meaning (1344985086,false) :=
  row_sound (r:=⟨1344985086,false,[(17,0)]⟩)
    (pushSound (k:=(2676734,true)) (emptySound) step2521) (by decide +kernel)

theorem step2523 : meaning (2807294,false) :=
  row_sound (r:=⟨2807294,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step2524 : meaning (34265086,false) :=
  row_sound (r:=⟨34265086,false,[(17,0)]⟩)
    (pushSound (k:=(34134014,true)) (emptySound) step2518) (by decide +kernel)

theorem step2525 : meaning (2807806,false) :=
  row_sound (r:=⟨2807806,false,[(17,0)]⟩)
    (pushSound (k:=(2676734,true)) (emptySound) step2521) (by decide +kernel)

theorem step2526 : meaning (36362238,true) :=
  row_sound (r:=⟨36362238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(21,14),(25,15)]⟩)
    (pushSound (k:=(2807806,false)) (pushSound (k:=(34265086,false)) (pushSound (k:=(35837950,false)) (pushSound (k:=(36231166,false)) (pushSound (k:=(36329470,false)) (pushSound (k:=(2791422,false)) (pushSound (k:=(2803710,false)) (pushSound (k:=(34264062,false)) (pushSound (k:=(2807294,false)) (pushSound (k:=(33740542,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step630) step555) step302) step2523) step571) step2301) step1288) step2516) step664) step1697) step2524) step2525) (by decide +kernel)

theorem step2527 : meaning (1110104062,false) :=
  row_sound (r:=⟨1110104062,false,[(30,0)]⟩)
    (pushSound (k:=(36362238,true)) (emptySound) step2526) (by decide +kernel)

theorem step2528 : meaning (304797694,false) :=
  row_sound (r:=⟨304797694,false,[(28,0)]⟩)
    (pushSound (k:=(36362238,true)) (emptySound) step2526) (by decide +kernel)

theorem step2529 : meaning (1378539518,true) :=
  row_sound (r:=⟨1378539518,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(21,14),(25,15),(28,16),(30,17)]⟩)
    (pushSound (k:=(304797694,false)) (pushSound (k:=(1110104062,false)) (pushSound (k:=(1344985086,false)) (pushSound (k:=(1376442366,false)) (pushSound (k:=(304273406,false)) (pushSound (k:=(36231166,false)) (pushSound (k:=(36329470,false)) (pushSound (k:=(2791422,false)) (pushSound (k:=(2803710,false)) (pushSound (k:=(34264062,false)) (pushSound (k:=(1344984574,false)) (pushSound (k:=(33740542,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step630) step555) step302) step2515) step571) step2301) step1288) step2516) step664) step2249) step2519) step2522) step2527) step2528) (by decide +kernel)

theorem step2530 : meaning (35893469182,false) :=
  row_sound (r:=⟨35893469182,false,[(11,0)]⟩)
    (pushSound (k:=(1378539518,true)) (emptySound) step2529) (by decide +kernel)

theorem step2531 : meaning (269145598,false) :=
  row_sound (r:=⟨269145598,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step2532 : meaning (1755134,false) :=
  row_sound (r:=⟨1755134,false,[(9,0)]⟩)
    (pushSound (k:=(706046,true)) (emptySound) step569) (by decide +kernel)

theorem step2533 : meaning (1742846,false) :=
  row_sound (r:=⟨1742846,false,[(8,0)]⟩)
    (pushSound (k:=(1218302,true)) (emptySound) step353) (by decide +kernel)

theorem step2534 : meaning (1595390,false) :=
  row_sound (r:=⟨1595390,false,[(14,0)]⟩)
    (pushSound (k:=(1579006,true)) (emptySound) step1144) (by decide +kernel)

theorem step2535 : meaning (1628158,true) :=
  row_sound (r:=⟨1628158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(20,13)]⟩)
    (pushSound (k:=(579582,false)) (pushSound (k:=(1103870,false)) (pushSound (k:=(1595390,false)) (pushSound (k:=(1611774,false)) (pushSound (k:=(1624062,false)) (pushSound (k:=(578558,false)) (pushSound (k:=(579070,false)) (pushSound (k:=(1103614,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step668) step645) step681) step2206) step706) step670) step1275) step2534) step685) step2517) (by decide +kernel)

theorem step2536 : meaning (1343936510,false) :=
  row_sound (r:=⟨1343936510,false,[(17,0)]⟩)
    (pushSound (k:=(1628158,true)) (emptySound) step2535) (by decide +kernel)

theorem step2537 : meaning (710142,false) :=
  row_sound (r:=⟨710142,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step2538 : meaning (1759230,false) :=
  row_sound (r:=⟨1759230,false,[(17,0)]⟩)
    (pushSound (k:=(1628158,true)) (emptySound) step2535) (by decide +kernel)

theorem step2539 : meaning (35313662,true) :=
  row_sound (r:=⟨35313662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(25,15)]⟩)
    (pushSound (k:=(1759230,false)) (pushSound (k:=(34265086,false)) (pushSound (k:=(34789374,false)) (pushSound (k:=(35182590,false)) (pushSound (k:=(35280894,false)) (pushSound (k:=(1742846,false)) (pushSound (k:=(1755134,false)) (pushSound (k:=(34264062,false)) (pushSound (k:=(710142,false)) (pushSound (k:=(34789118,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step668) step555) step183) step2537) step571) step2532) step2533) step2437) step687) step1864) step2524) step2538) (by decide +kernel)

theorem step2540 : meaning (1109055486,false) :=
  row_sound (r:=⟨1109055486,false,[(30,0)]⟩)
    (pushSound (k:=(35313662,true)) (emptySound) step2539) (by decide +kernel)

theorem step2541 : meaning (303749118,false) :=
  row_sound (r:=⟨303749118,false,[(28,0)]⟩)
    (pushSound (k:=(35313662,true)) (emptySound) step2539) (by decide +kernel)

theorem step2542 : meaning (1377490942,true) :=
  row_sound (r:=⟨1377490942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(25,15),(28,16),(30,17)]⟩)
    (pushSound (k:=(303749118,false)) (pushSound (k:=(1109055486,false)) (pushSound (k:=(1343936510,false)) (pushSound (k:=(1376442366,false)) (pushSound (k:=(303224830,false)) (pushSound (k:=(35182590,false)) (pushSound (k:=(35280894,false)) (pushSound (k:=(1742846,false)) (pushSound (k:=(1755134,false)) (pushSound (k:=(34264062,false)) (pushSound (k:=(269145598,false)) (pushSound (k:=(303224574,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step668) step555) step383) step2531) step571) step2532) step2533) step2437) step687) step1853) step2519) step2536) step2540) step2541) (by decide +kernel)

theorem step2543 : meaning (2260915266969598,false) :=
  row_sound (r:=⟨2260915266969598,false,[(11,0)]⟩)
    (pushSound (k:=(1377490942,true)) (emptySound) step2542) (by decide +kernel)

theorem step2544 : meaning (8806213541886,false) :=
  row_sound (r:=⟨8806213541886,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step56) (by decide +kernel)

theorem step2545 : meaning (2260915252289534,false) :=
  row_sound (r:=⟨2260915252289534,false,[(14,0)]⟩)
    (pushSound (k:=(42991263742,true)) (emptySound) step1315) (by decide +kernel)

theorem step2546 : meaning (709630,false) :=
  row_sound (r:=⟨709630,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step2547 : meaning (3823614,false) :=
  row_sound (r:=⟨3823614,false,[(8,0)]⟩)
    (pushSound (k:=(1201918,true)) (emptySound) step173) (by decide +kernel)

theorem step2548 : meaning (271767550,false) :=
  row_sound (r:=⟨271767550,false,[(12,0)]⟩)
    (pushSound (k:=(3327998,true)) (emptySound) step1935) (by decide +kernel)

theorem step2549 : meaning (3856382,true) :=
  row_sound (r:=⟨3856382,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1759230,false)) (pushSound (k:=(2807806,false)) (pushSound (k:=(3332094,false)) (pushSound (k:=(3725310,false)) (pushSound (k:=(3823614,false)) (pushSound (k:=(3839998,false)) (pushSound (k:=(3852286,false)) (pushSound (k:=(709630,false)) (pushSound (k:=(2807294,false)) (pushSound (k:=(1234686,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step554) step555) step365) step2523) step2546) step572) step1236) step2547) step703) step2041) step2525) step2538) (by decide +kernel)

theorem step2550 : meaning (1077598206,false) :=
  row_sound (r:=⟨1077598206,false,[(30,0)]⟩)
    (pushSound (k:=(3856382,true)) (emptySound) step2549) (by decide +kernel)

theorem step2551 : meaning (272291838,false) :=
  row_sound (r:=⟨272291838,false,[(28,0)]⟩)
    (pushSound (k:=(3856382,true)) (emptySound) step2549) (by decide +kernel)

theorem step2552 : meaning (1346033662,true) :=
  row_sound (r:=⟨1346033662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(21,15),(28,16),(30,17)]⟩)
    (pushSound (k:=(272291838,false)) (pushSound (k:=(1077598206,false)) (pushSound (k:=(1343936510,false)) (pushSound (k:=(1344985086,false)) (pushSound (k:=(271767550,false)) (pushSound (k:=(3725310,false)) (pushSound (k:=(3823614,false)) (pushSound (k:=(3839998,false)) (pushSound (k:=(3852286,false)) (pushSound (k:=(709630,false)) (pushSound (k:=(1344984574,false)) (pushSound (k:=(269670142,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step554) step555) step409) step2515) step2546) step572) step1236) step2547) step703) step2548) step2522) step2536) step2550) step2551) (by decide +kernel)

theorem step2553 : meaning (44450897918,false) :=
  row_sound (r:=⟨44450897918,false,[(11,0)]⟩)
    (pushSound (k:=(1346033662,true)) (emptySound) step2552) (by decide +kernel)

theorem step2554 : meaning (34418089982,false) :=
  row_sound (r:=⟨34418089982,false,[(12,0)]⟩)
    (pushSound (k:=(8015870,true)) (emptySound) step907) (by decide +kernel)

theorem step2555 : meaning (275204595710,false) :=
  row_sound (r:=⟨275204595710,false,[(11,0)]⟩)
    (pushSound (k:=(37279742,true)) (emptySound) step704) (by decide +kernel)

theorem step2556 : meaning (9989971966,false) :=
  row_sound (r:=⟨9989971966,false,[(14,0)]⟩)
    (pushSound (k:=(57843710,true)) (emptySound) step1232) (by decide +kernel)

theorem step2557 : meaning (35759251454,false) :=
  row_sound (r:=⟨35759251454,false,[(12,0)]⟩)
    (pushSound (k:=(7000062,true)) (emptySound) step2315) (by decide +kernel)

theorem step2558 : meaning (319226044414,false) :=
  row_sound (r:=⟨319226044414,false,[(11,0)]⟩)
    (pushSound (k:=(1377490942,true)) (emptySound) step2542) (by decide +kernel)

theorem step2559 : meaning (9986301950,false) :=
  row_sound (r:=⟨9986301950,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) step56) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
