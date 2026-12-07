import ThirteenBlock03

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step512 : meaning (578794235329437438,false) :=
  row_sound (r:=⟨578794235329437438,false,[(35,0)]⟩)
    (pushSound (k:=(72852759568126,true)) (emptySound) step511) (by decide +kernel)

theorem step513 : meaning (318,false) :=
  row_sound (r:=⟨318,false,[(8,0)]⟩)
    (pushSound (k:=(62,true)) (emptySound) step60) (by decide +kernel)

theorem step514 : meaning (2366,true) :=
  row_sound (r:=⟨2366,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(11,5)]⟩)
    (pushSound (k:=(318,false)) (pushSound (k:=(2110,false)) (pushSound (k:=(286,false)) (pushSound (k:=(46,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step3) step58) step10) step35) step61) step513) (by decide +kernel)

theorem step515 : meaning (149950,false) :=
  row_sound (r:=⟨149950,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step514) (by decide +kernel)

theorem step516 : meaning (17854,false) :=
  row_sound (r:=⟨17854,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step517 : meaning (3510,false) :=
  row_sound (r:=⟨3510,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step518 : meaning (2494,false) :=
  row_sound (r:=⟨2494,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step514) (by decide +kernel)

theorem step519 : meaning (1470,false) :=
  row_sound (r:=⟨1470,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step520 : meaning (3518,true) :=
  row_sound (r:=⟨3518,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(10,6),(11,7)]⟩)
    (pushSound (k:=(1470,false)) (pushSound (k:=(2494,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(3390,false)) (pushSound (k:=(414,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(170,false)) (emptySound) step83) step517) step85) step24) step72) step89) step518) step519) (by decide +kernel)

theorem step521 : meaning (134590,false) :=
  row_sound (r:=⟨134590,false,[(17,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step520) (by decide +kernel)

theorem step522 : meaning (1068478,false) :=
  row_sound (r:=⟨1068478,false,[(14,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step520) (by decide +kernel)

theorem step523 : meaning (150966,false) :=
  row_sound (r:=⟨150966,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step524 : meaning (19902,false) :=
  row_sound (r:=⟨19902,false,[(14,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step520) (by decide +kernel)

theorem step525 : meaning (150974,true) :=
  row_sound (r:=⟨150974,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(10,6),(11,7),(14,8),(17,9)]⟩)
    (pushSound (k:=(19902,false)) (pushSound (k:=(134590,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(149950,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(414,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(170,false)) (emptySound) step83) step523) step85) step24) step65) step89) step515) step516) step521) step524) (by decide +kernel)

theorem step526 : meaning (8539582,false) :=
  row_sound (r:=⟨8539582,false,[(23,0)]⟩)
    (pushSound (k:=(150974,true)) (emptySound) step525) (by decide +kernel)

theorem step527 : meaning (1199550,false) :=
  row_sound (r:=⟨1199550,false,[(20,0)]⟩)
    (pushSound (k:=(150974,true)) (emptySound) step525) (by decide +kernel)

theorem step528 : meaning (9588158,true) :=
  row_sound (r:=⟨9588158,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(10,6),(11,7),(14,8),(17,9),(20,10),(23,11)]⟩)
    (pushSound (k:=(1199550,false)) (pushSound (k:=(8539582,false)) (pushSound (k:=(1068478,false)) (pushSound (k:=(134590,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(149950,false)) (pushSound (k:=(3262,false)) (pushSound (k:=(134462,false)) (pushSound (k:=(414,false)) (pushSound (k:=(2222,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(170,false)) (emptySound) step83) step2) step85) step24) step65) step89) step515) step516) step521) step522) step526) step527) (by decide +kernel)

theorem step529 : meaning (70516144266750,false) :=
  row_sound (r:=⟨70516144266750,false,[(6,0)]⟩)
    (pushSound (k:=(9588158,true)) (emptySound) step528) (by decide +kernel)

