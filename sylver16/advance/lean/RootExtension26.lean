import RootExtension25
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step6656 : meaning (61505534,false) :=
  row_sound (r:=⟨61505534,false,[(10,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step6657 : meaning (195723262,true) :=
  row_sound (r:=⟨195723262,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(21,15),(23,16),(24,17),(25,18),(27,19)]⟩)
    (pushSound (k:=(61505534,false)) (pushSound (k:=(162168830,false)) (pushSound (k:=(178946046,false)) (pushSound (k:=(187334654,false)) (pushSound (k:=(193626110,false)) (pushSound (k:=(195198974,false)) (pushSound (k:=(195592190,false)) (pushSound (k:=(195706878,false)) (pushSound (k:=(195715070,false)) (pushSound (k:=(44724222,false)) (pushSound (k:=(61503486,false)) (pushSound (k:=(162167806,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(170557182,false)) (pushSound (k:=(17448830,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(35811054,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3990) RootLocalSteps.step105) step6173) step3768) step6569) step6649) step6179) step6650) step6572) step6573) step6651) step6652) step6642) step6653) step6654) step6655) step6369) step6656) (by decide +kernel)

theorem step6658 : meaning (549951537150,false) :=
  row_sound (r:=⟨549951537150,false,[(39,0)]⟩)
    (pushSound (k:=(195723262,true)) (emptySound) step6657) (by decide +kernel)

theorem step6659 : meaning (8796557180926,false) :=
  row_sound (r:=⟨8796557180926,false,[(28,0)]⟩)
    (pushSound (k:=(195723262,true)) (emptySound) step6657) (by decide +kernel)

theorem step6660 : meaning (550219972606,false) :=
  row_sound (r:=⟨550219972606,false,[(19,0)]⟩)
    (pushSound (k:=(463634430,true)) (emptySound) step6643) (by decide +kernel)

theorem step6661 : meaning (9346312994814,true) :=
  row_sound (r:=⟨9346312994814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(21,15),(23,16),(24,17),(25,18),(27,19),(28,20),(39,21),(43,22)]⟩)
    (pushSound (k:=(550219972606,false)) (pushSound (k:=(8796557180926,false)) (pushSound (k:=(549951537150,false)) (pushSound (k:=(550085754878,false)) (pushSound (k:=(550186418174,false)) (pushSound (k:=(8796540403710,false)) (pushSound (k:=(455770110,false)) (pushSound (k:=(462061566,false)) (pushSound (k:=(8796556656638,false)) (pushSound (k:=(464027646,false)) (pushSound (k:=(549951520766,false)) (pushSound (k:=(195715070,false)) (pushSound (k:=(44724222,false)) (pushSound (k:=(550085752830,false)) (pushSound (k:=(162167806,false)) (pushSound (k:=(279608830,false)) (pushSound (k:=(170557182,false)) (pushSound (k:=(17448830,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(35811054,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3990) RootLocalSteps.step105) step6173) step3768) step6569) step6570) step6179) step6571) step6572) step6573) step6574) step6575) step6644) step6645) step6646) step6647) step6360) step6648) step6658) step6659) step6660) (by decide +kernel)

theorem step6662 : meaning (9372083060734,false) :=
  row_sound (r:=⟨9372083060734,false,[(18,0)]⟩)
    (pushSound (k:=(9346312994814,true)) (emptySound) step6661) (by decide +kernel)

