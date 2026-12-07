import RootExtension17
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step4608 : meaning (35244375550,false) :=
  row_sound (r:=⟨35244375550,false,[(19,0)]⟩)
    (pushSound (k:=(615677438,true)) (emptySound) step4607) (by decide +kernel)

theorem step4611 : meaning (535230,false) :=
  row_sound (r:=⟨535230,false,[(7,0)]⟩)
    (pushSound (k:=(2622,true)) (emptySound) FiniteStrategy.ThirteenCert.step67) (by decide +kernel)

theorem step4613 : meaning (19390,false) :=
  row_sound (r:=⟨19390,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) FiniteStrategy.ThirteenCert.step87) (by decide +kernel)

theorem step4614 : meaning (27582,false) :=
  row_sound (r:=⟨27582,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step4615 : meaning (551870,true) :=
  row_sound (r:=⟨551870,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(11,7),(13,8),(14,9),(19,10)]⟩)
    (pushSound (k:=(27582,false)) (pushSound (k:=(535486,false)) (pushSound (k:=(19390,false)) (pushSound (k:=(549822,false)) (pushSound (k:=(27070,false)) (pushSound (k:=(535230,false)) (pushSound (k:=(2878,false)) (pushSound (k:=(549790,false)) (pushSound (k:=(10926,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step851) step3601) RootLocalSteps.step44) FiniteStrategy.ThirteenCert.step73) step4611) RootLocalSteps.step191) step72) step4613) step3677) step4614) (by decide +kernel)

theorem step4616 : meaning (545942462,false) :=
  row_sound (r:=⟨545942462,false,[(17,0)]⟩)
    (pushSound (k:=(551870,true)) (emptySound) step4615) (by decide +kernel)

theorem step4617 : meaning (9138236414,false) :=
  row_sound (r:=⟨9138236414,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4618 : meaning (17199684606,false) :=
  row_sound (r:=⟨17199684606,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step4620 : meaning (141822,false) :=
  row_sound (r:=⟨141822,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step4623 : meaning (10750,false) :=
  row_sound (r:=⟨10750,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step4625 : meaning (14846,true) :=
  row_sound (r:=⟨14846,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9)]⟩)
    (pushSound (k:=(6654,false)) (pushSound (k:=(10750,false)) (pushSound (k:=(12798,false)) (pushSound (k:=(14590,false)) (pushSound (k:=(14718,false)) (pushSound (k:=(10686,false)) (pushSound (k:=(14814,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) FiniteStrategy.ThirteenCert.step733) FiniteStrategy.ThirteenCert.step189) RootLocalSteps.step85) step3674) RootLocalSteps.step333) RootLocalSteps.step211) RootLocalSteps.step161) step4623) FiniteStrategy.ThirteenCert.step929) (by decide +kernel)

theorem step4626 : meaning (2111998,false) :=
  row_sound (r:=⟨2111998,false,[(21,0)]⟩)
    (pushSound (k:=(14846,true)) (emptySound) step4625) (by decide +kernel)

theorem step4627 : meaning (145918,false) :=
  row_sound (r:=⟨145918,false,[(17,0)]⟩)
    (pushSound (k:=(14846,true)) (emptySound) step4625) (by decide +kernel)

theorem step4628 : meaning (2243070,true) :=
  row_sound (r:=⟨2243070,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(12,8),(13,9),(17,10),(21,11)]⟩)
    (pushSound (k:=(145918,false)) (pushSound (k:=(2111998,false)) (pushSound (k:=(2234878,false)) (pushSound (k:=(141822,false)) (pushSound (k:=(143870,false)) (pushSound (k:=(2111742,false)) (pushSound (k:=(14718,false)) (pushSound (k:=(141758,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(2286,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(170,false)) (emptySound) FiniteStrategy.ThirteenCert.step83) FiniteStrategy.ThirteenCert.step733) FiniteStrategy.ThirteenCert.step189) RootLocalSteps.step93) RootLocalSteps.step306) RootLocalSteps.step333) RootLocalSteps.step210) RootLocalSteps.step157) step4620) FiniteStrategy.ThirteenCert.step926) step4626) step4627) (by decide +kernel)

theorem step4629 : meaning (8601353214,false) :=
  row_sound (r:=⟨8601353214,false,[(9,0)]⟩)
    (pushSound (k:=(2243070,true)) (emptySound) step4628) (by decide +kernel)

