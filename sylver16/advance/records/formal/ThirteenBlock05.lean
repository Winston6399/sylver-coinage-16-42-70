import ThirteenBlock04

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step640 : meaning (10541054,true) :=
  row_sound (r:=⟨10541054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(21,12),(23,13)]⟩)
    (pushSound (k:=(2152446,false)) (pushSound (k:=(8443902,false)) (pushSound (k:=(10508286,false)) (pushSound (k:=(10524670,false)) (pushSound (k:=(2148350,false)) (pushSound (k:=(54270,false)) (pushSound (k:=(10540542,false)) (pushSound (k:=(8443646,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step630) step607) step614) step608) step621) step632) step638) step639) step626) step635) (by decide +kernel)

theorem step641 : meaning (11589630,false) :=
  row_sound (r:=⟨11589630,false,[(20,0)]⟩)
    (pushSound (k:=(10541054,true)) (emptySound) step640) (by decide +kernel)

theorem step642 : meaning (45144062,true) :=
  row_sound (r:=⟨45144062,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(20,12),(21,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(11589630,false)) (pushSound (k:=(36755454,false)) (pushSound (k:=(43046910,false)) (pushSound (k:=(44095486,false)) (pushSound (k:=(45111294,false)) (pushSound (k:=(11573246,false)) (pushSound (k:=(3196926,false)) (pushSound (k:=(33608702,false)) (pushSound (k:=(10540542,false)) (pushSound (k:=(9492222,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step554) step607) step175) step608) step609) step610) step611) step612) step628) step629) step637) step641) (by decide +kernel)

theorem step643 : meaning (45668350,false) :=
  row_sound (r:=⟨45668350,false,[(19,0)]⟩)
    (pushSound (k:=(45144062,true)) (emptySound) step642) (by decide +kernel)

theorem step644 : meaning (313710590,false) :=
  row_sound (r:=⟨313710590,false,[(17,0)]⟩)
    (pushSound (k:=(45144062,true)) (emptySound) step642) (by decide +kernel)