theorem step6663 : meaning (51265406,false) :=
  row_sound (r:=⟨51265406,false,[(11,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step6664 : meaning (8626536190,false) :=
  row_sound (r:=⟨8626536190,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step6665 : meaning (8634920958,false) :=
  row_sound (r:=⟨8634920958,false,[(13,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6666 : meaning (17241628670,false) :=
  row_sound (r:=⟨17241628670,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step6667 : meaning (558407499774,false) :=
  row_sound (r:=⟨558407499774,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6668 : meaning (50732926,false) :=
  row_sound (r:=⟨50732926,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) FiniteStrategy.ThirteenCert.step14) (by decide +kernel)

theorem step6669 : meaning (19291134,false) :=
  row_sound (r:=⟨19291134,false,[(7,0)]⟩)
    (pushSound (k:=(269182,true)) (emptySound) step4700) (by decide +kernel)

theorem step6670 : meaning (400382,false) :=
  row_sound (r:=⟨400382,false,[(7,0)]⟩)
    (pushSound (k:=(269182,true)) (emptySound) step4700) (by decide +kernel)

theorem step6671 : meaning (50733054,false) :=
  row_sound (r:=⟨50733054,false,[(12,0)]⟩)
    (pushSound (k:=(397310,true)) (emptySound) step6394) (by decide +kernel)

theorem step6673 : meaning (42344446,false) :=
  row_sound (r:=⟨42344446,false,[(18,0)]⟩)
    (pushSound (k:=(42082302,true)) (emptySound) FiniteStrategy.ThirteenCert.step1166) (by decide +kernel)

theorem step6674 : meaning (25567230,false) :=
  row_sound (r:=⟨25567230,false,[(8,0)]⟩)
    (pushSound (k:=(401150,true)) (emptySound) step4083) (by decide +kernel)

theorem step6675 : meaning (59121662,true) :=
  row_sound (r:=⟨59121662,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(17,11),(18,12),(23,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(25567230,false)) (pushSound (k:=(42344446,false)) (pushSound (k:=(50733054,false)) (pushSound (k:=(58859518,false)) (pushSound (k:=(58990590,false)) (pushSound (k:=(8785918,false)) (pushSound (k:=(8787966,false)) (pushSound (k:=(400382,false)) (pushSound (k:=(138750,false)) (pushSound (k:=(33955582,false)) (pushSound (k:=(50732926,false)) (pushSound (k:=(8523710,false)) (pushSound (k:=(138206,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step46) FiniteStrategy.ThirteenCert.step791) step6668) step4084) FiniteStrategy.ThirteenCert.step1158) step6670) step6406) step6249) step5581) FiniteStrategy.ThirteenCert.step3467) step6671) step6673) step6674) (by decide +kernel)

theorem step6676 : meaning (59138046,false) :=
  row_sound (r:=⟨59138046,false,[(14,0)]⟩)
    (pushSound (k:=(59121662,true)) (emptySound) step6675) (by decide +kernel)

theorem step6677 : meaning (2497534,false) :=
  row_sound (r:=⟨2497534,false,[(7,0)]⟩)
    (pushSound (k:=(269182,true)) (emptySound) step4700) (by decide +kernel)

theorem step6678 : meaning (2494462,false) :=
  row_sound (r:=⟨2494462,false,[(17,0)]⟩)
    (pushSound (k:=(2363390,true)) (emptySound) step5103) (by decide +kernel)

theorem step6679 : meaning (36052990,false) :=
  row_sound (r:=⟨36052990,false,[(18,0)]⟩)
    (pushSound (k:=(35790846,true)) (emptySound) FiniteStrategy.ThirteenCert.step1174) (by decide +kernel)

theorem step6680 : meaning (19275774,false) :=
  row_sound (r:=⟨19275774,false,[(8,0)]⟩)
    (pushSound (k:=(401150,true)) (emptySound) step4083) (by decide +kernel)

theorem step6681 : meaning (52830206,true) :=
  row_sound (r:=⟨52830206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(17,11),(18,12),(21,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(19275774,false)) (pushSound (k:=(36052990,false)) (pushSound (k:=(50733054,false)) (pushSound (k:=(52568062,false)) (pushSound (k:=(52699134,false)) (pushSound (k:=(2494462,false)) (pushSound (k:=(2496510,false)) (pushSound (k:=(2497534,false)) (pushSound (k:=(2235902,false)) (pushSound (k:=(33955582,false)) (pushSound (k:=(50732926,false)) (pushSound (k:=(135102,false)) (pushSound (k:=(138206,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step46) FiniteStrategy.ThirteenCert.step805) step6668) step4084) FiniteStrategy.ThirteenCert.step1169) step6677) step6408) step6678) step5582) FiniteStrategy.ThirteenCert.step1203) step6671) step6679) step6680) (by decide +kernel)

theorem step6682 : meaning (52846590,false) :=
  row_sound (r:=⟨52846590,false,[(14,0)]⟩)
    (pushSound (k:=(52830206,true)) (emptySound) step6681) (by decide +kernel)

theorem step6683 : meaning (27680766,false) :=
  row_sound (r:=⟨27680766,false,[(17,0)]⟩)
    (pushSound (k:=(27549694,true)) (emptySound) step5610) (by decide +kernel)

theorem step6684 : meaning (61235198,true) :=
  row_sound (r:=⟨61235198,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(21,14),(23,15),(24,16),(25,17)]⟩)
    (pushSound (k:=(27680766,false)) (pushSound (k:=(44457982,false)) (pushSound (k:=(52846590,false)) (pushSound (k:=(59138046,false)) (pushSound (k:=(60973054,false)) (pushSound (k:=(61104126,false)) (pushSound (k:=(61218814,false)) (pushSound (k:=(10899454,false)) (pushSound (k:=(44455934,false)) (pushSound (k:=(19291134,false)) (pushSound (k:=(10640894,false)) (pushSound (k:=(33971966,false)) (pushSound (k:=(50732926,false)) (pushSound (k:=(8540094,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step523) step3605) FiniteStrategy.ThirteenCert.step54) FiniteStrategy.ThirteenCert.step754) step6668) step4109) step6507) step6669) step947) step6245) step6383) step5579) step6633) step6676) step6682) step6533) step6683) (by decide +kernel)

theorem step6685 : meaning (8919613438,false) :=
  row_sound (r:=⟨8919613438,false,[(13,0)]⟩)
    (pushSound (k:=(61235198,true)) (emptySound) step6684) (by decide +kernel)

theorem step6686 : meaning (277511678,false) :=
  row_sound (r:=⟨277511678,false,[(17,0)]⟩)
    (pushSound (k:=(277380606,true)) (emptySound) step5215) (by decide +kernel)

theorem step6687 : meaning (17718270,false) :=
  row_sound (r:=⟨17718270,false,[(8,0)]⟩)
    (pushSound (k:=(678654,true)) (emptySound) FiniteStrategy.ThirteenCert.step292) (by decide +kernel)

theorem step6688 : meaning (294419454,false) :=
  row_sound (r:=⟨294419454,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step6689 : meaning (17193982,false) :=
  row_sound (r:=⟨17193982,false,[(7,0)]⟩)
    (pushSound (k:=(269182,true)) (emptySound) step4700) (by decide +kernel)

theorem step6690 : meaning (285506558,false) :=
  row_sound (r:=⟨285506558,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step6691 : meaning (17202174,false) :=
  row_sound (r:=⟨17202174,false,[(24,0)]⟩)
    (pushSound (k:=(424958,true)) (emptySound) step4710) (by decide +kernel)

theorem step6692 : meaning (285637630,true) :=
  row_sound (r:=⟨285637630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(24,14),(28,15)]⟩)
    (pushSound (k:=(17202174,false)) (pushSound (k:=(268860414,false)) (pushSound (k:=(16940030,false)) (pushSound (k:=(285506558,false)) (pushSound (k:=(408574,false)) (pushSound (k:=(17193982,false)) (pushSound (k:=(420862,false)) (pushSound (k:=(285635582,false)) (pushSound (k:=(162302,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(277374,false)) (pushSound (k:=(158654,false)) (pushSound (k:=(424926,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4704) step4705) step3739) step3837) step4563) step953) step4706) step6689) step4707) step6690) step4650) step4711) step6691) (by decide +kernel)

theorem step6693 : meaning (8883960830,false) :=
  row_sound (r:=⟨8883960830,false,[(23,0)]⟩)
    (pushSound (k:=(285637630,true)) (emptySound) step6692) (by decide +kernel)

theorem step6694 : meaning (286161918,false) :=
  row_sound (r:=⟨286161918,false,[(18,0)]⟩)
    (pushSound (k:=(17464318,true)) (emptySound) step4659) (by decide +kernel)

theorem step6695 : meaning (8616049662,false) :=
  row_sound (r:=⟨8616049662,false,[(24,0)]⟩)
    (pushSound (k:=(8599272446,true)) (emptySound) step4724) (by decide +kernel)

theorem step6696 : meaning (294550526,false) :=
  row_sound (r:=⟨294550526,false,[(14,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step6697 : meaning (8884485118,true) :=
  row_sound (r:=⟨8884485118,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(23,15),(24,16),(28,17),(33,18)]⟩)
    (pushSound (k:=(294550526,false)) (pushSound (k:=(8616049662,false)) (pushSound (k:=(8867707902,false)) (pushSound (k:=(286161918,false)) (pushSound (k:=(8883960830,false)) (pushSound (k:=(25852926,false)) (pushSound (k:=(294419454,false)) (pushSound (k:=(8599256062,false)) (pushSound (k:=(17718270,false)) (pushSound (k:=(9333758,false)) (pushSound (k:=(294548478,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(9071550,false)) (pushSound (k:=(8884485086,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step6172) step4717) step3707) step4092) RootLocalSteps.step274) step1398) step4718) step6687) step4694) step6688) step4662) step6693) step6694) step4726) step6695) step6696) (by decide +kernel)

theorem step6698 : meaning (26064354302,false) :=
  row_sound (r:=⟨26064354302,false,[(34,0)]⟩)
    (pushSound (k:=(8884485118,true)) (emptySound) step6697) (by decide +kernel)

theorem step6699 : meaning (59662334,false) :=
  row_sound (r:=⟨59662334,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step6700 : meaning (8649588734,false) :=
  row_sound (r:=⟨8649588734,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6701 : meaning (327974910,false) :=
  row_sound (r:=⟨327974910,false,[(9,0)]⟩)
    (pushSound (k:=(277380606,true)) (emptySound) step5215) (by decide +kernel)

theorem step6702 : meaning (327843838,false) :=
  row_sound (r:=⟨327843838,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step6703 : meaning (8813534,false) :=
  row_sound (r:=⟨8813534,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step6704 : meaning (25459710,false) :=
  row_sound (r:=⟨25459710,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step6705 : meaning (25590782,true) :=
  row_sound (r:=⟨25590782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(23,14),(24,15)]⟩)
    (pushSound (k:=(8813566,false)) (pushSound (k:=(17202174,false)) (pushSound (k:=(25328638,false)) (pushSound (k:=(25459710,false)) (pushSound (k:=(8797182,false)) (pushSound (k:=(17193982,false)) (pushSound (k:=(8809470,false)) (pushSound (k:=(25588734,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(277374,false)) (pushSound (k:=(8547262,false)) (pushSound (k:=(8813534,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step6703) step4697) step3739) step3837) RootLocalSteps.step274) step1001) step4698) step6689) step4691) step6704) step4644) step6691) step4712) (by decide +kernel)

theorem step6706 : meaning (8615525374,false) :=
  row_sound (r:=⟨8615525374,false,[(33,0)]⟩)
    (pushSound (k:=(25590782,true)) (emptySound) step6705) (by decide +kernel)

theorem step6707 : meaning (59144190,false) :=
  row_sound (r:=⟨59144190,false,[(17,0)]⟩)
    (pushSound (k:=(59013118,true)) (emptySound) step1296) (by decide +kernel)

theorem step6708 : meaning (42364926,false) :=
  row_sound (r:=⟨42364926,false,[(14,0)]⟩)
    (pushSound (k:=(42348542,true)) (emptySound) step6397) (by decide +kernel)

theorem step6709 : meaning (59129854,false) :=
  row_sound (r:=⟨59129854,false,[(12,0)]⟩)
    (pushSound (k:=(42348542,true)) (emptySound) step6397) (by decide +kernel)

theorem step6710 : meaning (59015166,false) :=
  row_sound (r:=⟨59015166,false,[(11,0)]⟩)
    (pushSound (k:=(59013118,true)) (emptySound) step1296) (by decide +kernel)

theorem step6711 : meaning (8640692222,false) :=
  row_sound (r:=⟨8640692222,false,[(11,0)]⟩)
    (pushSound (k:=(50755582,true)) (emptySound) step987) (by decide +kernel)

theorem step6712 : meaning (8632303614,false) :=
  row_sound (r:=⟨8632303614,false,[(17,0)]⟩)
    (pushSound (k:=(42237950,true)) (emptySound) step5336) (by decide +kernel)

theorem step6713 : meaning (8615526398,false) :=
  row_sound (r:=⟨8615526398,false,[(8,0)]⟩)
    (pushSound (k:=(425726,true)) (emptySound) step4057) (by decide +kernel)

theorem step6714 : meaning (59146238,false) :=
  row_sound (r:=⟨59146238,false,[(10,0)]⟩)
    (pushSound (k:=(25590782,true)) (emptySound) step6705) (by decide +kernel)

theorem step6715 : meaning (8649080830,true) :=
  row_sound (r:=⟨8649080830,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(23,15),(24,16),(25,17),(33,18)]⟩)
    (pushSound (k:=(59146238,false)) (pushSound (k:=(8615526398,false)) (pushSound (k:=(8632303614,false)) (pushSound (k:=(8640692222,false)) (pushSound (k:=(58884094,false)) (pushSound (k:=(59015166,false)) (pushSound (k:=(59129854,false)) (pushSound (k:=(59138046,false)) (pushSound (k:=(42364926,false)) (pushSound (k:=(59144190,false)) (pushSound (k:=(8615525374,false)) (pushSound (k:=(8551934,false)) (pushSound (k:=(8623914750,false)) (pushSound (k:=(50741118,false)) (pushSound (k:=(8548286,false)) (pushSound (k:=(8813534,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step6703) step6453) step6376) step4058) step4596) step6706) step6707) step6708) step6676) step6709) step6710) step6636) step6711) step6712) step6713) step6714) (by decide +kernel)

theorem step6716 : meaning (8917516286,false) :=
  row_sound (r:=⟨8917516286,false,[(28,0)]⟩)
    (pushSound (k:=(8649080830,true)) (emptySound) step6715) (by decide +kernel)

theorem step6717 : meaning (26089521150,false) :=
  row_sound (r:=⟨26089521150,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6722 : meaning (42885118,false) :=
  row_sound (r:=⟨42885118,false,[(9,0)]⟩)
    (pushSound (k:=(9068030,true)) (emptySound) FiniteStrategy.ThirteenCert.step2410) (by decide +kernel)

theorem step6723 : meaning (8632811518,false) :=
  row_sound (r:=⟨8632811518,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6724 : meaning (311066622,false) :=
  row_sound (r:=⟨311066622,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step6725 : meaning (42098686,false) :=
  row_sound (r:=⟨42098686,false,[(14,0)]⟩)
    (pushSound (k:=(42082302,true)) (emptySound) FiniteStrategy.ThirteenCert.step1166) (by decide +kernel)

theorem step6726 : meaning (33972222,false) :=
  row_sound (r:=⟨33972222,false,[(25,0)]⟩)
    (pushSound (k:=(417790,true)) (emptySound) step6528) (by decide +kernel)

theorem step6727 : meaning (42360830,true) :=
  row_sound (r:=⟨42360830,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(18,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(8806398,false)) (pushSound (k:=(33972222,false)) (pushSound (k:=(42098686,false)) (pushSound (k:=(42229758,false)) (pushSound (k:=(42344446,false)) (pushSound (k:=(8802302,false)) (pushSound (k:=(42358782,false)) (pushSound (k:=(416766,false)) (pushSound (k:=(8543742,false)) (pushSound (k:=(33971966,false)) (pushSound (k:=(33955710,false)) (pushSound (k:=(8540094,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(282350,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step523) step3605) FiniteStrategy.ThirteenCert.step54) FiniteStrategy.ThirteenCert.step754) step3740) step4109) FiniteStrategy.ThirteenCert.step2408) step4701) step2301) step6456) step6673) step5321) step6725) step6726) step6530) (by decide +kernel)

theorem step6728 : meaning (8900739070,false) :=
  row_sound (r:=⟨8900739070,false,[(13,0)]⟩)
    (pushSound (k:=(42360830,true)) (emptySound) step6727) (by decide +kernel)

theorem step6729 : meaning (8892874750,false) :=
  row_sound (r:=⟨8892874750,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6730 : meaning (8867708926,false) :=
  row_sound (r:=⟨8867708926,false,[(7,0)]⟩)
    (pushSound (k:=(933758,true)) (emptySound) step6484) (by decide +kernel)

theorem step6731 : meaning (8632827902,false) :=
  row_sound (r:=⟨8632827902,false,[(10,0)]⟩)
    (pushSound (k:=(8599272446,true)) (emptySound) step4724) (by decide +kernel)

theorem step6732 : meaning (311328766,false) :=
  row_sound (r:=⟨311328766,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step6733 : meaning (8901263358,true) :=
  row_sound (r:=⟨8901263358,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(23,16),(25,17),(28,18),(33,19)]⟩)
    (pushSound (k:=(311328766,false)) (pushSound (k:=(8632827902,false)) (pushSound (k:=(8867708926,false)) (pushSound (k:=(8892874750,false)) (pushSound (k:=(8900739070,false)) (pushSound (k:=(311066622,false)) (pushSound (k:=(311197694,false)) (pushSound (k:=(8632811518,false)) (pushSound (k:=(42885118,false)) (pushSound (k:=(42889214,false)) (pushSound (k:=(311326718,false)) (pushSound (k:=(8867707902,false)) (pushSound (k:=(277511678,false)) (pushSound (k:=(8624439038,false)) (pushSound (k:=(34488190,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step4677) step6173) step6486) step4099) step6686) step4726) step2396) step6473) step6722) step6723) step6051) step6724) step6728) step6729) step6730) step6731) step6732) (by decide +kernel)

theorem step6734 : meaning (26081132542,false) :=
  row_sound (r:=⟨26081132542,false,[(34,0)]⟩)
    (pushSound (k:=(8901263358,true)) (emptySound) step6733) (by decide +kernel)

theorem step6735 : meaning (26064355326,false) :=
  row_sound (r:=⟨26064355326,false,[(12,0)]⟩)
    (pushSound (k:=(9334782,true)) (emptySound) step6472) (by decide +kernel)

theorem step6736 : meaning (25829474302,false) :=
  row_sound (r:=⟨25829474302,false,[(19,0)]⟩)
    (pushSound (k:=(8649080830,true)) (emptySound) step6715) (by decide +kernel)

theorem step6737 : meaning (17507975166,false) :=
  row_sound (r:=⟨17507975166,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step6738 : meaning (8918040574,false) :=
  row_sound (r:=⟨8918040574,false,[(10,0)]⟩)
    (pushSound (k:=(8884485118,true)) (emptySound) step6697) (by decide +kernel)

theorem step6739 : meaning (26097909758,true) :=
  row_sound (r:=⟨26097909758,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(23,16),(24,17),(25,18),(28,19),(33,20),(34,21)]⟩)
    (pushSound (k:=(8918040574,false)) (pushSound (k:=(17507975166,false)) (pushSound (k:=(25829474302,false)) (pushSound (k:=(26064355326,false)) (pushSound (k:=(26081132542,false)) (pushSound (k:=(26089521150,false)) (pushSound (k:=(8917516286,false)) (pushSound (k:=(327843838,false)) (pushSound (k:=(327974910,false)) (pushSound (k:=(8649588734,false)) (pushSound (k:=(59662334,false)) (pushSound (k:=(42889214,false)) (pushSound (k:=(17507973118,false)) (pushSound (k:=(26064354302,false)) (pushSound (k:=(277511678,false)) (pushSound (k:=(8624439038,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(8884485086,false)) (pushSound (k:=(421614,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3614) step6172) step6173) step6663) step4099) step6686) step6698) step1852) step6473) step6699) step6700) step6701) step6702) step6716) step6717) step6734) step6735) step6736) step6737) step6738) (by decide +kernel)

theorem step6740 : meaning (575853723646,false) :=
  row_sound (r:=⟨575853723646,false,[(39,0)]⟩)
    (pushSound (k:=(26097909758,true)) (emptySound) step6739) (by decide +kernel)

theorem step6741 : meaning (26091618302,false) :=
  row_sound (r:=⟨26091618302,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6742 : meaning (26083229694,false) :=
  row_sound (r:=⟨26083229694,false,[(10,0)]⟩)
    (pushSound (k:=(8869805054,true)) (emptySound) step6544) (by decide +kernel)

theorem step6743 : meaning (575822266366,false) :=
  row_sound (r:=⟨575822266366,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6744 : meaning (44986366,false) :=
  row_sound (r:=⟨44986366,false,[(13,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6745 : meaning (549817565182,false) :=
  row_sound (r:=⟨549817565182,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6746 : meaning (549817319422,false) :=
  row_sound (r:=⟨549817319422,false,[(10,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step6747 : meaning (61243390,false) :=
  row_sound (r:=⟨61243390,false,[(13,0)]⟩)
    (pushSound (k:=(61235198,true)) (emptySound) step6684) (by decide +kernel)

theorem step6748 : meaning (566995353598,false) :=
  row_sound (r:=⟨566995353598,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step6749 : meaning (17233248254,false) :=
  row_sound (r:=⟨17233248254,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6750 : meaning (17224859646,false) :=
  row_sound (r:=⟨17224859646,false,[(10,0)]⟩)
    (pushSound (k:=(11435006,true)) (emptySound) step6225) (by decide +kernel)

theorem step6751 : meaning (566963896318,false) :=
  row_sound (r:=⟨566963896318,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6752 : meaning (61759486,false) :=
  row_sound (r:=⟨61759486,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step6753 : meaning (61751294,false) :=
  row_sound (r:=⟨61751294,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6754 : meaning (59670526,false) :=
  row_sound (r:=⟨59670526,false,[(8,0)]⟩)
    (pushSound (k:=(34504446,true)) (emptySound) step4098) (by decide +kernel)

theorem step6755 : meaning (53379070,false) :=
  row_sound (r:=⟨53379070,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6756 : meaning (44990462,false) :=
  row_sound (r:=⟨44990462,false,[(10,0)]⟩)
    (pushSound (k:=(11435006,true)) (emptySound) step6225) (by decide +kernel)

theorem step6757 : meaning (28213246,false) :=
  row_sound (r:=⟨28213246,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6758 : meaning (61767678,true) :=
  row_sound (r:=⟨61767678,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19)]⟩)
    (pushSound (k:=(28213246,false)) (pushSound (k:=(44990462,false)) (pushSound (k:=(53379070,false)) (pushSound (k:=(59670526,false)) (pushSound (k:=(61243390,false)) (pushSound (k:=(61505534,false)) (pushSound (k:=(61636606,false)) (pushSound (k:=(61751294,false)) (pushSound (k:=(61759486,false)) (pushSound (k:=(44986366,false)) (pushSound (k:=(61765630,false)) (pushSound (k:=(28212222,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(36601598,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step6663) step4214) step6649) step4759) step2872) step6744) step6752) step6753) step6015) step6656) step6747) step6754) step6755) step6756) step6757) (by decide +kernel)

theorem step6759 : meaning (549817581566,false) :=
  row_sound (r:=⟨549817581566,false,[(39,0)]⟩)
    (pushSound (k:=(61767678,true)) (emptySound) step6758) (by decide +kernel)

theorem step6760 : meaning (17241636862,false) :=
  row_sound (r:=⟨17241636862,false,[(34,0)]⟩)
    (pushSound (k:=(61767678,true)) (emptySound) step6758) (by decide +kernel)

theorem step6761 : meaning (566997450750,true) :=
  row_sound (r:=⟨566997450750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(34,20),(39,21)]⟩)
    (pushSound (k:=(17241636862,false)) (pushSound (k:=(549817581566,false)) (pushSound (k:=(566963896318,false)) (pushSound (k:=(17224859646,false)) (pushSound (k:=(17233248254,false)) (pushSound (k:=(566995353598,false)) (pushSound (k:=(61243390,false)) (pushSound (k:=(549817319422,false)) (pushSound (k:=(61636606,false)) (pushSound (k:=(549817565182,false)) (pushSound (k:=(17241628670,false)) (pushSound (k:=(44986366,false)) (pushSound (k:=(17241634814,false)) (pushSound (k:=(17208081406,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(36601598,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step6663) step4214) step6649) step4753) step2882) step6744) step6666) step6745) step6015) step6746) step6747) step6748) step6749) step6750) step6751) step6759) step6760) (by decide +kernel)

theorem step6762 : meaning (575587385342,false) :=
  row_sound (r:=⟨575587385342,false,[(33,0)]⟩)
    (pushSound (k:=(566997450750,true)) (emptySound) step6761) (by decide +kernel)

theorem step6763 : meaning (567265886206,false) :=
  row_sound (r:=⟨567265886206,false,[(28,0)]⟩)
    (pushSound (k:=(566997450750,true)) (emptySound) step6761) (by decide +kernel)

theorem step6764 : meaning (8651177982,false) :=
  row_sound (r:=⟨8651177982,false,[(13,0)]⟩)
    (pushSound (k:=(61235198,true)) (emptySound) step6684) (by decide +kernel)

theorem step6765 : meaning (558405419006,false) :=
  row_sound (r:=⟨558405419006,false,[(19,0)]⟩)
    (pushSound (k:=(8649080830,true)) (emptySound) step6715) (by decide +kernel)

theorem step6766 : meaning (8643313662,false) :=
  row_sound (r:=⟨8643313662,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6767 : meaning (8634925054,false) :=
  row_sound (r:=⟨8634925054,false,[(17,0)]⟩)
    (pushSound (k:=(44859390,true)) (emptySound) step5354) (by decide +kernel)

theorem step6768 : meaning (558373961726,false) :=
  row_sound (r:=⟨558373961726,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6769 : meaning (8651702270,false) :=
  row_sound (r:=⟨8651702270,false,[(33,0)]⟩)
    (pushSound (k:=(61767678,true)) (emptySound) step6758) (by decide +kernel)

theorem step6770 : meaning (558407516158,true) :=
  row_sound (r:=⟨558407516158,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(33,20),(39,21)]⟩)
    (pushSound (k:=(8651702270,false)) (pushSound (k:=(549817581566,false)) (pushSound (k:=(558373961726,false)) (pushSound (k:=(8634925054,false)) (pushSound (k:=(8643313662,false)) (pushSound (k:=(558405419006,false)) (pushSound (k:=(8651177982,false)) (pushSound (k:=(549817319422,false)) (pushSound (k:=(61636606,false)) (pushSound (k:=(558407499774,false)) (pushSound (k:=(61759486,false)) (pushSound (k:=(8634920958,false)) (pushSound (k:=(61765630,false)) (pushSound (k:=(8618146814,false)) (pushSound (k:=(11173374,false)) (pushSound (k:=(8626536190,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step6663) step6664) step6649) step4770) step2872) step6665) step6752) step6667) step6015) step6746) step6764) step6765) step6766) step6767) step6768) step6759) step6769) (by decide +kernel)

theorem step6771 : meaning (558675951614,false) :=
  row_sound (r:=⟨558675951614,false,[(28,0)]⟩)
    (pushSound (k:=(558407516158,true)) (emptySound) step6770) (by decide +kernel)

theorem step6772 : meaning (26100006910,false) :=
  row_sound (r:=⟨26100006910,false,[(21,0)]⟩)
    (pushSound (k:=(26097909758,true)) (emptySound) step6739) (by decide +kernel)

theorem step6773 : meaning (575855820798,true) :=
  row_sound (r:=⟨575855820798,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(28,20),(33,21),(34,22),(39,23)]⟩)
    (pushSound (k:=(26100006910,false)) (pushSound (k:=(558675951614,false)) (pushSound (k:=(567265886206,false)) (pushSound (k:=(575587385342,false)) (pushSound (k:=(575822266366,false)) (pushSound (k:=(26083229694,false)) (pushSound (k:=(26091618302,false)) (pushSound (k:=(575853723646,false)) (pushSound (k:=(8919613438,false)) (pushSound (k:=(550085754878,false)) (pushSound (k:=(330072062,false)) (pushSound (k:=(558407499774,false)) (pushSound (k:=(17241628670,false)) (pushSound (k:=(8634920958,false)) (pushSound (k:=(567265884158,false)) (pushSound (k:=(26066451454,false)) (pushSound (k:=(279608830,false)) (pushSound (k:=(8626536190,false)) (pushSound (k:=(51265406,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(8884485086,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6172) step6173) step6663) step6664) step6570) step4765) step1815) step6665) step6666) step6667) step5968) step6648) step6685) step6740) step6741) step6742) step6743) step6762) step6763) step6771) step6772) (by decide +kernel)

theorem step6774 : meaning (2774946185214,false) :=
  row_sound (r:=⟨2774946185214,false,[(26,0)]⟩)
    (pushSound (k:=(575855820798,true)) (emptySound) step6773) (by decide +kernel)

theorem step6775 : meaning (8752364542,false) :=
  row_sound (r:=⟨8752364542,false,[(24,0)]⟩)
    (pushSound (k:=(8735587326,true)) (emptySound) step6550) (by decide +kernel)

theorem step6776 : meaning (195977214,false) :=
  row_sound (r:=⟨195977214,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step6777 : meaning (2199286218750,false) :=
  row_sound (r:=⟨2199286218750,false,[(11,0)]⟩)
    (pushSound (k:=(61634558,true)) (emptySound) step1822) (by decide +kernel)

theorem step6778 : meaning (111308798,false) :=
  row_sound (r:=⟨111308798,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step6779 : meaning (262176766,false) :=
  row_sound (r:=⟨262176766,false,[(11,0)]⟩)
    (pushSound (k:=(60848126,true)) (emptySound) step872) (by decide +kernel)

theorem step6780 : meaning (260210686,false) :=
  row_sound (r:=⟨260210686,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step6781 : meaning (136461310,false) :=
  row_sound (r:=⟨136461310,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step6782 : meaning (19019774,false) :=
  row_sound (r:=⟨19019774,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step6783 : meaning (35794942,false) :=
  row_sound (r:=⟨35794942,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step6784 : meaning (253771774,false) :=
  row_sound (r:=⟨253771774,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step6786 : meaning (251805694,false) :=
  row_sound (r:=⟨251805694,false,[(13,0)]⟩)
    (pushSound (k:=(50470910,true)) (emptySound) FiniteStrategy.ThirteenCert.step1201) (by decide +kernel)

theorem step6787 : meaning (237125630,false) :=
  row_sound (r:=⟨237125630,false,[(13,0)]⟩)
    (pushSound (k:=(35790846,true)) (emptySound) FiniteStrategy.ThirteenCert.step1174) (by decide +kernel)

theorem step6788 : meaning (52445182,false) :=
  row_sound (r:=⟨52445182,false,[(5,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step6789 : meaning (50479102,false) :=
  row_sound (r:=⟨50479102,false,[(13,0)]⟩)
    (pushSound (k:=(50470910,true)) (emptySound) FiniteStrategy.ThirteenCert.step1201) (by decide +kernel)

theorem step6790 : meaning (52576254,true) :=
  row_sound (r:=⟨52576254,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(21,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(19021822,false)) (pushSound (k:=(35799038,false)) (pushSound (k:=(50479102,false)) (pushSound (k:=(52445182,false)) (pushSound (k:=(52568062,false)) (pushSound (k:=(35794942,false)) (pushSound (k:=(19019774,false)) (pushSound (k:=(2243582,false)) (pushSound (k:=(2244094,false)) (pushSound (k:=(35798782,false)) (pushSound (k:=(16924542,false)) (pushSound (k:=(143294,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(35794670,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3867) RootLocalSteps.step95) step4816) step6266) step6411) step6295) step6599) step6782) step6783) FiniteStrategy.ThirteenCert.step1203) step6788) step6789) step6418) step6299) (by decide +kernel)

theorem step6791 : meaning (186793982,false) :=
  row_sound (r:=⟨186793982,false,[(27,0)]⟩)
    (pushSound (k:=(52576254,true)) (emptySound) step6790) (by decide +kernel)

theorem step6792 : meaning (119685118,false) :=
  row_sound (r:=⟨119685118,false,[(26,0)]⟩)
    (pushSound (k:=(52576254,true)) (emptySound) step6790) (by decide +kernel)

theorem step6793 : meaning (253902846,true) :=
  row_sound (r:=⟨253902846,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(21,13),(24,14),(25,15),(26,16),(27,17)]⟩)
    (pushSound (k:=(119685118,false)) (pushSound (k:=(186793982,false)) (pushSound (k:=(220348414,false)) (pushSound (k:=(237125630,false)) (pushSound (k:=(251805694,false)) (pushSound (k:=(253771774,false)) (pushSound (k:=(52568062,false)) (pushSound (k:=(35794942,false)) (pushSound (k:=(19019774,false)) (pushSound (k:=(136461310,false)) (pushSound (k:=(69352958,false)) (pushSound (k:=(35798782,false)) (pushSound (k:=(16924542,false)) (pushSound (k:=(143294,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(35794670,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3867) RootLocalSteps.step95) step4816) step6266) step6411) step6268) step6781) step6782) step6783) FiniteStrategy.ThirteenCert.step1203) step6784) step6786) step6787) step6291) step6791) step6792) (by decide +kernel)

theorem step6794 : meaning (253919230,false) :=
  row_sound (r:=⟨253919230,false,[(14,0)]⟩)
    (pushSound (k:=(253902846,true)) (emptySound) step6793) (by decide +kernel)

theorem step6795 : meaning (243417086,false) :=
  row_sound (r:=⟨243417086,false,[(13,0)]⟩)
    (pushSound (k:=(42082302,true)) (emptySound) FiniteStrategy.ThirteenCert.step1166) (by decide +kernel)

theorem step6796 : meaning (245514238,true) :=
  row_sound (r:=⟨245514238,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(17,12),(21,13),(23,14),(25,15),(26,16),(27,17)]⟩)
    (pushSound (k:=(111296510,false)) (pushSound (k:=(178405374,false)) (pushSound (k:=(211959806,false)) (pushSound (k:=(237125630,false)) (pushSound (k:=(243417086,false)) (pushSound (k:=(245383166,false)) (pushSound (k:=(44179454,false)) (pushSound (k:=(44183550,false)) (pushSound (k:=(10631166,false)) (pushSound (k:=(144849918,false)) (pushSound (k:=(69352958,false)) (pushSound (k:=(35798782,false)) (pushSound (k:=(147326,false)) (pushSound (k:=(8531902,false)) (pushSound (k:=(146398,false)) (pushSound (k:=(35794670,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3867) RootLocalSteps.step95) step3683) step6349) step6411) step6268) step6269) step1602) step4815) FiniteStrategy.ThirteenCert.step1167) step5410) step6795) step6787) step6294) step6420) step6434) (by decide +kernel)

theorem step6797 : meaning (245530622,false) :=
  row_sound (r:=⟨245530622,false,[(14,0)]⟩)
    (pushSound (k:=(245514238,true)) (emptySound) step6796) (by decide +kernel)

theorem step6798 : meaning (128090110,false) :=
  row_sound (r:=⟨128090110,false,[(26,0)]⟩)
    (pushSound (k:=(60981246,true)) (emptySound) step6640) (by decide +kernel)

theorem step6799 : meaning (262307838,true) :=
  row_sound (r:=⟨262307838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(21,14),(23,15),(24,16),(25,17),(26,18),(27,19)]⟩)
    (pushSound (k:=(128090110,false)) (pushSound (k:=(195198974,false)) (pushSound (k:=(228753406,false)) (pushSound (k:=(245530622,false)) (pushSound (k:=(253919230,false)) (pushSound (k:=(260210686,false)) (pushSound (k:=(262176766,false)) (pushSound (k:=(262291454,false)) (pushSound (k:=(195190782,false)) (pushSound (k:=(111308798,false)) (pushSound (k:=(60979198,false)) (pushSound (k:=(161643518,false)) (pushSound (k:=(77757950,false)) (pushSound (k:=(35815166,false)) (pushSound (k:=(16924542,false)) (pushSound (k:=(8548286,false)) (pushSound (k:=(162782,false)) (pushSound (k:=(35811054,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3990) RootLocalSteps.step97) step6453) step6266) step6576) step4560) step6578) step6632) step6778) step6583) step6385) step6779) step6780) step6794) step6797) step6365) step6642) step6798) (by decide +kernel)

theorem step6800 : meaning (2749041901566,false) :=
  row_sound (r:=⟨2749041901566,false,[(19,0)]⟩)
    (pushSound (k:=(262307838,true)) (emptySound) step6799) (by decide +kernel)

theorem step6801 : meaning (8852504574,false) :=
  row_sound (r:=⟨8852504574,false,[(14,0)]⟩)
    (pushSound (k:=(262553598,true)) (emptySound) step6445) (by decide +kernel)

theorem step6802 : meaning (558606745598,false) :=
  row_sound (r:=⟨558606745598,false,[(12,0)]⟩)
    (pushSound (k:=(109998078,true)) (emptySound) step6474) (by decide +kernel)

theorem step6803 : meaning (2207867895806,false) :=
  row_sound (r:=⟨2207867895806,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6804 : meaning (558575288318,false) :=
  row_sound (r:=⟨558575288318,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6805 : meaning (558541733886,false) :=
  row_sound (r:=⟨558541733886,false,[(27,0)]⟩)
    (pushSound (k:=(558407516158,true)) (emptySound) step6770) (by decide +kernel)

theorem step6806 : meaning (2757497880574,false) :=
  row_sound (r:=⟨2757497880574,false,[(26,0)]⟩)
    (pushSound (k:=(558407516158,true)) (emptySound) step6770) (by decide +kernel)

theorem step6807 : meaning (2749042163710,false) :=
  row_sound (r:=⟨2749042163710,false,[(10,0)]⟩)
    (pushSound (k:=(162429950,true)) (emptySound) step6227) (by decide +kernel)

theorem step6808 : meaning (2207716900606,false) :=
  row_sound (r:=⟨2207716900606,false,[(9,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step6809 : meaning (8718794750,false) :=
  row_sound (r:=⟨8718794750,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6810 : meaning (2199152001022,false) :=
  row_sound (r:=⟨2199152001022,false,[(11,0)]⟩)
    (pushSound (k:=(61634558,true)) (emptySound) step1822) (by decide +kernel)

theorem step6811 : meaning (2199151869950,false) :=
  row_sound (r:=⟨2199151869950,false,[(10,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step6812 : meaning (8718286846,false) :=
  row_sound (r:=⟨8718286846,false,[(13,0)]⟩)
    (pushSound (k:=(61235198,true)) (emptySound) step6684) (by decide +kernel)

theorem step6813 : meaning (8716713982,false) :=
  row_sound (r:=⟨8716713982,false,[(8,0)]⟩)
    (pushSound (k:=(8691547902,true)) (emptySound) step4118) (by decide +kernel)

theorem step6814 : meaning (2207733678078,false) :=
  row_sound (r:=⟨2207733678078,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6815 : meaning (44982270,false) :=
  row_sound (r:=⟨44982270,false,[(12,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6816 : meaning (8702017534,false) :=
  row_sound (r:=⟨8702017534,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6817 : meaning (111968254,false) :=
  row_sound (r:=⟨111968254,false,[(26,0)]⟩)
    (pushSound (k:=(44859390,true)) (emptySound) step5354) (by decide +kernel)

theorem step6818 : meaning (111837182,false) :=
  row_sound (r:=⟨111837182,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step6819 : meaning (8701509630,false) :=
  row_sound (r:=⟨8701509630,false,[(14,0)]⟩)
    (pushSound (k:=(111558654,true)) (emptySound) step6443) (by decide +kernel)

theorem step6820 : meaning (8699936766,false) :=
  row_sound (r:=⟨8699936766,false,[(10,0)]⟩)
    (pushSound (k:=(8599272446,true)) (emptySound) step4724) (by decide +kernel)

theorem step6821 : meaning (8693645310,false) :=
  row_sound (r:=⟨8693645310,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6822 : meaning (8668479486,false) :=
  row_sound (r:=⟨8668479486,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6823 : meaning (112099326,false) :=
  row_sound (r:=⟨112099326,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step6824 : meaning (8702033918,true) :=
  row_sound (r:=⟨8702033918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(25,18),(26,19),(33,20)]⟩)
    (pushSound (k:=(112099326,false)) (pushSound (k:=(8634925054,false)) (pushSound (k:=(8668479486,false)) (pushSound (k:=(8693645310,false)) (pushSound (k:=(8699936766,false)) (pushSound (k:=(8701509630,false)) (pushSound (k:=(111837182,false)) (pushSound (k:=(111968254,false)) (pushSound (k:=(8702017534,false)) (pushSound (k:=(44982270,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(44988414,false)) (pushSound (k:=(8601369598,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(8693645054,false)) (pushSound (k:=(8691531646,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(9337822,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step4716) step6173) step6488) step4341) step6362) step6542) step1487) step6258) step6815) step6816) step6817) step6818) step6819) step6820) step6821) step6822) step6767) step6823) (by decide +kernel)

theorem step6825 : meaning (2207725289470,false) :=
  row_sound (r:=⟨2207725289470,false,[(41,0)]⟩)
    (pushSound (k:=(8702033918,true)) (emptySound) step6824) (by decide +kernel)

theorem step6826 : meaning (8685256702,false) :=
  row_sound (r:=⟨8685256702,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6827 : meaning (2199152132094,false) :=
  row_sound (r:=⟨2199152132094,false,[(26,0)]⟩)
    (pushSound (k:=(61767678,true)) (emptySound) step6758) (by decide +kernel)

theorem step6828 : meaning (8718811134,false) :=
  row_sound (r:=⟨8718811134,false,[(24,0)]⟩)
    (pushSound (k:=(8702033918,true)) (emptySound) step6824) (by decide +kernel)

theorem step6829 : meaning (2207742066686,true) :=
  row_sound (r:=⟨2207742066686,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(26,20),(33,21),(41,22)]⟩)
    (pushSound (k:=(8718811134,false)) (pushSound (k:=(2199152132094,false)) (pushSound (k:=(8651702270,false)) (pushSound (k:=(8685256702,false)) (pushSound (k:=(2207725289470,false)) (pushSound (k:=(2207733678078,false)) (pushSound (k:=(8716713982,false)) (pushSound (k:=(8718286846,false)) (pushSound (k:=(2199151869950,false)) (pushSound (k:=(2199152001022,false)) (pushSound (k:=(8718794750,false)) (pushSound (k:=(61759486,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(61765630,false)) (pushSound (k:=(8618146814,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(2207716900606,false)) (pushSound (k:=(8708308862,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step3757) step6808) step6362) step4770) step2872) step6258) step6752) step6809) step6810) step6811) step6812) step6813) step6814) step6825) step6826) step6769) step6827) step6828) (by decide +kernel)

theorem step6830 : meaning (2207876284414,false) :=
  row_sound (r:=⟨2207876284414,false,[(27,0)]⟩)
    (pushSound (k:=(2207742066686,true)) (emptySound) step6829) (by decide +kernel)

theorem step6831 : meaning (8853012478,false) :=
  row_sound (r:=⟨8853012478,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6832 : meaning (262963198,false) :=
  row_sound (r:=⟨262963198,false,[(11,0)]⟩)
    (pushSound (k:=(61634558,true)) (emptySound) step1822) (by decide +kernel)

theorem step6833 : meaning (262832126,false) :=
  row_sound (r:=⟨262832126,false,[(19,0)]⟩)
    (pushSound (k:=(262307838,true)) (emptySound) step6799) (by decide +kernel)

theorem step6834 : meaning (8850931710,false) :=
  row_sound (r:=⟨8850931710,false,[(12,0)]⟩)
    (pushSound (k:=(109998078,true)) (emptySound) step6474) (by decide +kernel)

theorem step6835 : meaning (8844640254,false) :=
  row_sound (r:=⟨8844640254,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6836 : meaning (8819474430,false) :=
  row_sound (r:=⟨8819474430,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6837 : meaning (8785919998,false) :=
  row_sound (r:=⟨8785919998,false,[(18,0)]⟩)
    (pushSound (k:=(195723262,true)) (emptySound) step6657) (by decide +kernel)

theorem step6838 : meaning (263094270,false) :=
  row_sound (r:=⟨263094270,false,[(10,0)]⟩)
    (pushSound (k:=(162429950,true)) (emptySound) step6227) (by decide +kernel)

theorem step6839 : meaning (8853028862,true) :=
  row_sound (r:=⟨8853028862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(26,20),(27,21),(33,22)]⟩)
    (pushSound (k:=(263094270,false)) (pushSound (k:=(8718811134,false)) (pushSound (k:=(8785919998,false)) (pushSound (k:=(8819474430,false)) (pushSound (k:=(8836251646,false)) (pushSound (k:=(8844640254,false)) (pushSound (k:=(8850931710,false)) (pushSound (k:=(8852504574,false)) (pushSound (k:=(262832126,false)) (pushSound (k:=(262963198,false)) (pushSound (k:=(8853012478,false)) (pushSound (k:=(195977214,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(61765630,false)) (pushSound (k:=(8752364542,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(8827862782,false)) (pushSound (k:=(8708308862,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step3757) step4350) step6362) step6775) step2872) step6258) step6776) step6831) step6832) step6833) step6801) step6834) step6835) step6561) step6836) step6837) step6828) step6838) (by decide +kernel)

theorem step6840 : meaning (558608842750,false) :=
  row_sound (r:=⟨558608842750,false,[(39,0)]⟩)
    (pushSound (k:=(8853028862,true)) (emptySound) step6839) (by decide +kernel)

theorem step6841 : meaning (2757632098302,true) :=
  row_sound (r:=⟨2757632098302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(26,20),(27,21),(33,22),(39,23),(41,24)]⟩)
    (pushSound (k:=(558608842750,false)) (pushSound (k:=(2207876284414,false)) (pushSound (k:=(2749042163710,false)) (pushSound (k:=(2757497880574,false)) (pushSound (k:=(558541733886,false)) (pushSound (k:=(558575288318,false)) (pushSound (k:=(2207859507198,false)) (pushSound (k:=(2207867895806,false)) (pushSound (k:=(558606745598,false)) (pushSound (k:=(8852504574,false)) (pushSound (k:=(2749041901566,false)) (pushSound (k:=(2199286218750,false)) (pushSound (k:=(2757632081918,false)) (pushSound (k:=(195977214,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(61765630,false)) (pushSound (k:=(8752364542,false)) (pushSound (k:=(78282238,false)) (pushSound (k:=(2207851118334,false)) (pushSound (k:=(8708308862,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(26115038,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6214) step6173) step3757) step4336) step6362) step6775) step2872) step6258) step6776) step6260) step6777) step6800) step6801) step6802) step6803) step6551) step6804) step6805) step6806) step6807) step6830) step6840) (by decide +kernel)

theorem step6842 : meaning (2774811967486,false) :=
  row_sound (r:=⟨2774811967486,false,[(34,0)]⟩)
    (pushSound (k:=(2757632098302,true)) (emptySound) step6841) (by decide +kernel)

theorem step6843 : meaning (11562583490558,false) :=
  row_sound (r:=⟨11562583490558,false,[(10,0)]⟩)
    (pushSound (k:=(17610734590,true)) (emptySound) step6230) (by decide +kernel)

theorem step6844 : meaning (11553993555966,false) :=
  row_sound (r:=⟨11553993555966,false,[(24,0)]⟩)
    (pushSound (k:=(11004220964862,true)) (emptySound) step6566) (by decide +kernel)

theorem step6845 : meaning (329938942,false) :=
  row_sound (r:=⟨329938942,false,[(7,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step6846 : meaning (111833086,false) :=
  row_sound (r:=⟨111833086,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step6847 : meaning (2199286071294,false) :=
  row_sound (r:=⟨2199286071294,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6848 : meaning (10995647414270,false) :=
  row_sound (r:=⟨10995647414270,false,[(13,0)]⟩)
    (pushSound (k:=(195583998,true)) (emptySound) FiniteStrategy.ThirteenCert.step1541) (by decide +kernel)

theorem step6849 : meaning (8796623765502,false) :=
  row_sound (r:=⟨8796623765502,false,[(28,0)]⟩)
    (pushSound (k:=(262307838,true)) (emptySound) step6799) (by decide +kernel)

theorem step6850 : meaning (529170430,false) :=
  row_sound (r:=⟨529170430,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step6851 : meaning (522878974,false) :=
  row_sound (r:=⟨522878974,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6852 : meaning (2199420305406,false) :=
  row_sound (r:=⟨2199420305406,false,[(10,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step6853 : meaning (2199286087678,false) :=
  row_sound (r:=⟨2199286087678,false,[(19,0)]⟩)
    (pushSound (k:=(262307838,true)) (emptySound) step6799) (by decide +kernel)

theorem step6854 : meaning (262815742,false) :=
  row_sound (r:=⟨262815742,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step6855 : meaning (531136510,false) :=
  row_sound (r:=⟨531136510,false,[(13,0)]⟩)
    (pushSound (k:=(195583998,true)) (emptySound) FiniteStrategy.ThirteenCert.step1541) (by decide +kernel)

theorem step6856 : meaning (530743294,false) :=
  row_sound (r:=⟨530743294,false,[(26,0)]⟩)
    (pushSound (k:=(463634430,true)) (emptySound) step6643) (by decide +kernel)

theorem step6857 : meaning (464158718,false) :=
  row_sound (r:=⟨464158718,false,[(19,0)]⟩)
    (pushSound (k:=(463634430,true)) (emptySound) step6643) (by decide +kernel)

theorem step6858 : meaning (397049854,false) :=
  row_sound (r:=⟨397049854,false,[(10,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step6859 : meaning (531267582,true) :=
  row_sound (r:=⟨531267582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(21,15),(23,16),(24,17),(25,18),(26,19),(27,20),(28,21)]⟩)
    (pushSound (k:=(262832126,false)) (pushSound (k:=(397049854,false)) (pushSound (k:=(464158718,false)) (pushSound (k:=(497713150,false)) (pushSound (k:=(514490366,false)) (pushSound (k:=(522878974,false)) (pushSound (k:=(529170430,false)) (pushSound (k:=(530743294,false)) (pushSound (k:=(531136510,false)) (pushSound (k:=(262815742,false)) (pushSound (k:=(195715070,false)) (pushSound (k:=(111833086,false)) (pushSound (k:=(329938942,false)) (pushSound (k:=(162167806,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(170557182,false)) (pushSound (k:=(84557694,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(35811054,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3990) RootLocalSteps.step105) step6173) step3774) step6569) step6174) step6179) step6845) step6846) step6573) step6854) step6855) step6856) step6850) step6851) step6556) step6373) step6857) step6858) step6833) (by decide +kernel)

theorem step6860 : meaning (8796624289790,false) :=
  row_sound (r:=⟨8796624289790,false,[(43,0)]⟩)
    (pushSound (k:=(531267582,true)) (emptySound) step6859) (by decide +kernel)

theorem step6861 : meaning (2199554523134,false) :=
  row_sound (r:=⟨2199554523134,false,[(41,0)]⟩)
    (pushSound (k:=(531267582,true)) (emptySound) step6859) (by decide +kernel)

theorem step6862 : meaning (10995647545342,true) :=
  row_sound (r:=⟨10995647545342,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(19,14),(21,15),(23,16),(24,17),(25,18),(26,19),(27,20),(28,21),(41,22),(43,23)]⟩)
    (pushSound (k:=(2199554523134,false)) (pushSound (k:=(8796624289790,false)) (pushSound (k:=(2199286087678,false)) (pushSound (k:=(2199420305406,false)) (pushSound (k:=(8796557180926,false)) (pushSound (k:=(497713150,false)) (pushSound (k:=(10995630768126,false)) (pushSound (k:=(522878974,false)) (pushSound (k:=(529170430,false)) (pushSound (k:=(8796623765502,false)) (pushSound (k:=(10995647414270,false)) (pushSound (k:=(2199286071294,false)) (pushSound (k:=(195715070,false)) (pushSound (k:=(111833086,false)) (pushSound (k:=(329938942,false)) (pushSound (k:=(162167806,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(170557182,false)) (pushSound (k:=(84557694,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(35811054,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step3990) RootLocalSteps.step105) step6173) step3774) step6569) step6174) step6179) step6845) step6846) step6573) step6847) step6848) step6849) step6850) step6851) step6506) step6373) step6659) step6852) step6853) step6860) step6861) (by decide +kernel)

theorem step6863 : meaning (11021417611262,false) :=
  row_sound (r:=⟨11021417611262,false,[(18,0)]⟩)
    (pushSound (k:=(10995647545342,true)) (emptySound) step6862) (by decide +kernel)

theorem step6864 : meaning (17493293054,false) :=
  row_sound (r:=⟨17493293054,false,[(8,0)]⟩)
    (pushSound (k:=(36075262,true)) (emptySound) step936) (by decide +kernel)

theorem step6865 : meaning (17359069182,false) :=
  row_sound (r:=⟨17359069182,false,[(12,0)]⟩)
    (pushSound (k:=(11423742,true)) (emptySound) step6257) (by decide +kernel)

theorem step6866 : meaning (8796607512574,false) :=
  row_sound (r:=⟨8796607512574,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step6867 : meaning (26282459134,false) :=
  row_sound (r:=⟨26282459134,false,[(12,0)]⟩)
    (pushSound (k:=(109998078,true)) (emptySound) step6474) (by decide +kernel)

theorem step6868 : meaning (26276167678,false) :=
  row_sound (r:=⟨26276167678,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6869 : meaning (8822344024062,false) :=
  row_sound (r:=⟨8822344024062,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6870 : meaning (8822310469630,false) :=
  row_sound (r:=⟨8822310469630,false,[(17,0)]⟩)
    (pushSound (k:=(447512574,true)) (emptySound) step6504) (by decide +kernel)

theorem step6871 : meaning (26150338558,false) :=
  row_sound (r:=⟨26150338558,false,[(10,0)]⟩)
    (pushSound (k:=(8869805054,true)) (emptySound) step6544) (by decide +kernel)

theorem step6872 : meaning (26016120830,false) :=
  row_sound (r:=⟨26016120830,false,[(10,0)]⟩)
    (pushSound (k:=(8735587326,true)) (emptySound) step6550) (by decide +kernel)

theorem step6873 : meaning (8813787643902,false) :=
  row_sound (r:=⟨8813787643902,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step6874 : meaning (26284556286,false) :=
  row_sound (r:=⟨26284556286,false,[(34,0)]⟩)
    (pushSound (k:=(9104687102,true)) (emptySound) step6563) (by decide +kernel)

theorem step6875 : meaning (8822377578494,true) :=
  row_sound (r:=⟨8822377578494,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(25,18),(26,19),(27,20),(28,21),(33,22),(34,23),(43,24)]⟩)
    (pushSound (k:=(26284556286,false)) (pushSound (k:=(8805197709310,false)) (pushSound (k:=(8813787643902,false)) (pushSound (k:=(26016120830,false)) (pushSound (k:=(26150338558,false)) (pushSound (k:=(8822310469630,false)) (pushSound (k:=(8822344024062,false)) (pushSound (k:=(26276167678,false)) (pushSound (k:=(26282459134,false)) (pushSound (k:=(9104162814,false)) (pushSound (k:=(8796607512574,false)) (pushSound (k:=(8796607643646,false)) (pushSound (k:=(8836235262,false)) (pushSound (k:=(17359069182,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(17493293054,false)) (pushSound (k:=(8805097044990,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(26007731966,false)) (pushSound (k:=(8691531646,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step4677) step6173) step6488) step4362) step6174) step6489) step6864) step6258) step6865) step6554) step6505) step6866) step6535) step6867) step6868) step6869) step6870) step6871) step6872) step6873) step6564) step6874) (by decide +kernel)

theorem step6876 : meaning (9372150169598,false) :=
  row_sound (r:=⟨9372150169598,false,[(24,0)]⟩)
    (pushSound (k:=(8822377578494,true)) (emptySound) step6875) (by decide +kernel)

theorem step6877 : meaning (2199537745918,false) :=
  row_sound (r:=⟨2199537745918,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step6878 : meaning (2225299423230,false) :=
  row_sound (r:=⟨2225299423230,false,[(6,0)]⟩)
    (pushSound (k:=(34238398,true)) (emptySound) step4888) (by decide +kernel)

theorem step6879 : meaning (26251001854,false) :=
  row_sound (r:=⟨26251001854,false,[(4,0)]⟩)
    (pushSound (k:=(2518766,true)) (emptySound) step3615) (by decide +kernel)

theorem step6880 : meaning (26217447422,false) :=
  row_sound (r:=⟨26217447422,false,[(17,0)]⟩)
    (pushSound (k:=(447512574,true)) (emptySound) step6504) (by decide +kernel)

theorem step6881 : meaning (2225173594110,false) :=
  row_sound (r:=⟨2225173594110,false,[(10,0)]⟩)
    (pushSound (k:=(8869805054,true)) (emptySound) step6544) (by decide +kernel)

theorem step6882 : meaning (2225039376382,false) :=
  row_sound (r:=⟨2225039376382,false,[(10,0)]⟩)
    (pushSound (k:=(8735587326,true)) (emptySound) step6550) (by decide +kernel)

theorem step6883 : meaning (2216717877246,false) :=
  row_sound (r:=⟨2216717877246,false,[(7,0)]⟩)
    (pushSound (k:=(101597054,true)) (emptySound) step6487) (by decide +kernel)

theorem step6884 : meaning (2225307811838,true) :=
  row_sound (r:=⟨2225307811838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(25,18),(26,19),(27,20),(28,21),(33,22),(34,23),(41,24)]⟩)
    (pushSound (k:=(26284556286,false)) (pushSound (k:=(2208127942654,false)) (pushSound (k:=(2216717877246,false)) (pushSound (k:=(2225039376382,false)) (pushSound (k:=(2225173594110,false)) (pushSound (k:=(26217447422,false)) (pushSound (k:=(26251001854,false)) (pushSound (k:=(2225299423230,false)) (pushSound (k:=(26282459134,false)) (pushSound (k:=(9104162814,false)) (pushSound (k:=(2199537745918,false)) (pushSound (k:=(514621438,false)) (pushSound (k:=(2207859490814,false)) (pushSound (k:=(17359069182,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(17493293054,false)) (pushSound (k:=(9004022782,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(2225030987518,false)) (pushSound (k:=(8691531646,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step4677) step6173) step6488) step4266) step6174) step6553) step6864) step6258) step6865) step6492) step6555) step6877) step6535) step6867) step6878) step6879) step6880) step6881) step6882) step6883) step6565) step6874) (by decide +kernel)

theorem step6885 : meaning (2775080402942,false) :=
  row_sound (r:=⟨2775080402942,false,[(24,0)]⟩)
    (pushSound (k:=(2225307811838,true)) (emptySound) step6884) (by decide +kernel)

theorem step6886 : meaning (11571173425150,true) :=
  row_sound (r:=⟨11571173425150,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(17,13),(18,14),(19,15),(21,16),(23,17),(24,18),(25,19),(26,20),(27,21),(28,22),(33,23),(34,24),(39,25),(41,26),(43,27)]⟩)
    (pushSound (k:=(2775080402942,false)) (pushSound (k:=(9372150169598,false)) (pushSound (k:=(11021417611262,false)) (pushSound (k:=(11553993555966,false)) (pushSound (k:=(11562583490558,false)) (pushSound (k:=(2774811967486,false)) (pushSound (k:=(2774946185214,false)) (pushSound (k:=(9372083060734,false)) (pushSound (k:=(9372116615166,false)) (pushSound (k:=(11021400834046,false)) (pushSound (k:=(2225316200446,false)) (pushSound (k:=(576055050238,false)) (pushSound (k:=(8805213962238,false)) (pushSound (k:=(11545403359230,false)) (pushSound (k:=(10995647676414,false)) (pushSound (k:=(2757632081918,false)) (pushSound (k:=(17375846398,false)) (pushSound (k:=(8702029822,false)) (pushSound (k:=(567265884158,false)) (pushSound (k:=(8822293691390,false)) (pushSound (k:=(346717694,false)) (pushSound (k:=(2225030987518,false)) (pushSound (k:=(8708308862,false)) (pushSound (k:=(42627006,false)) (pushSound (k:=(8884485086,false)) (pushSound (k:=(36073198,false)) (pushSound (k:=(159158,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) step4882) step4204) step6172) step6173) step3757) step4266) step6174) step6231) step1815) step6258) step6259) step6260) step6157) step6375) step6446) step6475) step6476) step6567) step6568) step6662) step6774) step6842) step6843) step6844) step6863) step6876) step6885) (by decide +kernel)

theorem step6887 : meaning (574521663717374,false) :=
  row_sound (r:=⟨574521663717374,false,[(29,0)]⟩)
    (pushSound (k:=(11571173425150,true)) (emptySound) step6886) (by decide +kernel)

theorem step6888 : meaning (34973838782,false) :=
  row_sound (r:=⟨34973838782,false,[(13,0)]⟩)
    (pushSound (k:=(9588158,true)) (emptySound) FiniteStrategy.ThirteenCert.step528) (by decide +kernel)

theorem step6890 : meaning (68828670,false) :=
  row_sound (r:=⟨68828670,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step6891 : meaning (344620542,false) :=
  row_sound (r:=⟨344620542,false,[(13,0)]⟩)
    (pushSound (k:=(9068030,true)) (emptySound) FiniteStrategy.ThirteenCert.step2410) (by decide +kernel)

theorem step6892 : meaning (35233889790,false) :=
  row_sound (r:=⟨35233889790,false,[(19,0)]⟩)
    (pushSound (k:=(605191678,true)) (emptySound) step4587) (by decide +kernel)

theorem step6893 : meaning (815431166,false) :=
  row_sound (r:=⟨815431166,false,[(19,0)]⟩)
    (pushSound (k:=(546471422,true)) (emptySound) step4598) (by decide +kernel)

theorem step6894 : meaning (614100414,false) :=
  row_sound (r:=⟨614100414,false,[(13,0)]⟩)
    (pushSound (k:=(9588158,true)) (emptySound) FiniteStrategy.ThirteenCert.step528) (by decide +kernel)

theorem step6895 : meaning (546864638,false) :=
  row_sound (r:=⟨546864638,false,[(6,0)]⟩)
    (pushSound (k:=(1600958,true)) (emptySound) step4942) (by decide +kernel)

theorem step6896 : meaning (76185086,false) :=
  row_sound (r:=⟨76185086,false,[(13,0)]⟩)
    (pushSound (k:=(9068030,true)) (emptySound) FiniteStrategy.ThirteenCert.step2410) (by decide +kernel)

theorem step6897 : meaning (605715966,false) :=
  row_sound (r:=⟨605715966,false,[(19,0)]⟩)
    (pushSound (k:=(605191678,true)) (emptySound) step4587) (by decide +kernel)

theorem step6898 : meaning (546995710,false) :=
  row_sound (r:=⟨546995710,false,[(19,0)]⟩)
    (pushSound (k:=(546471422,true)) (emptySound) step4598) (by decide +kernel)

theorem step6899 : meaning (77233662,false) :=
  row_sound (r:=⟨77233662,false,[(19,0)]⟩)
    (pushSound (k:=(76709374,true)) (emptySound) step4605) (by decide +kernel)

theorem step6900 : meaning (614104574,true) :=
  row_sound (r:=⟨614104574,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(20,14),(23,15),(26,16),(29,17)]⟩)
    (pushSound (k:=(77233662,false)) (pushSound (k:=(546995710,false)) (pushSound (k:=(605715966,false)) (pushSound (k:=(76185086,false)) (pushSound (k:=(613580286,false)) (pushSound (k:=(546864638,false)) (pushSound (k:=(68828670,false)) (pushSound (k:=(10116606,false)) (pushSound (k:=(614100478,false)) (pushSound (k:=(9074174,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(1604862,false)) (pushSound (k:=(68828542,false)) (pushSound (k:=(614100414,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step3592) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step6894) RootLocalSteps.step492) step3947) RootLocalSteps.step274) step1461) step4908) FiniteStrategy.ThirteenCert.step2363) step6890) step6895) step4588) step6896) step6897) step6898) step6899) (by decide +kernel)

theorem step6901 : meaning (34973842942,false) :=
  row_sound (r:=⟨34973842942,false,[(35,0)]⟩)
    (pushSound (k:=(614104574,true)) (emptySound) step6900) (by decide +kernel)

theorem step6902 : meaning (34705407486,false) :=
  row_sound (r:=⟨34705407486,false,[(19,0)]⟩)
    (pushSound (k:=(76709374,true)) (emptySound) step4605) (by decide +kernel)

theorem step6903 : meaning (882540030,false) :=
  row_sound (r:=⟨882540030,false,[(28,0)]⟩)
    (pushSound (k:=(614104574,true)) (emptySound) step6900) (by decide +kernel)

theorem step6904 : meaning (35242278398,true) :=
  row_sound (r:=⟨35242278398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(20,14),(23,15),(26,16),(28,17),(29,18),(35,19)]⟩)
    (pushSound (k:=(882540030,false)) (pushSound (k:=(34705407486,false)) (pushSound (k:=(34973842942,false)) (pushSound (k:=(815431166,false)) (pushSound (k:=(35233889790,false)) (pushSound (k:=(344620542,false)) (pushSound (k:=(613580286,false)) (pushSound (k:=(815300094,false)) (pushSound (k:=(68828670,false)) (pushSound (k:=(10116606,false)) (pushSound (k:=(34973838846,false)) (pushSound (k:=(277509630,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(270040318,false)) (pushSound (k:=(68828542,false)) (pushSound (k:=(34973838782,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(613576118,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) step3592) FiniteStrategy.ThirteenCert.step192) RootLocalSteps.step93) step6888) RootLocalSteps.step492) step4009) RootLocalSteps.step274) step1635) step4781) FiniteStrategy.ThirteenCert.step2363) step6890) step5745) step4588) step6891) step6892) step6893) step6901) step6902) step6903) (by decide +kernel)

theorem step6905 : meaning (1691659836227582,false) :=
  row_sound (r:=⟨1691659836227582,false,[(9,0)]⟩)
    (pushSound (k:=(35242278398,true)) (emptySound) step6904) (by decide +kernel)

theorem step6906 : meaning (68840894,false) :=
  row_sound (r:=⟨68840894,false,[(17,0)]⟩)
    (pushSound (k:=(1600958,true)) (emptySound) step4942) (by decide +kernel)

theorem step6908 : meaning (34430664190,false) :=
  row_sound (r:=⟨34430664190,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step6909 : meaning (809008638,false) :=
  row_sound (r:=⟨809008638,false,[(6,0)]⟩)
    (pushSound (k:=(1600958,true)) (emptySound) step4942) (by decide +kernel)

theorem step6910 : meaning (338329086,false) :=
  row_sound (r:=⟨338329086,false,[(8,0)]⟩)
    (pushSound (k:=(2653438,true)) (emptySound) step3945) (by decide +kernel)

theorem step6911 : meaning (538078718,false) :=
  row_sound (r:=⟨538078718,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

end Sylver.RootExtensions