theorem step530 : meaning (39294,false) :=
  row_sound (r:=⟨39294,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step531 : meaning (862,true) :=
  row_sound (r:=⟨862,true,[(2,0),(3,1),(4,2),(6,3),(8,4),(9,5)]⟩)
    (pushSound (k:=(350,false)) (pushSound (k:=(606,false)) (pushSound (k:=(798,false)) (pushSound (k:=(78,false)) (pushSound (k:=(22,false)) (pushSound (k:=(10,false)) (emptySound) step5) step27) step8) step20) step31) step36) (by decide +kernel)

theorem step532 : meaning (562046,false) :=
  row_sound (r:=⟨562046,false,[(5,0)]⟩)
    (pushSound (k:=(862,true)) (emptySound) step531) (by decide +kernel)

theorem step533 : meaning (2430,false) :=
  row_sound (r:=⟨2430,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step534 : meaning (894,false) :=
  row_sound (r:=⟨894,false,[(5,0)]⟩)
    (pushSound (k:=(862,true)) (emptySound) step531) (by decide +kernel)

theorem step535 : meaning (2942,true) :=
  row_sound (r:=⟨2942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(11,7)]⟩)
    (pushSound (k:=(894,false)) (pushSound (k:=(2430,false)) (pushSound (k:=(2686,false)) (pushSound (k:=(2878,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(622,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step3) step58) step13) step33) step73) step203) step533) step534) (by decide +kernel)