theorem step4630 : meaning (833387518,false) :=
  row_sound (r:=⟨833387518,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4632 : meaning (545942526,false) :=
  row_sound (r:=⟨545942526,false,[(11,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step4633 : meaning (17456126,false) :=
  row_sound (r:=⟨17456126,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step4642 : meaning (9059326,false) :=
  row_sound (r:=⟨9059326,false,[(13,0)]⟩)
    (pushSound (k:=(662526,true)) (emptySound) FiniteStrategy.ThirteenCert.step1139) (by decide +kernel)

theorem step4643 : meaning (562592766,false) :=
  row_sound (r:=⟨562592766,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4644 : meaning (25328638,false) :=
  row_sound (r:=⟨25328638,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step4646 : meaning (682942,false) :=
  row_sound (r:=⟨682942,false,[(14,0)]⟩)
    (pushSound (k:=(666558,true)) (emptySound) step3679) (by decide +kernel)

theorem step4647 : meaning (683006,false) :=
  row_sound (r:=⟨683006,false,[(11,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step4648 : meaning (670718,false) :=
  row_sound (r:=⟨670718,false,[(6,0)]⟩)
    (pushSound (k:=(666558,true)) (emptySound) step3679) (by decide +kernel)

theorem step4649 : meaning (17333246,false) :=
  row_sound (r:=⟨17333246,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4650 : meaning (16940030,false) :=
  row_sound (r:=⟨16940030,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step4658 : meaning (687102,false) :=
  row_sound (r:=⟨687102,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4659 : meaning (17464318,true) :=
  row_sound (r:=⟨17464318,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(24,14)]⟩)
    (pushSound (k:=(687102,false)) (pushSound (k:=(16940030,false)) (pushSound (k:=(17333246,false)) (pushSound (k:=(670718,false)) (pushSound (k:=(17456126,false)) (pushSound (k:=(683006,false)) (pushSound (k:=(17462270,false)) (pushSound (k:=(162302,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(539518,false)) (pushSound (k:=(682942,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) RootLocalSteps.step105) step4646) step3717) step4092) step4563) step1384) step4647) step4633) step4648) step4649) step4650) step4658) (by decide +kernel)

theorem step4660 : meaning (554335230,false) :=
  row_sound (r:=⟨554335230,false,[(29,0)]⟩)
    (pushSound (k:=(17464318,true)) (emptySound) step4659) (by decide +kernel)

theorem step4661 : meaning (545946622,false) :=
  row_sound (r:=⟨545946622,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4662 : meaning (25852926,false) :=
  row_sound (r:=⟨25852926,false,[(23,0)]⟩)
    (pushSound (k:=(17464318,true)) (emptySound) step4659) (by decide +kernel)

theorem step4663 : meaning (562723838,true) :=
  row_sound (r:=⟨562723838,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(23,14),(24,15),(29,16)]⟩)
    (pushSound (k:=(25852926,false)) (pushSound (k:=(545946622,false)) (pushSound (k:=(554335230,false)) (pushSound (k:=(25328638,false)) (pushSound (k:=(562592766,false)) (pushSound (k:=(9059326,false)) (pushSound (k:=(17456126,false)) (pushSound (k:=(545942526,false)) (pushSound (k:=(25850878,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(539518,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) RootLocalSteps.step92) step4616) step3717) step4092) RootLocalSteps.step274) step1636) step4632) step4633) step4642) step4643) step4644) step4660) step4661) step4662) (by decide +kernel)

theorem step4664 : meaning (550320634878,false) :=
  row_sound (r:=⟨550320634878,false,[(21,0)]⟩)
    (pushSound (k:=(562723838,true)) (emptySound) step4663) (by decide +kernel)

theorem step4665 : meaning (8886057982,false) :=
  row_sound (r:=⟨8886057982,false,[(8,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4666 : meaning (576357039102,false) :=
  row_sound (r:=⟨576357039102,false,[(18,0)]⟩)
    (pushSound (k:=(562723838,true)) (emptySound) step4663) (by decide +kernel)

theorem step4667 : meaning (2259454,false) :=
  row_sound (r:=⟨2259454,false,[(14,0)]⟩)
    (pushSound (k:=(2243070,true)) (emptySound) step4628) (by decide +kernel)

theorem step4668 : meaning (539651070,false) :=
  row_sound (r:=⟨539651070,false,[(11,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step4669 : meaning (19553278,false) :=
  row_sound (r:=⟨19553278,false,[(5,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step4670 : meaning (2767870,false) :=
  row_sound (r:=⟨2767870,false,[(6,0)]⟩)
    (pushSound (k:=(666558,true)) (emptySound) step3679) (by decide +kernel)

theorem step4671 : meaning (556301310,false) :=
  row_sound (r:=⟨556301310,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4672 : meaning (19037182,false) :=
  row_sound (r:=⟨19037182,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step4673 : meaning (539655166,false) :=
  row_sound (r:=⟨539655166,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4674 : meaning (19561470,false) :=
  row_sound (r:=⟨19561470,false,[(21,0)]⟩)
    (pushSound (k:=(17464318,true)) (emptySound) step4659) (by decide +kernel)

theorem step4675 : meaning (556432382,true) :=
  row_sound (r:=⟨556432382,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(21,14),(24,15),(29,16)]⟩)
    (pushSound (k:=(19561470,false)) (pushSound (k:=(539655166,false)) (pushSound (k:=(554335230,false)) (pushSound (k:=(19037182,false)) (pushSound (k:=(556301310,false)) (pushSound (k:=(2767870,false)) (pushSound (k:=(19553278,false)) (pushSound (k:=(539651070,false)) (pushSound (k:=(17462270,false)) (pushSound (k:=(2259454,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(539518,false)) (pushSound (k:=(682942,false)) (pushSound (k:=(554335198,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) RootLocalSteps.step92) step4646) step3717) step4185) step4667) step1384) step4668) step4669) step4670) step4671) step4672) step4660) step4673) step4674) (by decide +kernel)

theorem step4676 : meaning (18004999166,false) :=
  row_sound (r:=⟨18004999166,false,[(18,0)]⟩)
    (pushSound (k:=(556432382,true)) (emptySound) step4675) (by decide +kernel)

theorem step4677 : meaning (8867707870,false) :=
  row_sound (r:=⟨8867707870,false,[(18,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4678 : meaning (546204670,false) :=
  row_sound (r:=⟨546204670,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4682 : meaning (941054,false) :=
  row_sound (r:=⟨941054,false,[(8,0)]⟩)
    (pushSound (k:=(678654,true)) (emptySound) FiniteStrategy.ThirteenCert.step292) (by decide +kernel)

theorem step4683 : meaning (273374,false) :=
  row_sound (r:=⟨273374,false,[(9,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step4684 : meaning (277470,false) :=
  row_sound (r:=⟨277470,false,[(18,0)]⟩)
    (pushSound (k:=(15326,true)) (emptySound) RootLocalSteps.step88) (by decide +kernel)

theorem step4685 : meaning (408542,true) :=
  row_sound (r:=⟨408542,true,[(2,0),(3,1),(4,2),(6,3),(7,4),(8,5),(9,6),(11,7),(12,8),(13,9),(17,10),(18,11)]⟩)
    (pushSound (k:=(146398,false)) (pushSound (k:=(277470,false)) (pushSound (k:=(138206,false)) (pushSound (k:=(273374,false)) (pushSound (k:=(406494,false)) (pushSound (k:=(145886,false)) (pushSound (k:=(137950,false)) (pushSound (k:=(273246,false)) (pushSound (k:=(9118,false)) (pushSound (k:=(2254,false)) (pushSound (k:=(150,false)) (pushSound (k:=(10,false)) (emptySound) FiniteStrategy.ThirteenCert.step5) FiniteStrategy.ThirteenCert.step16) FiniteStrategy.ThirteenCert.step19) RootLocalSteps.step42) step3688) FiniteStrategy.ThirteenCert.step276) RootLocalSteps.step93) step410) step4683) FiniteStrategy.ThirteenCert.step46) step4684) RootLocalSteps.step95) (by decide +kernel)

theorem step4686 : meaning (8797150,false) :=
  row_sound (r:=⟨8797150,false,[(23,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step4687 : meaning (670462,false) :=
  row_sound (r:=⟨670462,false,[(19,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step4688 : meaning (9317374,false) :=
  row_sound (r:=⟨9317374,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4689 : meaning (924670,false) :=
  row_sound (r:=⟨924670,false,[(18,0)]⟩)
    (pushSound (k:=(662526,true)) (emptySound) FiniteStrategy.ThirteenCert.step1139) (by decide +kernel)

theorem step4690 : meaning (9190398,false) :=
  row_sound (r:=⟨9190398,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4691 : meaning (8797182,false) :=
  row_sound (r:=⟨8797182,false,[(8,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step4692 : meaning (932862,false) :=
  row_sound (r:=⟨932862,false,[(6,0)]⟩)
    (pushSound (k:=(666558,true)) (emptySound) step3679) (by decide +kernel)

theorem step4693 : meaning (9321470,true) :=
  row_sound (r:=⟨9321470,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(17,11),(18,12),(19,13),(23,14)]⟩)
    (pushSound (k:=(932862,false)) (pushSound (k:=(8797182,false)) (pushSound (k:=(9059326,false)) (pushSound (k:=(9190398,false)) (pushSound (k:=(924670,false)) (pushSound (k:=(9317374,false)) (pushSound (k:=(9319422,false)) (pushSound (k:=(145918,false)) (pushSound (k:=(670462,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(9055166,false)) (pushSound (k:=(8797150,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(2486,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step733) step3608) step4686) step3680) step3707) step4687) step4627) step391) step4688) step4689) step4690) step4642) step4691) step4692) (by decide +kernel)

theorem step4694 : meaning (8599256062,false) :=
  row_sound (r:=⟨8599256062,false,[(33,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step4695 : meaning (814513150,false) :=
  row_sound (r:=⟨814513150,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4696 : meaning (277248990,false) :=
  row_sound (r:=⟨277248990,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step4697 : meaning (8547262,false) :=
  row_sound (r:=⟨8547262,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step4698 : meaning (8809470,false) :=
  row_sound (r:=⟨8809470,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4700 : meaning (269182,true) :=
  row_sound (r:=⟨269182,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(11,7),(12,8),(18,9)]⟩)
    (pushSound (k:=(7038,false)) (pushSound (k:=(265086,false)) (pushSound (k:=(4990,false)) (pushSound (k:=(6526,false)) (pushSound (k:=(6782,false)) (pushSound (k:=(2878,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(622,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) FiniteStrategy.ThirteenCert.step3) FiniteStrategy.ThirteenCert.step58) FiniteStrategy.ThirteenCert.step13) FiniteStrategy.ThirteenCert.step33) FiniteStrategy.ThirteenCert.step73) FiniteStrategy.ThirteenCert.step259) FiniteStrategy.ThirteenCert.step1809) FiniteStrategy.ThirteenCert.step599) step3704) FiniteStrategy.ThirteenCert.step539) (by decide +kernel)

theorem step4701 : meaning (416766,false) :=
  row_sound (r:=⟨416766,false,[(7,0)]⟩)
    (pushSound (k:=(269182,true)) (emptySound) step4700) (by decide +kernel)

theorem step4702 : meaning (277117950,false) :=
  row_sound (r:=⟨277117950,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4703 : meaning (8551422,false) :=
  row_sound (r:=⟨8551422,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step4704 : meaning (424926,false) :=
  row_sound (r:=⟨424926,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step4705 : meaning (158654,false) :=
  row_sound (r:=⟨158654,false,[(5,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step4706 : meaning (420862,false) :=
  row_sound (r:=⟨420862,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4707 : meaning (408574,false) :=
  row_sound (r:=⟨408574,false,[(8,0)]⟩)
    (pushSound (k:=(146174,true)) (emptySound) step3834) (by decide +kernel)

theorem step4708 : meaning (293886,false) :=
  row_sound (r:=⟨293886,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4709 : meaning (162814,false) :=
  row_sound (r:=⟨162814,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step4710 : meaning (424958,true) :=
  row_sound (r:=⟨424958,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13)]⟩)
    (pushSound (k:=(162814,false)) (pushSound (k:=(293886,false)) (pushSound (k:=(408574,false)) (pushSound (k:=(416766,false)) (pushSound (k:=(420862,false)) (pushSound (k:=(422910,false)) (pushSound (k:=(162302,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(277374,false)) (pushSound (k:=(158654,false)) (pushSound (k:=(424926,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4704) step4705) step3739) step3837) step4563) step1139) step4706) step4701) step4707) step4708) step4709) (by decide +kernel)

theorem step4711 : meaning (268860414,false) :=
  row_sound (r:=⟨268860414,false,[(28,0)]⟩)
    (pushSound (k:=(424958,true)) (emptySound) step4710) (by decide +kernel)

theorem step4712 : meaning (8813566,false) :=
  row_sound (r:=⟨8813566,false,[(23,0)]⟩)
    (pushSound (k:=(424958,true)) (emptySound) step4710) (by decide +kernel)

theorem step4713 : meaning (277249022,true) :=
  row_sound (r:=⟨277249022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(23,14),(28,15)]⟩)
    (pushSound (k:=(8813566,false)) (pushSound (k:=(268860414,false)) (pushSound (k:=(8551422,false)) (pushSound (k:=(277117950,false)) (pushSound (k:=(8797182,false)) (pushSound (k:=(416766,false)) (pushSound (k:=(8809470,false)) (pushSound (k:=(277246974,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(162558,false)) (pushSound (k:=(277374,false)) (pushSound (k:=(8547262,false)) (pushSound (k:=(277248990,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4696) step4697) step3739) step3837) RootLocalSteps.step274) step1315) step4698) step4701) step4691) step4702) step4703) step4711) step4712) (by decide +kernel)

theorem step4714 : meaning (8867183614,false) :=
  row_sound (r:=⟨8867183614,false,[(33,0)]⟩)
    (pushSound (k:=(277249022,true)) (emptySound) step4713) (by decide +kernel)

theorem step4715 : meaning (806255614,false) :=
  row_sound (r:=⟨806255614,false,[(11,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step4716 : meaning (9337822,false) :=
  row_sound (r:=⟨9337822,false,[(18,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4717 : meaning (9071550,false) :=
  row_sound (r:=⟨9071550,false,[(17,0)]⟩)
    (pushSound (k:=(551870,true)) (emptySound) step4615) (by decide +kernel)

theorem step4718 : meaning (9333758,false) :=
  row_sound (r:=⟨9333758,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4719 : meaning (9206782,false) :=
  row_sound (r:=⟨9206782,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4720 : meaning (9075710,false) :=
  row_sound (r:=⟨9075710,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4721 : meaning (8598748158,false) :=
  row_sound (r:=⟨8598748158,false,[(23,0)]⟩)
    (pushSound (k:=(424958,true)) (emptySound) step4710) (by decide +kernel)

theorem step4722 : meaning (949246,false) :=
  row_sound (r:=⟨949246,false,[(11,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step4723 : meaning (9337854,false) :=
  row_sound (r:=⟨9337854,false,[(14,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step4724 : meaning (8599272446,true) :=
  row_sound (r:=⟨8599272446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(23,15),(33,16)]⟩)
    (pushSound (k:=(9337854,false)) (pushSound (k:=(949246,false)) (pushSound (k:=(8598748158,false)) (pushSound (k:=(9075710,false)) (pushSound (k:=(9206782,false)) (pushSound (k:=(8599256062,false)) (pushSound (k:=(941054,false)) (pushSound (k:=(9333758,false)) (pushSound (k:=(9335806,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(9071550,false)) (pushSound (k:=(9337822,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4716) step4717) step3707) step4092) RootLocalSteps.step274) step2361) step4718) step4682) step4694) step4719) step4720) step4721) step4722) step4723) (by decide +kernel)

theorem step4725 : meaning (9136143358,false) :=
  row_sound (r:=⟨9136143358,false,[(29,0)]⟩)
    (pushSound (k:=(8599272446,true)) (emptySound) step4724) (by decide +kernel)

theorem step4726 : meaning (8867707902,false) :=
  row_sound (r:=⟨8867707902,false,[(28,0)]⟩)
    (pushSound (k:=(8599272446,true)) (emptySound) step4724) (by decide +kernel)

theorem step4727 : meaning (814644222,false) :=
  row_sound (r:=⟨814644222,false,[(14,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step4728 : meaning (9404578814,true) :=
  row_sound (r:=⟨9404578814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(23,15),(28,16),(29,17),(33,18)]⟩)
    (pushSound (k:=(814644222,false)) (pushSound (k:=(8867707902,false)) (pushSound (k:=(9136143358,false)) (pushSound (k:=(806255614,false)) (pushSound (k:=(8867183614,false)) (pushSound (k:=(545946622,false)) (pushSound (k:=(814513150,false)) (pushSound (k:=(8599256062,false)) (pushSound (k:=(941054,false)) (pushSound (k:=(546204670,false)) (pushSound (k:=(814642174,false)) (pushSound (k:=(8550910,false)) (pushSound (k:=(686846,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(8867707870,false)) (pushSound (k:=(142062,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3608) step4677) step4616) step3707) step4092) RootLocalSteps.step274) step1417) step4678) step4682) step4694) step4695) step4661) step4714) step4715) step4725) step4726) step4727) (by decide +kernel)

theorem step4729 : meaning (9406675966,false) :=
  row_sound (r:=⟨9406675966,false,[(21,0)]⟩)
    (pushSound (k:=(9404578814,true)) (emptySound) step4728) (by decide +kernel)

theorem step4730 : meaning (567498669022,false) :=
  row_sound (r:=⟨567498669022,false,[(13,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step4731 : meaning (548301822,false) :=
  row_sound (r:=⟨548301822,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4732 : meaning (11418622,false) :=
  row_sound (r:=⟨11418622,false,[(9,0)]⟩)
    (pushSound (k:=(2243070,true)) (emptySound) step4628) (by decide +kernel)

theorem step4733 : meaning (564952062,false) :=
  row_sound (r:=⟨564952062,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4734 : meaning (27687934,false) :=
  row_sound (r:=⟨27687934,false,[(8,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4735 : meaning (567498669054,false) :=
  row_sound (r:=⟨567498669054,false,[(14,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step4736 : meaning (17736563710,false) :=
  row_sound (r:=⟨17736563710,false,[(18,0)]⟩)
    (pushSound (k:=(556432382,true)) (emptySound) step4675) (by decide +kernel)

theorem step4737 : meaning (949214,false) :=
  row_sound (r:=⟨949214,false,[(14,0)]⟩)
    (pushSound (k:=(408542,true)) (emptySound) step4685) (by decide +kernel)

theorem step4738 : meaning (539913214,false) :=
  row_sound (r:=⟨539913214,false,[(7,0)]⟩)
    (pushSound (k:=(273278,true)) (emptySound) step3706) (by decide +kernel)

theorem step4739 : meaning (3038206,false) :=
  row_sound (r:=⟨3038206,false,[(8,0)]⟩)
    (pushSound (k:=(678654,true)) (emptySound) FiniteStrategy.ThirteenCert.step292) (by decide +kernel)

theorem step4740 : meaning (3030014,false) :=
  row_sound (r:=⟨3030014,false,[(6,0)]⟩)
    (pushSound (k:=(666558,true)) (emptySound) step3679) (by decide +kernel)

theorem step4741 : meaning (539786238,false) :=
  row_sound (r:=⟨539786238,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4742 : meaning (2522110,false) :=
  row_sound (r:=⟨2522110,false,[(8,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4743 : meaning (537820158,false) :=
  row_sound (r:=⟨537820158,false,[(19,0)]⟩)
    (pushSound (k:=(424958,true)) (emptySound) step4710) (by decide +kernel)

theorem step4744 : meaning (3046398,false) :=
  row_sound (r:=⟨3046398,false,[(11,0)]⟩)
    (pushSound (k:=(947198,true)) (emptySound) step1363) (by decide +kernel)

theorem step4745 : meaning (539917310,true) :=
  row_sound (r:=⟨539917310,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(29,16)]⟩)
    (pushSound (k:=(3046398,false)) (pushSound (k:=(537820158,false)) (pushSound (k:=(2522110,false)) (pushSound (k:=(539655166,false)) (pushSound (k:=(539786238,false)) (pushSound (k:=(3030014,false)) (pushSound (k:=(3038206,false)) (pushSound (k:=(539913214,false)) (pushSound (k:=(537818110,false)) (pushSound (k:=(2259454,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(682942,false)) (pushSound (k:=(949214,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step4737) step4646) step3707) step4185) step4667) step1364) step4738) step4739) step4740) step4741) step4673) step4742) step4743) step4744) (by decide +kernel)

theorem step4746 : meaning (548305918,false) :=
  row_sound (r:=⟨548305918,false,[(23,0)]⟩)
    (pushSound (k:=(539917310,true)) (emptySound) step4745) (by decide +kernel)

theorem step4747 : meaning (11168766,false) :=
  row_sound (r:=⟨11168766,false,[(11,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step4748 : meaning (11156478,false) :=
  row_sound (r:=⟨11156478,false,[(9,0)]⟩)
    (pushSound (k:=(2243070,true)) (emptySound) step4628) (by decide +kernel)

theorem step4749 : meaning (27819006,false) :=
  row_sound (r:=⟨27819006,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4750 : meaning (27425790,false) :=
  row_sound (r:=⟨27425790,false,[(7,0)]⟩)
    (pushSound (k:=(15230,true)) (emptySound) step3716) (by decide +kernel)

theorem step4751 : meaning (11172862,false) :=
  row_sound (r:=⟨11172862,false,[(5,0)]⟩)
    (pushSound (k:=(687070,true)) (emptySound) RootLocalSteps.step98) (by decide +kernel)

theorem step4752 : meaning (27950078,true) :=
  row_sound (r:=⟨27950078,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(19,13),(21,14),(23,15),(24,16)]⟩)
    (pushSound (k:=(11172862,false)) (pushSound (k:=(19561470,false)) (pushSound (k:=(25852926,false)) (pushSound (k:=(27425790,false)) (pushSound (k:=(27819006,false)) (pushSound (k:=(11156478,false)) (pushSound (k:=(19553278,false)) (pushSound (k:=(11168766,false)) (pushSound (k:=(25850878,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(2783998,false)) (pushSound (k:=(539518,false)) (pushSound (k:=(9071550,false)) (pushSound (k:=(17464286,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) RootLocalSteps.step105) step4717) step3717) step3991) RootLocalSteps.step264) step1636) step4747) step4669) step4748) step4749) step4750) step4662) step4674) step4751) (by decide +kernel)

theorem step4753 : meaning (17208081406,false) :=
  row_sound (r:=⟨17208081406,false,[(18,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step4754 : meaning (562985950,false) :=
  row_sound (r:=⟨562985950,false,[(13,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step4755 : meaning (19815422,false) :=
  row_sound (r:=⟨19815422,false,[(8,0)]⟩)
    (pushSound (k:=(678654,true)) (emptySound) FiniteStrategy.ThirteenCert.step292) (by decide +kernel)

theorem step4756 : meaning (564820990,false) :=
  row_sound (r:=⟨564820990,false,[(21,0)]⟩)
    (pushSound (k:=(562723838,true)) (emptySound) step4663) (by decide +kernel)

theorem step4757 : meaning (562985982,false) :=
  row_sound (r:=⟨562985982,false,[(14,0)]⟩)
    (pushSound (k:=(9321470,true)) (emptySound) step4693) (by decide +kernel)

theorem step4758 : meaning (556694526,false) :=
  row_sound (r:=⟨556694526,false,[(18,0)]⟩)
    (pushSound (k:=(556432382,true)) (emptySound) step4675) (by decide +kernel)

theorem step4759 : meaning (28212222,false) :=
  row_sound (r:=⟨28212222,false,[(18,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step4760 : meaning (565083134,true) :=
  row_sound (r:=⟨565083134,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(24,17),(29,18)]⟩)
    (pushSound (k:=(28212222,false)) (pushSound (k:=(548305918,false)) (pushSound (k:=(556694526,false)) (pushSound (k:=(562985982,false)) (pushSound (k:=(27687934,false)) (pushSound (k:=(564820990,false)) (pushSound (k:=(564952062,false)) (pushSound (k:=(11418622,false)) (pushSound (k:=(19815422,false)) (pushSound (k:=(548301822,false)) (pushSound (k:=(562983934,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(562985950,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step4754) step4616) step3707) step4185) RootLocalSteps.step264) step3271) step4731) step4755) step4732) step4733) step4756) step4734) step4757) step4758) step4746) step4759) (by decide +kernel)

theorem step4761 : meaning (550320897022,false) :=
  row_sound (r:=⟨550320897022,false,[(39,0)]⟩)
    (pushSound (k:=(565083134,true)) (emptySound) step4760) (by decide +kernel)

theorem step4762 : meaning (17744952318,false) :=
  row_sound (r:=⟨17744952318,false,[(34,0)]⟩)
    (pushSound (k:=(565083134,true)) (emptySound) step4760) (by decide +kernel)

theorem step4763 : meaning (567500766206,true) :=
  row_sound (r:=⟨567500766206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(24,17),(29,18),(34,19),(39,20)]⟩)
    (pushSound (k:=(17744952318,false)) (pushSound (k:=(550320897022,false)) (pushSound (k:=(17208081406,false)) (pushSound (k:=(548305918,false)) (pushSound (k:=(17736563710,false)) (pushSound (k:=(567498669054,false)) (pushSound (k:=(27687934,false)) (pushSound (k:=(550320634878,false)) (pushSound (k:=(564952062,false)) (pushSound (k:=(11418622,false)) (pushSound (k:=(17199684606,false)) (pushSound (k:=(548301822,false)) (pushSound (k:=(17742853118,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(567498669022,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step4730) step4616) step3707) step4185) RootLocalSteps.step264) step3572) step4731) step4618) step4732) step4733) step4664) step4734) step4735) step4736) step4746) step4753) step4761) step4762) (by decide +kernel)

theorem step4764 : meaning (576090700798,false) :=
  row_sound (r:=⟨576090700798,false,[(33,0)]⟩)
    (pushSound (k:=(567500766206,true)) (emptySound) step4763) (by decide +kernel)

theorem step4765 : meaning (26066451454,false) :=
  row_sound (r:=⟨26066451454,false,[(18,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step4766 : meaning (567769201662,false) :=
  row_sound (r:=⟨567769201662,false,[(28,0)]⟩)
    (pushSound (k:=(567500766206,true)) (emptySound) step4763) (by decide +kernel)

theorem step4767 : meaning (8617622526,false) :=
  row_sound (r:=⟨8617622526,false,[(8,0)]⟩)
    (pushSound (k:=(2259710,true)) (emptySound) step3838) (by decide +kernel)

theorem step4768 : meaning (558908734462,false) :=
  row_sound (r:=⟨558908734462,false,[(18,0)]⟩)
    (pushSound (k:=(562723838,true)) (emptySound) step4663) (by decide +kernel)

theorem step4769 : meaning (9138240510,false) :=
  row_sound (r:=⟨9138240510,false,[(23,0)]⟩)
    (pushSound (k:=(539917310,true)) (emptySound) step4745) (by decide +kernel)

theorem step4770 : meaning (8618146814,false) :=
  row_sound (r:=⟨8618146814,false,[(18,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step4771 : meaning (9155017726,false) :=
  row_sound (r:=⟨9155017726,false,[(33,0)]⟩)
    (pushSound (k:=(565083134,true)) (emptySound) step4760) (by decide +kernel)

theorem step4772 : meaning (558910831614,true) :=
  row_sound (r:=⟨558910831614,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(24,17),(29,18),(33,19),(39,20)]⟩)
    (pushSound (k:=(9155017726,false)) (pushSound (k:=(550320897022,false)) (pushSound (k:=(8618146814,false)) (pushSound (k:=(9138240510,false)) (pushSound (k:=(556694526,false)) (pushSound (k:=(558908734462,false)) (pushSound (k:=(8617622526,false)) (pushSound (k:=(550320634878,false)) (pushSound (k:=(564952062,false)) (pushSound (k:=(8601353214,false)) (pushSound (k:=(19815422,false)) (pushSound (k:=(9138236414,false)) (pushSound (k:=(562983934,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(562985950,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step4754) step4616) step3707) step4185) RootLocalSteps.step264) step3271) step4617) step4755) step4629) step4733) step4664) step4767) step4768) step4758) step4769) step4770) step4761) step4771) (by decide +kernel)

theorem step4773 : meaning (559179267070,false) :=
  row_sound (r:=⟨559179267070,false,[(28,0)]⟩)
    (pushSound (k:=(558910831614,true)) (emptySound) step4772) (by decide +kernel)

theorem step4774 : meaning (17742855134,false) :=
  row_sound (r:=⟨17742855134,false,[(13,0)]⟩)
    (pushSound (k:=(17456094,true)) (emptySound) FiniteStrategy.ThirteenCert.step56) (by decide +kernel)

theorem step4775 : meaning (26332789758,false) :=
  row_sound (r:=⟨26332789758,false,[(18,0)]⟩)
    (pushSound (k:=(562723838,true)) (emptySound) step4663) (by decide +kernel)

theorem step4776 : meaning (25798015998,false) :=
  row_sound (r:=⟨25798015998,false,[(18,0)]⟩)
    (pushSound (k:=(27950078,true)) (emptySound) step4752) (by decide +kernel)

theorem step4777 : meaning (26334886910,true) :=
  row_sound (r:=⟨26334886910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(24,17),(29,18),(33,19),(34,20)]⟩)
    (pushSound (k:=(9155017726,false)) (pushSound (k:=(17744952318,false)) (pushSound (k:=(25798015998,false)) (pushSound (k:=(9138240510,false)) (pushSound (k:=(17736563710,false)) (pushSound (k:=(26332789758,false)) (pushSound (k:=(8617622526,false)) (pushSound (k:=(564820990,false)) (pushSound (k:=(564952062,false)) (pushSound (k:=(8601353214,false)) (pushSound (k:=(17199684606,false)) (pushSound (k:=(9138236414,false)) (pushSound (k:=(17742853118,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(17742855134,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step4774) step4616) step3707) step4185) RootLocalSteps.step264) step3572) step4617) step4618) step4629) step4733) step4756) step4767) step4775) step4736) step4769) step4776) step4762) step4771) (by decide +kernel)

theorem step4778 : meaning (26603322366,false) :=
  row_sound (r:=⟨26603322366,false,[(28,0)]⟩)
    (pushSound (k:=(26334886910,true)) (emptySound) step4777) (by decide +kernel)

theorem step4779 : meaning (576359136254,true) :=
  row_sound (r:=⟨576359136254,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(12,9),(13,10),(14,11),(17,12),(18,13),(19,14),(21,15),(23,16),(24,17),(28,18),(29,19),(33,20),(34,21),(39,22)]⟩)
    (pushSound (k:=(26603322366,false)) (pushSound (k:=(559179267070,false)) (pushSound (k:=(567769201662,false)) (pushSound (k:=(26066451454,false)) (pushSound (k:=(576090700798,false)) (pushSound (k:=(9406675966,false)) (pushSound (k:=(18004999166,false)) (pushSound (k:=(576357039102,false)) (pushSound (k:=(8886057982,false)) (pushSound (k:=(550320634878,false)) (pushSound (k:=(833387518,false)) (pushSound (k:=(8601353214,false)) (pushSound (k:=(17199684606,false)) (pushSound (k:=(9138236414,false)) (pushSound (k:=(567767102462,false)) (pushSound (k:=(10648062,false)) (pushSound (k:=(539654910,false)) (pushSound (k:=(801662,false)) (pushSound (k:=(545942462,false)) (pushSound (k:=(576357039070,false)) (pushSound (k:=(2239214,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) FiniteStrategy.ThirteenCert.step846) step3604) step3638) step4616) step3707) step4185) RootLocalSteps.step264) step2799) step4617) step4618) step4629) step4630) step4664) step4665) step4666) step4676) step4729) step4764) step4765) step4766) step4773) step4778) (by decide +kernel)

theorem step4780 : meaning (572322539797502,false) :=
  row_sound (r:=⟨572322539797502,false,[(27,0)]⟩)
    (pushSound (k:=(576359136254,true)) (emptySound) step4779) (by decide +kernel)

theorem step4781 : meaning (34973838846,false) :=
  row_sound (r:=⟨34973838846,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step4782 : meaning (548039678,false) :=
  row_sound (r:=⟨548039678,false,[(11,0)]⟩)
    (pushSound (k:=(680958,true)) (emptySound) step1383) (by decide +kernel)

theorem step4783 : meaning (37382142,false) :=
  row_sound (r:=⟨37382142,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step4784 : meaning (12210174,false) :=
  row_sound (r:=⟨12210174,false,[(8,0)]⟩)
    (pushSound (k:=(675582,true)) (emptySound) FiniteStrategy.ThirteenCert.step310) (by decide +kernel)

theorem step4785 : meaning (34405494782,false) :=
  row_sound (r:=⟨34405494782,false,[(6,0)]⟩)
    (pushSound (k:=(42610622,true)) (emptySound) step3686) (by decide +kernel)

theorem step4786 : meaning (112750590,false) :=
  row_sound (r:=⟨112750590,false,[(8,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step4787 : meaning (1191422,false) :=
  row_sound (r:=⟨1191422,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step4788 : meaning (140286,true) :=
  row_sound (r:=⟨140286,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(13,8),(17,9)]⟩)
    (pushSound (k:=(9214,false)) (pushSound (k:=(132094,false)) (pushSound (k:=(139774,false)) (pushSound (k:=(140030,false)) (pushSound (k:=(9086,false)) (pushSound (k:=(9150,false)) (pushSound (k:=(9182,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) step1604) step65) step118) step383) step386) FiniteStrategy.ThirteenCert.step582) step835) (by decide +kernel)

theorem step4789 : meaning (10628094,false) :=
  row_sound (r:=⟨10628094,false,[(11,0)]⟩)
    (pushSound (k:=(140286,true)) (emptySound) step4788) (by decide +kernel)

theorem step4790 : meaning (3287038,false) :=
  row_sound (r:=⟨3287038,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step4792 : meaning (12222,false) :=
  row_sound (r:=⟨12222,false,[(7,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step4793 : meaning (1060734,false) :=
  row_sound (r:=⟨1060734,false,[(6,0)]⟩)
    (pushSound (k:=(3902,true)) (emptySound) FiniteStrategy.ThirteenCert.step75) (by decide +kernel)

theorem step4794 : meaning (2109182,false) :=
  row_sound (r:=⟨2109182,false,[(6,0)]⟩)
    (pushSound (k:=(11966,true)) (emptySound) step3656) (by decide +kernel)

theorem step4795 : meaning (1060350,false) :=
  row_sound (r:=⟨1060350,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) FiniteStrategy.ThirteenCert.step190) (by decide +kernel)

theorem step4796 : meaning (10497022,false) :=
  row_sound (r:=⟨10497022,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4797 : meaning (3155966,false) :=
  row_sound (r:=⟨3155966,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step4806 : meaning (10498046,false) :=
  row_sound (r:=⟨10498046,false,[(13,0)]⟩)
    (pushSound (k:=(10489854,true)) (emptySound) FiniteStrategy.ThirteenCert.step783) (by decide +kernel)

theorem step4810 : meaning (9449470,false) :=
  row_sound (r:=⟨9449470,false,[(13,0)]⟩)
    (pushSound (k:=(9441278,true)) (emptySound) FiniteStrategy.ThirteenCert.step963) (by decide +kernel)

theorem step4811 : meaning (3149822,true) :=
  row_sound (r:=⟨3149822,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(20,10),(21,11)]⟩)
    (pushSound (k:=(1052670,false)) (pushSound (k:=(2101246,false)) (pushSound (k:=(3147774,false)) (pushSound (k:=(2100222,false)) (pushSound (k:=(1052158,false)) (pushSound (k:=(3838,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step43) FiniteStrategy.ThirteenCert.step768) FiniteStrategy.ThirteenCert.step769) FiniteStrategy.ThirteenCert.step211) FiniteStrategy.ThirteenCert.step961) FiniteStrategy.ThirteenCert.step780) FiniteStrategy.ThirteenCert.step821) FiniteStrategy.ThirteenCert.step782) FiniteStrategy.ThirteenCert.step962) (by decide +kernel)

theorem step4812 : meaning (3158014,false) :=
  row_sound (r:=⟨3158014,false,[(13,0)]⟩)
    (pushSound (k:=(3149822,true)) (emptySound) step4811) (by decide +kernel)

theorem step4813 : meaning (11546622,true) :=
  row_sound (r:=⟨11546622,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(20,11),(21,12),(23,13)]⟩)
    (pushSound (k:=(3158014,false)) (pushSound (k:=(9449470,false)) (pushSound (k:=(10498046,false)) (pushSound (k:=(11538430,false)) (pushSound (k:=(3155966,false)) (pushSound (k:=(10497022,false)) (pushSound (k:=(1060350,false)) (pushSound (k:=(2109182,false)) (pushSound (k:=(1060734,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) RootLocalSteps.step87) step4792) step4793) step4794) step4795) step4796) step4797) FiniteStrategy.ThirteenCert.step833) step4806) step4810) step4812) (by decide +kernel)

theorem step4814 : meaning (45101054,false) :=
  row_sound (r:=⟨45101054,false,[(25,0)]⟩)
    (pushSound (k:=(11546622,true)) (emptySound) step4813) (by decide +kernel)

theorem step4815 : meaning (44183550,false) :=
  row_sound (r:=⟨44183550,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step4816 : meaning (143294,false) :=
  row_sound (r:=⟨143294,false,[(11,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step4817 : meaning (33697534,false) :=
  row_sound (r:=⟨33697534,false,[(13,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) FiniteStrategy.ThirteenCert.step212) (by decide +kernel)

theorem step4818 : meaning (142334,false) :=
  row_sound (r:=⟨142334,false,[(11,0)]⟩)
    (pushSound (k:=(140286,true)) (emptySound) step4788) (by decide +kernel)

theorem step4819 : meaning (1189886,false) :=
  row_sound (r:=⟨1189886,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step4821 : meaning (11262,false) :=
  row_sound (r:=⟨11262,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4822 : meaning (1058814,false) :=
  row_sound (r:=⟨1058814,false,[(6,0)]⟩)
    (pushSound (k:=(10174,true)) (emptySound) step67) (by decide +kernel)

theorem step4823 : meaning (12286,false) :=
  row_sound (r:=⟨12286,false,[(13,0)]⟩)
    (pushSound (k:=(4094,true)) (emptySound) FiniteStrategy.ThirteenCert.step774) (by decide +kernel)

theorem step4824 : meaning (1060862,true) :=
  row_sound (r:=⟨1060862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(20,11)]⟩)
    (pushSound (k:=(12286,false)) (pushSound (k:=(1052670,false)) (pushSound (k:=(1058814,false)) (pushSound (k:=(11262,false)) (pushSound (k:=(1060350,false)) (pushSound (k:=(12030,false)) (pushSound (k:=(1060734,false)) (pushSound (k:=(12222,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(12014,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3869) RootLocalSteps.step87) step4792) step4793) step3873) step4795) step4821) step4822) FiniteStrategy.ThirteenCert.step962) step4823) (by decide +kernel)

theorem step4825 : meaning (34615294,false) :=
  row_sound (r:=⟨34615294,false,[(25,0)]⟩)
    (pushSound (k:=(1060862,true)) (emptySound) step4824) (by decide +kernel)

theorem step4826 : meaning (33697790,false) :=
  row_sound (r:=⟨33697790,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step4827 : meaning (1191934,false) :=
  row_sound (r:=⟨1191934,false,[(17,0)]⟩)
    (pushSound (k:=(1060862,true)) (emptySound) step4824) (by decide +kernel)

theorem step4828 : meaning (34746366,true) :=
  row_sound (r:=⟨34746366,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(17,11),(20,12),(25,13)]⟩)
    (pushSound (k:=(1191934,false)) (pushSound (k:=(33697790,false)) (pushSound (k:=(34615294,false)) (pushSound (k:=(1183742,false)) (pushSound (k:=(1189886,false)) (pushSound (k:=(142334,false)) (pushSound (k:=(1191422,false)) (pushSound (k:=(33697534,false)) (pushSound (k:=(1191806,false)) (pushSound (k:=(143294,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(143086,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3610) RootLocalSteps.step87) step4816) step3718) step4817) step4787) step4818) step4819) FiniteStrategy.ThirteenCert.step2723) step4825) step4826) step4827) (by decide +kernel)

theorem step4829 : meaning (43134974,false) :=
  row_sound (r:=⟨43134974,false,[(23,0)]⟩)
    (pushSound (k:=(34746366,true)) (emptySound) step4828) (by decide +kernel)

theorem step4830 : meaning (36843518,false) :=
  row_sound (r:=⟨36843518,false,[(21,0)]⟩)
    (pushSound (k:=(34746366,true)) (emptySound) step4828) (by decide +kernel)

theorem step4831 : meaning (11677694,false) :=
  row_sound (r:=⟨11677694,false,[(17,0)]⟩)
    (pushSound (k:=(11546622,true)) (emptySound) step4813) (by decide +kernel)

theorem step4832 : meaning (45232126,true) :=
  row_sound (r:=⟨45232126,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(13,10),(17,11),(20,12),(21,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(11677694,false)) (pushSound (k:=(36843518,false)) (pushSound (k:=(43134974,false)) (pushSound (k:=(44183550,false)) (pushSound (k:=(45101054,false)) (pushSound (k:=(11669502,false)) (pushSound (k:=(3287038,false)) (pushSound (k:=(10628094,false)) (pushSound (k:=(1191422,false)) (pushSound (k:=(35794686,false)) (pushSound (k:=(1191806,false)) (pushSound (k:=(8531902,false)) (pushSound (k:=(11230,false)) (pushSound (k:=(35794670,false)) (pushSound (k:=(11702,false)) (pushSound (k:=(10922,false)) (emptySound) step3591) RootLocalSteps.step299) step3867) RootLocalSteps.step87) step3683) step3718) step3880) step4787) step4789) step4790) FiniteStrategy.ThirteenCert.step1156) step4814) step4815) step4829) step4830) step4831) (by decide +kernel)

theorem step4833 : meaning (649228286,false) :=
  row_sound (r:=⟨649228286,false,[(14,0)]⟩)
    (pushSound (k:=(45232126,true)) (emptySound) step4832) (by decide +kernel)

theorem step4834 : meaning (2199671959550,false) :=
  row_sound (r:=⟨2199671959550,false,[(7,0)]⟩)
    (pushSound (k:=(143230,true)) (emptySound) step3725) (by decide +kernel)

theorem step4835 : meaning (2234030649342,false) :=
  row_sound (r:=⟨2234030649342,false,[(4,0)]⟩)
    (pushSound (k:=(159470,true)) (emptySound) step3612) (by decide +kernel)

theorem step4836 : meaning (68841406,false) :=
  row_sound (r:=⟨68841406,false,[(8,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4837 : meaning (539651838,false) :=
  row_sound (r:=⟨539651838,false,[(6,0)]⟩)
    (pushSound (k:=(667326,true)) (emptySound) step3659) (by decide +kernel)

theorem step4838 : meaning (605711870,false) :=
  row_sound (r:=⟨605711870,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step4855 : meaning (3805182,true) :=
  row_sound (r:=⟨3805182,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(17,10),(19,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1708030,false)) (pushSound (k:=(2756606,false)) (pushSound (k:=(3280894,false)) (pushSound (k:=(3674110,false)) (pushSound (k:=(3803134,false)) (pushSound (k:=(2755582,false)) (pushSound (k:=(1707518,false)) (pushSound (k:=(659198,false)) (pushSound (k:=(135038,false)) (pushSound (k:=(135102,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) FiniteStrategy.ThirteenCert.step1) FiniteStrategy.ThirteenCert.step517) FiniteStrategy.ThirteenCert.step198) FiniteStrategy.ThirteenCert.step43) FiniteStrategy.ThirteenCert.step805) FiniteStrategy.ThirteenCert.step755) FiniteStrategy.ThirteenCert.step279) FiniteStrategy.ThirteenCert.step1362) FiniteStrategy.ThirteenCert.step737) FiniteStrategy.ThirteenCert.step1141) FiniteStrategy.ThirteenCert.step835) FiniteStrategy.ThirteenCert.step1211) FiniteStrategy.ThirteenCert.step809) FiniteStrategy.ThirteenCert.step2625) (by decide +kernel)

theorem step4856 : meaning (3813374,false) :=
  row_sound (r:=⟨3813374,false,[(13,0)]⟩)
    (pushSound (k:=(3805182,true)) (emptySound) step4855) (by decide +kernel)

theorem step4857 : meaning (70807550,false) :=
  row_sound (r:=⟨70807550,false,[(8,0)]⟩)
    (pushSound (k:=(2649854,true)) (emptySound) step3938) (by decide +kernel)

theorem step4858 : meaning (27614,false) :=
  row_sound (r:=⟨27614,false,[(6,0)]⟩)
    (pushSound (k:=(25502,true)) (emptySound) RootLocalSteps.step43) (by decide +kernel)

theorem step4859 : meaning (158206,false) :=
  row_sound (r:=⟨158206,false,[(5,0)]⟩)
    (pushSound (k:=(10718,true)) (emptySound) RootLocalSteps.step59) (by decide +kernel)

theorem step4860 : meaning (2247678,false) :=
  row_sound (r:=⟨2247678,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) FiniteStrategy.ThirteenCert.step535) (by decide +kernel)

theorem step4861 : meaning (2239486,false) :=
  row_sound (r:=⟨2239486,false,[(11,0)]⟩)
    (pushSound (k:=(140286,true)) (emptySound) step4788) (by decide +kernel)

theorem step4862 : meaning (2124798,false) :=
  row_sound (r:=⟨2124798,false,[(4,0)]⟩)
    (pushSound (k:=(10990,true)) (emptySound) step3603) (by decide +kernel)

theorem step4863 : meaning (158718,false) :=
  row_sound (r:=⟨158718,false,[(8,0)]⟩)
    (pushSound (k:=(158462,true)) (emptySound) step3820) (by decide +kernel)

end Sylver.RootExtensions
