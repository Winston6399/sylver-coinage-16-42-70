import RootExtension41
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step10752 : meaning (93632510,true) :=
  row_sound (r:=⟨93632510,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(18,12),(20,13),(23,14),(24,15),(26,16)]⟩)
    (pushSound (k:=(26523646,false)) (pushSound (k:=(76855294,false)) (pushSound (k:=(85243902,false)) (pushSound (k:=(92583934,false)) (pushSound (k:=(93370366,false)) (pushSound (k:=(26490878,false)) (pushSound (k:=(9738238,false)) (pushSound (k:=(1353726,false)) (pushSound (k:=(8696830,false)) (pushSound (k:=(16823806,false)) (pushSound (k:=(76855038,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(42942,false)) (pushSound (k:=(8664030,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step1287) step69) step133) step10664) RootLocalSteps.step424) step1779) step549) step2289) step10747) step10734) step10748) step10749) step10750) step10751) (by decide +kernel)

theorem step10753 : meaning (17273632766,false) :=
  row_sound (r:=⟨17273632766,false,[(17,0)]⟩)
    (pushSound (k:=(93632510,true)) (emptySound) step10752) (by decide +kernel)

theorem step10754 : meaning (70563582,false) :=
  row_sound (r:=⟨70563582,false,[(12,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step10755 : meaning (86292478,false) :=
  row_sound (r:=⟨86292478,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10756 : meaning (3160062,false) :=
  row_sound (r:=⟨3160062,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step10757 : meaning (69253118,false) :=
  row_sound (r:=⟨69253118,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10758 : meaning (3192830,false) :=
  row_sound (r:=⟨3192830,false,[(21,0)]⟩)
    (pushSound (k:=(1095678,true)) (emptySound) step1737) (by decide +kernel)

theorem step10759 : meaning (70301694,true) :=
  row_sound (r:=⟨70301694,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(20,12),(21,13),(26,14)]⟩)
    (pushSound (k:=(3192830,false)) (pushSound (k:=(68204542,false)) (pushSound (k:=(69253118,false)) (pushSound (k:=(3160062,false)) (pushSound (k:=(3184638,false)) (pushSound (k:=(3188734,false)) (pushSound (k:=(46078,false)) (pushSound (k:=(2143742,false)) (pushSound (k:=(3192574,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(13278,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) RootLocalSteps.step86) step651) step133) step225) RootLocalSteps.step474) step1551) step488) FiniteStrategy.ThirteenCert.step700) step10756) step10757) step10737) step10758) (by decide +kernel)

theorem step10760 : meaning (70563838,false) :=
  row_sound (r:=⟨70563838,false,[(18,0)]⟩)
    (pushSound (k:=(70301694,true)) (emptySound) step10759) (by decide +kernel)

theorem step10761 : meaning (19937278,false) :=
  row_sound (r:=⟨19937278,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step10762 : meaning (18921470,false) :=
  row_sound (r:=⟨18921470,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10763 : meaning (19970046,true) :=
  row_sound (r:=⟨19970046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(20,12),(21,13),(24,14)]⟩)
    (pushSound (k:=(3192830,false)) (pushSound (k:=(17872894,false)) (pushSound (k:=(18921470,false)) (pushSound (k:=(19937278,false)) (pushSound (k:=(3184638,false)) (pushSound (k:=(3188734,false)) (pushSound (k:=(46078,false)) (pushSound (k:=(18920958,false)) (pushSound (k:=(3192574,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(13278,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) RootLocalSteps.step86) step651) step133) step225) RootLocalSteps.step482) step1551) step488) FiniteStrategy.ThirteenCert.step700) step10761) step10762) step1738) step10758) (by decide +kernel)

theorem step10764 : meaning (20232190,false) :=
  row_sound (r:=⟨20232190,false,[(18,0)]⟩)
    (pushSound (k:=(19970046,true)) (emptySound) step10763) (by decide +kernel)

theorem step10765 : meaning (87341054,true) :=
  row_sound (r:=⟨87341054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(18,12),(20,13),(21,14),(24,15),(26,16)]⟩)
    (pushSound (k:=(20232190,false)) (pushSound (k:=(70563838,false)) (pushSound (k:=(85243902,false)) (pushSound (k:=(86292478,false)) (pushSound (k:=(87078910,false)) (pushSound (k:=(20199422,false)) (pushSound (k:=(3446782,false)) (pushSound (k:=(3450878,false)) (pushSound (k:=(308222,false)) (pushSound (k:=(18920958,false)) (pushSound (k:=(70563582,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(275422,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step2345) step651) step133) step10754) RootLocalSteps.step482) step2575) step462) step3244) step8429) step10739) step10755) step10749) step10760) step10764) (by decide +kernel)

theorem step10766 : meaning (87472126,false) :=
  row_sound (r:=⟨87472126,false,[(17,0)]⟩)
    (pushSound (k:=(87341054,true)) (emptySound) step10765) (by decide +kernel)

theorem step10767 : meaning (154697906174,false) :=
  row_sound (r:=⟨154697906174,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10768 : meaning (17208621054,false) :=
  row_sound (r:=⟨17208621054,false,[(18,0)]⟩)
    (pushSound (k:=(28489726,true)) (emptySound) step1745) (by decide +kernel)

theorem step10769 : meaning (11966462,false) :=
  row_sound (r:=⟨11966462,false,[(9,0)]⟩)
    (pushSound (k:=(2266622,true)) (emptySound) FiniteStrategy.ThirteenCert.step1673) (by decide +kernel)

theorem step10770 : meaning (95729662,false) :=
  row_sound (r:=⟨95729662,false,[(18,0)]⟩)
    (pushSound (k:=(95467518,true)) (emptySound) step10744) (by decide +kernel)

theorem step10771 : meaning (93763582,false) :=
  row_sound (r:=⟨93763582,false,[(17,0)]⟩)
    (pushSound (k:=(93632510,true)) (emptySound) step10752) (by decide +kernel)

theorem step10772 : meaning (79083518,false) :=
  row_sound (r:=⟨79083518,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10773 : meaning (28751870,false) :=
  row_sound (r:=⟨28751870,false,[(18,0)]⟩)
    (pushSound (k:=(28489726,true)) (emptySound) step1745) (by decide +kernel)

theorem step10774 : meaning (95860734,true) :=
  row_sound (r:=⟨95860734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(26,18)]⟩)
    (pushSound (k:=(28751870,false)) (pushSound (k:=(79083518,false)) (pushSound (k:=(87472126,false)) (pushSound (k:=(93763582,false)) (pushSound (k:=(94812158,false)) (pushSound (k:=(95598590,false)) (pushSound (k:=(95729662,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(11966462,false)) (pushSound (k:=(3581950,false)) (pushSound (k:=(8827902,false)) (pushSound (k:=(86160894,false)) (pushSound (k:=(79083262,false)) (pushSound (k:=(18003838,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step651) step1726) step10689) step10577) step409) step647) step10769) step1220) step10770) step10746) step10475) step10771) step10766) step10772) step10773) (by decide +kernel)

theorem step10775 : meaning (137534814206,false) :=
  row_sound (r:=⟨137534814206,false,[(37,0)]⟩)
    (pushSound (k:=(95860734,true)) (emptySound) step10774) (by decide +kernel)

theorem step10776 : meaning (17275729918,false) :=
  row_sound (r:=⟨17275729918,false,[(34,0)]⟩)
    (pushSound (k:=(95860734,true)) (emptySound) step10774) (by decide +kernel)

theorem step10777 : meaning (154714683390,true) :=
  row_sound (r:=⟨154714683390,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(26,18),(34,19),(37,20)]⟩)
    (pushSound (k:=(17275729918,false)) (pushSound (k:=(137534814206,false)) (pushSound (k:=(17208621054,false)) (pushSound (k:=(154697906174,false)) (pushSound (k:=(87472126,false)) (pushSound (k:=(17273632766,false)) (pushSound (k:=(137533765630,false)) (pushSound (k:=(95598590,false)) (pushSound (k:=(137534683134,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(17191835646,false)) (pushSound (k:=(3581950,false)) (pushSound (k:=(8827902,false)) (pushSound (k:=(86160894,false)) (pushSound (k:=(17258952446,false)) (pushSound (k:=(18003838,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step651) step1726) step10707) step10577) step409) step647) step10730) step1220) step10745) step10746) step10459) step10753) step10766) step10767) step10768) step10775) step10776) (by decide +kernel)

theorem step10778 : meaning (156862167038,false) :=
  row_sound (r:=⟨156862167038,false,[(31,0)]⟩)
    (pushSound (k:=(154714683390,true)) (emptySound) step10777) (by decide +kernel)

theorem step10779 : meaning (137534289918,false) :=
  row_sound (r:=⟨137534289918,false,[(13,0)]⟩)
    (pushSound (k:=(11442174,true)) (emptySound) step1812) (by decide +kernel)

theorem step10780 : meaning (19421640702,false) :=
  row_sound (r:=⟨19421640702,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10781 : meaning (2235480062,false) :=
  row_sound (r:=⟨2235480062,false,[(10,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step10782 : meaning (78952190,false) :=
  row_sound (r:=⟨78952190,false,[(12,0)]⟩)
    (pushSound (k:=(2402046,true)) (emptySound) step195) (by decide +kernel)

theorem step10783 : meaning (566270,false) :=
  row_sound (r:=⟨566270,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step10784 : meaning (1615870,false) :=
  row_sound (r:=⟨1615870,false,[(8,0)]⟩)
    (pushSound (k:=(42750,true)) (emptySound) step192) (by decide +kernel)

theorem step10785 : meaning (3713022,true) :=
  row_sound (r:=⟨3713022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(15,10),(19,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1615870,false)) (pushSound (k:=(2664446,false)) (pushSound (k:=(3188734,false)) (pushSound (k:=(3680254,false)) (pushSound (k:=(3704830,false)) (pushSound (k:=(566270,false)) (pushSound (k:=(566782,false)) (pushSound (k:=(2139902,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(9182,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step1604) step71) step120) step193) RootLocalSteps.step394) step10783) FiniteStrategy.ThirteenCert.step827) step5369) step488) step1616) step10784) (by decide +kernel)

theorem step10786 : meaning (137518168062,false) :=
  row_sound (r:=⟨137518168062,false,[(12,0)]⟩)
    (pushSound (k:=(3713022,true)) (emptySound) step10785) (by decide +kernel)

theorem step10787 : meaning (77903870,false) :=
  row_sound (r:=⟨77903870,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10788 : meaning (11548670,false) :=
  row_sound (r:=⟨11548670,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step10789 : meaning (11581438,true) :=
  row_sound (r:=⟨11581438,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(20,12),(21,13),(23,14)]⟩)
    (pushSound (k:=(3192830,false)) (pushSound (k:=(9484286,false)) (pushSound (k:=(10532862,false)) (pushSound (k:=(11548670,false)) (pushSound (k:=(11573246,false)) (pushSound (k:=(3188734,false)) (pushSound (k:=(8434686,false)) (pushSound (k:=(2143742,false)) (pushSound (k:=(11581182,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(13278,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) RootLocalSteps.step86) step651) step133) step10731) RootLocalSteps.step474) step1558) step488) FiniteStrategy.ThirteenCert.step611) step10788) step1603) step1739) step10758) (by decide +kernel)

theorem step10790 : meaning (11843582,false) :=
  row_sound (r:=⟨11843582,false,[(18,0)]⟩)
    (pushSound (k:=(11581438,true)) (emptySound) step10789) (by decide +kernel)

theorem step10791 : meaning (78952446,true) :=
  row_sound (r:=⟨78952446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(18,12),(20,13),(21,14),(23,15),(26,16)]⟩)
    (pushSound (k:=(11843582,false)) (pushSound (k:=(70563838,false)) (pushSound (k:=(76855294,false)) (pushSound (k:=(77903870,false)) (pushSound (k:=(78690302,false)) (pushSound (k:=(11810814,false)) (pushSound (k:=(11835390,false)) (pushSound (k:=(3450878,false)) (pushSound (k:=(8696830,false)) (pushSound (k:=(2143742,false)) (pushSound (k:=(78952190,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(8664030,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step1287) step651) step133) step10782) RootLocalSteps.step474) step1779) step462) step2515) step5476) step10743) step10787) step10750) step10760) step10790) (by decide +kernel)

theorem step10792 : meaning (137517905918,false) :=
  row_sound (r:=⟨137517905918,false,[(37,0)]⟩)
    (pushSound (k:=(78952446,true)) (emptySound) step10791) (by decide +kernel)

theorem step10793 : meaning (77379582,false) :=
  row_sound (r:=⟨77379582,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10794 : meaning (71088126,false) :=
  row_sound (r:=⟨71088126,false,[(20,0)]⟩)
    (pushSound (k:=(70039550,true)) (emptySound) step10621) (by decide +kernel)

theorem step10795 : meaning (79476734,false) :=
  row_sound (r:=⟨79476734,false,[(19,0)]⟩)
    (pushSound (k:=(78952446,true)) (emptySound) step10791) (by decide +kernel)

theorem step10796 : meaning (137518430206,true) :=
  row_sound (r:=⟨137518430206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(18,12),(19,13),(20,14),(21,15),(23,16),(26,17),(37,18)]⟩)
    (pushSound (k:=(79476734,false)) (pushSound (k:=(12367870,false)) (pushSound (k:=(71088126,false)) (pushSound (k:=(77379582,false)) (pushSound (k:=(78428158,false)) (pushSound (k:=(137517905918,false)) (pushSound (k:=(137518168062,false)) (pushSound (k:=(12335102,false)) (pushSound (k:=(12359678,false)) (pushSound (k:=(3975166,false)) (pushSound (k:=(9221118,false)) (pushSound (k:=(2668030,false)) (pushSound (k:=(78952190,false)) (pushSound (k:=(68728702,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(8664030,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step1287) step71) step10298) step10782) RootLocalSteps.step518) step3066) step588) step675) step1198) step10786) step10792) step10623) step10793) step10794) step2615) step10795) (by decide +kernel)

theorem step10797 : meaning (156845914110,false) :=
  row_sound (r:=⟨156845914110,false,[(17,0)]⟩)
    (pushSound (k:=(137518430206,true)) (emptySound) step10796) (by decide +kernel)

theorem step10798 : meaning (19356628990,false) :=
  row_sound (r:=⟨19356628990,false,[(18,0)]⟩)
    (pushSound (k:=(2176497662,true)) (emptySound) step1751) (by decide +kernel)

theorem step10799 : meaning (154715207678,false) :=
  row_sound (r:=⟨154715207678,false,[(7,0)]⟩)
    (pushSound (k:=(85636990,true)) (emptySound) step10301) (by decide +kernel)

theorem step10800 : meaning (2243082238,false) :=
  row_sound (r:=⟨2243082238,false,[(17,0)]⟩)
    (pushSound (k:=(95467518,true)) (emptySound) step10744) (by decide +kernel)

theorem step10801 : meaning (2241247230,false) :=
  row_sound (r:=⟨2241247230,false,[(17,0)]⟩)
    (pushSound (k:=(93632510,true)) (emptySound) step10752) (by decide +kernel)

theorem step10802 : meaning (2234955774,false) :=
  row_sound (r:=⟨2234955774,false,[(17,0)]⟩)
    (pushSound (k:=(87341054,true)) (emptySound) step10765) (by decide +kernel)

theorem step10803 : meaning (139665520638,false) :=
  row_sound (r:=⟨139665520638,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10804 : meaning (27572222,false) :=
  row_sound (r:=⟨27572222,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10805 : meaning (28620798,true) :=
  row_sound (r:=⟨28620798,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(18,12),(20,13),(21,14),(23,15),(24,16)]⟩)
    (pushSound (k:=(11843582,false)) (pushSound (k:=(20232190,false)) (pushSound (k:=(26523646,false)) (pushSound (k:=(27572222,false)) (pushSound (k:=(28358654,false)) (pushSound (k:=(28588030,false)) (pushSound (k:=(11835390,false)) (pushSound (k:=(3450878,false)) (pushSound (k:=(8696830,false)) (pushSound (k:=(18920958,false)) (pushSound (k:=(11843326,false)) (pushSound (k:=(1095550,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(8664030,false)) (pushSound (k:=(9966,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step178) step1287) step651) step133) step256) RootLocalSteps.step482) step1779) step462) step2515) step5551) step1741) step10804) step10751) step10764) step10790) (by decide +kernel)

theorem step10806 : meaning (2176235518,false) :=
  row_sound (r:=⟨2176235518,false,[(17,0)]⟩)
    (pushSound (k:=(28620798,true)) (emptySound) step10805) (by decide +kernel)

theorem step10807 : meaning (2243344382,false) :=
  row_sound (r:=⟨2243344382,false,[(31,0)]⟩)
    (pushSound (k:=(95860734,true)) (emptySound) step10774) (by decide +kernel)

theorem step10808 : meaning (139682297854,true) :=
  row_sound (r:=⟨139682297854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(26,18),(31,19),(37,20)]⟩)
    (pushSound (k:=(2243344382,false)) (pushSound (k:=(137534814206,false)) (pushSound (k:=(2176235518,false)) (pushSound (k:=(139665520638,false)) (pushSound (k:=(2234955774,false)) (pushSound (k:=(2241247230,false)) (pushSound (k:=(137533765630,false)) (pushSound (k:=(2243082238,false)) (pushSound (k:=(137534683134,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(2159450110,false)) (pushSound (k:=(3581950,false)) (pushSound (k:=(8827902,false)) (pushSound (k:=(86160894,false)) (pushSound (k:=(2226566910,false)) (pushSound (k:=(2165487486,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step651) step3175) step10684) step10577) step409) step647) step2554) step1220) step10745) step10800) step10459) step10801) step10802) step10803) step10806) step10775) step10807) (by decide +kernel)

theorem step10809 : meaning (139682822142,false) :=
  row_sound (r:=⟨139682822142,false,[(19,0)]⟩)
    (pushSound (k:=(139682297854,true)) (emptySound) step10808) (by decide +kernel)

theorem step10810 : meaning (19421116414,false) :=
  row_sound (r:=⟨19421116414,false,[(17,0)]⟩)
    (pushSound (k:=(93632510,true)) (emptySound) step10752) (by decide +kernel)

theorem step10811 : meaning (19406436350,false) :=
  row_sound (r:=⟨19406436350,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10812 : meaning (19356104702,false) :=
  row_sound (r:=⟨19356104702,false,[(17,0)]⟩)
    (pushSound (k:=(28620798,true)) (emptySound) step10805) (by decide +kernel)

theorem step10813 : meaning (19423213566,true) :=
  row_sound (r:=⟨19423213566,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(20,14),(21,15),(23,16),(24,17),(26,18),(31,19),(34,20)]⟩)
    (pushSound (k:=(2243344382,false)) (pushSound (k:=(17275729918,false)) (pushSound (k:=(19356104702,false)) (pushSound (k:=(19406436350,false)) (pushSound (k:=(2234955774,false)) (pushSound (k:=(19421116414,false)) (pushSound (k:=(94812158,false)) (pushSound (k:=(2243082238,false)) (pushSound (k:=(95729662,false)) (pushSound (k:=(28719102,false)) (pushSound (k:=(19339319294,false)) (pushSound (k:=(3581950,false)) (pushSound (k:=(8827902,false)) (pushSound (k:=(86160894,false)) (pushSound (k:=(19406436094,false)) (pushSound (k:=(2165487486,false)) (pushSound (k:=(2140094,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step651) step3175) step10662) step10577) step409) step647) step2507) step1220) step10770) step10800) step10475) step10810) step10802) step10811) step10812) step10776) step10807) (by decide +kernel)

theorem step10814 : meaning (19423737854,false) :=
  row_sound (r:=⟨19423737854,false,[(19,0)]⟩)
    (pushSound (k:=(19423213566,true)) (emptySound) step10813) (by decide +kernel)

theorem step10815 : meaning (156862691326,true) :=
  row_sound (r:=⟨156862691326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(18,13),(19,14),(20,15),(21,16),(23,17),(24,18),(26,19),(31,20),(34,21),(37,22)]⟩)
    (pushSound (k:=(19423737854,false)) (pushSound (k:=(139682822142,false)) (pushSound (k:=(154715207678,false)) (pushSound (k:=(19356628990,false)) (pushSound (k:=(156845914110,false)) (pushSound (k:=(2235480062,false)) (pushSound (k:=(19421640702,false)) (pushSound (k:=(137534289918,false)) (pushSound (k:=(156862167038,false)) (pushSound (k:=(139682559998,false)) (pushSound (k:=(137535207422,false)) (pushSound (k:=(17209112574,false)) (pushSound (k:=(19339843582,false)) (pushSound (k:=(2151589886,false)) (pushSound (k:=(9352190,false)) (pushSound (k:=(86685182,false)) (pushSound (k:=(19406436094,false)) (pushSound (k:=(2233120638,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(8795102,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step349) step71) step10302) step10662) RootLocalSteps.step553) step419) step604) step2485) step2801) step10728) step10729) step10778) step10779) step10780) step10781) step10797) step10798) step10799) step10809) step10814) (by decide +kernel)

theorem step10816 : meaning (191222429694,false) :=
  row_sound (r:=⟨191222429694,false,[(35,0)]⟩)
    (pushSound (k:=(156862691326,true)) (emptySound) step10815) (by decide +kernel)

theorem step10817 : meaning (1126570252990462,false) :=
  row_sound (r:=⟨1126570252990462,false,[(19,0)]⟩)
    (pushSound (k:=(618806015998,true)) (emptySound) step1346) (by decide +kernel)

theorem step10818 : meaning (9152578658826238,false) :=
  row_sound (r:=⟨9152578658826238,false,[(13,0)]⟩)
    (pushSound (k:=(70912890878,true)) (emptySound) step787) (by decide +kernel)

theorem step10819 : meaning (688632034814,false) :=
  row_sound (r:=⟨688632034814,false,[(28,0)]⟩)
    (pushSound (k:=(1168831998,true)) (emptySound) step10421) (by decide +kernel)

theorem step10820 : meaning (2218321918,false) :=
  row_sound (r:=⟨2218321918,false,[(14,0)]⟩)
    (pushSound (k:=(3713022,true)) (emptySound) step10785) (by decide +kernel)

theorem step10821 : meaning (70445054,false) :=
  row_sound (r:=⟨70445054,false,[(13,0)]⟩)
    (pushSound (k:=(3327998,true)) (emptySound) FiniteStrategy.ThirteenCert.step1935) (by decide +kernel)

theorem step10822 : meaning (69920766,false) :=
  row_sound (r:=⟨69920766,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step10823 : meaning (68741054,false) :=
  row_sound (r:=⟨68741054,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10824 : meaning (1730558,false) :=
  row_sound (r:=⟨1730558,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step10825 : meaning (68741118,false) :=
  row_sound (r:=⟨68741118,false,[(19,0)]⟩)
    (pushSound (k:=(68216830,true)) (emptySound) step10388) (by decide +kernel)

theorem step10826 : meaning (68347902,false) :=
  row_sound (r:=⟨68347902,false,[(17,0)]⟩)
    (pushSound (k:=(68216830,true)) (emptySound) step10388) (by decide +kernel)

theorem step10827 : meaning (68872190,true) :=
  row_sound (r:=⟨68872190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(20,14),(26,15)]⟩)
    (pushSound (k:=(1763326,false)) (pushSound (k:=(67823614,false)) (pushSound (k:=(68347902,false)) (pushSound (k:=(68741118,false)) (pushSound (k:=(1730558,false)) (pushSound (k:=(1746942,false)) (pushSound (k:=(1755134,false)) (pushSound (k:=(713726,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(190206,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(68741054,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step495) step10823) step423) step1532) step10348) step1695) FiniteStrategy.ThirteenCert.step2532) step2130) step10824) step10825) step10826) step10432) step2069) (by decide +kernel)

theorem step10828 : meaning (2216355838,false) :=
  row_sound (r:=⟨2216355838,false,[(31,0)]⟩)
    (pushSound (k:=(68872190,true)) (emptySound) step10827) (by decide +kernel)

theorem step10829 : meaning (70969342,false) :=
  row_sound (r:=⟨70969342,false,[(21,0)]⟩)
    (pushSound (k:=(68872190,true)) (emptySound) step10827) (by decide +kernel)

theorem step10830 : meaning (2218452990,true) :=
  row_sound (r:=⟨2218452990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(20,14),(21,15),(26,16),(31,17)]⟩)
    (pushSound (k:=(70969342,false)) (pushSound (k:=(2151344126,false)) (pushSound (k:=(2216355838,false)) (pushSound (k:=(69920766,false)) (pushSound (k:=(70445054,false)) (pushSound (k:=(2218321918,false)) (pushSound (k:=(3827710,false)) (pushSound (k:=(2151327742,false)) (pushSound (k:=(3852286,false)) (pushSound (k:=(713726,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(2287358,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(70838206,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) step495) step10293) step423) step1540) step10348) step1695) FiniteStrategy.ThirteenCert.step572) step1721) step2588) step10820) step10821) step10822) step10828) step2590) step10829) (by decide +kernel)

theorem step10831 : meaning (139690960894,false) :=
  row_sound (r:=⟨139690960894,false,[(25,0)]⟩)
    (pushSound (k:=(2218452990,true)) (emptySound) step10830) (by decide +kernel)

theorem step10832 : meaning (4538836252670,false) :=
  row_sound (r:=⟨4538836252670,false,[(10,0)]⟩)
    (pushSound (k:=(59307006,true)) (emptySound) step1564) (by decide +kernel)

theorem step10833 : meaning (4950347413502,false) :=
  row_sound (r:=⟨4950347413502,false,[(10,0)]⟩)
    (pushSound (k:=(58913790,true)) (emptySound) step3149) (by decide +kernel)

theorem step10834 : meaning (688665589758,false) :=
  row_sound (r:=⟨688665589758,false,[(8,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step10835 : meaning (84588030,false) :=
  row_sound (r:=⟨84588030,false,[(8,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step10836 : meaning (92468734,false) :=
  row_sound (r:=⟨92468734,false,[(17,0)]⟩)
    (pushSound (k:=(25228798,true)) (emptySound) step321) (by decide +kernel)

theorem step10837 : meaning (353039870,false) :=
  row_sound (r:=⟨353039870,false,[(17,0)]⟩)
    (pushSound (k:=(17364478,true)) (emptySound) step1667) (by decide +kernel)

theorem step10838 : meaning (361428478,true) :=
  row_sound (r:=⟨361428478,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(23,14),(24,15),(26,16),(28,17)]⟩)
    (pushSound (k:=(92993022,false)) (pushSound (k:=(294319614,false)) (pushSound (k:=(344651262,false)) (pushSound (k:=(353039870,false)) (pushSound (k:=(92468734,false)) (pushSound (k:=(25753086,false)) (pushSound (k:=(277509630,false)) (pushSound (k:=(84588030,false)) (pushSound (k:=(277534206,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(25358846,false)) (pushSound (k:=(8451326,false)) (pushSound (k:=(84587902,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) step10297) step237) RootLocalSteps.step166) step10348) FiniteStrategy.ThirteenCert.step3052) step10835) step1635) step1710) step10836) step10837) step10351) step1827) step10418) (by decide +kernel)

theorem step10839 : meaning (3617257470,false) :=
  row_sound (r:=⟨3617257470,false,[(9,0)]⟩)
    (pushSound (k:=(361428478,true)) (emptySound) step10838) (by decide +kernel)

theorem step10840 : meaning (4539096430590,false) :=
  row_sound (r:=⟨4539096430590,false,[(10,0)]⟩)
    (pushSound (k:=(51049470,true)) (emptySound) step2127) (by decide +kernel)

theorem step10841 : meaning (690797344766,false) :=
  row_sound (r:=⟨690797344766,false,[(10,0)]⟩)
    (pushSound (k:=(42660862,true)) (emptySound) step1693) (by decide +kernel)

theorem step10842 : meaning (5088827078654,false) :=
  row_sound (r:=⟨5088827078654,false,[(10,0)]⟩)
    (pushSound (k:=(25883646,true)) (emptySound) step1700) (by decide +kernel)

theorem step10843 : meaning (4538836383742,false) :=
  row_sound (r:=⟨4538836383742,false,[(9,0)]⟩)
    (pushSound (k:=(1168831998,true)) (emptySound) step10421) (by decide +kernel)

theorem step10844 : meaning (5087786891262,false) :=
  row_sound (r:=⟨5087786891262,false,[(13,0)]⟩)
    (pushSound (k:=(314234878,true)) (emptySound) FiniteStrategy.ThirteenCert.step728) (by decide +kernel)

theorem step10845 : meaning (688666638334,false) :=
  row_sound (r:=⟨688666638334,false,[(7,0)]⟩)
    (pushSound (k:=(85636990,true)) (emptySound) step10301) (by decide +kernel)

theorem step10846 : meaning (4951421679614,false) :=
  row_sound (r:=⟨4951421679614,false,[(6,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10847 : meaning (138876220926,false) :=
  row_sound (r:=⟨138876220926,false,[(21,0)]⟩)
    (pushSound (k:=(361428478,true)) (emptySound) step10838) (by decide +kernel)

theorem step10848 : meaning (140789741566,false) :=
  row_sound (r:=⟨140789741566,false,[(10,0)]⟩)
    (pushSound (k:=(59307006,true)) (emptySound) step1564) (by decide +kernel)

theorem step10849 : meaning (2545088510,false) :=
  row_sound (r:=⟨2545088510,false,[(10,0)]⟩)
    (pushSound (k:=(58913790,true)) (emptySound) step3149) (by decide +kernel)

theorem step10850 : meaning (138909775870,false) :=
  row_sound (r:=⟨138909775870,false,[(8,0)]⟩)
    (pushSound (k:=(44234494,true)) (emptySound) step1546) (by decide +kernel)

theorem step10851 : meaning (141049919486,false) :=
  row_sound (r:=⟨141049919486,false,[(10,0)]⟩)
    (pushSound (k:=(51049470,true)) (emptySound) step2127) (by decide +kernel)

theorem step10852 : meaning (141041530878,false) :=
  row_sound (r:=⟨141041530878,false,[(10,0)]⟩)
    (pushSound (k:=(42660862,true)) (emptySound) step1693) (by decide +kernel)

theorem step10853 : meaning (141024753662,false) :=
  row_sound (r:=⟨141024753662,false,[(10,0)]⟩)
    (pushSound (k:=(25883646,true)) (emptySound) step1700) (by decide +kernel)

theorem step10854 : meaning (140789872638,false) :=
  row_sound (r:=⟨140789872638,false,[(9,0)]⟩)
    (pushSound (k:=(1168831998,true)) (emptySound) step10421) (by decide +kernel)

theorem step10855 : meaning (139984566270,false) :=
  row_sound (r:=⟨139984566270,false,[(13,0)]⟩)
    (pushSound (k:=(314234878,true)) (emptySound) FiniteStrategy.ThirteenCert.step728) (by decide +kernel)

theorem step10856 : meaning (138910824446,false) :=
  row_sound (r:=⟨138910824446,false,[(7,0)]⟩)
    (pushSound (k:=(85636990,true)) (emptySound) step10301) (by decide +kernel)

theorem step10857 : meaning (3619354622,false) :=
  row_sound (r:=⟨3619354622,false,[(6,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10858 : meaning (141058308094,true) :=
  row_sound (r:=⟨141058308094,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(26,20),(28,21),(30,22),(31,23),(37,24)]⟩)
    (pushSound (k:=(3619354622,false)) (pushSound (k:=(138910824446,false)) (pushSound (k:=(139984566270,false)) (pushSound (k:=(140789872638,false)) (pushSound (k:=(3552245758,false)) (pushSound (k:=(141024753662,false)) (pushSound (k:=(141041530878,false)) (pushSound (k:=(141049919486,false)) (pushSound (k:=(3617257470,false)) (pushSound (k:=(138909775870,false)) (pushSound (k:=(2545088510,false)) (pushSound (k:=(140789741566,false)) (pushSound (k:=(330987518,false)) (pushSound (k:=(139682559998,false)) (pushSound (k:=(1387976702,false)) (pushSound (k:=(139690960894,false)) (pushSound (k:=(59438078,false)) (pushSound (k:=(138876220926,false)) (pushSound (k:=(2461202174,false)) (pushSound (k:=(2233120638,false)) (pushSound (k:=(139690829758,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step61) step10296) step10302) step1547) step10847) step1790) step10831) FiniteStrategy.ThirteenCert.step3251) step10729) step1351) step10848) step10849) step10850) step10839) step10851) step10852) step10853) step1766) step10854) step10855) step10856) step10857) (by decide +kernel)

theorem step10859 : meaning (4539104819198,false) :=
  row_sound (r:=⟨4539104819198,false,[(42,0)]⟩)
    (pushSound (k:=(141058308094,true)) (emptySound) step10858) (by decide +kernel)

theorem step10860 : meaning (690814121982,false) :=
  row_sound (r:=⟨690814121982,false,[(39,0)]⟩)
    (pushSound (k:=(141058308094,true)) (emptySound) step10858) (by decide +kernel)

theorem step10861 : meaning (5088860633086,true) :=
  row_sound (r:=⟨5088860633086,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(23,17),(24,18),(25,19),(26,20),(28,21),(30,22),(31,23),(37,24),(39,25),(42,26)]⟩)
    (pushSound (k:=(690814121982,false)) (pushSound (k:=(4539104819198,false)) (pushSound (k:=(4951421679614,false)) (pushSound (k:=(688666638334,false)) (pushSound (k:=(5087786891262,false)) (pushSound (k:=(4538836383742,false)) (pushSound (k:=(553308059646,false)) (pushSound (k:=(5088827078654,false)) (pushSound (k:=(690797344766,false)) (pushSound (k:=(4539096430590,false)) (pushSound (k:=(3617257470,false)) (pushSound (k:=(688665589758,false)) (pushSound (k:=(4950347413502,false)) (pushSound (k:=(4538836252670,false)) (pushSound (k:=(550086801406,false)) (pushSound (k:=(139682559998,false)) (pushSound (k:=(1387976702,false)) (pushSound (k:=(139690960894,false)) (pushSound (k:=(59438078,false)) (pushSound (k:=(688632034814,false)) (pushSound (k:=(552217016062,false)) (pushSound (k:=(2233120638,false)) (pushSound (k:=(139690829758,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step61) step10296) step10302) step3406) step10819) step1790) step10831) FiniteStrategy.ThirteenCert.step3251) step10729) step2802) step10832) step10833) step10834) step10839) step10840) step10841) step10842) step10411) step10843) step10844) step10845) step10846) step10859) step10860) (by decide +kernel)

theorem step10862 : meaning (9012322475112446,false) :=
  row_sound (r:=⟨9012322475112446,false,[(35,0)]⟩)
    (pushSound (k:=(5088860633086,true)) (emptySound) step10861) (by decide +kernel)

theorem step10863 : meaning (10279010335913982,false) :=
  row_sound (r:=⟨10279010335913982,false,[(15,0)]⟩)
    (pushSound (k:=(618806015998,true)) (emptySound) step1346) (by decide +kernel)

theorem step10864 : meaning (1126640112302078,false) :=
  row_sound (r:=⟨1126640112302078,false,[(12,0)]⟩)
    (pushSound (k:=(138616432638,true)) (emptySound) step10443) (by decide +kernel)

theorem step10865 : meaning (141411120773118,false) :=
  row_sound (r:=⟨141411120773118,false,[(13,0)]⟩)
    (pushSound (k:=(72253102078,true)) (emptySound) step2335) (by decide +kernel)

theorem step10866 : meaning (138867832318,false) :=
  row_sound (r:=⟨138867832318,false,[(26,0)]⟩)
    (pushSound (k:=(1361769982,true)) (emptySound) step1683) (by decide +kernel)

theorem step10867 : meaning (3527333886,false) :=
  row_sound (r:=⟨3527333886,false,[(19,0)]⟩)
    (pushSound (k:=(2453067774,true)) (emptySound) step3250) (by decide +kernel)

theorem step10868 : meaning (69042337790,false) :=
  row_sound (r:=⟨69042337790,false,[(10,0)]⟩)
    (pushSound (k:=(286159870,true)) (emptySound) step1390) (by decide +kernel)

theorem step10869 : meaning (9152544290699262,false) :=
  row_sound (r:=⟨9152544290699262,false,[(10,0)]⟩)
    (pushSound (k:=(51180542,true)) (emptySound) step2017) (by decide +kernel)

theorem step10870 : meaning (140946183747582,false) :=
  row_sound (r:=⟨140946183747582,false,[(13,0)]⟩)
    (pushSound (k:=(2453067774,true)) (emptySound) step3250) (by decide +kernel)

theorem step10871 : meaning (138901649406,false) :=
  row_sound (r:=⟨138901649406,false,[(12,0)]⟩)
    (pushSound (k:=(138616432638,true)) (emptySound) step10443) (by decide +kernel)

theorem step10872 : meaning (3323783166,false) :=
  row_sound (r:=⟨3323783166,false,[(19,0)]⟩)
    (pushSound (k:=(102033406,true)) (emptySound) step10390) (by decide +kernel)

theorem step10873 : meaning (2249910270,false) :=
  row_sound (r:=⟨2249910270,false,[(20,0)]⟩)
    (pushSound (k:=(101378046,true)) (emptySound) step10433) (by decide +kernel)

theorem step10874 : meaning (68610046,true) :=
  row_sound (r:=⟨68610046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(26,15)]⟩)
    (pushSound (k:=(1501182,false)) (pushSound (k:=(67561470,false)) (pushSound (k:=(68347902,false)) (pushSound (k:=(68478974,false)) (pushSound (k:=(1468414,false)) (pushSound (k:=(1484798,false)) (pushSound (k:=(1492990,false)) (pushSound (k:=(451582,false)) (pushSound (k:=(67298814,false)) (pushSound (k:=(67561214,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(68216766,false)) (pushSound (k:=(287710,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step457) step10386) step423) step10315) step10371) step631) step612) step618) step1140) step10389) step10826) step10463) step626) (by decide +kernel)

theorem step10875 : meaning (3290359806,false) :=
  row_sound (r:=⟨3290359806,false,[(19,0)]⟩)
    (pushSound (k:=(68610046,true)) (emptySound) step10874) (by decide +kernel)

theorem step10876 : meaning (102295486,false) :=
  row_sound (r:=⟨102295486,false,[(14,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10877 : meaning (102557694,false) :=
  row_sound (r:=⟨102557694,false,[(19,0)]⟩)
    (pushSound (k:=(102033406,true)) (emptySound) step10390) (by decide +kernel)

theorem step10878 : meaning (102426622,false) :=
  row_sound (r:=⟨102426622,false,[(20,0)]⟩)
    (pushSound (k:=(101378046,true)) (emptySound) step10433) (by decide +kernel)

theorem step10879 : meaning (69134334,false) :=
  row_sound (r:=⟨69134334,false,[(18,0)]⟩)
    (pushSound (k:=(68872190,true)) (emptySound) step10827) (by decide +kernel)

theorem step10880 : meaning (102688766,true) :=
  row_sound (r:=⟨102688766,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(25,16),(26,17)]⟩)
    (pushSound (k:=(35579902,false)) (pushSound (k:=(69134334,false)) (pushSound (k:=(101640190,false)) (pushSound (k:=(102164478,false)) (pushSound (k:=(102426622,false)) (pushSound (k:=(102557694,false)) (pushSound (k:=(35547134,false)) (pushSound (k:=(2009086,false)) (pushSound (k:=(2017278,false)) (pushSound (k:=(34530302,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(101115646,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(102295486,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step422) step10876) step423) step10327) step10348) step602) step2067) step2068) step2395) step10877) step10878) step10396) step10438) step10879) step2203) (by decide +kernel)

theorem step10881 : meaning (2250172414,false) :=
  row_sound (r:=⟨2250172414,false,[(31,0)]⟩)
    (pushSound (k:=(102688766,true)) (emptySound) step10880) (by decide +kernel)

theorem step10882 : meaning (1176430590,false) :=
  row_sound (r:=⟨1176430590,false,[(30,0)]⟩)
    (pushSound (k:=(102688766,true)) (emptySound) step10880) (by decide +kernel)

theorem step10883 : meaning (3323914238,true) :=
  row_sound (r:=⟨3323914238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(25,16),(26,17),(30,18),(31,19)]⟩)
    (pushSound (k:=(1176430590,false)) (pushSound (k:=(2250172414,false)) (pushSound (k:=(3256805374,false)) (pushSound (k:=(3290359806,false)) (pushSound (k:=(1175382014,false)) (pushSound (k:=(102164478,false)) (pushSound (k:=(2249910270,false)) (pushSound (k:=(3323783166,false)) (pushSound (k:=(35547134,false)) (pushSound (k:=(2149492734,false)) (pushSound (k:=(3223242750,false)) (pushSound (k:=(34530302,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(101115646,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(2249779134,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step422) step10292) step423) step10327) step10348) step602) step2052) step2053) step2395) step10872) step10873) step10396) step10434) step10875) step2159) step10881) step10882) (by decide +kernel)

theorem step10884 : meaning (140809816963070,false) :=
  row_sound (r:=⟨140809816963070,false,[(12,0)]⟩)
    (pushSound (k:=(3323914238,true)) (emptySound) step10883) (by decide +kernel)

theorem step10885 : meaning (139690829822,false) :=
  row_sound (r:=⟨139690829822,false,[(14,0)]⟩)
    (pushSound (k:=(3713022,true)) (emptySound) step10785) (by decide +kernel)

theorem step10886 : meaning (2250041342,false) :=
  row_sound (r:=⟨2250041342,false,[(19,0)]⟩)
    (pushSound (k:=(102033406,true)) (emptySound) step10390) (by decide +kernel)

theorem step10887 : meaning (2218584062,false) :=
  row_sound (r:=⟨2218584062,false,[(19,0)]⟩)
    (pushSound (k:=(70576126,true)) (emptySound) step10392) (by decide +kernel)

theorem step10888 : meaning (104392702,false) :=
  row_sound (r:=⟨104392702,false,[(14,0)]⟩)
    (pushSound (k:=(3713022,true)) (emptySound) step10785) (by decide +kernel)

theorem step10889 : meaning (71100414,false) :=
  row_sound (r:=⟨71100414,false,[(19,0)]⟩)
    (pushSound (k:=(70576126,true)) (emptySound) step10392) (by decide +kernel)

theorem step10890 : meaning (37545982,false) :=
  row_sound (r:=⟨37545982,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step10891 : meaning (104654846,true) :=
  row_sound (r:=⟨104654846,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(21,15),(25,16),(26,17)]⟩)
    (pushSound (k:=(37545982,false)) (pushSound (k:=(71100414,false)) (pushSound (k:=(102557694,false)) (pushSound (k:=(103606270,false)) (pushSound (k:=(104130558,false)) (pushSound (k:=(104392702,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(3975166,false)) (pushSound (k:=(3983358,false)) (pushSound (k:=(34399230,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(104392638,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step10294) step120) step10307) step514) step528) step592) step588) step1197) step10888) step10394) step10436) step10877) step10889) step10890) (by decide +kernel)

theorem step10892 : meaning (137543608318,false) :=
  row_sound (r:=⟨137543608318,false,[(37,0)]⟩)
    (pushSound (k:=(104654846,true)) (emptySound) step10891) (by decide +kernel)

theorem step10893 : meaning (2252138494,false) :=
  row_sound (r:=⟨2252138494,false,[(6,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10894 : meaning (139691091966,true) :=
  row_sound (r:=⟨139691091966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(21,15),(25,16),(26,17),(31,18),(37,19)]⟩)
    (pushSound (k:=(2252138494,false)) (pushSound (k:=(137543608318,false)) (pushSound (k:=(2185029630,false)) (pushSound (k:=(2218584062,false)) (pushSound (k:=(2250041342,false)) (pushSound (k:=(103606270,false)) (pushSound (k:=(137543084030,false)) (pushSound (k:=(139690829822,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(3975166,false)) (pushSound (k:=(2151467006,false)) (pushSound (k:=(34399230,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(139690829758,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step10296) step120) step10307) step514) step528) step587) step588) step1197) step10885) step10380) step10436) step10886) step10887) step606) step10892) step10893) (by decide +kernel)

theorem step10895 : meaning (4538811344894,false) :=
  row_sound (r:=⟨4538811344894,false,[(30,0)]⟩)
    (pushSound (k:=(139691091966,true)) (emptySound) step10894) (by decide +kernel)

theorem step10896 : meaning (140764575742,false) :=
  row_sound (r:=⟨140764575742,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10897 : meaning (139690571774,false) :=
  row_sound (r:=⟨139690571774,false,[(10,0)]⟩)
    (pushSound (k:=(33879038,true)) (emptySound) step2578) (by decide +kernel)

theorem step10898 : meaning (1177352190,false) :=
  row_sound (r:=⟨1177352190,false,[(14,0)]⟩)
    (pushSound (k:=(70039550,true)) (emptySound) step10621) (by decide +kernel)

theorem step10899 : meaning (72043263998,false) :=
  row_sound (r:=⟨72043263998,false,[(15,0)]⟩)
    (pushSound (k:=(35420158,true)) (emptySound) step6045) (by decide +kernel)

theorem step10900 : meaning (848894,true) :=
  row_sound (r:=⟨848894,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(18,12),(19,13)]⟩)
    (pushSound (k:=(324606,false)) (pushSound (k:=(586750,false)) (pushSound (k:=(816126,false)) (pushSound (k:=(832510,false)) (pushSound (k:=(840702,false)) (pushSound (k:=(844798,false)) (pushSound (k:=(61950,false)) (pushSound (k:=(62206,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(582590,false)) (pushSound (k:=(816094,false)) (pushSound (k:=(8942,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step381) step2373) step83) step115) step209) RootLocalSteps.step223) step563) step1897) step414) step1362) step1687) step2577) (by decide +kernel)

theorem step10901 : meaning (140731283454,false) :=
  row_sound (r:=⟨140731283454,false,[(10,0)]⟩)
    (pushSound (k:=(848894,true)) (emptySound) step10900) (by decide +kernel)

theorem step10902 : meaning (4606457083902,false) :=
  row_sound (r:=⟨4606457083902,false,[(9,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10903 : meaning (137543346174,false) :=
  row_sound (r:=⟨137543346174,false,[(14,0)]⟩)
    (pushSound (k:=(3713022,true)) (emptySound) step10785) (by decide +kernel)

theorem step10904 : meaning (1176299518,false) :=
  row_sound (r:=⟨1176299518,false,[(19,0)]⟩)
    (pushSound (k:=(102033406,true)) (emptySound) step10390) (by decide +kernel)

theorem step10905 : meaning (1144842238,false) :=
  row_sound (r:=⟨1144842238,false,[(19,0)]⟩)
    (pushSound (k:=(70576126,true)) (emptySound) step10392) (by decide +kernel)

theorem step10906 : meaning (1111287806,false) :=
  row_sound (r:=⟨1111287806,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step10907 : meaning (1178396670,false) :=
  row_sound (r:=⟨1178396670,false,[(30,0)]⟩)
    (pushSound (k:=(104654846,true)) (emptySound) step10891) (by decide +kernel)

theorem step10908 : meaning (138617350142,true) :=
  row_sound (r:=⟨138617350142,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(18,12),(19,13),(20,14),(21,15),(25,16),(26,17),(30,18),(37,19)]⟩)
    (pushSound (k:=(1178396670,false)) (pushSound (k:=(137543608318,false)) (pushSound (k:=(1111287806,false)) (pushSound (k:=(1144842238,false)) (pushSound (k:=(1176299518,false)) (pushSound (k:=(1177348094,false)) (pushSound (k:=(137543084030,false)) (pushSound (k:=(137543346174,false)) (pushSound (k:=(37513214,false)) (pushSound (k:=(3975166,false)) (pushSound (k:=(3983358,false)) (pushSound (k:=(34399230,false)) (pushSound (k:=(583166,false)) (pushSound (k:=(69527294,false)) (pushSound (k:=(1091454,false)) (pushSound (k:=(104392638,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step422) step10294) step120) step10307) step514) step528) step592) step588) step1197) step10903) step10380) step10426) step10904) step10905) step10906) step10892) step10907) (by decide +kernel)

theorem step10909 : meaning (207336830974,false) :=
  row_sound (r:=⟨207336830974,false,[(12,0)]⟩)
    (pushSound (k:=(138617350142,true)) (emptySound) step10908) (by decide +kernel)

theorem step10910 : meaning (140764833790,false) :=
  row_sound (r:=⟨140764833790,false,[(30,0)]⟩)
    (pushSound (k:=(139691091966,true)) (emptySound) step10894) (by decide +kernel)

theorem step10911 : meaning (3323787262,false) :=
  row_sound (r:=⟨3323787262,false,[(15,0)]⟩)
    (pushSound (k:=(35420158,true)) (emptySound) step6045) (by decide +kernel)

theorem step10912 : meaning (139691096062,false) :=
  row_sound (r:=⟨139691096062,false,[(9,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10913 : meaning (138617354238,false) :=
  row_sound (r:=⟨138617354238,false,[(12,0)]⟩)
    (pushSound (k:=(138617350142,true)) (emptySound) step10908) (by decide +kernel)

theorem step10914 : meaning (3325884414,false) :=
  row_sound (r:=⟨3325884414,false,[(6,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10915 : meaning (140764837886,true) :=
  row_sound (r:=⟨140764837886,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(30,19),(31,20),(37,21)]⟩)
    (pushSound (k:=(3325884414,false)) (pushSound (k:=(138617354238,false)) (pushSound (k:=(139691096062,false)) (pushSound (k:=(3258775550,false)) (pushSound (k:=(140731283454,false)) (pushSound (k:=(3323787262,false)) (pushSound (k:=(1177352190,false)) (pushSound (k:=(139690571774,false)) (pushSound (k:=(140764575742,false)) (pushSound (k:=(37517310,false)) (pushSound (k:=(71088126,false)) (pushSound (k:=(2185025534,false)) (pushSound (k:=(140764833790,false)) (pushSound (k:=(34403326,false)) (pushSound (k:=(1076426238,false)) (pushSound (k:=(70579966,false)) (pushSound (k:=(68728702,false)) (pushSound (k:=(139690829758,false)) (pushSound (k:=(816094,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2373) step10296) step10298) step10325) step10358) step2015) step10910) step765) step10794) step1210) step10896) step10897) step10898) step10911) step10901) step2684) step10912) step10913) step10914) (by decide +kernel)

theorem step10916 : meaning (4538811348990,false) :=
  row_sound (r:=⟨4538811348990,false,[(42,0)]⟩)
    (pushSound (k:=(140764837886,true)) (emptySound) step10915) (by decide +kernel)

theorem step10917 : meaning (4470091872254,false) :=
  row_sound (r:=⟨4470091872254,false,[(6,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10918 : meaning (209484314622,false) :=
  row_sound (r:=⟨209484314622,false,[(36,0)]⟩)
    (pushSound (k:=(140764837886,true)) (emptySound) step10915) (by decide +kernel)

theorem step10919 : meaning (4607530825726,true) :=
  row_sound (r:=⟨4607530825726,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(18,13),(19,14),(20,15),(21,16),(25,17),(26,18),(30,19),(31,20),(36,21),(37,22),(42,23)]⟩)
    (pushSound (k:=(209484314622,false)) (pushSound (k:=(4470091872254,false)) (pushSound (k:=(4538811348990,false)) (pushSound (k:=(207336830974,false)) (pushSound (k:=(4606457083902,false)) (pushSound (k:=(71978252286,false)) (pushSound (k:=(140731283454,false)) (pushSound (k:=(72043263998,false)) (pushSound (k:=(1177352190,false)) (pushSound (k:=(139690571774,false)) (pushSound (k:=(140764575742,false)) (pushSound (k:=(68756994046,false)) (pushSound (k:=(71088126,false)) (pushSound (k:=(2185025534,false)) (pushSound (k:=(4538811344894,false)) (pushSound (k:=(34403326,false)) (pushSound (k:=(1076426238,false)) (pushSound (k:=(70579966,false)) (pushSound (k:=(68728702,false)) (pushSound (k:=(139690829758,false)) (pushSound (k:=(816094,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2373) step10296) step10298) step10325) step10358) step2015) step10895) step765) step10794) step7149) step10896) step10897) step10898) step10899) step10901) step3003) step10902) step10909) step10916) step10917) step10918) (by decide +kernel)

theorem step10920 : meaning (4607799392254,false) :=
  row_sound (r:=⟨4607799392254,false,[(17,0)]⟩)
    (pushSound (k:=(4607530825726,true)) (emptySound) step10919) (by decide +kernel)

theorem step10921 : meaning (3292325886,false) :=
  row_sound (r:=⟨3292325886,false,[(19,0)]⟩)
    (pushSound (k:=(70576126,true)) (emptySound) step10392) (by decide +kernel)

theorem step10922 : meaning (3987454,true) :=
  row_sound (r:=⟨3987454,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(18,12),(19,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1890302,false)) (pushSound (k:=(2938878,false)) (pushSound (k:=(3463166,false)) (pushSound (k:=(3725310,false)) (pushSound (k:=(3954686,false)) (pushSound (k:=(3971070,false)) (pushSound (k:=(3983358,false)) (pushSound (k:=(840702,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(1365758,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step49) FiniteStrategy.ThirteenCert.step554) FiniteStrategy.ThirteenCert.step645) step2006) FiniteStrategy.ThirteenCert.step694) step1897) step592) step2672) step2502) FiniteStrategy.ThirteenCert.step703) step2517) step1976) step2173) (by decide +kernel)

theorem step10923 : meaning (2151471102,false) :=
  row_sound (r:=⟨2151471102,false,[(31,0)]⟩)
    (pushSound (k:=(3987454,true)) (emptySound) step10922) (by decide +kernel)

theorem step10924 : meaning (87865342,false) :=
  row_sound (r:=⟨87865342,false,[(19,0)]⟩)
    (pushSound (k:=(87341054,true)) (emptySound) step10765) (by decide +kernel)

theorem step10925 : meaning (140747798526,false) :=
  row_sound (r:=⟨140747798526,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10926 : meaning (139673794558,false) :=
  row_sound (r:=⟨139673794558,false,[(9,0)]⟩)
    (pushSound (k:=(18937342,true)) (emptySound) step333) (by decide +kernel)

theorem step10927 : meaning (1160574974,false) :=
  row_sound (r:=⟨1160574974,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step10928 : meaning (3307010046,false) :=
  row_sound (r:=⟨3307010046,false,[(9,0)]⟩)
    (pushSound (k:=(17364478,true)) (emptySound) step1667) (by decide +kernel)

theorem step10929 : meaning (3241998334,false) :=
  row_sound (r:=⟨3241998334,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step10930 : meaning (2235103230,false) :=
  row_sound (r:=⟨2235103230,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10931 : meaning (2234841086,false) :=
  row_sound (r:=⟨2234841086,false,[(9,0)]⟩)
    (pushSound (k:=(18937342,true)) (emptySound) step333) (by decide +kernel)

theorem step10932 : meaning (86833150,false) :=
  row_sound (r:=⟨86833150,false,[(6,0)]⟩)
    (pushSound (k:=(2680766,true)) (emptySound) step87) (by decide +kernel)

theorem step10933 : meaning (2233268222,false) :=
  row_sound (r:=⟨2233268222,false,[(9,0)]⟩)
    (pushSound (k:=(17364478,true)) (emptySound) step1667) (by decide +kernel)

theorem step10934 : meaning (2218588158,false) :=
  row_sound (r:=⟨2218588158,false,[(9,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10935 : meaning (2168256510,false) :=
  row_sound (r:=⟨2168256510,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step10936 : meaning (87881726,false) :=
  row_sound (r:=⟨87881726,false,[(13,0)]⟩)
    (pushSound (k:=(3987454,true)) (emptySound) step10922) (by decide +kernel)

theorem step10937 : meaning (2235365374,true) :=
  row_sound (r:=⟨2235365374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(18,13),(19,14),(20,15),(21,16),(24,17),(26,18),(31,19)]⟩)
    (pushSound (k:=(87881726,false)) (pushSound (k:=(2168256510,false)) (pushSound (k:=(2218588158,false)) (pushSound (k:=(2233268222,false)) (pushSound (k:=(86833150,false)) (pushSound (k:=(2234841086,false)) (pushSound (k:=(2235103230,false)) (pushSound (k:=(20740094,false)) (pushSound (k:=(87865342,false)) (pushSound (k:=(2151471102,false)) (pushSound (k:=(2218584062,false)) (pushSound (k:=(17626110,false)) (pushSound (k:=(19461630,false)) (pushSound (k:=(70579966,false)) (pushSound (k:=(68728702,false)) (pushSound (k:=(70838206,false)) (pushSound (k:=(17593310,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2014) step10293) step10298) step10325) step1677) step2016) step10887) step10923) step10924) step8415) step10930) step10931) step10932) step10933) step10934) step10935) step10936) (by decide +kernel)

theorem step10938 : meaning (139674318846,false) :=
  row_sound (r:=⟨139674318846,false,[(37,0)]⟩)
    (pushSound (k:=(2235365374,true)) (emptySound) step10937) (by decide +kernel)

theorem step10939 : meaning (138600577022,false) :=
  row_sound (r:=⟨138600577022,false,[(13,0)]⟩)
    (pushSound (k:=(3987454,true)) (emptySound) step10922) (by decide +kernel)

theorem step10940 : meaning (3309107198,false) :=
  row_sound (r:=⟨3309107198,false,[(30,0)]⟩)
    (pushSound (k:=(2235365374,true)) (emptySound) step10937) (by decide +kernel)

theorem step10941 : meaning (140748060670,true) :=
  row_sound (r:=⟨140748060670,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(18,13),(19,14),(20,15),(21,16),(24,17),(26,18),(30,19),(31,20),(37,21)]⟩)
    (pushSound (k:=(3309107198,false)) (pushSound (k:=(138600577022,false)) (pushSound (k:=(139674318846,false)) (pushSound (k:=(3241998334,false)) (pushSound (k:=(140731283454,false)) (pushSound (k:=(3307010046,false)) (pushSound (k:=(1160574974,false)) (pushSound (k:=(139673794558,false)) (pushSound (k:=(140747798526,false)) (pushSound (k:=(20740094,false)) (pushSound (k:=(87865342,false)) (pushSound (k:=(2151471102,false)) (pushSound (k:=(3292325886,false)) (pushSound (k:=(17626110,false)) (pushSound (k:=(1093203454,false)) (pushSound (k:=(70579966,false)) (pushSound (k:=(68728702,false)) (pushSound (k:=(70838206,false)) (pushSound (k:=(17593310,false)) (pushSound (k:=(288494,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step144) step2014) step10293) step10298) step10325) step1663) step2016) step10921) step10923) step10924) step8415) step10925) step10926) step10927) step10928) step10901) step10929) step10938) step10939) step10940) (by decide +kernel)

theorem step10942 : meaning (9011738317879294,false) :=
  row_sound (r:=⟨9011738317879294,false,[(17,0)]⟩)
    (pushSound (k:=(140748060670,true)) (emptySound) step10941) (by decide +kernel)

theorem step10943 : meaning (140809751951358,false) :=
  row_sound (r:=⟨140809751951358,false,[(9,0)]⟩)
    (pushSound (k:=(1361769982,true)) (emptySound) step1683) (by decide +kernel)

theorem step10944 : meaning (9152544290830334,false) :=
  row_sound (r:=⟨9152544290830334,false,[(8,0)]⟩)
    (pushSound (k:=(104265470,true)) (emptySound) step10332) (by decide +kernel)

theorem step10945 : meaning (86177278,false) :=
  row_sound (r:=⟨86177278,false,[(17,0)]⟩)
    (pushSound (k:=(18937342,true)) (emptySound) step333) (by decide +kernel)

theorem step10946 : meaning (86701566,false) :=
  row_sound (r:=⟨86701566,false,[(26,0)]⟩)
    (pushSound (k:=(19592702,true)) (emptySound) step1680) (by decide +kernel)

theorem step10947 : meaning (355137022,true) :=
  row_sound (r:=⟨355137022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(21,14),(24,15),(26,16),(28,17)]⟩)
    (pushSound (k:=(86701566,false)) (pushSound (k:=(288028158,false)) (pushSound (k:=(338359806,false)) (pushSound (k:=(353039870,false)) (pushSound (k:=(86177278,false)) (pushSound (k:=(19461630,false)) (pushSound (k:=(271218174,false)) (pushSound (k:=(86685182,false)) (pushSound (k:=(271242750,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(16970238,false)) (pushSound (k:=(2159870,false)) (pushSound (k:=(84587902,false)) (pushSound (k:=(550334,false)) (pushSound (k:=(143838,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) RootLocalSteps.step375) FiniteStrategy.ThirteenCert.step125) RootLocalSteps.step144) step38) step10297) step208) RootLocalSteps.step283) step10348) FiniteStrategy.ThirteenCert.step2695) RootLocalSteps.step553) step1662) step1677) step10945) step10837) step10363) step1682) step10946) (by decide +kernel)

theorem step10948 : meaning (137794090494,false) :=
  row_sound (r:=⟨137794090494,false,[(37,0)]⟩)
    (pushSound (k:=(355137022,true)) (emptySound) step10947) (by decide +kernel)

theorem step10949 : meaning (139691223038,false) :=
  row_sound (r:=⟨139691223038,false,[(17,0)]⟩)
    (pushSound (k:=(139691091966,true)) (emptySound) step10894) (by decide +kernel)

theorem step10950 : meaning (4606473861118,false) :=
  row_sound (r:=⟨4606473861118,false,[(10,0)]⟩)
    (pushSound (k:=(51180542,true)) (emptySound) step2017) (by decide +kernel)

theorem step10951 : meaning (4538022688766,false) :=
  row_sound (r:=⟨4538022688766,false,[(10,0)]⟩)
    (pushSound (k:=(51049470,true)) (emptySound) step2127) (by decide +kernel)

theorem step10952 : meaning (208695392254,false) :=
  row_sound (r:=⟨208695392254,false,[(13,0)]⟩)
    (pushSound (k:=(2453067774,true)) (emptySound) step3250) (by decide +kernel)

theorem step10953 : meaning (137827907582,false) :=
  row_sound (r:=⟨137827907582,false,[(13,0)]⟩)
    (pushSound (k:=(305059838,true)) (emptySound) step1980) (by decide +kernel)

theorem step10954 : meaning (71254865918,false) :=
  row_sound (r:=⟨71254865918,false,[(13,0)]⟩)
    (pushSound (k:=(2451494910,true)) (emptySound) step2181) (by decide +kernel)

theorem step10955 : meaning (137777313278,false) :=
  row_sound (r:=⟨137777313278,false,[(17,0)]⟩)
    (pushSound (k:=(2684414,true)) (emptySound) step3441) (by decide +kernel)

theorem step10956 : meaning (69384190,false) :=
  row_sound (r:=⟨69384190,false,[(10,0)]⟩)
    (pushSound (k:=(177150,true)) (emptySound) step1599) (by decide +kernel)

theorem step10957 : meaning (67811326,false) :=
  row_sound (r:=⟨67811326,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step10958 : meaning (69908478,true) :=
  row_sound (r:=⟨69908478,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(15,11),(17,12),(19,13),(21,14),(26,15)]⟩)
    (pushSound (k:=(2799614,false)) (pushSound (k:=(67811326,false)) (pushSound (k:=(69384190,false)) (pushSound (k:=(69777406,false)) (pushSound (k:=(2766846,false)) (pushSound (k:=(2791422,false)) (pushSound (k:=(2795518,false)) (pushSound (k:=(701438,false)) (pushSound (k:=(69907966,false)) (pushSound (k:=(2275070,false)) (pushSound (k:=(67811198,false)) (pushSound (k:=(2664382,false)) (pushSound (k:=(144350,false)) (pushSound (k:=(2238190,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step650) step1419) step71) step10511) step1542) step10349) step415) step506) FiniteStrategy.ThirteenCert.step1288) step1453) step10618) step10956) step10957) step1624) (by decide +kernel)

theorem step10959 : meaning (2218440702,false) :=
  row_sound (r:=⟨2218440702,false,[(20,0)]⟩)
    (pushSound (k:=(69908478,true)) (emptySound) step10958) (by decide +kernel)

theorem step10960 : meaning (139690833918,false) :=
  row_sound (r:=⟨139690833918,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10961 : meaning (2519922686,false) :=
  row_sound (r:=⟨2519922686,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10962 : meaning (137810868222,false) :=
  row_sound (r:=⟨137810868222,false,[(14,0)]⟩)
    (pushSound (k:=(69908478,true)) (emptySound) step10958) (by decide +kernel)

theorem step10963 : meaning (2518349822,false) :=
  row_sound (r:=⟨2518349822,false,[(8,0)]⟩)
    (pushSound (k:=(303232766,true)) (emptySound) step2036) (by decide +kernel)

theorem step10964 : meaning (139925846014,false) :=
  row_sound (r:=⟨139925846014,false,[(12,0)]⟩)
    (pushSound (k:=(2218452990,true)) (emptySound) step10830) (by decide +kernel)

theorem step10965 : meaning (2453338110,false) :=
  row_sound (r:=⟨2453338110,false,[(28,0)]⟩)
    (pushSound (k:=(2184902654,true)) (emptySound) step2699) (by decide +kernel)

theorem step10966 : meaning (139690964990,false) :=
  row_sound (r:=⟨139690964990,false,[(26,0)]⟩)
    (pushSound (k:=(2184902654,true)) (emptySound) step2699) (by decide +kernel)

theorem step10967 : meaning (37414910,false) :=
  row_sound (r:=⟨37414910,false,[(6,0)]⟩)
    (pushSound (k:=(37283774,true)) (emptySound) step91) (by decide +kernel)

theorem step10968 : meaning (104523774,true) :=
  row_sound (r:=⟨104523774,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(20,14),(21,15),(25,16),(26,17)]⟩)
    (pushSound (k:=(37414910,false)) (pushSound (k:=(70969342,false)) (pushSound (k:=(102426622,false)) (pushSound (k:=(103475198,false)) (pushSound (k:=(103999486,false)) (pushSound (k:=(104392702,false)) (pushSound (k:=(37382142,false)) (pushSound (k:=(3844094,false)) (pushSound (k:=(3852286,false)) (pushSound (k:=(34268158,false)) (pushSound (k:=(67823102,false)) (pushSound (k:=(35841790,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(104392638,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) step495) step10294) step423) step497) step10348) step498) FiniteStrategy.ThirteenCert.step572) step2587) step4783) step10888) step10381) step10437) step10878) step10829) step10967) (by decide +kernel)

theorem step10969 : meaning (137543477246,false) :=
  row_sound (r:=⟨137543477246,false,[(37,0)]⟩)
    (pushSound (k:=(104523774,true)) (emptySound) step10968) (by decide +kernel)

theorem step10970 : meaning (70957054,false) :=
  row_sound (r:=⟨70957054,false,[(20,0)]⟩)
    (pushSound (k:=(69908478,true)) (emptySound) step10958) (by decide +kernel)

theorem step10971 : meaning (137543350270,false) :=
  row_sound (r:=⟨137543350270,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10972 : meaning (104003582,false) :=
  row_sound (r:=⟨104003582,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10973 : meaning (137542432766,false) :=
  row_sound (r:=⟨137542432766,false,[(13,0)]⟩)
    (pushSound (k:=(36362238,true)) (emptySound) FiniteStrategy.ThirteenCert.step2526) (by decide +kernel)

theorem step10974 : meaning (102430718,false) :=
  row_sound (r:=⟨102430718,false,[(13,0)]⟩)
    (pushSound (k:=(35313662,true)) (emptySound) FiniteStrategy.ThirteenCert.step2539) (by decide +kernel)

theorem step10975 : meaning (137509926910,false) :=
  row_sound (r:=⟨137509926910,false,[(10,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step10976 : meaning (104527870,false) :=
  row_sound (r:=⟨104527870,false,[(12,0)]⟩)
    (pushSound (k:=(104523774,true)) (emptySound) step10968) (by decide +kernel)

theorem step10977 : meaning (137543481342,true) :=
  row_sound (r:=⟨137543481342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(25,17),(26,18),(37,19)]⟩)
    (pushSound (k:=(104527870,false)) (pushSound (k:=(37419006,false)) (pushSound (k:=(137509926910,false)) (pushSound (k:=(102430718,false)) (pushSound (k:=(137542432766,false)) (pushSound (k:=(104003582,false)) (pushSound (k:=(137543350270,false)) (pushSound (k:=(37386238,false)) (pushSound (k:=(70957054,false)) (pushSound (k:=(37410814,false)) (pushSound (k:=(137543477246,false)) (pushSound (k:=(34272254,false)) (pushSound (k:=(69924350,false)) (pushSound (k:=(36894462,false)) (pushSound (k:=(68859774,false)) (pushSound (k:=(104392638,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step94) step10294) step10300) step2685) step10360) step1689) step10969) FiniteStrategy.ThirteenCert.step2581) step10970) step2692) step10971) step10972) step10973) step10974) step10975) step2698) step10976) (by decide +kernel)

theorem step10978 : meaning (137811916798,false) :=
  row_sound (r:=⟨137811916798,false,[(28,0)]⟩)
    (pushSound (k:=(137543481342,true)) (emptySound) step10977) (by decide +kernel)

theorem step10979 : meaning (2520446974,false) :=
  row_sound (r:=⟨2520446974,false,[(6,0)]⟩)
    (pushSound (k:=(2251876286,true)) (emptySound) step10295) (by decide +kernel)

theorem step10980 : meaning (139959400446,true) :=
  row_sound (r:=⟨139959400446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(21,16),(25,17),(26,18),(28,19),(31,20),(37,21)]⟩)
    (pushSound (k:=(2520446974,false)) (pushSound (k:=(137811916798,false)) (pushSound (k:=(139690964990,false)) (pushSound (k:=(2453338110,false)) (pushSound (k:=(139925846014,false)) (pushSound (k:=(2518349822,false)) (pushSound (k:=(137810868222,false)) (pushSound (k:=(2519922686,false)) (pushSound (k:=(139690833918,false)) (pushSound (k:=(305821694,false)) (pushSound (k:=(2218440702,false)) (pushSound (k:=(305846270,false)) (pushSound (k:=(139690960894,false)) (pushSound (k:=(34272254,false)) (pushSound (k:=(137777313278,false)) (pushSound (k:=(305329918,false)) (pushSound (k:=(68859774,false)) (pushSound (k:=(139690829758,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(35809006,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step494) RootLocalSteps.step94) step10296) step10300) step10306) step10955) step1689) step10831) FiniteStrategy.ThirteenCert.step705) step10959) step7999) step10960) step10961) step10962) step10963) step10964) step10965) step10966) step10978) step10979) (by decide +kernel)

theorem step10981 : meaning (4606725650430,false) :=
  row_sound (r:=⟨4606725650430,false,[(18,0)]⟩)
    (pushSound (k:=(139959400446,true)) (emptySound) step10980) (by decide +kernel)

theorem step10982 : meaning (285668350,false) :=
  row_sound (r:=⟨285668350,false,[(17,0)]⟩)
    (pushSound (k:=(17101822,true)) (emptySound) step2908) (by decide +kernel)

theorem step10983 : meaning (2503145470,false) :=
  row_sound (r:=⟨2503145470,false,[(15,0)]⟩)
    (pushSound (k:=(288520190,true)) (emptySound) step1118) (by decide +kernel)

theorem step10984 : meaning (19314686,false) :=
  row_sound (r:=⟨19314686,false,[(12,0)]⟩)
    (pushSound (k:=(2533374,true)) (emptySound) step661) (by decide +kernel)

theorem step10985 : meaning (287733758,false) :=
  row_sound (r:=⟨287733758,false,[(28,0)]⟩)
    (pushSound (k:=(19298302,true)) (emptySound) step1187) (by decide +kernel)

theorem step10986 : meaning (19199998,false) :=
  row_sound (r:=⟨19199998,false,[(7,0)]⟩)
    (pushSound (k:=(46974,true)) (emptySound) step139) (by decide +kernel)

theorem step10987 : meaning (287504382,false) :=
  row_sound (r:=⟨287504382,false,[(8,0)]⟩)
    (pushSound (k:=(2291454,true)) (emptySound) step1543) (by decide +kernel)

theorem step10988 : meaning (285669374,false) :=
  row_sound (r:=⟨285669374,false,[(8,0)]⟩)
    (pushSound (k:=(456446,true)) (emptySound) step2966) (by decide +kernel)

theorem step10989 : meaning (270989310,false) :=
  row_sound (r:=⟨270989310,false,[(9,0)]⟩)
    (pushSound (k:=(2291198,true)) (emptySound) step1673) (by decide +kernel)

theorem step10990 : meaning (287766526,true) :=
  row_sound (r:=⟨287766526,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(21,15),(24,16),(28,17)]⟩)
    (pushSound (k:=(19331070,false)) (pushSound (k:=(270989310,false)) (pushSound (k:=(285669374,false)) (pushSound (k:=(287504382,false)) (pushSound (k:=(19199998,false)) (pushSound (k:=(287733758,false)) (pushSound (k:=(19314686,false)) (pushSound (k:=(270981118,false)) (pushSound (k:=(2549758,false)) (pushSound (k:=(285668350,false)) (pushSound (k:=(19068414,false)) (pushSound (k:=(2553598,false)) (pushSound (k:=(16955262,false)) (pushSound (k:=(2156478,false)) (pushSound (k:=(422878,false)) (pushSound (k:=(2516718,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step629) step951) step85) step1868) step2665) step334) step10982) step662) step2491) step10984) step10985) step10986) step10987) step10988) step10989) step2922) (by decide +kernel)

theorem step10991 : meaning (137793828862,false) :=
  row_sound (r:=⟨137793828862,false,[(26,0)]⟩)
    (pushSound (k:=(287766526,true)) (emptySound) step10990) (by decide +kernel)

theorem step10992 : meaning (2501310462,false) :=
  row_sound (r:=⟨2501310462,false,[(12,0)]⟩)
    (pushSound (k:=(68610046,true)) (emptySound) step10874) (by decide +kernel)

theorem step10993 : meaning (139925583870,false) :=
  row_sound (r:=⟨139925583870,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step10994 : meaning (2436298750,false) :=
  row_sound (r:=⟨2436298750,false,[(20,0)]⟩)
    (pushSound (k:=(287766526,true)) (emptySound) step10990) (by decide +kernel)

theorem step10995 : meaning (16970750,false) :=
  row_sound (r:=⟨16970750,false,[(14,0)]⟩)
    (pushSound (k:=(177150,true)) (emptySound) step1599) (by decide +kernel)

theorem step10996 : meaning (2234693630,false) :=
  row_sound (r:=⟨2234693630,false,[(10,0)]⟩)
    (pushSound (k:=(177150,true)) (emptySound) step1599) (by decide +kernel)

theorem step10997 : meaning (2234578942,false) :=
  row_sound (r:=⟨2234578942,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step10998 : meaning (86177790,false) :=
  row_sound (r:=⟨86177790,false,[(8,0)]⟩)
    (pushSound (k:=(2291454,true)) (emptySound) step1543) (by decide +kernel)

theorem step10999 : meaning (2232612862,false) :=
  row_sound (r:=⟨2232612862,false,[(8,0)]⟩)
    (pushSound (k:=(1242878,true)) (emptySound) step2033) (by decide +kernel)

theorem step11000 : meaning (2217932798,false) :=
  row_sound (r:=⟨2217932798,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step11001 : meaning (19986430,false) :=
  row_sound (r:=⟨19986430,false,[(8,0)]⟩)
    (pushSound (k:=(3208958,true)) (emptySound) step235) (by decide +kernel)

theorem step11002 : meaning (18020350,false) :=
  row_sound (r:=⟨18020350,false,[(8,0)]⟩)
    (pushSound (k:=(1242878,true)) (emptySound) step2033) (by decide +kernel)

theorem step11003 : meaning (3340286,false) :=
  row_sound (r:=⟨3340286,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step11004 : meaning (20117502,true) :=
  row_sound (r:=⟨20117502,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(20,14),(21,15),(24,16)]⟩)
    (pushSound (k:=(3340286,false)) (pushSound (k:=(18020350,false)) (pushSound (k:=(19068926,false)) (pushSound (k:=(19986430,false)) (pushSound (k:=(20084734,false)) (pushSound (k:=(20101118,false)) (pushSound (k:=(3332094,false)) (pushSound (k:=(3336190,false)) (pushSound (k:=(16970750,false)) (pushSound (k:=(19068414,false)) (pushSound (k:=(3340030,false)) (pushSound (k:=(18003838,false)) (pushSound (k:=(3205054,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) step1095) step82) step1726) step2584) step334) step10995) step649) FiniteStrategy.ThirteenCert.step2041) step1743) step1117) step11001) step2919) step11002) step11003) (by decide +kernel)

theorem step11005 : meaning (2167601150,false) :=
  row_sound (r:=⟨2167601150,false,[(31,0)]⟩)
    (pushSound (k:=(20117502,true)) (emptySound) step11004) (by decide +kernel)

theorem step11006 : meaning (87226366,false) :=
  row_sound (r:=⟨87226366,false,[(26,0)]⟩)
    (pushSound (k:=(20117502,true)) (emptySound) step11004) (by decide +kernel)

theorem step11007 : meaning (2234710014,true) :=
  row_sound (r:=⟨2234710014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(20,14),(21,15),(24,16),(26,17),(31,18)]⟩)
    (pushSound (k:=(87226366,false)) (pushSound (k:=(2167601150,false)) (pushSound (k:=(2217932798,false)) (pushSound (k:=(2232612862,false)) (pushSound (k:=(86177790,false)) (pushSound (k:=(2234578942,false)) (pushSound (k:=(20084734,false)) (pushSound (k:=(2234693630,false)) (pushSound (k:=(3332094,false)) (pushSound (k:=(70445054,false)) (pushSound (k:=(16970750,false)) (pushSound (k:=(86177278,false)) (pushSound (k:=(3340030,false)) (pushSound (k:=(2165487486,false)) (pushSound (k:=(70313918,false)) (pushSound (k:=(160734,false)) (pushSound (k:=(2254574,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step1024) step1095) step10291) step3175) step2584) step10945) step10995) step10821) FiniteStrategy.ThirteenCert.step2041) step10996) step1117) step10997) step10998) step10999) step11000) step11005) step11006) (by decide +kernel)

end Sylver.RootExtensions
