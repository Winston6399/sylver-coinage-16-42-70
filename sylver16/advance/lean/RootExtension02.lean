import RootExtension01
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step512 : meaning (35842046,false) :=
  row_sound (r:=⟨35842046,false,[(17,0)]⟩)
    (pushSound (k:=(35710974,true)) (emptySound) step477) (by decide +kernel)

theorem step513 : meaning (34138046,false) :=
  row_sound (r:=⟨34138046,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step514 : meaning (583166,false) :=
  row_sound (r:=⟨583166,false,[(8,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step515 : meaning (34137086,false) :=
  row_sound (r:=⟨34137086,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step517 : meaning (567294,false) :=
  row_sound (r:=⟨567294,false,[(8,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step518 : meaning (34105342,false) :=
  row_sound (r:=⟨34105342,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step519 : meaning (583678,false) :=
  row_sound (r:=⟨583678,false,[(19,0)]⟩)
    (pushSound (k:=(59390,true)) (emptySound) step474) (by decide +kernel)

theorem step520 : meaning (34138110,true) :=
  row_sound (r:=⟨34138110,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(19,12),(25,13)]⟩)
    (pushSound (k:=(583678,false)) (pushSound (k:=(33613822,false)) (pushSound (k:=(34105342,false)) (pushSound (k:=(567294,false)) (pushSound (k:=(575486,false)) (pushSound (k:=(34137086,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(59134,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(34138046,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(26350,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step201) step495) step513) step137) step228) step514) step515) FiniteStrategy.ThirteenCert.step871) step517) step518) step475) step519) (by decide +kernel)

theorem step521 : meaning (34269182,false) :=
  row_sound (r:=⟨34269182,false,[(17,0)]⟩)
    (pushSound (k:=(34138110,true)) (emptySound) step520) (by decide +kernel)

theorem step522 : meaning (2811902,false) :=
  row_sound (r:=⟨2811902,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step523 : meaning (36366334,true) :=
  row_sound (r:=⟨36366334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(25,15)]⟩)
    (pushSound (k:=(2811902,false)) (pushSound (k:=(34269182,false)) (pushSound (k:=(35842046,false)) (pushSound (k:=(36235262,false)) (pushSound (k:=(36333566,false)) (pushSound (k:=(2795518,false)) (pushSound (k:=(2803710,false)) (pushSound (k:=(34268158,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(35841790,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(36235198,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) step495) step88) step496) step497) step425) step498) FiniteStrategy.ThirteenCert.step2301) step506) step510) step511) step512) step521) step522) (by decide +kernel)

theorem step524 : meaning (2184898558,false) :=
  row_sound (r:=⟨2184898558,false,[(20,0)]⟩)
    (pushSound (k:=(36366334,true)) (emptySound) step523) (by decide +kernel)

theorem step525 : meaning (574023678,false) :=
  row_sound (r:=⟨574023678,false,[(17,0)]⟩)
    (pushSound (k:=(37021694,true)) (emptySound) step492) (by decide +kernel)

theorem step526 : meaning (1647241214,false) :=
  row_sound (r:=⟨1647241214,false,[(18,0)]⟩)
    (pushSound (k:=(36366334,true)) (emptySound) step523) (by decide +kernel)

theorem step527 : meaning (2182670270,false) :=
  row_sound (r:=⟨2182670270,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step528 : meaning (34399230,false) :=
  row_sound (r:=⟨34399230,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step531 : meaning (803838,false) :=
  row_sound (r:=⟨803838,false,[(14,0)]⟩)
    (pushSound (k:=(787454,true)) (emptySound) step367) (by decide +kernel)

theorem step532 : meaning (1837054,false) :=
  row_sound (r:=⟨1837054,false,[(10,0)]⟩)
    (pushSound (k:=(787454,true)) (emptySound) step367) (by decide +kernel)

theorem step539 : meaning (1329150,false) :=
  row_sound (r:=⟨1329150,false,[(18,0)]⟩)
    (pushSound (k:=(1067006,true)) (emptySound) FiniteStrategy.ThirteenCert.step719) (by decide +kernel)

theorem step540 : meaning (804862,false) :=
  row_sound (r:=⟨804862,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step541 : meaning (1853438,true) :=
  row_sound (r:=⟨1853438,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(14,9),(18,10),(19,11),(20,12)]⟩)
    (pushSound (k:=(804862,false)) (pushSound (k:=(1329150,false)) (pushSound (k:=(1591294,false)) (pushSound (k:=(1837054,false)) (pushSound (k:=(803838,false)) (pushSound (k:=(542206,false)) (pushSound (k:=(280318,false)) (pushSound (k:=(1918,false)) (pushSound (k:=(1066942,false)) (pushSound (k:=(541662,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step708) FiniteStrategy.ThirteenCert.step711) FiniteStrategy.ThirteenCert.step712) step200) FiniteStrategy.ThirteenCert.step673) step531) step532) FiniteStrategy.ThirteenCert.step722) step539) step540) (by decide +kernel)

theorem step542 : meaning (2149369854,false) :=
  row_sound (r:=⟨2149369854,false,[(15,0)]⟩)
    (pushSound (k:=(1853438,true)) (emptySound) step541) (by decide +kernel)

theorem step543 : meaning (1878014,false) :=
  row_sound (r:=⟨1878014,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step544 : meaning (35416062,false) :=
  row_sound (r:=⟨35416062,false,[(13,0)]⟩)
    (pushSound (k:=(1853438,true)) (emptySound) step541) (by decide +kernel)

theorem step545 : meaning (2182670334,false) :=
  row_sound (r:=⟨2182670334,false,[(19,0)]⟩)
    (pushSound (k:=(34662398,true)) (emptySound) step485) (by decide +kernel)

theorem step546 : meaning (1108142078,false) :=
  row_sound (r:=⟨1108142078,false,[(18,0)]⟩)
    (pushSound (k:=(34138110,true)) (emptySound) step520) (by decide +kernel)

theorem step547 : meaning (320510,false) :=
  row_sound (r:=⟨320510,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step548 : meaning (1361918,false) :=
  row_sound (r:=⟨1361918,false,[(9,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) FiniteStrategy.ThirteenCert.step566) (by decide +kernel)

theorem step549 : meaning (1353726,false) :=
  row_sound (r:=⟨1353726,false,[(9,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) RootLocalSteps.step393) (by decide +kernel)

theorem step550 : meaning (1337342,false) :=
  row_sound (r:=⟨1337342,false,[(9,0)]⟩)
    (pushSound (k:=(26110,true)) (emptySound) step342) (by decide +kernel)

theorem step551 : meaning (321534,false) :=
  row_sound (r:=⟨321534,false,[(18,0)]⟩)
    (pushSound (k:=(59390,true)) (emptySound) step474) (by decide +kernel)

theorem step552 : meaning (1370110,true) :=
  row_sound (r:=⟨1370110,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(20,13)]⟩)
    (pushSound (k:=(321534,false)) (pushSound (k:=(1107966,false)) (pushSound (k:=(1337342,false)) (pushSound (k:=(1353726,false)) (pushSound (k:=(1361918,false)) (pushSound (k:=(320510,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(321278,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(1107902,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step480) step120) step238) step310) step547) step548) step549) step550) step484) step551) (by decide +kernel)

theorem step553 : meaning (3223119870,false) :=
  row_sound (r:=⟨3223119870,false,[(19,0)]⟩)
    (pushSound (k:=(1370110,true)) (emptySound) step552) (by decide +kernel)

theorem step554 : meaning (1886206,false) :=
  row_sound (r:=⟨1886206,false,[(15,0)]⟩)
    (pushSound (k:=(1853438,true)) (emptySound) step541) (by decide +kernel)

theorem step555 : meaning (35186686,false) :=
  row_sound (r:=⟨35186686,false,[(19,0)]⟩)
    (pushSound (k:=(34662398,true)) (emptySound) step485) (by decide +kernel)

theorem step556 : meaning (34400254,false) :=
  row_sound (r:=⟨34400254,false,[(18,0)]⟩)
    (pushSound (k:=(34138110,true)) (emptySound) step520) (by decide +kernel)

theorem step557 : meaning (1894398,false) :=
  row_sound (r:=⟨1894398,false,[(19,0)]⟩)
    (pushSound (k:=(1370110,true)) (emptySound) step552) (by decide +kernel)

theorem step558 : meaning (35448830,true) :=
  row_sound (r:=⟨35448830,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(25,15)]⟩)
    (pushSound (k:=(1894398,false)) (pushSound (k:=(34400254,false)) (pushSound (k:=(34924542,false)) (pushSound (k:=(35186686,false)) (pushSound (k:=(35416062,false)) (pushSound (k:=(1878014,false)) (pushSound (k:=(1886206,false)) (pushSound (k:=(34399230,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(321278,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step89) step120) step238) step514) step528) step554) step543) step544) step555) step486) step556) step557) (by decide +kernel)

theorem step559 : meaning (2182932478,false) :=
  row_sound (r:=⟨2182932478,false,[(31,0)]⟩)
    (pushSound (k:=(35448830,true)) (emptySound) step558) (by decide +kernel)

theorem step560 : meaning (1109190654,false) :=
  row_sound (r:=⟨1109190654,false,[(30,0)]⟩)
    (pushSound (k:=(35448830,true)) (emptySound) step558) (by decide +kernel)

theorem step561 : meaning (3256674302,true) :=
  row_sound (r:=⟨3256674302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(25,15),(30,16),(31,17)]⟩)
    (pushSound (k:=(1109190654,false)) (pushSound (k:=(2182932478,false)) (pushSound (k:=(3223119870,false)) (pushSound (k:=(1108142078,false)) (pushSound (k:=(34924542,false)) (pushSound (k:=(2182670334,false)) (pushSound (k:=(35416062,false)) (pushSound (k:=(1878014,false)) (pushSound (k:=(2149369854,false)) (pushSound (k:=(34399230,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(321278,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step527) step120) step238) step514) step528) step542) step543) step544) step545) step486) step546) step553) step559) step560) (by decide +kernel)

theorem step562 : meaning (3793676286,false) :=
  row_sound (r:=⟨3793676286,false,[(17,0)]⟩)
    (pushSound (k:=(3256674302,true)) (emptySound) step561) (by decide +kernel)

theorem step563 : meaning (844798,false) :=
  row_sound (r:=⟨844798,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step568 : meaning (3934206,false) :=
  row_sound (r:=⟨3934206,false,[(10,0)]⟩)
    (pushSound (k:=(787454,true)) (emptySound) step367) (by decide +kernel)

theorem step576 : meaning (3442686,false) :=
  row_sound (r:=⟨3442686,false,[(18,0)]⟩)
    (pushSound (k:=(3180542,true)) (emptySound) FiniteStrategy.ThirteenCert.step826) (by decide +kernel)

theorem step582 : meaning (2918398,false) :=
  row_sound (r:=⟨2918398,false,[(18,0)]⟩)
    (pushSound (k:=(2656254,true)) (emptySound) FiniteStrategy.ThirteenCert.step1253) (by decide +kernel)

theorem step584 : meaning (1607678,true) :=
  row_sound (r:=⟨1607678,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(559102,false)) (pushSound (k:=(1083390,false)) (pushSound (k:=(1574910,false)) (pushSound (k:=(558078,false)) (pushSound (k:=(558590,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step822) FiniteStrategy.ThirteenCert.step820) FiniteStrategy.ThirteenCert.step150) FiniteStrategy.ThirteenCert.step653) FiniteStrategy.ThirteenCert.step744) FiniteStrategy.ThirteenCert.step1143) FiniteStrategy.ThirteenCert.step825) FiniteStrategy.ThirteenCert.step1252) (by decide +kernel)

theorem step585 : meaning (1869822,false) :=
  row_sound (r:=⟨1869822,false,[(18,0)]⟩)
    (pushSound (k:=(1607678,true)) (emptySound) step584) (by decide +kernel)

theorem step586 : meaning (3966974,true) :=
  row_sound (r:=⟨3966974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(18,10),(19,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1869822,false)) (pushSound (k:=(2918398,false)) (pushSound (k:=(3442686,false)) (pushSound (k:=(3704830,false)) (pushSound (k:=(3934206,false)) (pushSound (k:=(820222,false)) (pushSound (k:=(558590,false)) (pushSound (k:=(296702,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(2131902,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step819) FiniteStrategy.ThirteenCert.step820) step187) FiniteStrategy.ThirteenCert.step653) step369) step568) FiniteStrategy.ThirteenCert.step827) step576) step582) step585) (by decide +kernel)

theorem step587 : meaning (2151467006,false) :=
  row_sound (r:=⟨2151467006,false,[(14,0)]⟩)
    (pushSound (k:=(3966974,true)) (emptySound) step586) (by decide +kernel)

theorem step588 : meaning (3975166,false) :=
  row_sound (r:=⟨3975166,false,[(8,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step589 : meaning (3958782,false) :=
  row_sound (r:=⟨3958782,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step590 : meaning (2151213054,false) :=
  row_sound (r:=⟨2151213054,false,[(19,0)]⟩)
    (pushSound (k:=(3205118,true)) (emptySound) step490) (by decide +kernel)

theorem step591 : meaning (1076684798,false) :=
  row_sound (r:=⟨1076684798,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step592 : meaning (3983358,false) :=
  row_sound (r:=⟨3983358,false,[(14,0)]⟩)
    (pushSound (k:=(3966974,true)) (emptySound) step586) (by decide +kernel)

theorem step593 : meaning (3729406,false) :=
  row_sound (r:=⟨3729406,false,[(19,0)]⟩)
    (pushSound (k:=(3205118,true)) (emptySound) step490) (by decide +kernel)

theorem step594 : meaning (2942974,false) :=
  row_sound (r:=⟨2942974,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step595 : meaning (3991550,true) :=
  row_sound (r:=⟨3991550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1894398,false)) (pushSound (k:=(2942974,false)) (pushSound (k:=(3467262,false)) (pushSound (k:=(3729406,false)) (pushSound (k:=(3958782,false)) (pushSound (k:=(3975166,false)) (pushSound (k:=(3983358,false)) (pushSound (k:=(844798,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(2418430,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(3729342,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step90) step120) step166) step514) step563) step592) step588) step589) step593) step491) step594) step557) (by decide +kernel)

theorem step596 : meaning (2151475198,false) :=
  row_sound (r:=⟨2151475198,false,[(31,0)]⟩)
    (pushSound (k:=(3991550,true)) (emptySound) step595) (by decide +kernel)

theorem step597 : meaning (1077733374,false) :=
  row_sound (r:=⟨1077733374,false,[(30,0)]⟩)
    (pushSound (k:=(3991550,true)) (emptySound) step595) (by decide +kernel)

theorem step598 : meaning (3225217022,true) :=
  row_sound (r:=⟨3225217022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(21,15),(30,16),(31,17)]⟩)
    (pushSound (k:=(1077733374,false)) (pushSound (k:=(2151475198,false)) (pushSound (k:=(3223119870,false)) (pushSound (k:=(1076684798,false)) (pushSound (k:=(3467262,false)) (pushSound (k:=(2151213054,false)) (pushSound (k:=(3958782,false)) (pushSound (k:=(3975166,false)) (pushSound (k:=(2151467006,false)) (pushSound (k:=(844798,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(2418430,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(3729342,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step90) step120) step166) step514) step563) step587) step588) step589) step590) step491) step591) step553) step596) step597) (by decide +kernel)

theorem step599 : meaning (3762219006,false) :=
  row_sound (r:=⟨3762219006,false,[(17,0)]⟩)
    (pushSound (k:=(3225217022,true)) (emptySound) step598) (by decide +kernel)

theorem step600 : meaning (36071150,false) :=
  row_sound (r:=⟨36071150,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step601 : meaning (36103934,false) :=
  row_sound (r:=⟨36103934,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step602 : meaning (34530302,false) :=
  row_sound (r:=⟨34530302,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step603 : meaning (2151598078,false) :=
  row_sound (r:=⟨2151598078,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step604 : meaning (2151589886,false) :=
  row_sound (r:=⟨2151589886,false,[(9,0)]⟩)
    (pushSound (k:=(697854,true)) (emptySound) RootLocalSteps.step396) (by decide +kernel)

theorem step605 : meaning (37644286,false) :=
  row_sound (r:=⟨37644286,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step606 : meaning (2185029630,false) :=
  row_sound (r:=⟨2185029630,false,[(19,0)]⟩)
    (pushSound (k:=(37021694,true)) (emptySound) step492) (by decide +kernel)

theorem step607 : meaning (37152766,false) :=
  row_sound (r:=⟨37152766,false,[(17,0)]⟩)
    (pushSound (k:=(37021694,true)) (emptySound) step492) (by decide +kernel)

theorem step608 : meaning (36628478,false) :=
  row_sound (r:=⟨36628478,false,[(18,0)]⟩)
    (pushSound (k:=(36366334,true)) (emptySound) step523) (by decide +kernel)

theorem step609 : meaning (419566,false) :=
  row_sound (r:=⟨419566,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step610 : meaning (34006782,false) :=
  row_sound (r:=⟨34006782,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step611 : meaning (34006014,false) :=
  row_sound (r:=⟨34006014,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step612 : meaning (1492990,false) :=
  row_sound (r:=⟨1492990,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step613 : meaning (141038,false) :=
  row_sound (r:=⟨141038,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step614 : meaning (172798,false) :=
  row_sound (r:=⟨172798,false,[(6,0)]⟩)
    (pushSound (k:=(41662,true)) (emptySound) step46) (by decide +kernel)

theorem step615 : meaning (403198,false) :=
  row_sound (r:=⟨403198,false,[(9,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) RootLocalSteps.step388) (by decide +kernel)

theorem step616 : meaning (173822,false) :=
  row_sound (r:=⟨173822,false,[(17,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step617 : meaning (435966,true) :=
  row_sound (r:=⟨435966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(15,9),(17,10),(18,11)]⟩)
    (pushSound (k:=(173822,false)) (pushSound (k:=(304894,false)) (pushSound (k:=(403198,false)) (pushSound (k:=(427774,false)) (pushSound (k:=(172798,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(140926,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(734,false)) (pushSound (k:=(141038,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step613) FiniteStrategy.ThirteenCert.step208) step58) step451) RootLocalSteps.step378) step614) step431) step615) step194) step616) (by decide +kernel)

theorem step618 : meaning (1484798,false) :=
  row_sound (r:=⟨1484798,false,[(8,0)]⟩)
    (pushSound (k:=(435966,true)) (emptySound) step617) (by decide +kernel)

theorem step619 : meaning (35022846,false) :=
  row_sound (r:=⟨35022846,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step620 : meaning (34793470,false) :=
  row_sound (r:=⟨34793470,false,[(17,0)]⟩)
    (pushSound (k:=(34662398,true)) (emptySound) step485) (by decide +kernel)

theorem step621 : meaning (313342,false) :=
  row_sound (r:=⟨313342,false,[(9,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) FiniteStrategy.ThirteenCert.step566) (by decide +kernel)

theorem step622 : meaning (305150,false) :=
  row_sound (r:=⟨305150,false,[(9,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) RootLocalSteps.step393) (by decide +kernel)

theorem step623 : meaning (33843198,false) :=
  row_sound (r:=⟨33843198,false,[(7,0)]⟩)
    (pushSound (k:=(10110,true)) (emptySound) step127) (by decide +kernel)

theorem step624 : meaning (33875966,true) :=
  row_sound (r:=⟨33875966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(25,13)]⟩)
    (pushSound (k:=(321534,false)) (pushSound (k:=(33613822,false)) (pushSound (k:=(33843198,false)) (pushSound (k:=(305150,false)) (pushSound (k:=(313342,false)) (pushSound (k:=(33874942,false)) (pushSound (k:=(58878,false)) (pushSound (k:=(321278,false)) (pushSound (k:=(42878,false)) (pushSound (k:=(59326,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step457) step469) step137) step238) step310) step458) step621) step622) step623) step475) step551) (by decide +kernel)

theorem step625 : meaning (34007038,false) :=
  row_sound (r:=⟨34007038,false,[(17,0)]⟩)
    (pushSound (k:=(33875966,true)) (emptySound) step624) (by decide +kernel)

theorem step626 : meaning (1501182,false) :=
  row_sound (r:=⟨1501182,false,[(17,0)]⟩)
    (pushSound (k:=(1370110,true)) (emptySound) step552) (by decide +kernel)

theorem step627 : meaning (35055614,true) :=
  row_sound (r:=⟨35055614,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(25,15)]⟩)
    (pushSound (k:=(1501182,false)) (pushSound (k:=(34007038,false)) (pushSound (k:=(34793470,false)) (pushSound (k:=(34924542,false)) (pushSound (k:=(35022846,false)) (pushSound (k:=(1484798,false)) (pushSound (k:=(1492990,false)) (pushSound (k:=(34006014,false)) (pushSound (k:=(189950,false)) (pushSound (k:=(34006782,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(1107902,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step457) step480) step423) step610) step286) step611) step612) step618) step619) step486) step620) step625) step626) (by decide +kernel)

theorem step628 : meaning (2183063550,false) :=
  row_sound (r:=⟨2183063550,false,[(19,0)]⟩)
    (pushSound (k:=(35055614,true)) (emptySound) step627) (by decide +kernel)

theorem step629 : meaning (2516718,false) :=
  row_sound (r:=⟨2516718,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step630 : meaning (2549502,false) :=
  row_sound (r:=⟨2549502,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step631 : meaning (451582,false) :=
  row_sound (r:=⟨451582,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step632 : meaning (3590142,false) :=
  row_sound (r:=⟨3590142,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step634 : meaning (3540990,false) :=
  row_sound (r:=⟨3540990,false,[(10,0)]⟩)
    (pushSound (k:=(394238,true)) (emptySound) step375) (by decide +kernel)

theorem step636 : meaning (295934,false) :=
  row_sound (r:=⟨295934,false,[(9,0)]⟩)
    (pushSound (k:=(33278,true)) (emptySound) FiniteStrategy.ThirteenCert.step743) (by decide +kernel)

theorem step637 : meaning (1406,false) :=
  row_sound (r:=⟨1406,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) FiniteStrategy.ThirteenCert.step557) (by decide +kernel)

theorem step638 : meaning (1534,true) :=
  row_sound (r:=⟨1534,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7)]⟩)
    (pushSound (k:=(510,false)) (pushSound (k:=(1278,false)) (pushSound (k:=(1406,false)) (pushSound (k:=(1470,false)) (pushSound (k:=(478,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step146) FiniteStrategy.ThirteenCert.step556) FiniteStrategy.ThirteenCert.step519) step637) FiniteStrategy.ThirteenCert.step148) FiniteStrategy.ThirteenCert.step579) (by decide +kernel)

theorem step639 : meaning (2361342,false) :=
  row_sound (r:=⟨2361342,false,[(9,0)]⟩)
    (pushSound (k:=(1534,true)) (emptySound) step638) (by decide +kernel)

theorem step640 : meaning (296958,false) :=
  row_sound (r:=⟨296958,false,[(18,0)]⟩)
    (pushSound (k:=(34814,true)) (emptySound) FiniteStrategy.ThirteenCert.step823) (by decide +kernel)

theorem step641 : meaning (2394110,true) :=
  row_sound (r:=⟨2394110,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(18,10),(21,11)]⟩)
    (pushSound (k:=(296958,false)) (pushSound (k:=(2131966,false)) (pushSound (k:=(2361342,false)) (pushSound (k:=(295934,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(296702,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(2131902,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step819) FiniteStrategy.ThirteenCert.step820) step187) FiniteStrategy.ThirteenCert.step564) step636) step639) FiniteStrategy.ThirteenCert.step824) step640) (by decide +kernel)

theorem step642 : meaning (2525182,false) :=
  row_sound (r:=⟨2525182,false,[(17,0)]⟩)
    (pushSound (k:=(2394110,true)) (emptySound) step641) (by decide +kernel)

theorem step643 : meaning (1312766,false) :=
  row_sound (r:=⟨1312766,false,[(9,0)]⟩)
    (pushSound (k:=(1534,true)) (emptySound) step638) (by decide +kernel)

theorem step644 : meaning (1345534,true) :=
  row_sound (r:=⟨1345534,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(18,10),(20,11)]⟩)
    (pushSound (k:=(296958,false)) (pushSound (k:=(1083390,false)) (pushSound (k:=(1312766,false)) (pushSound (k:=(295934,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(296702,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step822) FiniteStrategy.ThirteenCert.step820) step187) FiniteStrategy.ThirteenCert.step564) step636) step643) FiniteStrategy.ThirteenCert.step825) step640) (by decide +kernel)

theorem step645 : meaning (1476606,false) :=
  row_sound (r:=⟨1476606,false,[(17,0)]⟩)
    (pushSound (k:=(1345534,true)) (emptySound) step644) (by decide +kernel)

theorem step646 : meaning (3573758,true) :=
  row_sound (r:=⟨3573758,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(17,10),(18,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1476606,false)) (pushSound (k:=(2525182,false)) (pushSound (k:=(3311614,false)) (pushSound (k:=(3442686,false)) (pushSound (k:=(3540990,false)) (pushSound (k:=(427006,false)) (pushSound (k:=(165374,false)) (pushSound (k:=(427774,false)) (pushSound (k:=(165758,false)) (pushSound (k:=(2131902,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step819) FiniteStrategy.ThirteenCert.step1690) step431) FiniteStrategy.ThirteenCert.step948) step376) step634) step576) FiniteStrategy.ThirteenCert.step953) step642) step645) (by decide +kernel)

theorem step647 : meaning (3581950,false) :=
  row_sound (r:=⟨3581950,false,[(13,0)]⟩)
    (pushSound (k:=(3573758,true)) (emptySound) step646) (by decide +kernel)

theorem step648 : meaning (3565566,false) :=
  row_sound (r:=⟨3565566,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step649 : meaning (3336190,false) :=
  row_sound (r:=⟨3336190,false,[(17,0)]⟩)
    (pushSound (k:=(3205118,true)) (emptySound) step490) (by decide +kernel)

theorem step650 : meaning (2238190,false) :=
  row_sound (r:=⟨2238190,false,[(5,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) FiniteStrategy.ThirteenCert.step18) (by decide +kernel)

theorem step651 : meaning (2140094,false) :=
  row_sound (r:=⟨2140094,false,[(15,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step652 : meaning (2533118,false) :=
  row_sound (r:=⟨2533118,false,[(17,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step653 : meaning (435198,false) :=
  row_sound (r:=⟨435198,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step654 : meaning (2500606,false) :=
  row_sound (r:=⟨2500606,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step655 : meaning (2402302,false) :=
  row_sound (r:=⟨2402302,false,[(9,0)]⟩)
    (pushSound (k:=(42494,true)) (emptySound) RootLocalSteps.step393) (by decide +kernel)

theorem step657 : meaning (2238206,false) :=
  row_sound (r:=⟨2238206,false,[(9,0)]⟩)
    (pushSound (k:=(9470,true)) (emptySound) RootLocalSteps.step388) (by decide +kernel)

theorem step658 : meaning (2270974,true) :=
  row_sound (r:=⟨2270974,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(13,8),(15,9),(17,10),(21,11)]⟩)
    (pushSound (k:=(173822,false)) (pushSound (k:=(2139902,false)) (pushSound (k:=(2238206,false)) (pushSound (k:=(165630,false)) (pushSound (k:=(172798,false)) (pushSound (k:=(42238,false)) (pushSound (k:=(140926,false)) (pushSound (k:=(2139838,false)) (pushSound (k:=(734,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step650) FiniteStrategy.ThirteenCert.step208) step37) step451) RootLocalSteps.step378) step614) FiniteStrategy.ThirteenCert.step178) step657) step193) step616) (by decide +kernel)

theorem step659 : meaning (2271230,false) :=
  row_sound (r:=⟨2271230,false,[(8,0)]⟩)
    (pushSound (k:=(2270974,true)) (emptySound) step658) (by decide +kernel)

theorem step660 : meaning (436222,false) :=
  row_sound (r:=⟨436222,false,[(8,0)]⟩)
    (pushSound (k:=(435966,true)) (emptySound) step617) (by decide +kernel)

theorem step661 : meaning (2533374,true) :=
  row_sound (r:=⟨2533374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(15,10),(17,11),(18,12),(21,13)]⟩)
    (pushSound (k:=(436222,false)) (pushSound (k:=(2271230,false)) (pushSound (k:=(2402302,false)) (pushSound (k:=(2500606,false)) (pushSound (k:=(2525182,false)) (pushSound (k:=(435198,false)) (pushSound (k:=(173566,false)) (pushSound (k:=(2533118,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(271326,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step379) step651) step496) step652) RootLocalSteps.step395) step653) step642) step654) step655) step659) step660) (by decide +kernel)

theorem step662 : meaning (2549758,false) :=
  row_sound (r:=⟨2549758,false,[(14,0)]⟩)
    (pushSound (k:=(2533374,true)) (emptySound) step661) (by decide +kernel)

theorem step663 : meaning (3598334,true) :=
  row_sound (r:=⟨3598334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1501182,false)) (pushSound (k:=(2549758,false)) (pushSound (k:=(3336190,false)) (pushSound (k:=(3467262,false)) (pushSound (k:=(3565566,false)) (pushSound (k:=(3581950,false)) (pushSound (k:=(3590142,false)) (pushSound (k:=(451582,false)) (pushSound (k:=(189950,false)) (pushSound (k:=(2549502,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(3205054,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step457) step82) step423) step630) step286) step631) step632) step647) step648) step491) step649) step662) step626) (by decide +kernel)

theorem step664 : meaning (2151606270,false) :=
  row_sound (r:=⟨2151606270,false,[(19,0)]⟩)
    (pushSound (k:=(3598334,true)) (emptySound) step663) (by decide +kernel)

theorem step665 : meaning (37677054,false) :=
  row_sound (r:=⟨37677054,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step666 : meaning (2185160702,true) :=
  row_sound (r:=⟨2185160702,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(31,18)]⟩)
    (pushSound (k:=(37677054,false)) (pushSound (k:=(2151606270,false)) (pushSound (k:=(2183063550,false)) (pushSound (k:=(36628478,false)) (pushSound (k:=(37152766,false)) (pushSound (k:=(2184898558,false)) (pushSound (k:=(2185029630,false)) (pushSound (k:=(37644286,false)) (pushSound (k:=(2151589886,false)) (pushSound (k:=(2151598078,false)) (pushSound (k:=(34530302,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(36103934,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(36071150,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step600) step422) step92) step423) step601) step425) step602) step603) step604) step605) step606) step524) step607) step608) step628) step664) step665) (by decide +kernel)

theorem step667 : meaning (3258902526,false) :=
  row_sound (r:=⟨3258902526,false,[(30,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step668 : meaning (2722031614,false) :=
  row_sound (r:=⟨2722031614,false,[(29,0)]⟩)
    (pushSound (k:=(2185160702,true)) (emptySound) step666) (by decide +kernel)

theorem step669 : meaning (1648289790,false) :=
  row_sound (r:=⟨1648289790,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step670 : meaning (3795773438,true) :=
  row_sound (r:=⟨3795773438,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(25,17),(29,18),(30,19),(31,20)]⟩)
    (pushSound (k:=(1648289790,false)) (pushSound (k:=(2722031614,false)) (pushSound (k:=(3258902526,false)) (pushSound (k:=(3762219006,false)) (pushSound (k:=(3793676286,false)) (pushSound (k:=(1647241214,false)) (pushSound (k:=(574023678,false)) (pushSound (k:=(2184898558,false)) (pushSound (k:=(3258771454,false)) (pushSound (k:=(574515198,false)) (pushSound (k:=(2688460798,false)) (pushSound (k:=(3225339902,false)) (pushSound (k:=(571401214,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(572974846,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(2184767422,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(572942062,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step9) step422) step92) step423) step424) step425) step426) step439) step449) step456) step493) step524) step525) step526) step562) step599) step667) step668) step669) (by decide +kernel)

theorem step671 : meaning (2202819028990,false) :=
  row_sound (r:=⟨2202819028990,false,[(41,0)]⟩)
    (pushSound (k:=(3795773438,true)) (emptySound) step670) (by decide +kernel)

theorem step674 : meaning (34395134,false) :=
  row_sound (r:=⟨34395134,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) FiniteStrategy.ThirteenCert.step553) (by decide +kernel)

theorem step675 : meaning (12359678,false) :=
  row_sound (r:=⟨12359678,false,[(12,0)]⟩)
    (pushSound (k:=(3966974,true)) (emptySound) step586) (by decide +kernel)

theorem step677 : meaning (1316606,false) :=
  row_sound (r:=⟨1316606,false,[(9,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) FiniteStrategy.ThirteenCert.step158) (by decide +kernel)

theorem step680 : meaning (284414,false) :=
  row_sound (r:=⟨284414,false,[(18,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) FiniteStrategy.ThirteenCert.step170) (by decide +kernel)

theorem step681 : meaning (1332990,true) :=
  row_sound (r:=⟨1332990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(14,9),(18,10),(20,11)]⟩)
    (pushSound (k:=(284414,false)) (pushSound (k:=(1070846,false)) (pushSound (k:=(1316606,false)) (pushSound (k:=(280318,false)) (pushSound (k:=(21246,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(5758,false)) (pushSound (k:=(1726,false)) (pushSound (k:=(21214,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step81) step427) FiniteStrategy.ThirteenCert.step134) FiniteStrategy.ThirteenCert.step166) FiniteStrategy.ThirteenCert.step157) FiniteStrategy.ThirteenCert.step130) FiniteStrategy.ThirteenCert.step141) step200) step677) FiniteStrategy.ThirteenCert.step171) step680) (by decide +kernel)

theorem step682 : meaning (68765374462,false) :=
  row_sound (r:=⟨68765374462,false,[(8,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step714 : meaning (2192889854,false) :=
  row_sound (r:=⟨2192889854,false,[(18,0)]⟩)
    (pushSound (k:=(45144062,true)) (emptySound) FiniteStrategy.ThirteenCert.step642) (by decide +kernel)

theorem step715 : meaning (836606,false) :=
  row_sound (r:=⟨836606,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) FiniteStrategy.ThirteenCert.step553) (by decide +kernel)

theorem step716 : meaning (2902014,false) :=
  row_sound (r:=⟨2902014,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step718 : meaning (2410494,false) :=
  row_sound (r:=⟨2410494,false,[(9,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) FiniteStrategy.ThirteenCert.step566) (by decide +kernel)

theorem step719 : meaning (788478,false) :=
  row_sound (r:=⟨788478,false,[(10,0)]⟩)
    (pushSound (k:=(787454,true)) (emptySound) step367) (by decide +kernel)

theorem step720 : meaning (821246,true) :=
  row_sound (r:=⟨821246,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(18,10),(19,11)]⟩)
    (pushSound (k:=(296958,false)) (pushSound (k:=(559102,false)) (pushSound (k:=(788478,false)) (pushSound (k:=(820222,false)) (pushSound (k:=(558590,false)) (pushSound (k:=(296702,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step575) FiniteStrategy.ThirteenCert.step822) FiniteStrategy.ThirteenCert.step820) step187) FiniteStrategy.ThirteenCert.step653) step369) step719) FiniteStrategy.ThirteenCert.step1252) step640) (by decide +kernel)

theorem step721 : meaning (837630,false) :=
  row_sound (r:=⟨837630,false,[(14,0)]⟩)
    (pushSound (k:=(821246,true)) (emptySound) step720) (by decide +kernel)

theorem step722 : meaning (2934782,true) :=
  row_sound (r:=⟨2934782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(14,9),(15,10),(18,11),(19,12),(21,13)]⟩)
    (pushSound (k:=(837630,false)) (pushSound (k:=(2410494,false)) (pushSound (k:=(2672638,false)) (pushSound (k:=(2902014,false)) (pushSound (k:=(2918398,false)) (pushSound (k:=(836606,false)) (pushSound (k:=(574974,false)) (pushSound (k:=(313086,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(541662,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step708) FiniteStrategy.ThirteenCert.step630) FiniteStrategy.ThirteenCert.step820) step436) FiniteStrategy.ThirteenCert.step567) step715) step582) step716) FiniteStrategy.ThirteenCert.step651) step718) step721) (by decide +kernel)

theorem step723 : meaning (44881918,false) :=
  row_sound (r:=⟨44881918,false,[(12,0)]⟩)
    (pushSound (k:=(2934782,true)) (emptySound) step722) (by decide +kernel)

theorem step748 : meaning (70910793726,false) :=
  row_sound (r:=⟨70910793726,false,[(18,0)]⟩)
    (pushSound (k:=(43571198,true)) (emptySound) FiniteStrategy.ThirteenCert.step692) (by decide +kernel)

theorem step765 : meaning (2185025534,false) :=
  row_sound (r:=⟨2185025534,false,[(18,0)]⟩)
    (pushSound (k:=(37279742,true)) (emptySound) FiniteStrategy.ThirteenCert.step704) (by decide +kernel)

end Sylver.RootExtensions