theorem step645 : meaning (563070,false) :=
  row_sound (r:=⟨563070,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step646 : meaning (4574,false) :=
  row_sound (r:=⟨4574,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step647 : meaning (37246,false) :=
  row_sound (r:=⟨37246,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step648 : meaning (53758,true) :=
  row_sound (r:=⟨53758,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(12,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(20990,false)) (pushSound (k:=(37374,false)) (pushSound (k:=(49662,false)) (pushSound (k:=(53502,false)) (pushSound (k:=(37246,false)) (pushSound (k:=(16830,false)) (pushSound (k:=(4574,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step83) step546) step101) step646) step550) step647) step109) step563) step587) step600) (by decide +kernel)

theorem step649 : meaning (11064830,false) :=
  row_sound (r:=⟨11064830,false,[(10,0)]⟩)
    (pushSound (k:=(53758,true)) (emptySound) step648) (by decide +kernel)

theorem step650 : meaning (34132990,false) :=
  row_sound (r:=⟨34132990,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step651 : meaning (2672638,false) :=
  row_sound (r:=⟨2672638,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step652 : meaning (562558,false) :=
  row_sound (r:=⟨562558,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step557) (by decide +kernel)

theorem step653 : meaning (558590,false) :=
  row_sound (r:=⟨558590,false,[(8,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step654 : meaning (2627070,false) :=
  row_sound (r:=⟨2627070,false,[(8,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step655 : meaning (38270,false) :=
  row_sound (r:=⟨38270,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step557) (by decide +kernel)

theorem step656 : meaning (5630,false) :=
  row_sound (r:=⟨5630,false,[(8,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step657 : meaning (38398,true) :=
  row_sound (r:=⟨38398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(5630,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(37374,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(38270,false)) (pushSound (k:=(1470,false)) (pushSound (k:=(4574,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step146) step646) step519) step655) step129) step587) step564) step656) (by decide +kernel)

theorem step658 : meaning (2135550,false) :=
  row_sound (r:=⟨2135550,false,[(21,0)]⟩)
    (pushSound (k:=(38398,true)) (emptySound) step657) (by decide +kernel)

theorem step659 : meaning (562686,false) :=
  row_sound (r:=⟨562686,false,[(19,0)]⟩)
    (pushSound (k:=(38398,true)) (emptySound) step657) (by decide +kernel)

theorem step660 : meaning (2659838,true) :=
  row_sound (r:=⟨2659838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(15,9),(19,10),(21,11)]⟩)
    (pushSound (k:=(562686,false)) (pushSound (k:=(2135550,false)) (pushSound (k:=(2627070,false)) (pushSound (k:=(558590,false)) (pushSound (k:=(37374,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(562558,false)) (pushSound (k:=(1470,false)) (pushSound (k:=(4574,false)) (pushSound (k:=(1262,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step146) step646) step519) step652) step129) step587) step653) step654) step658) step659) (by decide +kernel)

theorem step661 : meaning (11048958,false) :=
  row_sound (r:=⟨11048958,false,[(9,0)]⟩)
    (pushSound (k:=(2659838,true)) (emptySound) step660) (by decide +kernel)

theorem step662 : meaning (44587006,false) :=
  row_sound (r:=⟨44587006,false,[(8,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step663 : meaning (42522622,false) :=
  row_sound (r:=⟨42522622,false,[(19,0)]⟩)
    (pushSound (k:=(41998334,true)) (emptySound) step627) (by decide +kernel)

theorem step664 : meaning (36231166,false) :=
  row_sound (r:=⟨36231166,false,[(19,0)]⟩)
    (pushSound (k:=(35706878,true)) (emptySound) step636) (by decide +kernel)

theorem step665 : meaning (11065342,false) :=
  row_sound (r:=⟨11065342,false,[(19,0)]⟩)
    (pushSound (k:=(10541054,true)) (emptySound) step640) (by decide +kernel)

theorem step666 : meaning (44619774,true) :=
  row_sound (r:=⟨44619774,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(21,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(11065342,false)) (pushSound (k:=(36231166,false)) (pushSound (k:=(42522622,false)) (pushSound (k:=(44095486,false)) (pushSound (k:=(44587006,false)) (pushSound (k:=(11048958,false)) (pushSound (k:=(2672638,false)) (pushSound (k:=(34132990,false)) (pushSound (k:=(11064830,false)) (pushSound (k:=(8443646,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step630) step645) step614) step649) step650) step651) step661) step662) step628) step663) step664) step665) (by decide +kernel)

theorem step667 : meaning (313186302,false) :=
  row_sound (r:=⟨313186302,false,[(17,0)]⟩)
    (pushSound (k:=(44619774,true)) (emptySound) step666) (by decide +kernel)

theorem step668 : meaning (1099710,false) :=
  row_sound (r:=⟨1099710,false,[(10,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step669 : meaning (8967678,false) :=
  row_sound (r:=⟨8967678,false,[(10,0)]⟩)
    (pushSound (k:=(53758,true)) (emptySound) step648) (by decide +kernel)

theorem step670 : meaning (1624062,false) :=
  row_sound (r:=⟨1624062,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step671 : meaning (10000382,false) :=
  row_sound (r:=⟨10000382,false,[(8,0)]⟩)
    (pushSound (k:=(9475838,true)) (emptySound) step164) (by decide +kernel)

theorem step672 : meaning (529790,false) :=
  row_sound (r:=⟨529790,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step557) (by decide +kernel)

theorem step673 : meaning (542206,false) :=
  row_sound (r:=⟨542206,false,[(8,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step674 : meaning (529918,false) :=
  row_sound (r:=⟨529918,false,[(8,0)]⟩)
    (pushSound (k:=(5374,true)) (emptySound) step158) (by decide +kernel)

theorem step675 : meaning (5502,false) :=
  row_sound (r:=⟨5502,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step557) (by decide +kernel)

theorem step676 : meaning (22014,true) :=
  row_sound (r:=⟨22014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(14,9)]⟩)
    (pushSound (k:=(5630,false)) (pushSound (k:=(17918,false)) (pushSound (k:=(20990,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(5502,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(4574,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step125) step646) step516) step675) step130) step600) step565) step656) (by decide +kernel)

theorem step677 : meaning (8410622,false) :=
  row_sound (r:=⟨8410622,false,[(23,0)]⟩)
    (pushSound (k:=(22014,true)) (emptySound) step676) (by decide +kernel)

theorem step678 : meaning (546302,false) :=
  row_sound (r:=⟨546302,false,[(19,0)]⟩)
    (pushSound (k:=(22014,true)) (emptySound) step676) (by decide +kernel)

theorem step679 : meaning (8934910,true) :=
  row_sound (r:=⟨8934910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(14,9),(19,10),(23,11)]⟩)
    (pushSound (k:=(546302,false)) (pushSound (k:=(8410622,false)) (pushSound (k:=(529918,false)) (pushSound (k:=(542206,false)) (pushSound (k:=(20990,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(529790,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(4574,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step125) step646) step516) step672) step130) step600) step673) step674) step677) step678) (by decide +kernel)

theorem step680 : meaning (43538430,false) :=
  row_sound (r:=⟨43538430,false,[(9,0)]⟩)
    (pushSound (k:=(8934910,true)) (emptySound) step679) (by decide +kernel)

theorem step681 : meaning (1103614,false) :=
  row_sound (r:=⟨1103614,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step682 : meaning (1099774,false) :=
  row_sound (r:=⟨1099774,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step683 : meaning (1087486,false) :=
  row_sound (r:=⟨1087486,false,[(9,0)]⟩)
    (pushSound (k:=(38398,true)) (emptySound) step657) (by decide +kernel)

theorem step684 : meaning (34625534,false) :=
  row_sound (r:=⟨34625534,false,[(9,0)]⟩)
    (pushSound (k:=(22014,true)) (emptySound) step676) (by decide +kernel)

theorem step685 : meaning (1103870,false) :=
  row_sound (r:=⟨1103870,false,[(20,0)]⟩)
    (pushSound (k:=(55294,true)) (emptySound) step624) (by decide +kernel)

theorem step686 : meaning (34658302,true) :=
  row_sound (r:=⟨34658302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(20,12),(25,13)]⟩)
    (pushSound (k:=(1103870,false)) (pushSound (k:=(33609726,false)) (pushSound (k:=(34625534,false)) (pushSound (k:=(1087486,false)) (pushSound (k:=(1099774,false)) (pushSound (k:=(33608702,false)) (pushSound (k:=(54782,false)) (pushSound (k:=(1103614,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step668) step607) step681) step620) step609) step682) step683) step684) step625) step685) (by decide +kernel)

theorem step687 : meaning (35182590,false) :=
  row_sound (r:=⟨35182590,false,[(19,0)]⟩)
    (pushSound (k:=(34658302,true)) (emptySound) step686) (by decide +kernel)

theorem step688 : meaning (9476094,false) :=
  row_sound (r:=⟨9476094,false,[(9,0)]⟩)
    (pushSound (k:=(38398,true)) (emptySound) step657) (by decide +kernel)

theorem step689 : meaning (9459710,false) :=
  row_sound (r:=⟨9459710,false,[(10,0)]⟩)
    (pushSound (k:=(21502,true)) (emptySound) step602) (by decide +kernel)

theorem step690 : meaning (9492478,true) :=
  row_sound (r:=⟨9492478,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(20,12),(23,13)]⟩)
    (pushSound (k:=(1103870,false)) (pushSound (k:=(8443902,false)) (pushSound (k:=(9459710,false)) (pushSound (k:=(9476094,false)) (pushSound (k:=(1099774,false)) (pushSound (k:=(54270,false)) (pushSound (k:=(8443390,false)) (pushSound (k:=(9492222,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step668) step607) step175) step615) step621) step682) step688) step689) step626) step685) (by decide +kernel)

theorem step691 : meaning (10016766,false) :=
  row_sound (r:=⟨10016766,false,[(19,0)]⟩)
    (pushSound (k:=(9492478,true)) (emptySound) step690) (by decide +kernel)

theorem step692 : meaning (43571198,true) :=
  row_sound (r:=⟨43571198,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(20,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(10016766,false)) (pushSound (k:=(35182590,false)) (pushSound (k:=(42522622,false)) (pushSound (k:=(43046910,false)) (pushSound (k:=(43538430,false)) (pushSound (k:=(10000382,false)) (pushSound (k:=(1624062,false)) (pushSound (k:=(34132990,false)) (pushSound (k:=(8967678,false)) (pushSound (k:=(9492222,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step668) step645) step175) step669) step650) step670) step671) step680) step629) step663) step687) step691) (by decide +kernel)

theorem step693 : meaning (312137726,false) :=
  row_sound (r:=⟨312137726,false,[(17,0)]⟩)
    (pushSound (k:=(43571198,true)) (emptySound) step692) (by decide +kernel)

theorem step694 : meaning (2676222,false) :=
  row_sound (r:=⟨2676222,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step695 : meaning (3721214,false) :=
  row_sound (r:=⟨3721214,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step696 : meaning (3708926,false) :=
  row_sound (r:=⟨3708926,false,[(9,0)]⟩)
    (pushSound (k:=(2659838,true)) (emptySound) step660) (by decide +kernel)

theorem step697 : meaning (2119166,false) :=
  row_sound (r:=⟨2119166,false,[(21,0)]⟩)
    (pushSound (k:=(22014,true)) (emptySound) step676) (by decide +kernel)

theorem step698 : meaning (2643454,true) :=
  row_sound (r:=⟨2643454,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(12,8),(14,9),(19,10),(21,11)]⟩)
    (pushSound (k:=(546302,false)) (pushSound (k:=(2119166,false)) (pushSound (k:=(2627070,false)) (pushSound (k:=(542206,false)) (pushSound (k:=(20990,false)) (pushSound (k:=(21758,false)) (pushSound (k:=(529790,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(4574,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step125) step646) step516) step672) step130) step600) step673) step654) step697) step678) (by decide +kernel)

theorem step699 : meaning (37246974,false) :=
  row_sound (r:=⟨37246974,false,[(9,0)]⟩)
    (pushSound (k:=(2643454,true)) (emptySound) step698) (by decide +kernel)

theorem step700 : meaning (3184638,false) :=
  row_sound (r:=⟨3184638,false,[(10,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) step590) (by decide +kernel)

theorem step701 : meaning (3168254,false) :=
  row_sound (r:=⟨3168254,false,[(10,0)]⟩)
    (pushSound (k:=(21502,true)) (emptySound) step602) (by decide +kernel)

theorem step702 : meaning (3201022,true) :=
  row_sound (r:=⟨3201022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1103870,false)) (pushSound (k:=(2152446,false)) (pushSound (k:=(3168254,false)) (pushSound (k:=(3184638,false)) (pushSound (k:=(3196926,false)) (pushSound (k:=(54270,false)) (pushSound (k:=(2151934,false)) (pushSound (k:=(1103614,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step554) step607) step681) step631) step621) step610) step700) step701) step635) step685) (by decide +kernel)

theorem step703 : meaning (3725310,false) :=
  row_sound (r:=⟨3725310,false,[(19,0)]⟩)
    (pushSound (k:=(3201022,true)) (emptySound) step702) (by decide +kernel)

theorem step704 : meaning (37279742,true) :=
  row_sound (r:=⟨37279742,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(20,13),(21,14),(25,15)]⟩)
    (pushSound (k:=(3725310,false)) (pushSound (k:=(35182590,false)) (pushSound (k:=(36231166,false)) (pushSound (k:=(36755454,false)) (pushSound (k:=(37246974,false)) (pushSound (k:=(3708926,false)) (pushSound (k:=(3721214,false)) (pushSound (k:=(34132990,false)) (pushSound (k:=(2676222,false)) (pushSound (k:=(1103614,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step554) step645) step681) step694) step650) step695) step696) step699) step637) step664) step687) step703) (by decide +kernel)

theorem step705 : meaning (305846270,false) :=
  row_sound (r:=⟨305846270,false,[(17,0)]⟩)
    (pushSound (k:=(37279742,true)) (emptySound) step704) (by decide +kernel)

theorem step706 : meaning (578558,false) :=
  row_sound (r:=⟨578558,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step707 : meaning (12097534,false) :=
  row_sound (r:=⟨12097534,false,[(8,0)]⟩)
    (pushSound (k:=(9475838,true)) (emptySound) step164) (by decide +kernel)

theorem step708 : meaning (541662,false) :=
  row_sound (r:=⟨541662,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step709 : meaning (1982,false) :=
  row_sound (r:=⟨1982,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step710 : meaning (18366,true) :=
  row_sound (r:=⟨18366,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(10,7),(14,8)]⟩)
    (pushSound (k:=(1982,false)) (pushSound (k:=(17342,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(1726,false)) (pushSound (k:=(1854,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(686,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step86) step26) step74) step166) step516) step552) step709) (by decide +kernel)

theorem step711 : meaning (1066942,false) :=
  row_sound (r:=⟨1066942,false,[(20,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step712 : meaning (1918,false) :=
  row_sound (r:=⟨1918,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step713 : meaning (382,false) :=
  row_sound (r:=⟨382,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step714 : meaning (16894,true) :=
  row_sound (r:=⟨16894,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(14,7)]⟩)
    (pushSound (k:=(510,false)) (pushSound (k:=(16638,false)) (pushSound (k:=(382,false)) (pushSound (k:=(16830,false)) (pushSound (k:=(478,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step83) step546) step101) step556) step550) step713) step107) step579) (by decide +kernel)

theorem step715 : meaning (541694,false) :=
  row_sound (r:=⟨541694,false,[(9,0)]⟩)
    (pushSound (k:=(16894,true)) (emptySound) step714) (by decide +kernel)

theorem step716 : meaning (3672062,false) :=
  row_sound (r:=⟨3672062,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step717 : meaning (1050622,false) :=
  row_sound (r:=⟨1050622,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step718 : meaning (18430,false) :=
  row_sound (r:=⟨18430,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step719 : meaning (1067006,true) :=
  row_sound (r:=⟨1067006,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(14,9),(20,10)]⟩)
    (pushSound (k:=(18430,false)) (pushSound (k:=(1050622,false)) (pushSound (k:=(17406,false)) (pushSound (k:=(17918,false)) (pushSound (k:=(18174,false)) (pushSound (k:=(1918,false)) (pushSound (k:=(1066942,false)) (pushSound (k:=(17374,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step42) step711) step712) step152) step565) step601) step717) step718) (by decide +kernel)

theorem step720 : meaning (3164158,false) :=
  row_sound (r:=⟨3164158,false,[(21,0)]⟩)
    (pushSound (k:=(1067006,true)) (emptySound) step719) (by decide +kernel)

theorem step721 : meaning (2639870,false) :=
  row_sound (r:=⟨2639870,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step722 : meaning (1591294,false) :=
  row_sound (r:=⟨1591294,false,[(19,0)]⟩)
    (pushSound (k:=(1067006,true)) (emptySound) step719) (by decide +kernel)

theorem step723 : meaning (3688446,true) :=
  row_sound (r:=⟨3688446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(14,9),(19,10),(20,11),(21,12)]⟩)
    (pushSound (k:=(1591294,false)) (pushSound (k:=(2639870,false)) (pushSound (k:=(3164158,false)) (pushSound (k:=(3672062,false)) (pushSound (k:=(541694,false)) (pushSound (k:=(542206,false)) (pushSound (k:=(18174,false)) (pushSound (k:=(1918,false)) (pushSound (k:=(1066942,false)) (pushSound (k:=(541662,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step708) step711) step712) step152) step673) step715) step716) step720) step721) step722) (by decide +kernel)

theorem step724 : meaning (12081150,false) :=
  row_sound (r:=⟨12081150,false,[(12,0)]⟩)
    (pushSound (k:=(3688446,true)) (emptySound) step723) (by decide +kernel)

theorem step725 : meaning (12113918,true) :=
  row_sound (r:=⟨12113918,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(19,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3725310,false)) (pushSound (k:=(10016766,false)) (pushSound (k:=(11065342,false)) (pushSound (k:=(11589630,false)) (pushSound (k:=(12081150,false)) (pushSound (k:=(12097534,false)) (pushSound (k:=(3721214,false)) (pushSound (k:=(578558,false)) (pushSound (k:=(11064830,false)) (pushSound (k:=(9492222,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step49) step554) step645) step175) step649) step706) step695) step707) step724) step641) step665) step691) step703) (by decide +kernel)

theorem step726 : meaning (280680446,false) :=
  row_sound (r:=⟨280680446,false,[(17,0)]⟩)
    (pushSound (k:=(12113918,true)) (emptySound) step725) (by decide +kernel)

theorem step727 : meaning (45799422,false) :=
  row_sound (r:=⟨45799422,false,[(8,0)]⟩)
    (pushSound (k:=(43177726,true)) (emptySound) step185) (by decide +kernel)

theorem step728 : meaning (314234878,true) :=
  row_sound (r:=⟨314234878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(19,13),(20,14),(21,15),(23,16),(25,17),(28,18)]⟩)
    (pushSound (k:=(45799422,false)) (pushSound (k:=(280680446,false)) (pushSound (k:=(305846270,false)) (pushSound (k:=(312137726,false)) (pushSound (k:=(313186302,false)) (pushSound (k:=(313710590,false)) (pushSound (k:=(45668350,false)) (pushSound (k:=(45766654,false)) (pushSound (k:=(12228606,false)) (pushSound (k:=(3852286,false)) (pushSound (k:=(34264062,false)) (pushSound (k:=(279631358,false)) (pushSound (k:=(311613182,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(3196862,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step39) step554) step555) step186) step570) step571) step572) step594) step606) step643) step644) step667) step693) step705) step726) step727) (by decide +kernel)

theorem step729 : meaning (2200411232254,false) :=
  row_sound (r:=⟨2200411232254,false,[(30,0)]⟩)
    (pushSound (k:=(314234878,true)) (emptySound) step728) (by decide +kernel)

theorem step730 : meaning (11718590,false) :=
  row_sound (r:=⟨11718590,false,[(7,0)]⟩)
    (pushSound (k:=(167742,true)) (emptySound) step78) (by decide +kernel)

theorem step731 : meaning (4362110,false) :=
  row_sound (r:=⟨4362110,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step732 : meaning (10145278,false) :=
  row_sound (r:=⟨10145278,false,[(6,0)]⟩)
    (pushSound (k:=(9588158,true)) (emptySound) step528) (by decide +kernel)

theorem step733 : meaning (2486,false) :=
  row_sound (r:=⟨2486,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step734 : meaning (559854,false) :=
  row_sound (r:=⟨559854,false,[(19,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step735 : meaning (2263998,false) :=
  row_sound (r:=⟨2263998,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step736 : meaning (166398,false) :=
  row_sound (r:=⟨166398,false,[(8,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step305) (by decide +kernel)

theorem step737 : meaning (2755582,false) :=
  row_sound (r:=⟨2755582,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step738 : meaning (35774,false) :=
  row_sound (r:=⟨35774,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step739 : meaning (559870,false) :=
  row_sound (r:=⟨559870,false,[(9,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step305) (by decide +kernel)

theorem step740 : meaning (35326,false) :=
  row_sound (r:=⟨35326,false,[(8,0)]⟩)
    (pushSound (k:=(35070,true)) (emptySound) step305) (by decide +kernel)

theorem step741 : meaning (446,false) :=
  row_sound (r:=⟨446,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step742 : meaning (33150,false) :=
  row_sound (r:=⟨33150,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step743 : meaning (33278,true) :=
  row_sound (r:=⟨33278,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(15,7)]⟩)
    (pushSound (k:=(510,false)) (pushSound (k:=(33022,false)) (pushSound (k:=(33150,false)) (pushSound (k:=(446,false)) (pushSound (k:=(478,false)) (pushSound (k:=(238,false)) (pushSound (k:=(438,false)) (pushSound (k:=(170,false)) (emptySound) step83) step546) step101) step556) step741) step742) step106) step579) (by decide +kernel)

theorem step744 : meaning (558078,false) :=
  row_sound (r:=⟨558078,false,[(9,0)]⟩)
    (pushSound (k:=(33278,true)) (emptySound) step743) (by decide +kernel)

theorem step745 : meaning (527358,false) :=
  row_sound (r:=⟨527358,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step746 : meaning (35838,false) :=
  row_sound (r:=⟨35838,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step747 : meaning (560126,true) :=
  row_sound (r:=⟨560126,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(15,9),(19,10)]⟩)
    (pushSound (k:=(35838,false)) (pushSound (k:=(527358,false)) (pushSound (k:=(558078,false)) (pushSound (k:=(35326,false)) (pushSound (k:=(559870,false)) (pushSound (k:=(35710,false)) (pushSound (k:=(35774,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(559854,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step733) step734) step43) step738) step536) step739) step740) step744) step745) step746) (by decide +kernel)

theorem step748 : meaning (2657278,false) :=
  row_sound (r:=⟨2657278,false,[(21,0)]⟩)
    (pushSound (k:=(560126,true)) (emptySound) step747) (by decide +kernel)

theorem step749 : meaning (2264062,false) :=
  row_sound (r:=⟨2264062,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step750 : meaning (691198,false) :=
  row_sound (r:=⟨691198,false,[(17,0)]⟩)
    (pushSound (k:=(560126,true)) (emptySound) step747) (by decide +kernel)

theorem step751 : meaning (2788350,true) :=
  row_sound (r:=⟨2788350,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(15,9),(17,10),(19,11),(21,12)]⟩)
    (pushSound (k:=(691198,false)) (pushSound (k:=(2264062,false)) (pushSound (k:=(2657278,false)) (pushSound (k:=(2755582,false)) (pushSound (k:=(689150,false)) (pushSound (k:=(166398,false)) (pushSound (k:=(690942,false)) (pushSound (k:=(35710,false)) (pushSound (k:=(2263998,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(559854,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step733) step734) step43) step735) step536) step306) step736) step584) step737) step748) step749) step750) (by decide +kernel)

theorem step752 : meaning (2804734,false) :=
  row_sound (r:=⟨2804734,false,[(14,0)]⟩)
    (pushSound (k:=(2788350,true)) (emptySound) step751) (by decide +kernel)

theorem step753 : meaning (42966093822,false) :=
  row_sound (r:=⟨42966093822,false,[(10,0)]⟩)
    (pushSound (k:=(2788350,true)) (emptySound) step751) (by decide +kernel)

theorem step754 : meaning (8540094,false) :=
  row_sound (r:=⟨8540094,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step755 : meaning (135038,false) :=
  row_sound (r:=⟨135038,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step756 : meaning (19894,false) :=
  row_sound (r:=⟨19894,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step757 : meaning (3454,false) :=
  row_sound (r:=⟨3454,false,[(5,0)]⟩)
    (pushSound (k:=(2398,true)) (emptySound) step37) (by decide +kernel)

theorem step758 : meaning (18942,false) :=
  row_sound (r:=⟨18942,false,[(8,0)]⟩)
    (pushSound (k:=(18686,true)) (emptySound) step254) (by decide +kernel)

theorem step759 : meaning (527870,false) :=
  row_sound (r:=⟨527870,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step760 : meaning (3582,false) :=
  row_sound (r:=⟨3582,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step761 : meaning (19966,true) :=
  row_sound (r:=⟨19966,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(14,9)]⟩)
    (pushSound (k:=(3582,false)) (pushSound (k:=(17918,false)) (pushSound (k:=(18942,false)) (pushSound (k:=(19710,false)) (pushSound (k:=(3454,false)) (pushSound (k:=(19902,false)) (pushSound (k:=(2526,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(170,false)) (emptySound) step83) step756) step192) step41) step524) step757) step239) step758) step565) step760) (by decide +kernel)

theorem step762 : meaning (8408574,false) :=
  row_sound (r:=⟨8408574,false,[(23,0)]⟩)
    (pushSound (k:=(19966,true)) (emptySound) step761) (by decide +kernel)

theorem step763 : meaning (544254,false) :=
  row_sound (r:=⟨544254,false,[(19,0)]⟩)
    (pushSound (k:=(19966,true)) (emptySound) step761) (by decide +kernel)

theorem step764 : meaning (8932862,true) :=
  row_sound (r:=⟨8932862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(14,9),(19,10),(23,11)]⟩)
    (pushSound (k:=(544254,false)) (pushSound (k:=(8408574,false)) (pushSound (k:=(527870,false)) (pushSound (k:=(542206,false)) (pushSound (k:=(18942,false)) (pushSound (k:=(543998,false)) (pushSound (k:=(3454,false)) (pushSound (k:=(19902,false)) (pushSound (k:=(2526,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(170,false)) (emptySound) step83) step756) step192) step41) step524) step757) step238) step758) step673) step759) step762) step763) (by decide +kernel)

theorem step765 : meaning (9063934,false) :=
  row_sound (r:=⟨9063934,false,[(17,0)]⟩)
    (pushSound (k:=(8932862,true)) (emptySound) step764) (by decide +kernel)

theorem step766 : meaning (2771966,false) :=
  row_sound (r:=⟨2771966,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step767 : meaning (2770942,false) :=
  row_sound (r:=⟨2770942,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
