import RootExtension07
import RootLocalSteps
namespace Sylver.RootExtensions
open FiniteStrategy

theorem step2048 : meaning (269153790,false) :=
  row_sound (r:=⟨269153790,false,[(28,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2049 : meaning (806286334,false) :=
  row_sound (r:=⟨806286334,false,[(15,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step2050 : meaning (452350,false) :=
  row_sound (r:=⟨452350,false,[(9,0)]⟩)
    (pushSound (k:=(58622,true)) (emptySound) step163) (by decide +kernel)

theorem step2051 : meaning (975870,false) :=
  row_sound (r:=⟨975870,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step2052 : meaning (3223242750,false) :=
  row_sound (r:=⟨3223242750,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2053 : meaning (2149492734,false) :=
  row_sound (r:=⟨2149492734,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2054 : meaning (1992702,false) :=
  row_sound (r:=⟨1992702,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step2055 : meaning (189438,false) :=
  row_sound (r:=⟨189438,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step2059 : meaning (1222654,false) :=
  row_sound (r:=⟨1222654,false,[(20,0)]⟩)
    (pushSound (k:=(174078,true)) (emptySound) step1606) (by decide +kernel)

theorem step2060 : meaning (190462,false) :=
  row_sound (r:=⟨190462,false,[(13,0)]⟩)
    (pushSound (k:=(182270,true)) (emptySound) FiniteStrategy.ThirteenCert.step1694) (by decide +kernel)

theorem step2061 : meaning (1239038,true) :=
  row_sound (r:=⟨1239038,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(20,13)]⟩)
    (pushSound (k:=(190462,false)) (pushSound (k:=(1107966,false)) (pushSound (k:=(1206270,false)) (pushSound (k:=(1222654,false)) (pushSound (k:=(1230846,false)) (pushSound (k:=(189438,false)) (pushSound (k:=(189950,false)) (pushSound (k:=(190206,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(1107902,false)) (pushSound (k:=(25566,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step464) step480) step423) step1532) step286) step2055) FiniteStrategy.ThirteenCert.step1876) step2059) step1107) step484) step2060) (by decide +kernel)

theorem step2062 : meaning (2149246974,false) :=
  row_sound (r:=⟨2149246974,false,[(19,0)]⟩)
    (pushSound (k:=(1239038,true)) (emptySound) step2061) (by decide +kernel)

theorem step2063 : meaning (698366,false) :=
  row_sound (r:=⟨698366,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2064 : meaning (681982,false) :=
  row_sound (r:=⟨681982,false,[(9,0)]⟩)
    (pushSound (k:=(681470,true)) (emptySound) step509) (by decide +kernel)

theorem step2065 : meaning (714750,true) :=
  row_sound (r:=⟨714750,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13)]⟩)
    (pushSound (k:=(190462,false)) (pushSound (k:=(583678,false)) (pushSound (k:=(681982,false)) (pushSound (k:=(698366,false)) (pushSound (k:=(706558,false)) (pushSound (k:=(713726,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(190206,false)) (pushSound (k:=(173950,false)) (pushSound (k:=(583614,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step495) step86) step496) step1532) step425) step1695) FiniteStrategy.ThirteenCert.step2887) step2063) step2064) step519) step2060) (by decide +kernel)

theorem step2066 : meaning (1074718718,false) :=
  row_sound (r:=⟨1074718718,false,[(18,0)]⟩)
    (pushSound (k:=(714750,true)) (emptySound) step2065) (by decide +kernel)

theorem step2067 : meaning (2017278,false) :=
  row_sound (r:=⟨2017278,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2068 : meaning (2009086,false) :=
  row_sound (r:=⟨2009086,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2069 : meaning (1763326,false) :=
  row_sound (r:=⟨1763326,false,[(19,0)]⟩)
    (pushSound (k:=(1239038,true)) (emptySound) step2061) (by decide +kernel)

theorem step2070 : meaning (2025470,true) :=
  row_sound (r:=⟨2025470,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15)]⟩)
    (pushSound (k:=(976894,false)) (pushSound (k:=(1501182,false)) (pushSound (k:=(1763326,false)) (pushSound (k:=(1894398,false)) (pushSound (k:=(1992702,false)) (pushSound (k:=(2009086,false)) (pushSound (k:=(2017278,false)) (pushSound (k:=(975870,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(452350,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step422) step2042) step423) step2050) step425) step2051) step2067) step2068) step2054) step557) step2069) step626) step1834) (by decide +kernel)

theorem step2071 : meaning (2149509118,false) :=
  row_sound (r:=⟨2149509118,false,[(31,0)]⟩)
    (pushSound (k:=(2025470,true)) (emptySound) step2070) (by decide +kernel)

theorem step2072 : meaning (1075767294,false) :=
  row_sound (r:=⟨1075767294,false,[(30,0)]⟩)
    (pushSound (k:=(2025470,true)) (emptySound) step2070) (by decide +kernel)

theorem step2073 : meaning (3223250942,true) :=
  row_sound (r:=⟨3223250942,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(30,16),(31,17)]⟩)
    (pushSound (k:=(1075767294,false)) (pushSound (k:=(2149509118,false)) (pushSound (k:=(1074718718,false)) (pushSound (k:=(1501182,false)) (pushSound (k:=(2149246974,false)) (pushSound (k:=(3223119870,false)) (pushSound (k:=(1992702,false)) (pushSound (k:=(2149492734,false)) (pushSound (k:=(3223242750,false)) (pushSound (k:=(975870,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(452350,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step422) step2042) step423) step2050) step425) step2051) step2052) step2053) step2054) step553) step2062) step626) step2066) step2071) step2072) (by decide +kernel)

theorem step2074 : meaning (3760121854,false) :=
  row_sound (r:=⟨3760121854,false,[(29,0)]⟩)
    (pushSound (k:=(3223250942,true)) (emptySound) step2073) (by decide +kernel)

theorem step2075 : meaning (269932286,false) :=
  row_sound (r:=⟨269932286,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) FiniteStrategy.ThirteenCert.step131) (by decide +kernel)

theorem step2076 : meaning (268882942,false) :=
  row_sound (r:=⟨268882942,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) FiniteStrategy.ThirteenCert.step553) (by decide +kernel)

theorem step2077 : meaning (2148964350,false) :=
  row_sound (r:=⟨2148964350,false,[(10,0)]⟩)
    (pushSound (k:=(431102,true)) (emptySound) step408) (by decide +kernel)

theorem step2078 : meaning (1349630,false) :=
  row_sound (r:=⟨1349630,false,[(9,0)]⟩)
    (pushSound (k:=(38398,true)) (emptySound) FiniteStrategy.ThirteenCert.step657) (by decide +kernel)

theorem step2079 : meaning (1333246,false) :=
  row_sound (r:=⟨1333246,false,[(9,0)]⟩)
    (pushSound (k:=(22014,true)) (emptySound) FiniteStrategy.ThirteenCert.step676) (by decide +kernel)

theorem step2080 : meaning (1366014,true) :=
  row_sound (r:=⟨1366014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(18,12),(20,13)]⟩)
    (pushSound (k:=(317438,false)) (pushSound (k:=(1103870,false)) (pushSound (k:=(1333246,false)) (pushSound (k:=(1349630,false)) (pushSound (k:=(1361918,false)) (pushSound (k:=(316414,false)) (pushSound (k:=(54782,false)) (pushSound (k:=(1365758,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step598) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step607) step2006) FiniteStrategy.ThirteenCert.step620) step1915) step548) step2078) step2079) FiniteStrategy.ThirteenCert.step685) step1894) (by decide +kernel)

theorem step2081 : meaning (2148849662,false) :=
  row_sound (r:=⟨2148849662,false,[(31,0)]⟩)
    (pushSound (k:=(1366014,true)) (emptySound) step2080) (by decide +kernel)

theorem step2089 : meaning (447486,false) :=
  row_sound (r:=⟨447486,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) FiniteStrategy.ThirteenCert.step553) (by decide +kernel)

theorem step2090 : meaning (444414,false) :=
  row_sound (r:=⟨444414,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2091 : meaning (448510,true) :=
  row_sound (r:=⟨448510,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13)]⟩)
    (pushSound (k:=(186366,false)) (pushSound (k:=(317438,false)) (pushSound (k:=(415742,false)) (pushSound (k:=(432126,false)) (pushSound (k:=(444414,false)) (pushSound (k:=(447486,false)) (pushSound (k:=(185854,false)) (pushSound (k:=(448254,false)) (pushSound (k:=(169854,false)) (pushSound (k:=(51134,false)) (pushSound (k:=(152542,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step1593) FiniteStrategy.ThirteenCert.step613) FiniteStrategy.ThirteenCert.step1687) step1974) FiniteStrategy.ThirteenCert.step1874) step2089) step2090) step1876) step963) step1894) FiniteStrategy.ThirteenCert.step1878) (by decide +kernel)

theorem step2092 : meaning (268883966,false) :=
  row_sound (r:=⟨268883966,false,[(28,0)]⟩)
    (pushSound (k:=(448510,true)) (emptySound) step2091) (by decide +kernel)

theorem step2093 : meaning (2148980734,false) :=
  row_sound (r:=⟨2148980734,false,[(18,0)]⟩)
    (pushSound (k:=(1234942,true)) (emptySound) FiniteStrategy.ThirteenCert.step1879) (by decide +kernel)

theorem step2094 : meaning (269932542,false) :=
  row_sound (r:=⟨269932542,false,[(17,0)]⟩)
    (pushSound (k:=(1366014,true)) (emptySound) step2080) (by decide +kernel)

theorem step2095 : meaning (2417416190,true) :=
  row_sound (r:=⟨2417416190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(20,14),(28,15),(31,16)]⟩)
    (pushSound (k:=(269932542,false)) (pushSound (k:=(2148980734,false)) (pushSound (k:=(268883966,false)) (pushSound (k:=(269670398,false)) (pushSound (k:=(2148849662,false)) (pushSound (k:=(1464318,false)) (pushSound (k:=(2148964350,false)) (pushSound (k:=(1492990,false)) (pushSound (k:=(268882942,false)) (pushSound (k:=(185854,false)) (pushSound (k:=(269932286,false)) (pushSound (k:=(169854,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(152542,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step1593) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step1687) step2075) FiniteStrategy.ThirteenCert.step1874) step2076) step612) step2077) step1133) step2081) FiniteStrategy.ThirteenCert.step1889) step2092) step2093) step2094) (by decide +kernel)

theorem step2096 : meaning (3491682302,false) :=
  row_sound (r:=⟨3491682302,false,[(19,0)]⟩)
    (pushSound (k:=(2417416190,true)) (emptySound) step2095) (by decide +kernel)

theorem step2097 : meaning (2686367742,false) :=
  row_sound (r:=⟨2686367742,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2098 : meaning (807303166,false) :=
  row_sound (r:=⟨807303166,false,[(6,0)]⟩)
    (pushSound (k:=(1599422,true)) (emptySound) step80) (by decide +kernel)

theorem step2099 : meaning (3759994878,false) :=
  row_sound (r:=⟨3759994878,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2100 : meaning (193534,false) :=
  row_sound (r:=⟨193534,false,[(14,0)]⟩)
    (pushSound (k:=(177150,true)) (emptySound) step1599) (by decide +kernel)

theorem step2101 : meaning (717822,true) :=
  row_sound (r:=⟨717822,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13)]⟩)
    (pushSound (k:=(193534,false)) (pushSound (k:=(586750,false)) (pushSound (k:=(685054,false)) (pushSound (k:=(701438,false)) (pushSound (k:=(709630,false)) (pushSound (k:=(713726,false)) (pushSound (k:=(193022,false)) (pushSound (k:=(193278,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(582590,false)) (pushSound (k:=(685022,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) RootLocalSteps.step94) step83) step115) step1539) step1670) step1695) FiniteStrategy.ThirteenCert.step2546) step415) step1360) step1687) step2100) (by decide +kernel)

theorem step2102 : meaning (3491428350,false) :=
  row_sound (r:=⟨3491428350,false,[(10,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step2103 : meaning (2954295294,false) :=
  row_sound (r:=⟨2954295294,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2104 : meaning (1880029182,false) :=
  row_sound (r:=⟨1880029182,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2105 : meaning (3760125950,false) :=
  row_sound (r:=⟨3760125950,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2106 : meaning (3491690494,false) :=
  row_sound (r:=⟨3491690494,false,[(12,0)]⟩)
    (pushSound (k:=(3223250942,true)) (emptySound) step2073) (by decide +kernel)

theorem step2107 : meaning (537846782,false) :=
  row_sound (r:=⟨537846782,false,[(7,0)]⟩)
    (pushSound (k:=(41854,true)) (emptySound) step119) (by decide +kernel)

theorem step2108 : meaning (2149500926,false) :=
  row_sound (r:=⟨2149500926,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2109 : meaning (2686363646,false) :=
  row_sound (r:=⟨2686363646,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2110 : meaning (538863614,false) :=
  row_sound (r:=⟨538863614,false,[(7,0)]⟩)
    (pushSound (k:=(1189758,true)) (emptySound) step455) (by decide +kernel)

theorem step2111 : meaning (2149378046,false) :=
  row_sound (r:=⟨2149378046,false,[(19,0)]⟩)
    (pushSound (k:=(1370110,true)) (emptySound) step552) (by decide +kernel)

theorem step2112 : meaning (538372094,false) :=
  row_sound (r:=⟨538372094,false,[(17,0)]⟩)
    (pushSound (k:=(1370110,true)) (emptySound) step552) (by decide +kernel)

theorem step2113 : meaning (537847806,false) :=
  row_sound (r:=⟨537847806,false,[(17,0)]⟩)
    (pushSound (k:=(845822,true)) (emptySound) step1833) (by decide +kernel)

theorem step2114 : meaning (538896382,false) :=
  row_sound (r:=⟨538896382,false,[(29,0)]⟩)
    (pushSound (k:=(2025470,true)) (emptySound) step2070) (by decide +kernel)

theorem step2115 : meaning (2686380030,true) :=
  row_sound (r:=⟨2686380030,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(29,16),(31,17)]⟩)
    (pushSound (k:=(538896382,false)) (pushSound (k:=(2149509118,false)) (pushSound (k:=(537847806,false)) (pushSound (k:=(538372094,false)) (pushSound (k:=(2149246974,false)) (pushSound (k:=(2149378046,false)) (pushSound (k:=(538863614,false)) (pushSound (k:=(2686363646,false)) (pushSound (k:=(2149500926,false)) (pushSound (k:=(537846782,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(452350,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step422) step2042) step423) step2050) step425) step2107) step2108) step2109) step2110) step2111) step2062) step2112) step2113) step2071) step2114) (by decide +kernel)

theorem step2116 : meaning (2954819582,false) :=
  row_sound (r:=⟨2954819582,false,[(12,0)]⟩)
    (pushSound (k:=(2686380030,true)) (emptySound) step2115) (by decide +kernel)

theorem step2117 : meaning (1075759102,false) :=
  row_sound (r:=⟨1075759102,false,[(8,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2118 : meaning (538879998,false) :=
  row_sound (r:=⟨538879998,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2119 : meaning (1075636222,false) :=
  row_sound (r:=⟨1075636222,false,[(19,0)]⟩)
    (pushSound (k:=(1370110,true)) (emptySound) step552) (by decide +kernel)

theorem step2120 : meaning (1611589630,false) :=
  row_sound (r:=⟨1611589630,false,[(18,0)]⟩)
    (pushSound (k:=(714750,true)) (emptySound) step2065) (by decide +kernel)

theorem step2121 : meaning (1612638206,true) :=
  row_sound (r:=⟨1612638206,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(29,16),(30,17)]⟩)
    (pushSound (k:=(538896382,false)) (pushSound (k:=(1075767294,false)) (pushSound (k:=(1611589630,false)) (pushSound (k:=(538372094,false)) (pushSound (k:=(1763326,false)) (pushSound (k:=(1075636222,false)) (pushSound (k:=(538863614,false)) (pushSound (k:=(538879998,false)) (pushSound (k:=(1075759102,false)) (pushSound (k:=(537846782,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(452350,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(811998,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step422) step2042) step423) step2050) step425) step2107) step2117) step2118) step2110) step2119) step2069) step2112) step2120) step2072) step2114) (by decide +kernel)

theorem step2122 : meaning (1881077758,false) :=
  row_sound (r:=⟨1881077758,false,[(12,0)]⟩)
    (pushSound (k:=(1612638206,true)) (emptySound) step2121) (by decide +kernel)

theorem step2123 : meaning (4028561406,true) :=
  row_sound (r:=⟨4028561406,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(28,17),(29,18),(30,19),(31,20)]⟩)
    (pushSound (k:=(1881077758,false)) (pushSound (k:=(2954819582,false)) (pushSound (k:=(3491690494,false)) (pushSound (k:=(3760125950,false)) (pushSound (k:=(1880029182,false)) (pushSound (k:=(2954295294,false)) (pushSound (k:=(3491428350,false)) (pushSound (k:=(3759994878,false)) (pushSound (k:=(807303166,false)) (pushSound (k:=(2686367742,false)) (pushSound (k:=(3491682302,false)) (pushSound (k:=(3760121854,false)) (pushSound (k:=(806286334,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(269940478,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step2042) step2043) step2044) step2048) step2049) step2074) step2096) step2097) step2098) step2099) step2102) step2103) step2104) step2105) step2106) step2116) step2122) (by decide +kernel)

theorem step2124 : meaning (2271804848126,false) :=
  row_sound (r:=⟨2271804848126,false,[(25,0)]⟩)
    (pushSound (k:=(4028561406,true)) (emptySound) step2123) (by decide +kernel)

theorem step2125 : meaning (38405076990,false) :=
  row_sound (r:=⟨38405076990,false,[(24,0)]⟩)
    (pushSound (k:=(4028561406,true)) (emptySound) step2123) (by decide +kernel)

theorem step2126 : meaning (50525182,false) :=
  row_sound (r:=⟨50525182,false,[(14,0)]⟩)
    (pushSound (k:=(177150,true)) (emptySound) step1599) (by decide +kernel)

theorem step2127 : meaning (51049470,true) :=
  row_sound (r:=⟨51049470,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(12,8),(13,9),(14,10),(15,11),(17,12),(19,13),(24,14),(25,15)]⟩)
    (pushSound (k:=(17495038,false)) (pushSound (k:=(34272254,false)) (pushSound (k:=(50525182,false)) (pushSound (k:=(50918398,false)) (pushSound (k:=(17462270,false)) (pushSound (k:=(701438,false)) (pushSound (k:=(34264062,false)) (pushSound (k:=(34268158,false)) (pushSound (k:=(16970238,false)) (pushSound (k:=(33747710,false)) (pushSound (k:=(570238,false)) (pushSound (k:=(34137022,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(140014,false)) (pushSound (k:=(438,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step546) step348) RootLocalSteps.step61) step47) step115) step2027) RootLocalSteps.step283) step498) FiniteStrategy.ThirteenCert.step571) step415) step1384) step1557) step2126) step1689) step1699) (by decide +kernel)

theorem step2128 : meaning (34410787838,false) :=
  row_sound (r:=⟨34410787838,false,[(35,0)]⟩)
    (pushSound (k:=(51049470,true)) (emptySound) step2127) (by decide +kernel)

theorem step2130 : meaning (1746942,false) :=
  row_sound (r:=⟨1746942,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2131 : meaning (35317758,true) :=
  row_sound (r:=⟨35317758,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(13,9),(14,10),(15,11),(17,12),(19,13),(20,14),(25,15)]⟩)
    (pushSound (k:=(1763326,false)) (pushSound (k:=(34269182,false)) (pushSound (k:=(34793470,false)) (pushSound (k:=(35186686,false)) (pushSound (k:=(35284990,false)) (pushSound (k:=(1746942,false)) (pushSound (k:=(1755134,false)) (pushSound (k:=(34268158,false)) (pushSound (k:=(714238,false)) (pushSound (k:=(33744638,false)) (pushSound (k:=(1222526,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(549854,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) step495) step89) step423) step2028) step425) step498) FiniteStrategy.ThirteenCert.step2532) step2130) step1637) step555) step620) step521) step2069) (by decide +kernel)

theorem step2132 : meaning (2182801406,false) :=
  row_sound (r:=⟨2182801406,false,[(31,0)]⟩)
    (pushSound (k:=(35317758,true)) (emptySound) step2131) (by decide +kernel)

theorem step2139 : meaning (2166011902,false) :=
  row_sound (r:=⟨2166011902,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2140 : meaning (34411804670,false) :=
  row_sound (r:=⟨34411804670,false,[(17,0)]⟩)
    (pushSound (k:=(51935230,true)) (emptySound) step1070) (by decide +kernel)

theorem step2141 : meaning (3273193470,false) :=
  row_sound (r:=⟨3273193470,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2142 : meaning (2199058430,false) :=
  row_sound (r:=⟨2199058430,false,[(9,0)]⟩)
    (pushSound (k:=(16971262,true)) (emptySound) step2039) (by decide +kernel)

theorem step2143 : meaning (51017726,false) :=
  row_sound (r:=⟨51017726,false,[(7,0)]⟩)
    (pushSound (k:=(17446782,true)) (emptySound) step1589) (by decide +kernel)

theorem step2144 : meaning (50919422,false) :=
  row_sound (r:=⟨50919422,false,[(8,0)]⟩)
    (pushSound (k:=(63230,true)) (emptySound) step232) (by decide +kernel)

theorem step2145 : meaning (50526206,false) :=
  row_sound (r:=⟨50526206,false,[(9,0)]⟩)
    (pushSound (k:=(16971262,true)) (emptySound) step2039) (by decide +kernel)

theorem step2146 : meaning (34273278,false) :=
  row_sound (r:=⟨34273278,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2147 : meaning (34377234430,false) :=
  row_sound (r:=⟨34377234430,false,[(12,0)]⟩)
    (pushSound (k:=(714750,true)) (emptySound) step2065) (by decide +kernel)

theorem step2148 : meaning (51050494,false) :=
  row_sound (r:=⟨51050494,false,[(10,0)]⟩)
    (pushSound (k:=(51049470,true)) (emptySound) step2127) (by decide +kernel)

theorem step2149 : meaning (34410788862,true) :=
  row_sound (r:=⟨34410788862,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(24,15),(25,16),(35,17)]⟩)
    (pushSound (k:=(51050494,false)) (pushSound (k:=(34377234430,false)) (pushSound (k:=(34273278,false)) (pushSound (k:=(50526206,false)) (pushSound (k:=(50919422,false)) (pushSound (k:=(51017726,false)) (pushSound (k:=(17479678,false)) (pushSound (k:=(34265086,false)) (pushSound (k:=(34269182,false)) (pushSound (k:=(34410787838,false)) (pushSound (k:=(17495550,false)) (pushSound (k:=(33748734,false)) (pushSound (k:=(17479550,false)) (pushSound (k:=(34138046,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) RootLocalSteps.step61) step513) step1590) step2031) step1678) step2128) step521) FiniteStrategy.ThirteenCert.step2524) step1623) step2143) step2144) step2145) step2146) step2147) step2148) (by decide +kernel)

theorem step2150 : meaning (35484530686,false) :=
  row_sound (r:=⟨35484530686,false,[(30,0)]⟩)
    (pushSound (k:=(34410788862,true)) (emptySound) step2149) (by decide +kernel)

theorem step2151 : meaning (3256547326,false) :=
  row_sound (r:=⟨3256547326,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2152 : meaning (37599508478,false) :=
  row_sound (r:=⟨37599508478,false,[(8,0)]⟩)
    (pushSound (k:=(1242878,true)) (emptySound) step2033) (by decide +kernel)

theorem step2153 : meaning (36559321086,false) :=
  row_sound (r:=⟨36559321086,false,[(13,0)]⟩)
    (pushSound (k:=(35313662,true)) (emptySound) FiniteStrategy.ThirteenCert.step2539) (by decide +kernel)

theorem step2154 : meaning (35485579262,false) :=
  row_sound (r:=⟨35485579262,false,[(12,0)]⟩)
    (pushSound (k:=(35317758,true)) (emptySound) step2131) (by decide +kernel)

theorem step2155 : meaning (3273324542,false) :=
  row_sound (r:=⟨3273324542,false,[(10,0)]⟩)
    (pushSound (k:=(51049470,true)) (emptySound) step2127) (by decide +kernel)

theorem step2156 : meaning (37633062910,true) :=
  row_sound (r:=⟨37633062910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(19,14),(20,15),(24,16),(25,17),(30,18),(31,19),(35,20)]⟩)
    (pushSound (k:=(3273324542,false)) (pushSound (k:=(35485579262,false)) (pushSound (k:=(36559321086,false)) (pushSound (k:=(37599508478,false)) (pushSound (k:=(3256547326,false)) (pushSound (k:=(35484530686,false)) (pushSound (k:=(2199058430,false)) (pushSound (k:=(3273193470,false)) (pushSound (k:=(34411804670,false)) (pushSound (k:=(2166011902,false)) (pushSound (k:=(1109055486,false)) (pushSound (k:=(2182801406,false)) (pushSound (k:=(34410787838,false)) (pushSound (k:=(17495550,false)) (pushSound (k:=(34797310,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(17462238,false)) (pushSound (k:=(157422,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step972) RootLocalSteps.step61) step527) step142) step2035) step1678) step2128) step2132) FiniteStrategy.ThirteenCert.step2540) step2139) step2140) step2141) step2142) step2150) step2151) step2152) step2153) step2154) step2155) (by decide +kernel)

theorem step2157 : meaning (2305912928254,false) :=
  row_sound (r:=⟨2305912928254,false,[(18,0)]⟩)
    (pushSound (k:=(37633062910,true)) (emptySound) step2156) (by decide +kernel)

theorem step2158 : meaning (302969854,false) :=
  row_sound (r:=⟨302969854,false,[(14,0)]⟩)
    (pushSound (k:=(963582,true)) (emptySound) step417) (by decide +kernel)

theorem step2159 : meaning (3256805374,false) :=
  row_sound (r:=⟨3256805374,false,[(19,0)]⟩)
    (pushSound (k:=(35055614,true)) (emptySound) step627) (by decide +kernel)

theorem step2160 : meaning (2149496830,false) :=
  row_sound (r:=⟨2149496830,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2161 : meaning (303986686,false) :=
  row_sound (r:=⟨303986686,false,[(19,0)]⟩)
    (pushSound (k:=(303462398,true)) (emptySound) step1162) (by decide +kernel)

theorem step2162 : meaning (71976155134,false) :=
  row_sound (r:=⟨71976155134,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2163 : meaning (3524982782,false) :=
  row_sound (r:=⟨3524982782,false,[(8,0)]⟩)
    (pushSound (k:=(303232766,true)) (emptySound) step2036) (by decide +kernel)

theorem step2164 : meaning (71170455550,false) :=
  row_sound (r:=⟨71170455550,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2165 : meaning (1376712702,false) :=
  row_sound (r:=⟨1376712702,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2166 : meaning (2270999541758,false) :=
  row_sound (r:=⟨2270999541758,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2167 : meaning (303486718,false) :=
  row_sound (r:=⟨303486718,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) FiniteStrategy.ThirteenCert.step131) (by decide +kernel)

theorem step2168 : meaning (2149488638,false) :=
  row_sound (r:=⟨2149488638,false,[(9,0)]⟩)
    (pushSound (k:=(693758,true)) (emptySound) FiniteStrategy.ThirteenCert.step2231) (by decide +kernel)

theorem step2169 : meaning (1349374,true) :=
  row_sound (r:=⟨1349374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(15,9),(18,10),(20,11)]⟩)
    (pushSound (k:=(300798,false)) (pushSound (k:=(1087230,false)) (pushSound (k:=(1316606,false)) (pushSound (k:=(296702,false)) (pushSound (k:=(37630,false)) (pushSound (k:=(38142,false)) (pushSound (k:=(5758,false)) (pushSound (k:=(34494,false)) (pushSound (k:=(4830,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1206,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step81) FiniteStrategy.ThirteenCert.step155) FiniteStrategy.ThirteenCert.step156) FiniteStrategy.ThirteenCert.step91) FiniteStrategy.ThirteenCert.step157) FiniteStrategy.ThirteenCert.step129) FiniteStrategy.ThirteenCert.step140) step187) step677) FiniteStrategy.ThirteenCert.step163) step1809) (by decide +kernel)

theorem step2170 : meaning (1873918,false) :=
  row_sound (r:=⟨1873918,false,[(8,0)]⟩)
    (pushSound (k:=(1349374,true)) (emptySound) step2169) (by decide +kernel)

theorem step2171 : meaning (35411966,false) :=
  row_sound (r:=⟨35411966,false,[(8,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step2172 : meaning (34920446,false) :=
  row_sound (r:=⟨34920446,false,[(18,0)]⟩)
    (pushSound (k:=(34658302,true)) (emptySound) FiniteStrategy.ThirteenCert.step686) (by decide +kernel)

theorem step2173 : meaning (1890302,false) :=
  row_sound (r:=⟨1890302,false,[(19,0)]⟩)
    (pushSound (k:=(1366014,true)) (emptySound) step2080) (by decide +kernel)

theorem step2174 : meaning (35444734,true) :=
  row_sound (r:=⟨35444734,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(18,12),(19,13),(20,14),(25,15)]⟩)
    (pushSound (k:=(1890302,false)) (pushSound (k:=(34396158,false)) (pushSound (k:=(34920446,false)) (pushSound (k:=(35182590,false)) (pushSound (k:=(35411966,false)) (pushSound (k:=(1873918,false)) (pushSound (k:=(1886206,false)) (pushSound (k:=(34395134,false)) (pushSound (k:=(579070,false)) (pushSound (k:=(1365758,false)) (pushSound (k:=(563070,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(545758,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step49) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step645) step2006) FiniteStrategy.ThirteenCert.step2206) step674) step554) step2170) step2171) FiniteStrategy.ThirteenCert.step687) step2172) step1843) step2173) (by decide +kernel)

theorem step2175 : meaning (2182928382,false) :=
  row_sound (r:=⟨2182928382,false,[(31,0)]⟩)
    (pushSound (k:=(35444734,true)) (emptySound) step2174) (by decide +kernel)

theorem step2177 : meaning (2450970622,false) :=
  row_sound (r:=⟨2450970622,false,[(25,0)]⟩)
    (pushSound (k:=(2417416190,true)) (emptySound) step2095) (by decide +kernel)

theorem step2178 : meaning (2417940478,false) :=
  row_sound (r:=⟨2417940478,false,[(19,0)]⟩)
    (pushSound (k:=(2417416190,true)) (emptySound) step2095) (by decide +kernel)

theorem step2179 : meaning (2183059454,false) :=
  row_sound (r:=⟨2183059454,false,[(18,0)]⟩)
    (pushSound (k:=(35313662,true)) (emptySound) FiniteStrategy.ThirteenCert.step2539) (by decide +kernel)

theorem step2180 : meaning (304011262,false) :=
  row_sound (r:=⟨304011262,false,[(17,0)]⟩)
    (pushSound (k:=(35444734,true)) (emptySound) step2174) (by decide +kernel)

theorem step2181 : meaning (2451494910,true) :=
  row_sound (r:=⟨2451494910,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(25,16),(28,17),(31,18)]⟩)
    (pushSound (k:=(304011262,false)) (pushSound (k:=(2183059454,false)) (pushSound (k:=(2417940478,false)) (pushSound (k:=(302962686,false)) (pushSound (k:=(2450970622,false)) (pushSound (k:=(303749118,false)) (pushSound (k:=(2182928382,false)) (pushSound (k:=(35543038,false)) (pushSound (k:=(2149488638,false)) (pushSound (k:=(2149500926,false)) (pushSound (k:=(302961662,false)) (pushSound (k:=(269145598,false)) (pushSound (k:=(303486718,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step555) step2167) FiniteStrategy.ThirteenCert.step2531) step1887) step2108) step2168) step1371) step2175) FiniteStrategy.ThirteenCert.step2541) step2177) step1907) step2178) step2179) step2180) (by decide +kernel)

theorem step2182 : meaning (71170979838,false) :=
  row_sound (r:=⟨71170979838,false,[(13,0)]⟩)
    (pushSound (k:=(2451494910,true)) (emptySound) step2181) (by decide +kernel)

theorem step2183 : meaning (1109321726,false) :=
  row_sound (r:=⟨1109321726,false,[(18,0)]⟩)
    (pushSound (k:=(35317758,true)) (emptySound) step2131) (by decide +kernel)

theorem step2184 : meaning (1377753086,false) :=
  row_sound (r:=⟨1377753086,false,[(17,0)]⟩)
    (pushSound (k:=(35444734,true)) (emptySound) step2174) (by decide +kernel)

theorem step2185 : meaning (2013182,false) :=
  row_sound (r:=⟨2013182,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2186 : meaning (69828671486,false) :=
  row_sound (r:=⟨69828671486,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2187 : meaning (1377499134,false) :=
  row_sound (r:=⟨1377499134,false,[(8,0)]⟩)
    (pushSound (k:=(303232766,true)) (emptySound) step2036) (by decide +kernel)

theorem step2188 : meaning (69022971902,false) :=
  row_sound (r:=⟨69022971902,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2189 : meaning (2004990,false) :=
  row_sound (r:=⟨2004990,false,[(9,0)]⟩)
    (pushSound (k:=(693758,true)) (emptySound) FiniteStrategy.ThirteenCert.step2231) (by decide +kernel)

theorem step2194 : meaning (1496830,false) :=
  row_sound (r:=⟨1496830,false,[(9,0)]⟩)
    (pushSound (k:=(54526,true)) (emptySound) FiniteStrategy.ThirteenCert.step131) (by decide +kernel)

theorem step2195 : meaning (1497086,false) :=
  row_sound (r:=⟨1497086,false,[(17,0)]⟩)
    (pushSound (k:=(1366014,true)) (emptySound) step2080) (by decide +kernel)

theorem step2196 : meaning (2021374,true) :=
  row_sound (r:=⟨2021374,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15)]⟩)
    (pushSound (k:=(972798,false)) (pushSound (k:=(1497086,false)) (pushSound (k:=(1759230,false)) (pushSound (k:=(1890302,false)) (pushSound (k:=(1988606,false)) (pushSound (k:=(2004990,false)) (pushSound (k:=(2017278,false)) (pushSound (k:=(971774,false)) (pushSound (k:=(710142,false)) (pushSound (k:=(1496830,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step555) step2194) FiniteStrategy.ThirteenCert.step2537) step1920) step2067) step2189) step1498) step2173) FiniteStrategy.ThirteenCert.step2538) step2195) step1904) (by decide +kernel)

theorem step2197 : meaning (1075763198,false) :=
  row_sound (r:=⟨1075763198,false,[(30,0)]⟩)
    (pushSound (k:=(2021374,true)) (emptySound) step2196) (by decide +kernel)

theorem step2198 : meaning (270456830,false) :=
  row_sound (r:=⟨270456830,false,[(28,0)]⟩)
    (pushSound (k:=(2021374,true)) (emptySound) step2196) (by decide +kernel)

theorem step2199 : meaning (1344198654,true) :=
  row_sound (r:=⟨1344198654,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(19,14),(20,15),(28,16),(30,17)]⟩)
    (pushSound (k:=(270456830,false)) (pushSound (k:=(1075763198,false)) (pushSound (k:=(1343150078,false)) (pushSound (k:=(269932542,false)) (pushSound (k:=(1343936510,false)) (pushSound (k:=(1890302,false)) (pushSound (k:=(1988606,false)) (pushSound (k:=(2004990,false)) (pushSound (k:=(1075759102,false)) (pushSound (k:=(269407230,false)) (pushSound (k:=(269145598,false)) (pushSound (k:=(269932286,false)) (pushSound (k:=(694142,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(676830,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step39) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step555) step2075) FiniteStrategy.ThirteenCert.step2531) step1914) step2117) step2189) step1498) step2173) FiniteStrategy.ThirteenCert.step2536) step2094) step1901) step2197) step2198) (by decide +kernel)

theorem step2200 : meaning (1344206846,false) :=
  row_sound (r:=⟨1344206846,false,[(13,0)]⟩)
    (pushSound (k:=(1344198654,true)) (emptySound) step2199) (by decide +kernel)

theorem step2201 : meaning (69828802558,false) :=
  row_sound (r:=⟨69828802558,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2202 : meaning (303494910,false) :=
  row_sound (r:=⟨303494910,false,[(17,0)]⟩)
    (pushSound (k:=(1373950,true)) (emptySound) step2008) (by decide +kernel)

theorem step2203 : meaning (35579902,false) :=
  row_sound (r:=⟨35579902,false,[(17,0)]⟩)
    (pushSound (k:=(35448830,true)) (emptySound) step558) (by decide +kernel)

theorem step2204 : meaning (35452926,false) :=
  row_sound (r:=⟨35452926,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2205 : meaning (303757310,false) :=
  row_sound (r:=⟨303757310,false,[(8,0)]⟩)
    (pushSound (k:=(303232766,true)) (emptySound) step2036) (by decide +kernel)

theorem step2206 : meaning (303495166,false) :=
  row_sound (r:=⟨303495166,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2207 : meaning (302970878,false) :=
  row_sound (r:=⟨302970878,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2208 : meaning (270465022,false) :=
  row_sound (r:=⟨270465022,false,[(12,0)]⟩)
    (pushSound (k:=(2025470,true)) (emptySound) step2070) (by decide +kernel)

theorem step2209 : meaning (35583998,false) :=
  row_sound (r:=⟨35583998,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2210 : meaning (304019454,true) :=
  row_sound (r:=⟨304019454,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(25,17),(28,18)]⟩)
    (pushSound (k:=(35583998,false)) (pushSound (k:=(270465022,false)) (pushSound (k:=(302970878,false)) (pushSound (k:=(303495166,false)) (pushSound (k:=(303757310,false)) (pushSound (k:=(35452926,false)) (pushSound (k:=(303986686,false)) (pushSound (k:=(2013182,false)) (pushSound (k:=(304011262,false)) (pushSound (k:=(35579902,false)) (pushSound (k:=(302969854,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(303494910,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step89) step2043) step2202) step2048) step2158) step2203) step2180) step2185) step2161) step2204) step2205) step2206) step2207) step2208) step2209) (by decide +kernel)

theorem step2211 : meaning (69023496190,false) :=
  row_sound (r:=⟨69023496190,false,[(36,0)]⟩)
    (pushSound (k:=(304019454,true)) (emptySound) step2210) (by decide +kernel)

theorem step2212 : meaning (1377761278,false) :=
  row_sound (r:=⟨1377761278,false,[(30,0)]⟩)
    (pushSound (k:=(304019454,true)) (emptySound) step2210) (by decide +kernel)

theorem step2213 : meaning (70097238014,true) :=
  row_sound (r:=⟨70097238014,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(25,17),(28,18),(30,19),(36,20)]⟩)
    (pushSound (k:=(1377761278,false)) (pushSound (k:=(69023496190,false)) (pushSound (k:=(69828802558,false)) (pushSound (k:=(1344206846,false)) (pushSound (k:=(1376712702,false)) (pushSound (k:=(69022971902,false)) (pushSound (k:=(1377499134,false)) (pushSound (k:=(69828671486,false)) (pushSound (k:=(303986686,false)) (pushSound (k:=(2013182,false)) (pushSound (k:=(1377753086,false)) (pushSound (k:=(1109321726,false)) (pushSound (k:=(302969854,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(69022971646,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step89) step2043) step2009) step2048) step2158) step2183) step2184) step2185) step2161) step2186) step2187) step2188) step2165) step2200) step2201) step2211) step2212) (by decide +kernel)

theorem step2214 : meaning (2269120493566,false) :=
  row_sound (r:=⟨2269120493566,false,[(41,0)]⟩)
    (pushSound (k:=(70097238014,true)) (emptySound) step2213) (by decide +kernel)

theorem step2215 : meaning (3525236734,false) :=
  row_sound (r:=⟨3525236734,false,[(20,0)]⟩)
    (pushSound (k:=(1376704510,true)) (emptySound) step1908) (by decide +kernel)

theorem step2216 : meaning (3256678398,false) :=
  row_sound (r:=⟨3256678398,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2217 : meaning (2450978814,false) :=
  row_sound (r:=⟨2450978814,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2218 : meaning (3256809470,false) :=
  row_sound (r:=⟨3256809470,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2219 : meaning (2451503102,false) :=
  row_sound (r:=⟨2451503102,false,[(13,0)]⟩)
    (pushSound (k:=(2451494910,true)) (emptySound) step2181) (by decide +kernel)

theorem step2220 : meaning (3525244926,true) :=
  row_sound (r:=⟨3525244926,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(25,17),(28,18),(30,19),(31,20)]⟩)
    (pushSound (k:=(1377761278,false)) (pushSound (k:=(2451503102,false)) (pushSound (k:=(3256809470,false)) (pushSound (k:=(3491690494,false)) (pushSound (k:=(1376712702,false)) (pushSound (k:=(2450978814,false)) (pushSound (k:=(3524982782,false)) (pushSound (k:=(3256678398,false)) (pushSound (k:=(303986686,false)) (pushSound (k:=(2149496830,false)) (pushSound (k:=(3525236734,false)) (pushSound (k:=(3256805374,false)) (pushSound (k:=(302969854,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(303494910,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step527) step2043) step2202) step2048) step2158) step2159) step2215) step2160) step2161) step2216) step2163) step2217) step2165) step2106) step2218) step2219) step2212) (by decide +kernel)

theorem step2221 : meaning (2202548500478,false) :=
  row_sound (r:=⟨2202548500478,false,[(41,0)]⟩)
    (pushSound (k:=(3525244926,true)) (emptySound) step2220) (by decide +kernel)

theorem step2222 : meaning (72244721662,false) :=
  row_sound (r:=⟨72244721662,false,[(31,0)]⟩)
    (pushSound (k:=(70097238014,true)) (emptySound) step2213) (by decide +kernel)

theorem step2223 : meaning (2271267977214,true) :=
  row_sound (r:=⟨2271267977214,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(25,17),(28,18),(30,19),(31,20),(36,21),(41,22)]⟩)
    (pushSound (k:=(72244721662,false)) (pushSound (k:=(2202548500478,false)) (pushSound (k:=(2269120493566,false)) (pushSound (k:=(71170979838,false)) (pushSound (k:=(2270999541758,false)) (pushSound (k:=(3491690494,false)) (pushSound (k:=(1376712702,false)) (pushSound (k:=(71170455550,false)) (pushSound (k:=(3524982782,false)) (pushSound (k:=(71976155134,false)) (pushSound (k:=(303986686,false)) (pushSound (k:=(2149496830,false)) (pushSound (k:=(2202548492286,false)) (pushSound (k:=(3256805374,false)) (pushSound (k:=(302969854,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(69022971646,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step527) step2043) step2009) step2048) step2158) step2159) step2023) step2160) step2161) step2162) step2163) step2164) step2165) step2106) step2166) step2182) step2214) step2221) step2222) (by decide +kernel)

theorem step2224 : meaning (2305644492798,false) :=
  row_sound (r:=⟨2305644492798,false,[(24,0)]⟩)
    (pushSound (k:=(2271267977214,true)) (emptySound) step2223) (by decide +kernel)

theorem step2225 : meaning (106084366334,false) :=
  row_sound (r:=⟨106084366334,false,[(13,0)]⟩)
    (pushSound (k:=(2451494910,true)) (emptySound) step2181) (by decide +kernel)

theorem step2226 : meaning (839840766,false) :=
  row_sound (r:=⟨839840766,false,[(15,0)]⟩)
    (pushSound (k:=(806253566,true)) (emptySound) step1366) (by decide +kernel)

theorem step2227 : meaning (2200669448190,false) :=
  row_sound (r:=⟨2200669448190,false,[(18,0)]⟩)
    (pushSound (k:=(35317758,true)) (emptySound) step2131) (by decide +kernel)

theorem step2228 : meaning (2200401008638,false) :=
  row_sound (r:=⟨2200401008638,false,[(17,0)]⟩)
    (pushSound (k:=(35444734,true)) (emptySound) step2174) (by decide +kernel)

theorem step2229 : meaning (538884094,false) :=
  row_sound (r:=⟨538884094,false,[(6,0)]⟩)
    (pushSound (k:=(567230,true)) (emptySound) step70) (by decide +kernel)

theorem step2230 : meaning (70365542398,false) :=
  row_sound (r:=⟨70365542398,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2231 : meaning (69559842814,false) :=
  row_sound (r:=⟨69559842814,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2232 : meaning (1913583614,false) :=
  row_sound (r:=⟨1913583614,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2233 : meaning (2269388929022,false) :=
  row_sound (r:=⟨2269388929022,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2234 : meaning (538769406,false) :=
  row_sound (r:=⟨538769406,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2235 : meaning (270202878,false) :=
  row_sound (r:=⟨270202878,false,[(10,0)]⟩)
    (pushSound (k:=(717822,true)) (emptySound) step2101) (by decide +kernel)

theorem step2236 : meaning (806811646,false) :=
  row_sound (r:=⟨806811646,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2237 : meaning (806287358,false) :=
  row_sound (r:=⟨806287358,false,[(7,0)]⟩)
    (pushSound (k:=(702334,true)) (emptySound) step1911) (by decide +kernel)

theorem step2238 : meaning (538900478,false) :=
  row_sound (r:=⟨538900478,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2239 : meaning (807335934,true) :=
  row_sound (r:=⟨807335934,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(28,17),(29,18)]⟩)
    (pushSound (k:=(270465022,false)) (pushSound (k:=(538900478,false)) (pushSound (k:=(806287358,false)) (pushSound (k:=(806811646,false)) (pushSound (k:=(270202878,false)) (pushSound (k:=(538769406,false)) (pushSound (k:=(807303166,false)) (pushSound (k:=(538884094,false)) (pushSound (k:=(270456830,false)) (pushSound (k:=(538896382,false)) (pushSound (k:=(806286334,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(269940478,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(1632190,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step2042) step2043) step2044) step2048) step2049) step2114) step2198) step2229) step2098) step2234) step2235) step2236) step2237) step2238) step2208) (by decide +kernel)

theorem step2240 : meaning (69560367102,false) :=
  row_sound (r:=⟨69560367102,false,[(25,0)]⟩)
    (pushSound (k:=(807335934,true)) (emptySound) step2239) (by decide +kernel)

theorem step2241 : meaning (1646192638,false) :=
  row_sound (r:=⟨1646192638,false,[(18,0)]⟩)
    (pushSound (k:=(35317758,true)) (emptySound) step2131) (by decide +kernel)

theorem step2242 : meaning (1646065662,false) :=
  row_sound (r:=⟨1646065662,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2243 : meaning (840366078,false) :=
  row_sound (r:=⟨840366078,false,[(7,0)]⟩)
    (pushSound (k:=(1226622,true)) (emptySound) step1725) (by decide +kernel)

theorem step2244 : meaning (1646196734,false) :=
  row_sound (r:=⟨1646196734,false,[(9,0)]⟩)
    (pushSound (k:=(718334,true)) (emptySound) step2047) (by decide +kernel)

theorem step2245 : meaning (840890366,false) :=
  row_sound (r:=⟨840890366,false,[(25,0)]⟩)
    (pushSound (k:=(807335934,true)) (emptySound) step2239) (by decide +kernel)

theorem step2246 : meaning (1914632190,true) :=
  row_sound (r:=⟨1914632190,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(25,17),(28,18),(29,19),(30,20)]⟩)
    (pushSound (k:=(840890366,false)) (pushSound (k:=(1377761278,false)) (pushSound (k:=(1646196734,false)) (pushSound (k:=(1881077758,false)) (pushSound (k:=(1913583614,false)) (pushSound (k:=(840366078,false)) (pushSound (k:=(1377499134,false)) (pushSound (k:=(1646065662,false)) (pushSound (k:=(840857598,false)) (pushSound (k:=(538884094,false)) (pushSound (k:=(1377753086,false)) (pushSound (k:=(1646192638,false)) (pushSound (k:=(839840766,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(303494910,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step89) step2043) step2202) step2048) step2226) step2241) step2184) step2229) step1379) step2242) step2187) step2243) step2232) step2122) step2244) step2212) step2245) (by decide +kernel)

theorem step2247 : meaning (2200937887742,false) :=
  row_sound (r:=⟨2200937887742,false,[(41,0)]⟩)
    (pushSound (k:=(1914632190,true)) (emptySound) step2246) (by decide +kernel)

theorem step2248 : meaning (70634108926,false) :=
  row_sound (r:=⟨70634108926,false,[(29,0)]⟩)
    (pushSound (k:=(70097238014,true)) (emptySound) step2213) (by decide +kernel)

theorem step2249 : meaning (2269657364478,true) :=
  row_sound (r:=⟨2269657364478,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(25,17),(28,18),(29,19),(30,20),(36,21),(41,22)]⟩)
    (pushSound (k:=(70634108926,false)) (pushSound (k:=(2200937887742,false)) (pushSound (k:=(69560367102,false)) (pushSound (k:=(2269120493566,false)) (pushSound (k:=(2269388929022,false)) (pushSound (k:=(1881077758,false)) (pushSound (k:=(1913583614,false)) (pushSound (k:=(69559842814,false)) (pushSound (k:=(1377499134,false)) (pushSound (k:=(70365542398,false)) (pushSound (k:=(840857598,false)) (pushSound (k:=(538884094,false)) (pushSound (k:=(2200401008638,false)) (pushSound (k:=(2200669448190,false)) (pushSound (k:=(839840766,false)) (pushSound (k:=(269153790,false)) (pushSound (k:=(69022971646,false)) (pushSound (k:=(1750910,false)) (pushSound (k:=(35186622,false)) (pushSound (k:=(947166,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1356) step89) step2043) step2009) step2048) step2226) step2227) step2228) step2229) step1379) step2230) step2187) step2231) step2232) step2122) step2233) step2214) step2240) step2247) step2248) (by decide +kernel)

theorem step2250 : meaning (2304033880062,false) :=
  row_sound (r:=⟨2304033880062,false,[(24,0)]⟩)
    (pushSound (k:=(2269657364478,true)) (emptySound) step2249) (by decide +kernel)

theorem step2251 : meaning (2271821625342,false) :=
  row_sound (r:=⟨2271821625342,false,[(15,0)]⟩)
    (pushSound (k:=(857634814,true)) (emptySound) step1392) (by decide +kernel)

theorem step2252 : meaning (38170064894,false) :=
  row_sound (r:=⟨38170064894,false,[(7,0)]⟩)
    (pushSound (k:=(1619838,true)) (emptySound) step141) (by decide +kernel)

theorem step2253 : meaning (3004626942,false) :=
  row_sound (r:=⟨3004626942,false,[(9,0)]⟩)
    (pushSound (k:=(16971262,true)) (emptySound) step2039) (by decide +kernel)

theorem step2254 : meaning (4062115838,false) :=
  row_sound (r:=⟨4062115838,false,[(25,0)]⟩)
    (pushSound (k:=(4028561406,true)) (emptySound) step2123) (by decide +kernel)

theorem step2255 : meaning (38170195966,false) :=
  row_sound (r:=⟨38170195966,false,[(18,0)]⟩)
    (pushSound (k:=(37633062910,true)) (emptySound) step2156) (by decide +kernel)

theorem step2256 : meaning (37901760510,false) :=
  row_sound (r:=⟨37901760510,false,[(24,0)]⟩)
    (pushSound (k:=(3525244926,true)) (emptySound) step2220) (by decide +kernel)

theorem step2257 : meaning (37364889598,false) :=
  row_sound (r:=⟨37364889598,false,[(13,0)]⟩)
    (pushSound (k:=(2451494910,true)) (emptySound) step2181) (by decide +kernel)

theorem step2258 : meaning (36291147774,false) :=
  row_sound (r:=⟨36291147774,false,[(24,0)]⟩)
    (pushSound (k:=(1914632190,true)) (emptySound) step2246) (by decide +kernel)

theorem step2259 : meaning (4078893054,false) :=
  row_sound (r:=⟨4078893054,false,[(15,0)]⟩)
    (pushSound (k:=(857634814,true)) (emptySound) step1392) (by decide +kernel)

theorem step2260 : meaning (38438631422,true) :=
  row_sound (r:=⟨38438631422,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(24,17),(25,18),(28,19),(29,20),(30,21),(31,22),(35,23)]⟩)
    (pushSound (k:=(4078893054,false)) (pushSound (k:=(36291147774,false)) (pushSound (k:=(37364889598,false)) (pushSound (k:=(37901760510,false)) (pushSound (k:=(38170195966,false)) (pushSound (k:=(38405076990,false)) (pushSound (k:=(4062115838,false)) (pushSound (k:=(36290099198,false)) (pushSound (k:=(3004626942,false)) (pushSound (k:=(37901498366,false)) (pushSound (k:=(38170064894,false)) (pushSound (k:=(35217373182,false)) (pushSound (k:=(2703144958,false)) (pushSound (k:=(3525236734,false)) (pushSound (k:=(3793676286,false)) (pushSound (k:=(35216356350,false)) (pushSound (k:=(285931006,false)) (pushSound (k:=(303494910,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(554595294,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1354) step527) step142) step2202) step1668) step2021) step562) step2215) step2024) step2025) step2252) step2037) step2253) step2041) step2254) step2125) step2255) step2256) step2257) step2258) step2259) (by decide +kernel)

theorem step2261 : meaning (2237461886974,false) :=
  row_sound (r:=⟨2237461886974,false,[(41,0)]⟩)
    (pushSound (k:=(38438631422,true)) (emptySound) step2260) (by decide +kernel)

theorem step2262 : meaning (107158108158,false) :=
  row_sound (r:=⟨107158108158,false,[(36,0)]⟩)
    (pushSound (k:=(38438631422,true)) (emptySound) step2260) (by decide +kernel)

theorem step2263 : meaning (2306181363710,true) :=
  row_sound (r:=⟨2306181363710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(13,10),(14,11),(15,12),(17,13),(18,14),(19,15),(20,16),(24,17),(25,18),(28,19),(29,20),(30,21),(31,22),(35,23),(36,24),(41,25)]⟩)
    (pushSound (k:=(107158108158,false)) (pushSound (k:=(2237461886974,false)) (pushSound (k:=(2271821625342,false)) (pushSound (k:=(2304033880062,false)) (pushSound (k:=(106084366334,false)) (pushSound (k:=(2305644492798,false)) (pushSound (k:=(2305912928254,false)) (pushSound (k:=(38405076990,false)) (pushSound (k:=(2271804848126,false)) (pushSound (k:=(36290099198,false)) (pushSound (k:=(71724103678,false)) (pushSound (k:=(37901498366,false)) (pushSound (k:=(2305912797182,false)) (pushSound (k:=(35217373182,false)) (pushSound (k:=(2703144958,false)) (pushSound (k:=(2202548492286,false)) (pushSound (k:=(2202816931838,false)) (pushSound (k:=(35216356350,false)) (pushSound (k:=(285931006,false)) (pushSound (k:=(69022971646,false)) (pushSound (k:=(2166011774,false)) (pushSound (k:=(2182670270,false)) (pushSound (k:=(554595294,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9654,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step375) step609) step1354) step527) step142) step2009) step1668) step2021) step2022) step2023) step2024) step2025) step2026) step2037) step2040) step2041) step2124) step2125) step2157) step2224) step2225) step2250) step2251) step2261) step2262) (by decide +kernel)

theorem step2264 : meaning (145349514224400382,false) :=
  row_sound (r:=⟨145349514224400382,false,[(23,0)]⟩)
    (pushSound (k:=(2306181363710,true)) (emptySound) step2263) (by decide +kernel)

theorem step2265 : meaning (143043671816190,false) :=
  row_sound (r:=⟨143043671816190,false,[(9,0)]⟩)
    (pushSound (k:=(1361769982,true)) (emptySound) step1683) (by decide +kernel)

theorem step2266 : meaning (2190923518,false) :=
  row_sound (r:=⟨2190923518,false,[(12,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2267 : meaning (2157360894,false) :=
  row_sound (r:=⟨2157360894,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step2268 : meaning (2190669566,false) :=
  row_sound (r:=⟨2190669566,false,[(13,0)]⟩)
    (pushSound (k:=(43177726,true)) (emptySound) FiniteStrategy.ThirteenCert.step185) (by decide +kernel)

theorem step2269 : meaning (35059454,false) :=
  row_sound (r:=⟨35059454,false,[(17,0)]⟩)
    (pushSound (k:=(1373950,true)) (emptySound) step2008) (by decide +kernel)

theorem step2270 : meaning (9885438,false) :=
  row_sound (r:=⟨9885438,false,[(12,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2271 : meaning (9877246,false) :=
  row_sound (r:=⟨9877246,false,[(9,0)]⟩)
    (pushSound (k:=(46334,true)) (emptySound) RootLocalSteps.step418) (by decide +kernel)

theorem step2272 : meaning (9631486,false) :=
  row_sound (r:=⟨9631486,false,[(20,0)]⟩)
    (pushSound (k:=(8582910,true)) (emptySound) step1537) (by decide +kernel)

theorem step2273 : meaning (8845054,false) :=
  row_sound (r:=⟨8845054,false,[(17,0)]⟩)
    (pushSound (k:=(8713982,true)) (emptySound) step251) (by decide +kernel)

theorem step2274 : meaning (1505022,false) :=
  row_sound (r:=⟨1505022,false,[(17,0)]⟩)
    (pushSound (k:=(1373950,true)) (emptySound) step2008) (by decide +kernel)

theorem step2275 : meaning (9893630,true) :=
  row_sound (r:=⟨9893630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(23,15)]⟩)
    (pushSound (k:=(1505022,false)) (pushSound (k:=(8845054,false)) (pushSound (k:=(9631486,false)) (pushSound (k:=(9762558,false)) (pushSound (k:=(1472254,false)) (pushSound (k:=(9877246,false)) (pushSound (k:=(9885438,false)) (pushSound (k:=(452350,false)) (pushSound (k:=(8581886,false)) (pushSound (k:=(8451326,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step609) FiniteStrategy.ThirteenCert.step123) step58) step793) step237) step1531) step2050) step2270) step2271) step1138) step260) step2272) step2273) step2274) (by decide +kernel)

theorem step2276 : meaning (2157377278,false) :=
  row_sound (r:=⟨2157377278,false,[(31,0)]⟩)
    (pushSound (k:=(9893630,true)) (emptySound) step2275) (by decide +kernel)

theorem step2277 : meaning (43448062,false) :=
  row_sound (r:=⟨43448062,false,[(25,0)]⟩)
    (pushSound (k:=(9893630,true)) (emptySound) step2275) (by decide +kernel)

theorem step2278 : meaning (2190931710,true) :=
  row_sound (r:=⟨2190931710,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(14,10),(15,11),(17,12),(18,13),(20,14),(23,15),(25,16),(31,17)]⟩)
    (pushSound (k:=(43448062,false)) (pushSound (k:=(2157377278,false)) (pushSound (k:=(35059454,false)) (pushSound (k:=(42399486,false)) (pushSound (k:=(2190669566,false)) (pushSound (k:=(2157246206,false)) (pushSound (k:=(35026686,false)) (pushSound (k:=(2157360894,false)) (pushSound (k:=(2190923518,false)) (pushSound (k:=(34006782,false)) (pushSound (k:=(42136318,false)) (pushSound (k:=(8451326,false)) (pushSound (k:=(1193598,false)) (pushSound (k:=(42686,false)) (pushSound (k:=(152286,false)) (pushSound (k:=(419566,false)) (pushSound (k:=(9398,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) RootLocalSteps.step385) step609) FiniteStrategy.ThirteenCert.step123) step58) step793) step237) step1518) step610) step2266) step2267) step1149) step253) step2268) step1826) step2269) step2276) step2277) (by decide +kernel)

theorem step2279 : meaning (620934657790,false) :=
  row_sound (r:=⟨620934657790,false,[(28,0)]⟩)
    (pushSound (k:=(2190931710,true)) (emptySound) step2278) (by decide +kernel)

theorem step2280 : meaning (277542398,false) :=
  row_sound (r:=⟨277542398,false,[(17,0)]⟩)
    (pushSound (k:=(8975870,true)) (emptySound) step1712) (by decide +kernel)

theorem step2281 : meaning (550604043262,false) :=
  row_sound (r:=⟨550604043262,false,[(14,0)]⟩)
    (pushSound (k:=(546223102,true)) (emptySound) step420) (by decide +kernel)

theorem step2282 : meaning (71178835710,false) :=
  row_sound (r:=⟨71178835710,false,[(12,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2283 : meaning (2157877246,false) :=
  row_sound (r:=⟨2157877246,false,[(9,0)]⟩)
    (pushSound (k:=(693758,true)) (emptySound) FiniteStrategy.ThirteenCert.step2231) (by decide +kernel)

theorem step2285 : meaning (2459358974,false) :=
  row_sound (r:=⟨2459358974,false,[(12,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2286 : meaning (8574462,false) :=
  row_sound (r:=⟨8574462,false,[(15,0)]⟩)
    (pushSound (k:=(8541694,true)) (emptySound) FiniteStrategy.ThirteenCert.step1607) (by decide +kernel)

theorem step2287 : meaning (302437374,false) :=
  row_sound (r:=⟨302437374,false,[(6,0)]⟩)
    (pushSound (k:=(50110,true)) (emptySound) FiniteStrategy.ThirteenCert.step553) (by decide +kernel)

theorem step2288 : meaning (2157352958,false) :=
  row_sound (r:=⟨2157352958,false,[(10,0)]⟩)
    (pushSound (k:=(431102,true)) (emptySound) step408) (by decide +kernel)

theorem step2289 : meaning (9738238,false) :=
  row_sound (r:=⟨9738238,false,[(9,0)]⟩)
    (pushSound (k:=(38398,true)) (emptySound) FiniteStrategy.ThirteenCert.step657) (by decide +kernel)

theorem step2290 : meaning (43276286,false) :=
  row_sound (r:=⟨43276286,false,[(8,0)]⟩)
    (pushSound (k:=(1332990,true)) (emptySound) step681) (by decide +kernel)

theorem step2291 : meaning (9754622,false) :=
  row_sound (r:=⟨9754622,false,[(18,0)]⟩)
    (pushSound (k:=(9492478,true)) (emptySound) FiniteStrategy.ThirteenCert.step690) (by decide +kernel)

theorem step2292 : meaning (43309054,true) :=
  row_sound (r:=⟨43309054,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(18,12),(20,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(9754622,false)) (pushSound (k:=(34920446,false)) (pushSound (k:=(42260478,false)) (pushSound (k:=(43046910,false)) (pushSound (k:=(43276286,false)) (pushSound (k:=(9738238,false)) (pushSound (k:=(1361918,false)) (pushSound (k:=(33870846,false)) (pushSound (k:=(8443390,false)) (pushSound (k:=(9754366,false)) (pushSound (k:=(38782,false)) (pushSound (k:=(1099710,false)) (pushSound (k:=(21470,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step598) FiniteStrategy.ThirteenCert.step668) FiniteStrategy.ThirteenCert.step607) step255) FiniteStrategy.ThirteenCert.step615) step1778) step548) step2289) step2290) FiniteStrategy.ThirteenCert.step629) step1839) step2172) step2291) (by decide +kernel)

theorem step2293 : meaning (2190792702,false) :=
  row_sound (r:=⟨2190792702,false,[(31,0)]⟩)
    (pushSound (k:=(43309054,true)) (emptySound) step2292) (by decide +kernel)

theorem step2300 : meaning (42391294,false) :=
  row_sound (r:=⟨42391294,false,[(12,0)]⟩)
    (pushSound (k:=(444158,true)) (emptySound) step438) (by decide +kernel)

theorem step2301 : meaning (42358782,false) :=
  row_sound (r:=⟨42358782,false,[(6,0)]⟩)
    (pushSound (k:=(18366,true)) (emptySound) FiniteStrategy.ThirteenCert.step710) (by decide +kernel)

theorem step2302 : meaning (42391550,true) :=
  row_sound (r:=⟨42391550,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(14,10),(15,11),(17,12),(18,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(8837118,false)) (pushSound (k:=(34002942,false)) (pushSound (k:=(42129406,false)) (pushSound (k:=(42260478,false)) (pushSound (k:=(42358782,false)) (pushSound (k:=(8820734,false)) (pushSound (k:=(444414,false)) (pushSound (k:=(34001918,false)) (pushSound (k:=(8574462,false)) (pushSound (k:=(42391294,false)) (pushSound (k:=(169854,false)) (pushSound (k:=(51134,false)) (pushSound (k:=(152542,false)) (pushSound (k:=(280302,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) FiniteStrategy.ThirteenCert.step121) FiniteStrategy.ThirteenCert.step545) step427) FiniteStrategy.ThirteenCert.step1593) FiniteStrategy.ThirteenCert.step613) FiniteStrategy.ThirteenCert.step1687) step2300) step2286) step1964) step2090) step1871) step2301) step1839) FiniteStrategy.ThirteenCert.step1696) step1903) step1921) (by decide +kernel)

theorem step2303 : meaning (310827006,false) :=
  row_sound (r:=⟨310827006,false,[(28,0)]⟩)
    (pushSound (k:=(42391550,true)) (emptySound) step2302) (by decide +kernel)

end Sylver.RootExtensions
