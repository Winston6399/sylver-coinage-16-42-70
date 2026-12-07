import ThirteenBlock05

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step768 : meaning (4030,false) :=
  row_sound (r:=⟨4030,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step769 : meaning (3966,false) :=
  row_sound (r:=⟨3966,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step770 : meaning (2624510,false) :=
  row_sound (r:=⟨2624510,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step771 : meaning (2623486,false) :=
  row_sound (r:=⟨2623486,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step772 : meaning (3070,false) :=
  row_sound (r:=⟨3070,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step773 : meaning (2046,false) :=
  row_sound (r:=⟨2046,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step774 : meaning (4094,true) :=
  row_sound (r:=⟨4094,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9)]⟩)
    (pushSound (k:=(2046,false)) (pushSound (k:=(3070,false)) (pushSound (k:=(3582,false)) (pushSound (k:=(3838,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step211) step760) step772) step773) (by decide +kernel)

theorem step775 : meaning (8392702,false) :=
  row_sound (r:=⟨8392702,false,[(23,0)]⟩)
    (pushSound (k:=(4094,true)) (emptySound) step774) (by decide +kernel)

theorem step776 : meaning (4198398,false) :=
  row_sound (r:=⟨4198398,false,[(22,0)]⟩)
    (pushSound (k:=(4094,true)) (emptySound) step774) (by decide +kernel)

theorem step777 : meaning (12587006,true) :=
  row_sound (r:=⟨12587006,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(22,10),(23,11)]⟩)
    (pushSound (k:=(4198398,false)) (pushSound (k:=(8392702,false)) (pushSound (k:=(2046,false)) (pushSound (k:=(3070,false)) (pushSound (k:=(3582,false)) (pushSound (k:=(3838,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step211) step760) step772) step773) step775) step776) (by decide +kernel)

theorem step778 : meaning (14684158,false) :=
  row_sound (r:=⟨14684158,false,[(21,0)]⟩)
    (pushSound (k:=(12587006,true)) (emptySound) step777) (by decide +kernel)

theorem step779 : meaning (13111294,false) :=
  row_sound (r:=⟨13111294,false,[(19,0)]⟩)
    (pushSound (k:=(12587006,true)) (emptySound) step777) (by decide +kernel)

theorem step780 : meaning (2100222,false) :=
  row_sound (r:=⟨2100222,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step781 : meaning (2099198,false) :=
  row_sound (r:=⟨2099198,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step782 : meaning (2101246,false) :=
  row_sound (r:=⟨2101246,false,[(21,0)]⟩)
    (pushSound (k:=(4094,true)) (emptySound) step774) (by decide +kernel)

theorem step783 : meaning (10489854,true) :=
  row_sound (r:=⟨10489854,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(21,10),(23,11)]⟩)
    (pushSound (k:=(2101246,false)) (pushSound (k:=(8392702,false)) (pushSound (k:=(2099198,false)) (pushSound (k:=(2100222,false)) (pushSound (k:=(3582,false)) (pushSound (k:=(3838,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step211) step760) step780) step781) step775) step782) (by decide +kernel)

theorem step784 : meaning (11014142,false) :=
  row_sound (r:=⟨11014142,false,[(19,0)]⟩)
    (pushSound (k:=(10489854,true)) (emptySound) step783) (by decide +kernel)

theorem step785 : meaning (6295550,true) :=
  row_sound (r:=⟨6295550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(21,10),(22,11)]⟩)
    (pushSound (k:=(2101246,false)) (pushSound (k:=(4198398,false)) (pushSound (k:=(2099198,false)) (pushSound (k:=(2100222,false)) (pushSound (k:=(3582,false)) (pushSound (k:=(3838,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step211) step760) step780) step781) step776) step782) (by decide +kernel)

theorem step786 : meaning (6819838,false) :=
  row_sound (r:=⟨6819838,false,[(19,0)]⟩)
    (pushSound (k:=(6295550,true)) (emptySound) step785) (by decide +kernel)

theorem step787 : meaning (15208446,true) :=
  row_sound (r:=⟨15208446,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(19,10),(21,11),(22,12),(23,13)]⟩)
    (pushSound (k:=(6819838,false)) (pushSound (k:=(11014142,false)) (pushSound (k:=(13111294,false)) (pushSound (k:=(14684158,false)) (pushSound (k:=(2623486,false)) (pushSound (k:=(2624510,false)) (pushSound (k:=(527870,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step270) step759) step770) step771) step778) step779) step784) step786) (by decide +kernel)

theorem step788 : meaning (15339518,false) :=
  row_sound (r:=⟨15339518,false,[(17,0)]⟩)
    (pushSound (k:=(15208446,true)) (emptySound) step787) (by decide +kernel)

theorem step789 : meaning (15224830,false) :=
  row_sound (r:=⟨15224830,false,[(8,0)]⟩)
    (pushSound (k:=(4738814,true)) (emptySound) step274) (by decide +kernel)

theorem step790 : meaning (14831614,false) :=
  row_sound (r:=⟨14831614,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step791 : meaning (8523710,false) :=
  row_sound (r:=⟨8523710,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step792 : meaning (658942,false) :=
  row_sound (r:=⟨658942,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step793 : meaning (658430,false) :=
  row_sound (r:=⟨658430,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step794 : meaning (657406,false) :=
  row_sound (r:=⟨657406,false,[(10,0)]⟩)
    (pushSound (k:=(656382,true)) (emptySound) step583) (by decide +kernel)

theorem step795 : meaning (12718078,false) :=
  row_sound (r:=⟨12718078,false,[(8,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step796 : meaning (526334,false) :=
  row_sound (r:=⟨526334,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step797 : meaning (528382,false) :=
  row_sound (r:=⟨528382,false,[(19,0)]⟩)
    (pushSound (k:=(4094,true)) (emptySound) step774) (by decide +kernel)

theorem step798 : meaning (8916990,true) :=
  row_sound (r:=⟨8916990,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(19,10),(23,11)]⟩)
    (pushSound (k:=(528382,false)) (pushSound (k:=(8392702,false)) (pushSound (k:=(526334,false)) (pushSound (k:=(527358,false)) (pushSound (k:=(527870,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step270) step759) step745) step796) step775) step797) (by decide +kernel)

theorem step799 : meaning (9048062,false) :=
  row_sound (r:=⟨9048062,false,[(17,0)]⟩)
    (pushSound (k:=(8916990,true)) (emptySound) step798) (by decide +kernel)

theorem step800 : meaning (4722686,true) :=
  row_sound (r:=⟨4722686,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(19,10),(22,11)]⟩)
    (pushSound (k:=(528382,false)) (pushSound (k:=(4198398,false)) (pushSound (k:=(526334,false)) (pushSound (k:=(527358,false)) (pushSound (k:=(527870,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step270) step759) step745) step796) step776) step797) (by decide +kernel)

theorem step801 : meaning (4853758,false) :=
  row_sound (r:=⟨4853758,false,[(17,0)]⟩)
    (pushSound (k:=(4722686,true)) (emptySound) step800) (by decide +kernel)

theorem step802 : meaning (13242366,true) :=
  row_sound (r:=⟨13242366,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(17,10),(19,11),(22,12),(23,13)]⟩)
    (pushSound (k:=(4853758,false)) (pushSound (k:=(9048062,false)) (pushSound (k:=(12718078,false)) (pushSound (k:=(13111294,false)) (pushSound (k:=(657406,false)) (pushSound (k:=(658430,false)) (pushSound (k:=(658942,false)) (pushSound (k:=(659198,false)) (pushSound (k:=(135038,false)) (pushSound (k:=(8523710,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step791) step755) step279) step792) step793) step794) step779) step795) step799) step801) (by decide +kernel)

theorem step803 : meaning (13258750,false) :=
  row_sound (r:=⟨13258750,false,[(14,0)]⟩)
    (pushSound (k:=(13242366,true)) (emptySound) step802) (by decide +kernel)

theorem step804 : meaning (11161598,false) :=
  row_sound (r:=⟨11161598,false,[(8,0)]⟩)
    (pushSound (k:=(675582,true)) (emptySound) step310) (by decide +kernel)

theorem step805 : meaning (135102,false) :=
  row_sound (r:=⟨135102,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step806 : meaning (2754558,false) :=
  row_sound (r:=⟨2754558,false,[(10,0)]⟩)
    (pushSound (k:=(656382,true)) (emptySound) step583) (by decide +kernel)

theorem step807 : meaning (6426622,false) :=
  row_sound (r:=⟨6426622,false,[(8,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step808 : meaning (2625534,true) :=
  row_sound (r:=⟨2625534,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(19,10),(21,11)]⟩)
    (pushSound (k:=(528382,false)) (pushSound (k:=(2101246,false)) (pushSound (k:=(2623486,false)) (pushSound (k:=(2624510,false)) (pushSound (k:=(527870,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step270) step759) step770) step771) step782) step797) (by decide +kernel)

theorem step809 : meaning (2756606,false) :=
  row_sound (r:=⟨2756606,false,[(17,0)]⟩)
    (pushSound (k:=(2625534,true)) (emptySound) step808) (by decide +kernel)

theorem step810 : meaning (6950910,true) :=
  row_sound (r:=⟨6950910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(17,10),(19,11),(21,12),(22,13)]⟩)
    (pushSound (k:=(2756606,false)) (pushSound (k:=(4853758,false)) (pushSound (k:=(6426622,false)) (pushSound (k:=(6819838,false)) (pushSound (k:=(2754558,false)) (pushSound (k:=(2755582,false)) (pushSound (k:=(658942,false)) (pushSound (k:=(659198,false)) (pushSound (k:=(135038,false)) (pushSound (k:=(135102,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step805) step755) step279) step792) step737) step806) step786) step807) step801) step809) (by decide +kernel)

theorem step811 : meaning (6967294,false) :=
  row_sound (r:=⟨6967294,false,[(14,0)]⟩)
    (pushSound (k:=(6950910,true)) (emptySound) step810) (by decide +kernel)

theorem step812 : meaning (15355902,true) :=
  row_sound (r:=⟨15355902,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(14,10),(17,11),(19,12),(21,13),(22,14),(23,15)]⟩)
    (pushSound (k:=(6967294,false)) (pushSound (k:=(11161598,false)) (pushSound (k:=(13258750,false)) (pushSound (k:=(14831614,false)) (pushSound (k:=(15224830,false)) (pushSound (k:=(15339518,false)) (pushSound (k:=(2770942,false)) (pushSound (k:=(2771966,false)) (pushSound (k:=(9063934,false)) (pushSound (k:=(4869886,false)) (pushSound (k:=(135038,false)) (pushSound (k:=(8540094,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step249) step45) step754) step755) step275) step765) step766) step767) step788) step789) step790) step803) step804) step811) (by decide +kernel)

theorem step813 : meaning (34376142846,false) :=
  row_sound (r:=⟨34376142846,false,[(20,0)]⟩)
    (pushSound (k:=(15355902,true)) (emptySound) step812) (by decide +kernel)

theorem step814 : meaning (8949486,false) :=
  row_sound (r:=⟨8949486,false,[(7,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step815 : meaning (2133950,false) :=
  row_sound (r:=⟨2133950,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step816 : meaning (4231038,false) :=
  row_sound (r:=⟨4231038,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step817 : meaning (8949502,false) :=
  row_sound (r:=⟨8949502,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step818 : meaning (1609214,false) :=
  row_sound (r:=⟨1609214,false,[(6,0)]⟩)
    (pushSound (k:=(3518,true)) (emptySound) step520) (by decide +kernel)

theorem step819 : meaning (2131902,false) :=
  row_sound (r:=⟨2131902,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step820 : meaning (34686,false) :=
  row_sound (r:=⟨34686,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step821 : meaning (3147774,false) :=
  row_sound (r:=⟨3147774,false,[(8,0)]⟩)
    (pushSound (k:=(1790,true)) (emptySound) step209) (by decide +kernel)

theorem step822 : meaning (34750,false) :=
  row_sound (r:=⟨34750,false,[(5,0)]⟩)
    (pushSound (k:=(926,true)) (emptySound) step25) (by decide +kernel)

theorem step823 : meaning (34814,true) :=
  row_sound (r:=⟨34814,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9)]⟩)
    (pushSound (k:=(2046,false)) (pushSound (k:=(33790,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step155) step575) step822) step820) step150) step564) step588) step773) (by decide +kernel)

theorem step824 : meaning (2131966,false) :=
  row_sound (r:=⟨2131966,false,[(21,0)]⟩)
    (pushSound (k:=(34814,true)) (emptySound) step823) (by decide +kernel)

theorem step825 : meaning (1083390,false) :=
  row_sound (r:=⟨1083390,false,[(20,0)]⟩)
    (pushSound (k:=(34814,true)) (emptySound) step823) (by decide +kernel)

theorem step826 : meaning (3180542,true) :=
  row_sound (r:=⟨3180542,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(15,9),(20,10),(21,11)]⟩)
    (pushSound (k:=(1083390,false)) (pushSound (k:=(2131966,false)) (pushSound (k:=(3147774,false)) (pushSound (k:=(33790,false)) (pushSound (k:=(34302,false)) (pushSound (k:=(34558,false)) (pushSound (k:=(34686,false)) (pushSound (k:=(2131902,false)) (pushSound (k:=(990,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step155) step575) step819) step820) step150) step564) step588) step821) step824) step825) (by decide +kernel)

theorem step827 : meaning (3704830,false) :=
  row_sound (r:=⟨3704830,false,[(19,0)]⟩)
    (pushSound (k:=(3180542,true)) (emptySound) step826) (by decide +kernel)

theorem step828 : meaning (16257022,false) :=
  row_sound (r:=⟨16257022,false,[(20,0)]⟩)
    (pushSound (k:=(15208446,true)) (emptySound) step787) (by decide +kernel)

theorem step829 : meaning (15765502,false) :=
  row_sound (r:=⟨15765502,false,[(11,0)]⟩)
    (pushSound (k:=(3180542,true)) (emptySound) step826) (by decide +kernel)

theorem step830 : meaning (15241214,false) :=
  row_sound (r:=⟨15241214,false,[(15,0)]⟩)
    (pushSound (k:=(15208446,true)) (emptySound) step787) (by decide +kernel)

theorem step831 : meaning (14192638,false) :=
  row_sound (r:=⟨14192638,false,[(10,0)]⟩)
    (pushSound (k:=(560126,true)) (emptySound) step747) (by decide +kernel)

theorem step832 : meaning (1576446,false) :=
  row_sound (r:=⟨1576446,false,[(4,0)]⟩)
    (pushSound (k:=(3310,true)) (emptySound) step190) (by decide +kernel)

theorem step833 : meaning (11538430,false) :=
  row_sound (r:=⟨11538430,false,[(20,0)]⟩)
    (pushSound (k:=(10489854,true)) (emptySound) step783) (by decide +kernel)

theorem step834 : meaning (9965566,false) :=
  row_sound (r:=⟨9965566,false,[(20,0)]⟩)
    (pushSound (k:=(8916990,true)) (emptySound) step798) (by decide +kernel)

theorem step835 : meaning (3674110,false) :=
  row_sound (r:=⟨3674110,false,[(20,0)]⟩)
    (pushSound (k:=(2625534,true)) (emptySound) step808) (by decide +kernel)

theorem step836 : meaning (12062718,true) :=
  row_sound (r:=⟨12062718,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(19,10),(20,11),(21,12),(23,13)]⟩)
    (pushSound (k:=(3674110,false)) (pushSound (k:=(9965566,false)) (pushSound (k:=(11014142,false)) (pushSound (k:=(11538430,false)) (pushSound (k:=(3672062,false)) (pushSound (k:=(2624510,false)) (pushSound (k:=(1576446,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step270) step832) step770) step716) step833) step784) step834) step835) (by decide +kernel)

theorem step837 : meaning (12095486,false) :=
  row_sound (r:=⟨12095486,false,[(15,0)]⟩)
    (pushSound (k:=(12062718,true)) (emptySound) step836) (by decide +kernel)

theorem step838 : meaning (7344126,false) :=
  row_sound (r:=⟨7344126,false,[(20,0)]⟩)
    (pushSound (k:=(6295550,true)) (emptySound) step785) (by decide +kernel)

theorem step839 : meaning (5771262,false) :=
  row_sound (r:=⟨5771262,false,[(20,0)]⟩)
    (pushSound (k:=(4722686,true)) (emptySound) step800) (by decide +kernel)

theorem step840 : meaning (7868414,true) :=
  row_sound (r:=⟨7868414,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(19,10),(20,11),(21,12),(22,13)]⟩)
    (pushSound (k:=(3674110,false)) (pushSound (k:=(5771262,false)) (pushSound (k:=(6819838,false)) (pushSound (k:=(7344126,false)) (pushSound (k:=(3672062,false)) (pushSound (k:=(2624510,false)) (pushSound (k:=(1576446,false)) (pushSound (k:=(528126,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(4030,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step43) step768) step769) step270) step832) step770) step716) step838) step786) step839) step835) (by decide +kernel)

theorem step841 : meaning (7901182,false) :=
  row_sound (r:=⟨7901182,false,[(15,0)]⟩)
    (pushSound (k:=(7868414,true)) (emptySound) step840) (by decide +kernel)

theorem step842 : meaning (16289790,true) :=
  row_sound (r:=⟨16289790,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(15,10),(19,11),(20,12),(21,13),(22,14),(23,15)]⟩)
    (pushSound (k:=(7901182,false)) (pushSound (k:=(12095486,false)) (pushSound (k:=(14192638,false)) (pushSound (k:=(15241214,false)) (pushSound (k:=(15765502,false)) (pushSound (k:=(16257022,false)) (pushSound (k:=(3704830,false)) (pushSound (k:=(2657278,false)) (pushSound (k:=(1609214,false)) (pushSound (k:=(8949502,false)) (pushSound (k:=(4231038,false)) (pushSound (k:=(2133950,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(8949486,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step814) step43) step815) step816) step817) step818) step748) step827) step828) step829) step830) step831) step837) step841) (by decide +kernel)

theorem step843 : meaning (16306174,false) :=
  row_sound (r:=⟨16306174,false,[(14,0)]⟩)
    (pushSound (k:=(16289790,true)) (emptySound) step842) (by decide +kernel)

theorem step844 : meaning (8605847550,false) :=
  row_sound (r:=⟨8605847550,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step845 : meaning (34375127038,false) :=
  row_sound (r:=⟨34375127038,false,[(15,0)]⟩)
    (pushSound (k:=(15355902,true)) (emptySound) step812) (by decide +kernel)

theorem step846 : meaning (149942,false) :=
  row_sound (r:=⟨149942,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step847 : meaning (183230,false) :=
  row_sound (r:=⟨183230,false,[(11,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step848 : meaning (51966,false) :=
  row_sound (r:=⟨51966,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step849 : meaning (576254,true) :=
  row_sound (r:=⟨576254,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(11,7),(14,8),(15,9),(19,10)]⟩)
    (pushSound (k:=(51966,false)) (pushSound (k:=(543486,false)) (pushSound (k:=(559870,false)) (pushSound (k:=(49918,false)) (pushSound (k:=(51454,false)) (pushSound (k:=(2686,false)) (pushSound (k:=(35518,false)) (pushSound (k:=(543454,false)) (pushSound (k:=(559854,false)) (pushSound (k:=(182,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step96) step734) step268) step90) step203) step110) step139) step739) step255) step848) (by decide +kernel)

theorem step850 : meaning (707326,false) :=
  row_sound (r:=⟨707326,false,[(17,0)]⟩)
    (pushSound (k:=(576254,true)) (emptySound) step849) (by decide +kernel)

theorem step851 : meaning (18870,false) :=
  row_sound (r:=⟨18870,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step852 : meaning (18878,false) :=
  row_sound (r:=⟨18878,false,[(7,0)]⟩)
    (pushSound (k:=(2366,true)) (emptySound) step514) (by decide +kernel)

theorem step853 : meaning (35198,false) :=
  row_sound (r:=⟨35198,false,[(4,0)]⟩)
    (pushSound (k:=(110,true)) (emptySound) step11) (by decide +kernel)

theorem step854 : meaning (51710,true) :=
  row_sound (r:=⟨51710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(11,7),(14,8),(15,9)]⟩)
    (pushSound (k:=(18942,false)) (pushSound (k:=(35326,false)) (pushSound (k:=(49662,false)) (pushSound (k:=(51454,false)) (pushSound (k:=(35198,false)) (pushSound (k:=(18878,false)) (pushSound (k:=(2526,false)) (pushSound (k:=(35054,false)) (pushSound (k:=(18870,false)) (pushSound (k:=(170,false)) (emptySound) step83) step851) step97) step41) step852) step853) step110) step563) step740) step758) (by decide +kernel)

theorem step855 : meaning (182782,false) :=
  row_sound (r:=⟨182782,false,[(17,0)]⟩)
    (pushSound (k:=(51710,true)) (emptySound) step854) (by decide +kernel)

theorem step856 : meaning (705534,false) :=
  row_sound (r:=⟨705534,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) step553) (by decide +kernel)

theorem step857 : meaning (674814,false) :=
  row_sound (r:=⟨674814,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step858 : meaning (576510,false) :=
  row_sound (r:=⟨576510,false,[(9,0)]⟩)
    (pushSound (k:=(51710,true)) (emptySound) step854) (by decide +kernel)

theorem step859 : meaning (183294,false) :=
  row_sound (r:=⟨183294,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step860 : meaning (707582,true) :=
  row_sound (r:=⟨707582,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(11,8),(14,9),(15,10),(17,11),(19,12)]⟩)
    (pushSound (k:=(183294,false)) (pushSound (k:=(576510,false)) (pushSound (k:=(674814,false)) (pushSound (k:=(691198,false)) (pushSound (k:=(705534,false)) (pushSound (k:=(182782,false)) (pushSound (k:=(707326,false)) (pushSound (k:=(35710,false)) (pushSound (k:=(183230,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(559854,false)) (pushSound (k:=(149942,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step846) step734) step45) step847) step536) step850) step855) step856) step750) step857) step858) step859) (by decide +kernel)

theorem step861 : meaning (34374078462,false) :=
  row_sound (r:=⟨34374078462,false,[(10,0)]⟩)
    (pushSound (k:=(707582,true)) (emptySound) step860) (by decide +kernel)

theorem step862 : meaning (3198910,false) :=
  row_sound (r:=⟨3198910,false,[(8,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step863 : meaning (36734,false) :=
  row_sound (r:=⟨36734,false,[(4,0)]⟩)
    (pushSound (k:=(1646,true)) (emptySound) step14) (by decide +kernel)

theorem step864 : meaning (8965886,false) :=
  row_sound (r:=⟨8965886,false,[(6,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step865 : meaning (10014206,false) :=
  row_sound (r:=⟨10014206,false,[(10,0)]⟩)
    (pushSound (k:=(51710,true)) (emptySound) step854) (by decide +kernel)

theorem step866 : meaning (2673662,false) :=
  row_sound (r:=⟨2673662,false,[(9,0)]⟩)
    (pushSound (k:=(51710,true)) (emptySound) step854) (by decide +kernel)

theorem step867 : meaning (12079102,false) :=
  row_sound (r:=⟨12079102,false,[(11,0)]⟩)
    (pushSound (k:=(3688446,true)) (emptySound) step723) (by decide +kernel)

theorem step868 : meaning (11587582,false) :=
  row_sound (r:=⟨11587582,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step869 : meaning (53182,false) :=
  row_sound (r:=⟨53182,false,[(8,0)]⟩)
    (pushSound (k:=(36542,true)) (emptySound) step93) (by decide +kernel)

theorem step870 : meaning (8965630,false) :=
  row_sound (r:=⟨8965630,false,[(10,0)]⟩)
    (pushSound (k:=(51710,true)) (emptySound) step854) (by decide +kernel)

theorem step871 : meaning (575486,false) :=
  row_sound (r:=⟨575486,false,[(8,0)]⟩)
    (pushSound (k:=(50942,true)) (emptySound) step153) (by decide +kernel)

theorem step872 : meaning (8949758,false) :=
  row_sound (r:=⟨8949758,false,[(10,0)]⟩)
    (pushSound (k:=(560126,true)) (emptySound) step747) (by decide +kernel)

theorem step873 : meaning (8933374,false) :=
  row_sound (r:=⟨8933374,false,[(9,0)]⟩)
    (pushSound (k:=(8932862,true)) (emptySound) step764) (by decide +kernel)

theorem step874 : meaning (8441854,false) :=
  row_sound (r:=⟨8441854,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step875 : meaning (20414,false) :=
  row_sound (r:=⟨20414,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step876 : meaning (543742,false) :=
  row_sound (r:=⟨543742,false,[(7,0)]⟩)
    (pushSound (k:=(2942,true)) (emptySound) step535) (by decide +kernel)

theorem step877 : meaning (542718,false) :=
  row_sound (r:=⟨542718,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) step710) (by decide +kernel)

theorem step878 : meaning (20478,false) :=
  row_sound (r:=⟨20478,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step879 : meaning (544766,true) :=
  row_sound (r:=⟨544766,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(14,10),(19,11)]⟩)
    (pushSound (k:=(20478,false)) (pushSound (k:=(528382,false)) (pushSound (k:=(542718,false)) (pushSound (k:=(543742,false)) (pushSound (k:=(544254,false)) (pushSound (k:=(544510,false)) (pushSound (k:=(3966,false)) (pushSound (k:=(20414,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step249) step45) step875) step769) step273) step763) step876) step877) step797) step878) (by decide +kernel)

theorem step880 : meaning (577534,false) :=
  row_sound (r:=⟨577534,false,[(15,0)]⟩)
    (pushSound (k:=(544766,true)) (emptySound) step879) (by decide +kernel)

theorem step881 : meaning (8966142,true) :=
  row_sound (r:=⟨8966142,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(14,10),(15,11),(19,12),(23,13)]⟩)
    (pushSound (k:=(577534,false)) (pushSound (k:=(8441854,false)) (pushSound (k:=(8933374,false)) (pushSound (k:=(8949758,false)) (pushSound (k:=(575486,false)) (pushSound (k:=(576510,false)) (pushSound (k:=(8965630,false)) (pushSound (k:=(8965886,false)) (pushSound (k:=(36734,false)) (pushSound (k:=(53182,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(8965870,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step327) step45) step869) step863) step864) step870) step858) step871) step872) step873) step874) step880) (by decide +kernel)

theorem step882 : meaning (11063294,false) :=
  row_sound (r:=⟨11063294,false,[(21,0)]⟩)
    (pushSound (k:=(8966142,true)) (emptySound) step881) (by decide +kernel)

theorem step883 : meaning (10014718,false) :=
  row_sound (r:=⟨10014718,false,[(20,0)]⟩)
    (pushSound (k:=(8966142,true)) (emptySound) step881) (by decide +kernel)

theorem step884 : meaning (3182590,false) :=
  row_sound (r:=⟨3182590,false,[(11,0)]⟩)
    (pushSound (k:=(3180542,true)) (emptySound) step826) (by decide +kernel)

theorem step885 : meaning (2658302,false) :=
  row_sound (r:=⟨2658302,false,[(15,0)]⟩)
    (pushSound (k:=(2625534,true)) (emptySound) step808) (by decide +kernel)

theorem step886 : meaning (1609726,false) :=
  row_sound (r:=⟨1609726,false,[(10,0)]⟩)
    (pushSound (k:=(560126,true)) (emptySound) step747) (by decide +kernel)

theorem step887 : meaning (3706878,true) :=
  row_sound (r:=⟨3706878,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(15,10),(19,11),(20,12),(21,13)]⟩)
    (pushSound (k:=(1609726,false)) (pushSound (k:=(2658302,false)) (pushSound (k:=(3182590,false)) (pushSound (k:=(3674110,false)) (pushSound (k:=(3704830,false)) (pushSound (k:=(2657278,false)) (pushSound (k:=(1609214,false)) (pushSound (k:=(560894,false)) (pushSound (k:=(36734,false)) (pushSound (k:=(2133950,false)) (pushSound (k:=(3038,false)) (pushSound (k:=(560878,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step304) step43) step815) step863) step307) step818) step748) step827) step835) step884) step885) step886) (by decide +kernel)

theorem step888 : meaning (3723262,false) :=
  row_sound (r:=⟨3723262,false,[(14,0)]⟩)
    (pushSound (k:=(3706878,true)) (emptySound) step887) (by decide +kernel)

theorem step889 : meaning (12111870,true) :=
  row_sound (r:=⟨12111870,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(14,10),(15,11),(19,12),(20,13),(21,14),(23,15)]⟩)
    (pushSound (k:=(3723262,false)) (pushSound (k:=(10014718,false)) (pushSound (k:=(11063294,false)) (pushSound (k:=(11587582,false)) (pushSound (k:=(12079102,false)) (pushSound (k:=(12095486,false)) (pushSound (k:=(3721214,false)) (pushSound (k:=(2673662,false)) (pushSound (k:=(10014206,false)) (pushSound (k:=(8965886,false)) (pushSound (k:=(36734,false)) (pushSound (k:=(3198910,false)) (pushSound (k:=(543710,false)) (pushSound (k:=(8965870,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step756) step327) step45) step862) step863) step864) step865) step866) step695) step837) step867) step868) step882) step883) step888) (by decide +kernel)

theorem step890 : meaning (8602177534,false) :=
  row_sound (r:=⟨8602177534,false,[(17,0)]⟩)
    (pushSound (k:=(12111870,true)) (emptySound) step889) (by decide +kernel)

theorem step891 : meaning (1199542,false) :=
  row_sound (r:=⟨1199542,false,[(2,0)]⟩)
    (pushSound (k:=(2,true)) (emptySound) step0) (by decide +kernel)

theorem step892 : meaning (1200062,false) :=
  row_sound (r:=⟨1200062,false,[(4,0)]⟩)
    (pushSound (k:=(2734,true)) (emptySound) step87) (by decide +kernel)

theorem step893 : meaning (1068542,false) :=
  row_sound (r:=⟨1068542,false,[(20,0)]⟩)
    (pushSound (k:=(19966,true)) (emptySound) step761) (by decide +kernel)

theorem step894 : meaning (1592830,true) :=
  row_sound (r:=⟨1592830,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(10,7),(11,8),(14,9),(19,10),(20,11)]⟩)
    (pushSound (k:=(544254,false)) (pushSound (k:=(1068542,false)) (pushSound (k:=(1576446,false)) (pushSound (k:=(542206,false)) (pushSound (k:=(18942,false)) (pushSound (k:=(543998,false)) (pushSound (k:=(3454,false)) (pushSound (k:=(1068478,false)) (pushSound (k:=(2526,false)) (pushSound (k:=(19694,false)) (pushSound (k:=(19894,false)) (pushSound (k:=(170,false)) (emptySound) step83) step756) step192) step41) step522) step757) step238) step758) step673) step832) step893) step763) (by decide +kernel)

theorem step895 : meaning (1723902,false) :=
  row_sound (r:=⟨1723902,false,[(17,0)]⟩)
    (pushSound (k:=(1592830,true)) (emptySound) step894) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