theorem step536 : meaning (35710,false) :=
  row_sound (r:=⟨35710,false,[(15,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step537 : meaning (531326,false) :=
  row_sound (r:=⟨531326,false,[(12,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step538 : meaning (37758,false) :=
  row_sound (r:=⟨37758,false,[(5,0)]⟩)
    (pushSound (k:=(862,true)) (emptySound) step531) (by decide +kernel)

theorem step539 : meaning (7038,false) :=
  row_sound (r:=⟨7038,false,[(12,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step540 : meaning (39806,true) :=
  row_sound (r:=⟨39806,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(11,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(7038,false)) (pushSound (k:=(35710,false)) (pushSound (k:=(37758,false)) (pushSound (k:=(39294,false)) (pushSound (k:=(6782,false)) (pushSound (k:=(35646,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(622,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step3) step58) step13) step33) step68) step259) step530) step538) step536) step539) (by decide +kernel)

theorem step541 : meaning (4234110,false) :=
  row_sound (r:=⟨4234110,false,[(22,0)]⟩)
    (pushSound (k:=(39806,true)) (emptySound) step540) (by decide +kernel)

theorem step542 : meaning (564094,false) :=
  row_sound (r:=⟨564094,false,[(19,0)]⟩)
    (pushSound (k:=(39806,true)) (emptySound) step540) (by decide +kernel)

theorem step543 : meaning (4758398,true) :=
  row_sound (r:=⟨4758398,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(8,5),(9,6),(11,7),(12,8),(15,9),(19,10),(22,11)]⟩)
    (pushSound (k:=(564094,false)) (pushSound (k:=(4234110,false)) (pushSound (k:=(531326,false)) (pushSound (k:=(35710,false)) (pushSound (k:=(562046,false)) (pushSound (k:=(39294,false)) (pushSound (k:=(531070,false)) (pushSound (k:=(35646,false)) (pushSound (k:=(2910,false)) (pushSound (k:=(622,false)) (pushSound (k:=(2358,false)) (pushSound (k:=(42,false)) (emptySound) step3) step58) step13) step33) step68) step251) step530) step532) step536) step537) step541) step542) (by decide +kernel)

theorem step544 : meaning (171990244350,false) :=
  row_sound (r:=⟨171990244350,false,[(7,0)]⟩)
    (pushSound (k:=(4758398,true)) (emptySound) step543) (by decide +kernel)

theorem step545 : meaning (1462,false) :=
  row_sound (r:=⟨1462,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step546 : meaning (438,false) :=
  row_sound (r:=⟨438,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step547 : meaning (310,false) :=
  row_sound (r:=⟨310,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step548 : meaning (830,true) :=
  row_sound (r:=⟨830,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(9,5)]⟩)
    (pushSound (k:=(318,false)) (pushSound (k:=(574,false)) (pushSound (k:=(798,false)) (pushSound (k:=(558,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) step3) step547) step9) step20) step66) step513) (by decide +kernel)

theorem step549 : meaning (33598,false) :=
  row_sound (r:=⟨33598,false,[(15,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) step548) (by decide +kernel)

theorem step550 : meaning (16830,false) :=
  row_sound (r:=⟨16830,false,[(4,0)]⟩)
    (pushSound (k:=(174,true)) (emptySound) step84) (by decide +kernel)

theorem step551 : meaning (33726,false) :=
  row_sound (r:=⟨33726,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step552 : meaning (17342,false) :=
  row_sound (r:=⟨17342,false,[(7,0)]⟩)
    (pushSound (k:=(830,true)) (emptySound) step548) (by decide +kernel)

theorem step553 : meaning (50110,true) :=
  row_sound (r:=⟨50110,true,[(2,0),(3,1),(4,2),(5,3),(7,4),(8,5),(9,6),(14,7),(15,8)]⟩)
    (pushSound (k:=(17342,false)) (pushSound (k:=(33726,false)) (pushSound (k:=(16830,false)) (pushSound (k:=(33470,false)) (pushSound (k:=(33598,false)) (pushSound (k:=(17310,false)) (pushSound (k:=(686,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step86) step26) step549) step136) step550) step551) step552) (by decide +kernel)

theorem step554 : meaning (3196862,false) :=
  row_sound (r:=⟨3196862,false,[(10,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step555 : meaning (694142,false) :=
  row_sound (r:=⟨694142,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step556 : meaning (478,false) :=
  row_sound (r:=⟨478,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step557 : meaning (1342,true) :=
  row_sound (r:=⟨1342,true,[(2,0),(3,1),(4,2),(5,3),(8,4),(10,5)]⟩)
    (pushSound (k:=(318,false)) (pushSound (k:=(1086,false)) (pushSound (k:=(286,false)) (pushSound (k:=(46,false)) (pushSound (k:=(310,false)) (pushSound (k:=(42,false)) (emptySound) step3) step547) step10) step35) step62) step513) (by decide +kernel)

theorem step558 : meaning (165246,false) :=
  row_sound (r:=⟨165246,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step557) (by decide +kernel)

theorem step559 : meaning (180734,false) :=
  row_sound (r:=⟨180734,false,[(8,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step108) (by decide +kernel)

theorem step560 : meaning (689662,false) :=
  row_sound (r:=⟨689662,false,[(8,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step561 : meaning (673278,false) :=
  row_sound (r:=⟨673278,false,[(8,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step562 : meaning (34174,false) :=
  row_sound (r:=⟨34174,false,[(6,0)]⟩)
    (pushSound (k:=(1342,true)) (emptySound) step557) (by decide +kernel)

theorem step563 : meaning (49662,false) :=
  row_sound (r:=⟨49662,false,[(8,0)]⟩)
    (pushSound (k:=(49406,true)) (emptySound) step108) (by decide +kernel)

theorem step564 : meaning (34302,false) :=
  row_sound (r:=⟨34302,false,[(8,0)]⟩)
    (pushSound (k:=(34046,true)) (emptySound) step149) (by decide +kernel)

theorem step565 : meaning (17918,false) :=
  row_sound (r:=⟨17918,false,[(8,0)]⟩)
    (pushSound (k:=(17662,true)) (emptySound) step151) (by decide +kernel)

theorem step566 : meaning (50686,true) :=
  row_sound (r:=⟨50686,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(17918,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(49662,false)) (pushSound (k:=(50430,false)) (pushSound (k:=(34174,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(478,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step125) step556) step516) step562) step128) step563) step564) step565) (by decide +kernel)

theorem step567 : meaning (574974,false) :=
  row_sound (r:=⟨574974,false,[(19,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) step566) (by decide +kernel)

theorem step568 : meaning (181758,false) :=
  row_sound (r:=⟨181758,false,[(17,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) step566) (by decide +kernel)

theorem step569 : meaning (706046,true) :=
  row_sound (r:=⟨706046,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(14,8),(15,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(181758,false)) (pushSound (k:=(574974,false)) (pushSound (k:=(673278,false)) (pushSound (k:=(689662,false)) (pushSound (k:=(180734,false)) (pushSound (k:=(50430,false)) (pushSound (k:=(165246,false)) (pushSound (k:=(17854,false)) (pushSound (k:=(478,false)) (pushSound (k:=(17646,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(170,false)) (emptySound) step83) step545) step125) step556) step516) step558) step128) step559) step560) step561) step567) step568) (by decide +kernel)

theorem step570 : meaning (279631358,false) :=
  row_sound (r:=⟨279631358,false,[(12,0)]⟩)
    (pushSound (k:=(706046,true)) (emptySound) step569) (by decide +kernel)

theorem step571 : meaning (34264062,false) :=
  row_sound (r:=⟨34264062,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step572 : meaning (3852286,false) :=
  row_sound (r:=⟨3852286,false,[(9,0)]⟩)
    (pushSound (k:=(706046,true)) (emptySound) step569) (by decide +kernel)

theorem step573 : meaning (136158,false) :=
  row_sound (r:=⟨136158,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step574 : meaning (168446,false) :=
  row_sound (r:=⟨168446,false,[(8,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step114) (by decide +kernel)

theorem step575 : meaning (990,false) :=
  row_sound (r:=⟨990,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step576 : meaning (958,false) :=
  row_sound (r:=⟨958,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step577 : meaning (131838,false) :=
  row_sound (r:=⟨131838,false,[(6,0)]⟩)
    (pushSound (k:=(702,true)) (emptySound) step135) (by decide +kernel)

theorem step578 : meaning (131582,false) :=
  row_sound (r:=⟨131582,false,[(8,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step579 : meaning (510,false) :=
  row_sound (r:=⟨510,false,[(8,0)]⟩)
    (pushSound (k:=(254,true)) (emptySound) step105) (by decide +kernel)

theorem step580 : meaning (1022,true) :=
  row_sound (r:=⟨1022,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7)]⟩)
    (pushSound (k:=(510,false)) (pushSound (k:=(766,false)) (pushSound (k:=(894,false)) (pushSound (k:=(958,false)) (pushSound (k:=(990,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step133) step575) step576) step534) step205) step579) (by decide +kernel)

theorem step581 : meaning (525310,false) :=
  row_sound (r:=⟨525310,false,[(19,0)]⟩)
    (pushSound (k:=(1022,true)) (emptySound) step580) (by decide +kernel)

theorem step582 : meaning (132094,false) :=
  row_sound (r:=⟨132094,false,[(17,0)]⟩)
    (pushSound (k:=(1022,true)) (emptySound) step580) (by decide +kernel)

theorem step583 : meaning (656382,true) :=
  row_sound (r:=⟨656382,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(17,8),(19,9)]⟩)
    (pushSound (k:=(132094,false)) (pushSound (k:=(525310,false)) (pushSound (k:=(131582,false)) (pushSound (k:=(131838,false)) (pushSound (k:=(894,false)) (pushSound (k:=(958,false)) (pushSound (k:=(990,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step133) step575) step576) step534) step577) step578) step581) step582) (by decide +kernel)

theorem step584 : meaning (689150,false) :=
  row_sound (r:=⟨689150,false,[(15,0)]⟩)
    (pushSound (k:=(656382,true)) (emptySound) step583) (by decide +kernel)

theorem step585 : meaning (660478,false) :=
  row_sound (r:=⟨660478,false,[(12,0)]⟩)
    (pushSound (k:=(656382,true)) (emptySound) step583) (by decide +kernel)

theorem step586 : meaning (5086,false) :=
  row_sound (r:=⟨5086,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step587 : meaning (37374,false) :=
  row_sound (r:=⟨37374,false,[(8,0)]⟩)
    (pushSound (k:=(37118,true)) (emptySound) step114) (by decide +kernel)

theorem step588 : meaning (33790,false) :=
  row_sound (r:=⟨33790,false,[(15,0)]⟩)
    (pushSound (k:=(1022,true)) (emptySound) step580) (by decide +kernel)

theorem step589 : meaning (5118,false) :=
  row_sound (r:=⟨5118,false,[(12,0)]⟩)
    (pushSound (k:=(1022,true)) (emptySound) step580) (by decide +kernel)

theorem step590 : meaning (37886,true) :=
  row_sound (r:=⟨37886,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(15,9)]⟩)
    (pushSound (k:=(5118,false)) (pushSound (k:=(33790,false)) (pushSound (k:=(37374,false)) (pushSound (k:=(37630,false)) (pushSound (k:=(37758,false)) (pushSound (k:=(33726,false)) (pushSound (k:=(5086,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step133) step586) step551) step538) step140) step587) step588) step589) (by decide +kernel)

theorem step591 : meaning (562174,false) :=
  row_sound (r:=⟨562174,false,[(19,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) step590) (by decide +kernel)

theorem step592 : meaning (168958,false) :=
  row_sound (r:=⟨168958,false,[(17,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) step590) (by decide +kernel)

theorem step593 : meaning (693246,true) :=
  row_sound (r:=⟨693246,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(15,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(168958,false)) (pushSound (k:=(562174,false)) (pushSound (k:=(660478,false)) (pushSound (k:=(689150,false)) (pushSound (k:=(168446,false)) (pushSound (k:=(168702,false)) (pushSound (k:=(562046,false)) (pushSound (k:=(33726,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step133) step573) step551) step532) step177) step574) step584) step585) step591) step592) (by decide +kernel)

theorem step594 : meaning (12228606,false) :=
  row_sound (r:=⟨12228606,false,[(10,0)]⟩)
    (pushSound (k:=(693246,true)) (emptySound) step593) (by decide +kernel)

theorem step595 : meaning (529278,false) :=
  row_sound (r:=⟨529278,false,[(5,0)]⟩)
    (pushSound (k:=(862,true)) (emptySound) step531) (by decide +kernel)

theorem step596 : meaning (152062,false) :=
  row_sound (r:=⟨152062,false,[(8,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step116) (by decide +kernel)

theorem step597 : meaning (672766,false) :=
  row_sound (r:=⟨672766,false,[(14,0)]⟩)
    (pushSound (k:=(656382,true)) (emptySound) step583) (by decide +kernel)

theorem step598 : meaning (21470,false) :=
  row_sound (r:=⟨21470,false,[(4,0)]⟩)
    (pushSound (k:=(206,true)) (emptySound) step18) (by decide +kernel)

theorem step599 : meaning (4990,false) :=
  row_sound (r:=⟨4990,false,[(5,0)]⟩)
    (pushSound (k:=(862,true)) (emptySound) step531) (by decide +kernel)

theorem step600 : meaning (20990,false) :=
  row_sound (r:=⟨20990,false,[(8,0)]⟩)
    (pushSound (k:=(20734,true)) (emptySound) step116) (by decide +kernel)

theorem step601 : meaning (17406,false) :=
  row_sound (r:=⟨17406,false,[(14,0)]⟩)
    (pushSound (k:=(1022,true)) (emptySound) step580) (by decide +kernel)

theorem step602 : meaning (21502,true) :=
  row_sound (r:=⟨21502,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(14,9)]⟩)
    (pushSound (k:=(5118,false)) (pushSound (k:=(17406,false)) (pushSound (k:=(20990,false)) (pushSound (k:=(21246,false)) (pushSound (k:=(4990,false)) (pushSound (k:=(17342,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step133) step598) step552) step599) step141) step600) step601) step589) (by decide +kernel)

theorem step603 : meaning (545790,false) :=
  row_sound (r:=⟨545790,false,[(19,0)]⟩)
    (pushSound (k:=(21502,true)) (emptySound) step602) (by decide +kernel)

theorem step604 : meaning (152574,false) :=
  row_sound (r:=⟨152574,false,[(17,0)]⟩)
    (pushSound (k:=(21502,true)) (emptySound) step602) (by decide +kernel)

theorem step605 : meaning (676862,true) :=
  row_sound (r:=⟨676862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(14,9),(17,10),(19,11)]⟩)
    (pushSound (k:=(152574,false)) (pushSound (k:=(545790,false)) (pushSound (k:=(660478,false)) (pushSound (k:=(672766,false)) (pushSound (k:=(152062,false)) (pushSound (k:=(152318,false)) (pushSound (k:=(529278,false)) (pushSound (k:=(17342,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(750,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) step121) step546) step133) step39) step552) step595) step167) step596) step597) step585) step603) step604) (by decide +kernel)

theorem step606 : meaning (45766654,false) :=
  row_sound (r:=⟨45766654,false,[(10,0)]⟩)
    (pushSound (k:=(676862,true)) (emptySound) step605) (by decide +kernel)

theorem step607 : meaning (38782,false) :=
  row_sound (r:=⟨38782,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step608 : meaning (10540542,false) :=
  row_sound (r:=⟨10540542,false,[(12,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) step566) (by decide +kernel)

theorem step609 : meaning (33608702,false) :=
  row_sound (r:=⟨33608702,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step610 : meaning (3196926,false) :=
  row_sound (r:=⟨3196926,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step611 : meaning (11573246,false) :=
  row_sound (r:=⟨11573246,false,[(10,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) step590) (by decide +kernel)

theorem step612 : meaning (45111294,false) :=
  row_sound (r:=⟨45111294,false,[(10,0)]⟩)
    (pushSound (k:=(21502,true)) (emptySound) step602) (by decide +kernel)

theorem step613 : meaning (51134,false) :=
  row_sound (r:=⟨51134,false,[(10,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step614 : meaning (8443646,false) :=
  row_sound (r:=⟨8443646,false,[(10,0)]⟩)
    (pushSound (k:=(54014,true)) (emptySound) step142) (by decide +kernel)

theorem step615 : meaning (8443390,false) :=
  row_sound (r:=⟨8443390,false,[(12,0)]⟩)
    (pushSound (k:=(50686,true)) (emptySound) step566) (by decide +kernel)

theorem step616 : meaning (51198,false) :=
  row_sound (r:=⟨51198,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step617 : meaning (8427518,false) :=
  row_sound (r:=⟨8427518,false,[(10,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) step590) (by decide +kernel)

theorem step618 : meaning (41965566,false) :=
  row_sound (r:=⟨41965566,false,[(8,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step619 : meaning (55038,false) :=
  row_sound (r:=⟨55038,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step620 : meaning (54782,false) :=
  row_sound (r:=⟨54782,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step621 : meaning (54270,false) :=
  row_sound (r:=⟨54270,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step622 : meaning (38910,false) :=
  row_sound (r:=⟨38910,false,[(8,0)]⟩)
    (pushSound (k:=(38654,true)) (emptySound) step161) (by decide +kernel)

theorem step623 : meaning (22526,false) :=
  row_sound (r:=⟨22526,false,[(8,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step624 : meaning (55294,true) :=
  row_sound (r:=⟨55294,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11)]⟩)
    (pushSound (k:=(22526,false)) (pushSound (k:=(38910,false)) (pushSound (k:=(51198,false)) (pushSound (k:=(54270,false)) (pushSound (k:=(54782,false)) (pushSound (k:=(55038,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(51134,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step613) step607) step619) step620) step621) step616) step622) step623) (by decide +kernel)

theorem step625 : meaning (33609726,false) :=
  row_sound (r:=⟨33609726,false,[(25,0)]⟩)
    (pushSound (k:=(55294,true)) (emptySound) step624) (by decide +kernel)

theorem step626 : meaning (8443902,false) :=
  row_sound (r:=⟨8443902,false,[(23,0)]⟩)
    (pushSound (k:=(55294,true)) (emptySound) step624) (by decide +kernel)

theorem step627 : meaning (41998334,true) :=
  row_sound (r:=⟨41998334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(23,12),(25,13)]⟩)
    (pushSound (k:=(8443902,false)) (pushSound (k:=(33609726,false)) (pushSound (k:=(41965566,false)) (pushSound (k:=(8427518,false)) (pushSound (k:=(51198,false)) (pushSound (k:=(33608702,false)) (pushSound (k:=(8443390,false)) (pushSound (k:=(8443646,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(51134,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step613) step607) step614) step615) step609) step616) step617) step618) step625) step626) (by decide +kernel)

theorem step628 : meaning (44095486,false) :=
  row_sound (r:=⟨44095486,false,[(21,0)]⟩)
    (pushSound (k:=(41998334,true)) (emptySound) step627) (by decide +kernel)

theorem step629 : meaning (43046910,false) :=
  row_sound (r:=⟨43046910,false,[(20,0)]⟩)
    (pushSound (k:=(41998334,true)) (emptySound) step627) (by decide +kernel)

theorem step630 : meaning (2148286,false) :=
  row_sound (r:=⟨2148286,false,[(10,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step631 : meaning (2151934,false) :=
  row_sound (r:=⟨2151934,false,[(8,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) step131) (by decide +kernel)

theorem step632 : meaning (2148350,false) :=
  row_sound (r:=⟨2148350,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step633 : meaning (2136062,false) :=
  row_sound (r:=⟨2136062,false,[(8,0)]⟩)
    (pushSound (k:=(38654,true)) (emptySound) step161) (by decide +kernel)

theorem step634 : meaning (35674110,false) :=
  row_sound (r:=⟨35674110,false,[(8,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

theorem step635 : meaning (2152446,false) :=
  row_sound (r:=⟨2152446,false,[(21,0)]⟩)
    (pushSound (k:=(55294,true)) (emptySound) step624) (by decide +kernel)

theorem step636 : meaning (35706878,true) :=
  row_sound (r:=⟨35706878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(21,12),(25,13)]⟩)
    (pushSound (k:=(2152446,false)) (pushSound (k:=(33609726,false)) (pushSound (k:=(35674110,false)) (pushSound (k:=(2136062,false)) (pushSound (k:=(2148350,false)) (pushSound (k:=(33608702,false)) (pushSound (k:=(2151934,false)) (pushSound (k:=(55038,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(2148286,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(18158,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step122) step598) step630) step607) step619) step631) step609) step632) step633) step634) step625) step635) (by decide +kernel)

theorem step637 : meaning (36755454,false) :=
  row_sound (r:=⟨36755454,false,[(20,0)]⟩)
    (pushSound (k:=(35706878,true)) (emptySound) step636) (by decide +kernel)

theorem step638 : meaning (10524670,false) :=
  row_sound (r:=⟨10524670,false,[(10,0)]⟩)
    (pushSound (k:=(37886,true)) (emptySound) step590) (by decide +kernel)

theorem step639 : meaning (10508286,false) :=
  row_sound (r:=⟨10508286,false,[(8,0)]⟩)
    (pushSound (k:=(22270,true)) (emptySound) step170) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
