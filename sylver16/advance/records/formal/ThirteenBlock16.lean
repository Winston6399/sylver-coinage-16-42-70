import ThirteenBlock15

namespace Sylver.FiniteStrategy.ThirteenCert

theorem step2048 : meaning (136503294,false) :=
  row_sound (r:=⟨136503294,false,[(11,0)]⟩)
    (pushSound (k:=(2283518,true)) (emptySound) step2047) (by decide +kernel)

theorem step2049 : meaning (3329982,false) :=
  row_sound (r:=⟨3329982,false,[(7,0)]⟩)
    (pushSound (k:=(167742,true)) (emptySound) step78) (by decide +kernel)

theorem step2050 : meaning (2284542,false) :=
  row_sound (r:=⟨2284542,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step2051 : meaning (3330046,false) :=
  row_sound (r:=⟨3330046,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2052 : meaning (2285566,false) :=
  row_sound (r:=⟨2285566,false,[(11,0)]⟩)
    (pushSound (k:=(2283518,true)) (emptySound) step2047) (by decide +kernel)

theorem step2053 : meaning (3334142,true) :=
  row_sound (r:=⟨3334142,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15)]⟩)
    (pushSound (k:=(1236990,false)) (pushSound (k:=(2285566,false)) (pushSound (k:=(3203070,false)) (pushSound (k:=(3301374,false)) (pushSound (k:=(3317758,false)) (pushSound (k:=(3330046,false)) (pushSound (k:=(3332094,false)) (pushSound (k:=(2284542,false)) (pushSound (k:=(3333630,false)) (pushSound (k:=(1236734,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(3329982,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(1199542,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step891) step187) step54) step2049) step1728) step368) step2039) step2050) step2041) step2051) step1954) step1835) step1816) step2052) step1882) (by decide +kernel)

theorem step2054 : meaning (8593268734,false) :=
  row_sound (r:=⟨8593268734,false,[(33,0)]⟩)
    (pushSound (k:=(3334142,true)) (emptySound) step2053) (by decide +kernel)

theorem step2055 : meaning (137551870,false) :=
  row_sound (r:=⟨137551870,false,[(27,0)]⟩)
    (pushSound (k:=(3334142,true)) (emptySound) step2053) (by decide +kernel)

theorem step2056 : meaning (8727486462,true) :=
  row_sound (r:=⟨8727486462,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15),(27,16),(33,17)]⟩)
    (pushSound (k:=(137551870,false)) (pushSound (k:=(8593268734,false)) (pushSound (k:=(8725389310,false)) (pushSound (k:=(136503294,false)) (pushSound (k:=(137420798,false)) (pushSound (k:=(137519102,false)) (pushSound (k:=(3317758,false)) (pushSound (k:=(8727482366,false)) (pushSound (k:=(3332094,false)) (pushSound (k:=(136502270,false)) (pushSound (k:=(3333630,false)) (pushSound (k:=(1236734,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(8727482302,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(1199542,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step891) step187) step54) step2038) step1728) step368) step2039) step2040) step2041) step2042) step1954) step2043) step2044) step2048) step2030) step2054) step2055) (by decide +kernel)

theorem step2057 : meaning (8761040894,false) :=
  row_sound (r:=⟨8761040894,false,[(25,0)]⟩)
    (pushSound (k:=(8727486462,true)) (emptySound) step2056) (by decide +kernel)

theorem step2058 : meaning (8735875070,false) :=
  row_sound (r:=⟨8735875070,false,[(21,0)]⟩)
    (pushSound (k:=(8733777918,true)) (emptySound) step2036) (by decide +kernel)

theorem step2059 : meaning (179494910,false) :=
  row_sound (r:=⟨179494910,false,[(27,0)]⟩)
    (pushSound (k:=(45277182,true)) (emptySound) step1845) (by decide +kernel)

theorem step2060 : meaning (8769429502,true) :=
  row_sound (r:=⟨8769429502,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15),(23,16),(25,17),(27,18),(33,19)]⟩)
    (pushSound (k:=(179494910,false)) (pushSound (k:=(8635211774,false)) (pushSound (k:=(8735875070,false)) (pushSound (k:=(8761040894,false)) (pushSound (k:=(8767332350,false)) (pushSound (k:=(178446334,false)) (pushSound (k:=(179363838,false)) (pushSound (k:=(179462142,false)) (pushSound (k:=(45260798,false)) (pushSound (k:=(8735870974,false)) (pushSound (k:=(45275134,false)) (pushSound (k:=(170056702,false)) (pushSound (k:=(11722238,false)) (pushSound (k:=(8633114366,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(8735870910,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step187) step54) step79) step1728) step1796) step1839) step2016) step1798) step2017) step1677) step2018) step2019) step2020) step2037) step2057) step2058) step1846) step2059) (by decide +kernel)

theorem step2061 : meaning (8773623806,false) :=
  row_sound (r:=⟨8773623806,false,[(22,0)]⟩)
    (pushSound (k:=(8769429502,true)) (emptySound) step2060) (by decide +kernel)

theorem step2062 : meaning (1257431038,false) :=
  row_sound (r:=⟨1257431038,false,[(23,0)]⟩)
    (pushSound (k:=(1249042430,true)) (emptySound) step2013) (by decide +kernel)

theorem step2063 : meaning (9847365630,true) :=
  row_sound (r:=⟨9847365630,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15),(22,16),(23,17),(25,18),(27,19),(30,20),(33,21)]⟩)
    (pushSound (k:=(1257431038,false)) (pushSound (k:=(8773623806,false)) (pushSound (k:=(9713147902,false)) (pushSound (k:=(9813811198,false)) (pushSound (k:=(9838977022,false)) (pushSound (k:=(9843171326,false)) (pushSound (k:=(9845268478,false)) (pushSound (k:=(1256382462,false)) (pushSound (k:=(183558142,false)) (pushSound (k:=(183656446,false)) (pushSound (k:=(49455102,false)) (pushSound (k:=(8740065278,false)) (pushSound (k:=(45275134,false)) (pushSound (k:=(174251006,false)) (pushSound (k:=(1085464062,false)) (pushSound (k:=(9711050494,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(8735870910,false)) (pushSound (k:=(138566622,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step187) step1589) step79) step1683) step1977) step1791) step1686) step1798) step1592) step1792) step1978) step1979) step1758) step1980) step1981) step2014) step2015) step1962) step2061) step2062) (by decide +kernel)

theorem step2064 : meaning (8805957165054,false) :=
  row_sound (r:=⟨8805957165054,false,[(24,0)]⟩)
    (pushSound (k:=(9847365630,true)) (emptySound) step2063) (by decide +kernel)

theorem step2065 : meaning (451993598,false) :=
  row_sound (r:=⟨451993598,false,[(11,0)]⟩)
    (pushSound (k:=(45144062,true)) (emptySound) step642) (by decide +kernel)

theorem step2066 : meaning (315809534,false) :=
  row_sound (r:=⟨315809534,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step2067 : meaning (172153854,false) :=
  row_sound (r:=⟨172153854,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step2068 : meaning (9607166,true) :=
  row_sound (r:=⟨9607166,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(15,10),(17,11),(20,12),(23,13)]⟩)
    (pushSound (k:=(1218558,false)) (pushSound (k:=(8558590,false)) (pushSound (k:=(9476094,false)) (pushSound (k:=(9574398,false)) (pushSound (k:=(1214462,false)) (pushSound (k:=(168958,false)) (pushSound (k:=(169470,false)) (pushSound (k:=(9606910,false)) (pushSound (k:=(169854,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step155) step573) step822) step1687) step165) step1412) step592) step976) step1367) step688) step1721) step1877) (by decide +kernel)

theorem step2069 : meaning (311613438,false) :=
  row_sound (r:=⟨311613438,false,[(14,0)]⟩)
    (pushSound (k:=(9607166,true)) (emptySound) step2068) (by decide +kernel)

theorem step2070 : meaning (148033534,false) :=
  row_sound (r:=⟨148033534,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2071 : meaning (13766654,false) :=
  row_sound (r:=⟨13766654,false,[(8,0)]⟩)
    (pushSound (k:=(134910,true)) (emptySound) step212) (by decide +kernel)

theorem step2072 : meaning (9443326,true) :=
  row_sound (r:=⟨9443326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(20,10),(23,11)]⟩)
    (pushSound (k:=(1054718,false)) (pushSound (k:=(8394750,false)) (pushSound (k:=(1050622,false)) (pushSound (k:=(5118,false)) (pushSound (k:=(5630,false)) (pushSound (k:=(1054462,false)) (pushSound (k:=(6014,false)) (pushSound (k:=(1982,false)) (pushSound (k:=(5086,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step155) step586) step709) step1054) step159) step656) step589) step717) step1056) step1111) (by decide +kernel)

theorem step2073 : meaning (47194110,false) :=
  row_sound (r:=⟨47194110,false,[(11,0)]⟩)
    (pushSound (k:=(9443326,true)) (emptySound) step2072) (by decide +kernel)

theorem step2074 : meaning (47325182,true) :=
  row_sound (r:=⟨47325182,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(17,11),(20,12),(22,13),(23,14),(25,15)]⟩)
    (pushSound (k:=(13770750,false)) (pushSound (k:=(38936574,false)) (pushSound (k:=(43130878,false)) (pushSound (k:=(46276606,false)) (pushSound (k:=(47194110,false)) (pushSound (k:=(13766654,false)) (pushSound (k:=(9574398,false)) (pushSound (k:=(4332542,false)) (pushSound (k:=(1187326,false)) (pushSound (k:=(34742014,false)) (pushSound (k:=(139134,false)) (pushSound (k:=(8523710,false)) (pushSound (k:=(4332510,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step921) step791) step1148) step1149) step1413) step1217) step1367) step2071) step2073) step1623) step1168) step1221) step1944) (by decide +kernel)

theorem step2075 : meaning (181559294,false) :=
  row_sound (r:=⟨181559294,false,[(14,0)]⟩)
    (pushSound (k:=(47325182,true)) (emptySound) step2074) (by decide +kernel)

theorem step2076 : meaning (448978942,false) :=
  row_sound (r:=⟨448978942,false,[(14,0)]⟩)
    (pushSound (k:=(46309374,true)) (emptySound) step1726) (by decide +kernel)

theorem step2077 : meaning (8572862,false) :=
  row_sound (r:=⟨8572862,false,[(7,0)]⟩)
    (pushSound (k:=(167742,true)) (emptySound) step78) (by decide +kernel)

theorem step2078 : meaning (8576510,false) :=
  row_sound (r:=⟨8576510,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step2079 : meaning (310564862,false) :=
  row_sound (r:=⟨310564862,false,[(12,0)]⟩)
    (pushSound (k:=(182270,true)) (emptySound) step1694) (by decide +kernel)

theorem step2080 : meaning (142790654,false) :=
  row_sound (r:=⟨142790654,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2081 : meaning (176316414,false) :=
  row_sound (r:=⟨176316414,false,[(14,0)]⟩)
    (pushSound (k:=(42082302,true)) (emptySound) step1166) (by decide +kernel)

theorem step2082 : meaning (444653566,false) :=
  row_sound (r:=⟨444653566,false,[(11,0)]⟩)
    (pushSound (k:=(41998334,true)) (emptySound) step627) (by decide +kernel)

theorem step2083 : meaning (402710526,false) :=
  row_sound (r:=⟨402710526,false,[(11,0)]⟩)
    (pushSound (k:=(55294,true)) (emptySound) step624) (by decide +kernel)

theorem step2084 : meaning (402841598,true) :=
  row_sound (r:=⟨402841598,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(27,14),(28,15)]⟩)
    (pushSound (k:=(134406142,false)) (pushSound (k:=(268623870,false)) (pushSound (k:=(402710526,false)) (pushSound (k:=(134373374,false)) (pushSound (k:=(172030,false)) (pushSound (k:=(134402046,false)) (pushSound (k:=(268621822,false)) (pushSound (k:=(134405118,false)) (pushSound (k:=(187902,false)) (pushSound (k:=(188158,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(184254,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step54) step1905) step1728) step320) step1906) step1993) step1922) step1994) step1908) step1995) step2083) step1911) step1997) (by decide +kernel)

theorem step2085 : meaning (436396030,false) :=
  row_sound (r:=⟨436396030,false,[(25,0)]⟩)
    (pushSound (k:=(402841598,true)) (emptySound) step2084) (by decide +kernel)

theorem step2086 : meaning (411230206,false) :=
  row_sound (r:=⟨411230206,false,[(8,0)]⟩)
    (pushSound (k:=(8576766,true)) (emptySound) step362) (by decide +kernel)

theorem step2087 : meaning (302176254,false) :=
  row_sound (r:=⟨302176254,false,[(12,0)]⟩)
    (pushSound (k:=(182270,true)) (emptySound) step1694) (by decide +kernel)

theorem step2088 : meaning (169982,true) :=
  row_sound (r:=⟨169982,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(12,9),(15,10),(17,11)]⟩)
    (pushSound (k:=(38910,false)) (pushSound (k:=(137214,false)) (pushSound (k:=(165886,false)) (pushSound (k:=(168958,false)) (pushSound (k:=(169470,false)) (pushSound (k:=(169726,false)) (pushSound (k:=(169854,false)) (pushSound (k:=(34750,false)) (pushSound (k:=(136158,false)) (pushSound (k:=(1774,false)) (pushSound (k:=(1462,false)) (pushSound (k:=(682,false)) (emptySound) step121) step545) step155) step573) step822) step1687) step180) step1412) step592) step1692) step1161) step622) (by decide +kernel)

theorem step2089 : meaning (33726462,false) :=
  row_sound (r:=⟨33726462,false,[(11,0)]⟩)
    (pushSound (k:=(169982,true)) (emptySound) step2088) (by decide +kernel)

theorem step2090 : meaning (33710078,false) :=
  row_sound (r:=⟨33710078,false,[(10,0)]⟩)
    (pushSound (k:=(154622,true)) (emptySound) step1831) (by decide +kernel)

theorem step2091 : meaning (302047230,false) :=
  row_sound (r:=⟨302047230,false,[(28,0)]⟩)
    (pushSound (k:=(33611774,true)) (emptySound) step1872) (by decide +kernel)

theorem step2092 : meaning (302178302,true) :=
  row_sound (r:=⟨302178302,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(25,14),(28,15)]⟩)
    (pushSound (k:=(33742846,false)) (pushSound (k:=(268623870,false)) (pushSound (k:=(302047230,false)) (pushSound (k:=(33710078,false)) (pushSound (k:=(33726462,false)) (pushSound (k:=(184318,false)) (pushSound (k:=(302176254,false)) (pushSound (k:=(33741822,false)) (pushSound (k:=(187902,false)) (pushSound (k:=(33742590,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(184254,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step54) step1905) step1728) step313) step1906) step1863) step2087) step1907) step2089) step2090) step2091) step1911) step1881) (by decide +kernel)

theorem step2093 : meaning (310566910,false) :=
  row_sound (r:=⟨310566910,false,[(23,0)]⟩)
    (pushSound (k:=(302178302,true)) (emptySound) step2092) (by decide +kernel)

theorem step2094 : meaning (33740798,false) :=
  row_sound (r:=⟨33740798,false,[(12,0)]⟩)
    (pushSound (k:=(182270,true)) (emptySound) step1694) (by decide +kernel)

theorem step2095 : meaning (167927806,false) :=
  row_sound (r:=⟨167927806,false,[(17,0)]⟩)
    (pushSound (k:=(167796734,true)) (emptySound) step1463) (by decide +kernel)

theorem step2096 : meaning (167829502,false) :=
  row_sound (r:=⟨167829502,false,[(15,0)]⟩)
    (pushSound (k:=(167796734,true)) (emptySound) step1463) (by decide +kernel)

theorem step2097 : meaning (167960574,true) :=
  row_sound (r:=⟨167960574,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(25,14),(27,15)]⟩)
    (pushSound (k:=(33742846,false)) (pushSound (k:=(134406142,false)) (pushSound (k:=(167829502,false)) (pushSound (k:=(167927806,false)) (pushSound (k:=(33726462,false)) (pushSound (k:=(134402046,false)) (pushSound (k:=(33740798,false)) (pushSound (k:=(167959550,false)) (pushSound (k:=(187902,false)) (pushSound (k:=(33742590,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(184254,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step54) step1905) step1728) step313) step1906) step1989) step2094) step1994) step2089) step2095) step2096) step1997) step1881) (by decide +kernel)

theorem step2098 : meaning (176349182,false) :=
  row_sound (r:=⟨176349182,false,[(23,0)]⟩)
    (pushSound (k:=(167960574,true)) (emptySound) step2097) (by decide +kernel)

theorem step2099 : meaning (444784638,true) :=
  row_sound (r:=⟨444784638,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(23,14),(25,15),(27,16),(28,17)]⟩)
    (pushSound (k:=(176349182,false)) (pushSound (k:=(310566910,false)) (pushSound (k:=(411230206,false)) (pushSound (k:=(436396030,false)) (pushSound (k:=(444653566,false)) (pushSound (k:=(176316414,false)) (pushSound (k:=(42115070,false)) (pushSound (k:=(142790654,false)) (pushSound (k:=(310564862,false)) (pushSound (k:=(167959550,false)) (pushSound (k:=(8576510,false)) (pushSound (k:=(42131198,false)) (pushSound (k:=(171902,false)) (pushSound (k:=(8572862,false)) (pushSound (k:=(154590,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step54) step2077) step1728) step459) step2078) step1989) step2079) step2080) step1723) step2081) step2082) step2085) step2086) step2093) step2098) (by decide +kernel)

theorem step2100 : meaning (445833214,false) :=
  row_sound (r:=⟨445833214,false,[(20,0)]⟩)
    (pushSound (k:=(444784638,true)) (emptySound) step2099) (by decide +kernel)

theorem step2101 : meaning (138596350,false) :=
  row_sound (r:=⟨138596350,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2102 : meaning (172122110,false) :=
  row_sound (r:=⟨172122110,false,[(14,0)]⟩)
    (pushSound (k:=(37887998,true)) (emptySound) step1220) (by decide +kernel)

theorem step2103 : meaning (440459262,false) :=
  row_sound (r:=⟨440459262,false,[(14,0)]⟩)
    (pushSound (k:=(37789694,true)) (emptySound) step1043) (by decide +kernel)

theorem step2104 : meaning (407035902,false) :=
  row_sound (r:=⟨407035902,false,[(8,0)]⟩)
    (pushSound (k:=(4382462,true)) (emptySound) step395) (by decide +kernel)

theorem step2105 : meaning (306372606,false) :=
  row_sound (r:=⟨306372606,false,[(22,0)]⟩)
    (pushSound (k:=(302178302,true)) (emptySound) step2092) (by decide +kernel)

theorem step2106 : meaning (172154878,false) :=
  row_sound (r:=⟨172154878,false,[(22,0)]⟩)
    (pushSound (k:=(167960574,true)) (emptySound) step2097) (by decide +kernel)

theorem step2107 : meaning (440590334,true) :=
  row_sound (r:=⟨440590334,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(22,14),(25,15),(27,16),(28,17)]⟩)
    (pushSound (k:=(172154878,false)) (pushSound (k:=(306372606,false)) (pushSound (k:=(407035902,false)) (pushSound (k:=(436396030,false)) (pushSound (k:=(440459262,false)) (pushSound (k:=(172122110,false)) (pushSound (k:=(37920766,false)) (pushSound (k:=(138596350,false)) (pushSound (k:=(302176254,false)) (pushSound (k:=(172153854,false)) (pushSound (k:=(187902,false)) (pushSound (k:=(37936894,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(184254,false)) (pushSound (k:=(138566622,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step1589) step1905) step1683) step397) step1906) step2067) step2087) step2101) step1724) step2102) step2103) step2085) step2104) step2105) step2106) (by decide +kernel)

theorem step2108 : meaning (441638910,false) :=
  row_sound (r:=⟨441638910,false,[(20,0)]⟩)
    (pushSound (k:=(440590334,true)) (emptySound) step2107) (by decide +kernel)

theorem step2109 : meaning (138599422,false) :=
  row_sound (r:=⟨138599422,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step2110 : meaning (277010430,false) :=
  row_sound (r:=⟨277010430,false,[(12,0)]⟩)
    (pushSound (k:=(182270,true)) (emptySound) step1694) (by decide +kernel)

theorem step2111 : meaning (146984958,false) :=
  row_sound (r:=⟨146984958,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2112 : meaning (12722174,true) :=
  row_sound (r:=⟨12722174,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(17,11),(22,12),(23,13)]⟩)
    (pushSound (k:=(4333566,false)) (pushSound (k:=(8527870,false)) (pushSound (k:=(12591102,false)) (pushSound (k:=(12718078,false)) (pushSound (k:=(8525822,false)) (pushSound (k:=(4332542,false)) (pushSound (k:=(138750,false)) (pushSound (k:=(139006,false)) (pushSound (k:=(139134,false)) (pushSound (k:=(8523710,false)) (pushSound (k:=(4332510,false)) (pushSound (k:=(3822,false)) (pushSound (k:=(3510,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step517) step198) step921) step791) step1148) step284) step1158) step1217) step1159) step795) step1064) step1165) step1219) (by decide +kernel)

theorem step2113 : meaning (146956286,false) :=
  row_sound (r:=⟨146956286,false,[(14,0)]⟩)
    (pushSound (k:=(12722174,true)) (emptySound) step2112) (by decide +kernel)

theorem step2114 : meaning (415293438,false) :=
  row_sound (r:=⟨415293438,false,[(14,0)]⟩)
    (pushSound (k:=(12623870,true)) (emptySound) step1065) (by decide +kernel)

theorem step2115 : meaning (8574974,false) :=
  row_sound (r:=⟨8574974,false,[(12,0)]⟩)
    (pushSound (k:=(182270,true)) (emptySound) step1694) (by decide +kernel)

theorem step2116 : meaning (12767230,false) :=
  row_sound (r:=⟨12767230,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2117 : meaning (12640254,false) :=
  row_sound (r:=⟨12640254,false,[(14,0)]⟩)
    (pushSound (k:=(12623870,true)) (emptySound) step1065) (by decide +kernel)

theorem step2118 : meaning (4382718,false) :=
  row_sound (r:=⟨4382718,false,[(8,0)]⟩)
    (pushSound (k:=(4382462,true)) (emptySound) step395) (by decide +kernel)

theorem step2119 : meaning (12771326,true) :=
  row_sound (r:=⟨12771326,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(22,14),(23,15)]⟩)
    (pushSound (k:=(4382718,false)) (pushSound (k:=(8577022,false)) (pushSound (k:=(12640254,false)) (pushSound (k:=(12738558,false)) (pushSound (k:=(12754942,false)) (pushSound (k:=(12767230,false)) (pushSound (k:=(8574974,false)) (pushSound (k:=(4381694,false)) (pushSound (k:=(8576510,false)) (pushSound (k:=(12771070,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(8572862,false)) (pushSound (k:=(4348894,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step1741) step2077) step1683) step333) step2078) step1888) step2115) step2116) step1725) step1946) step2117) step2032) step2118) (by decide +kernel)

theorem step2120 : meaning (281206782,false) :=
  row_sound (r:=⟨281206782,false,[(28,0)]⟩)
    (pushSound (k:=(12771326,true)) (emptySound) step2119) (by decide +kernel)

theorem step2121 : meaning (146989054,false) :=
  row_sound (r:=⟨146989054,false,[(27,0)]⟩)
    (pushSound (k:=(12771326,true)) (emptySound) step2119) (by decide +kernel)

theorem step2122 : meaning (415424510,true) :=
  row_sound (r:=⟨415424510,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(22,14),(23,15),(27,16),(28,17)]⟩)
    (pushSound (k:=(146989054,false)) (pushSound (k:=(281206782,false)) (pushSound (k:=(407035902,false)) (pushSound (k:=(411230206,false)) (pushSound (k:=(415293438,false)) (pushSound (k:=(146956286,false)) (pushSound (k:=(12754942,false)) (pushSound (k:=(146984958,false)) (pushSound (k:=(277010430,false)) (pushSound (k:=(138599422,false)) (pushSound (k:=(8576510,false)) (pushSound (k:=(12771070,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(8572862,false)) (pushSound (k:=(138566622,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(150966,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step523) step187) step1589) step2077) step1683) step333) step2078) step2109) step2110) step2111) step1725) step2113) step2114) step2086) step2104) step2120) step2121) (by decide +kernel)

theorem step2123 : meaning (416473086,false) :=
  row_sound (r:=⟨416473086,false,[(20,0)]⟩)
    (pushSound (k:=(415424510,true)) (emptySound) step2122) (by decide +kernel)

theorem step2124 : meaning (315809790,false) :=
  row_sound (r:=⟨315809790,false,[(17,0)]⟩)
    (pushSound (k:=(315678718,true)) (emptySound) step1655) (by decide +kernel)

theorem step2125 : meaning (181592062,false) :=
  row_sound (r:=⟨181592062,false,[(17,0)]⟩)
    (pushSound (k:=(181460990,true)) (emptySound) step1665) (by decide +kernel)

theorem step2126 : meaning (450027518,true) :=
  row_sound (r:=⟨450027518,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(22,15),(23,16),(25,17),(27,18),(28,19)]⟩)
    (pushSound (k:=(181592062,false)) (pushSound (k:=(315809790,false)) (pushSound (k:=(416473086,false)) (pushSound (k:=(441638910,false)) (pushSound (k:=(445833214,false)) (pushSound (k:=(448978942,false)) (pushSound (k:=(449896446,false)) (pushSound (k:=(181559294,false)) (pushSound (k:=(47357950,false)) (pushSound (k:=(148033534,false)) (pushSound (k:=(311613438,false)) (pushSound (k:=(172153854,false)) (pushSound (k:=(9625086,false)) (pushSound (k:=(315809534,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(9621438,false)) (pushSound (k:=(138566622,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step187) step1589) step2021) step1683) step2066) step2022) step2067) step2069) step2070) step1416) step2075) step1656) step2076) step2100) step2108) step2123) step2124) step2125) (by decide +kernel)

theorem step2127 : meaning (9039962110,false) :=
  row_sound (r:=⟨9039962110,false,[(33,0)]⟩)
    (pushSound (k:=(450027518,true)) (emptySound) step2126) (by decide +kernel)

theorem step2128 : meaning (9037864958,false) :=
  row_sound (r:=⟨9037864958,false,[(28,0)]⟩)
    (pushSound (k:=(8769429502,true)) (emptySound) step2060) (by decide +kernel)

theorem step2129 : meaning (9033670654,false) :=
  row_sound (r:=⟨9033670654,false,[(8,0)]⟩)
    (pushSound (k:=(8897355518,true)) (emptySound) step471) (by decide +kernel)

theorem step2130 : meaning (282255102,false) :=
  row_sound (r:=⟨282255102,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step2131 : meaning (280156158,false) :=
  row_sound (r:=⟨280156158,false,[(12,0)]⟩)
    (pushSound (k:=(3327998,true)) (emptySound) step1935) (by decide +kernel)

theorem step2132 : meaning (284221438,false) :=
  row_sound (r:=⟨284221438,false,[(14,0)]⟩)
    (pushSound (k:=(15769598,true)) (emptySound) step1777) (by decide +kernel)

theorem step2133 : meaning (8872189950,false) :=
  row_sound (r:=⟨8872189950,false,[(15,0)]⟩)
    (pushSound (k:=(13787134,true)) (emptySound) step1947) (by decide +kernel)

theorem step2134 : meaning (8870092798,false) :=
  row_sound (r:=⟨8870092798,false,[(15,0)]⟩)
    (pushSound (k:=(11689982,true)) (emptySound) step1836) (by decide +kernel)

theorem step2135 : meaning (8865898494,false) :=
  row_sound (r:=⟨8865898494,false,[(14,0)]⟩)
    (pushSound (k:=(7512062,true)) (emptySound) step1955) (by decide +kernel)

theorem step2136 : meaning (284352510,false) :=
  row_sound (r:=⟨284352510,false,[(28,0)]⟩)
    (pushSound (k:=(15917054,true)) (emptySound) step1957) (by decide +kernel)

theorem step2137 : meaning (8874287102,true) :=
  row_sound (r:=⟨8874287102,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15),(22,16),(23,17),(28,18),(33,19)]⟩)
    (pushSound (k:=(284352510,false)) (pushSound (k:=(8605851646,false)) (pushSound (k:=(8865898494,false)) (pushSound (k:=(8870092798,false)) (pushSound (k:=(8872189950,false)) (pushSound (k:=(283303934,false)) (pushSound (k:=(284221438,false)) (pushSound (k:=(15884286,false)) (pushSound (k:=(15900670,false)) (pushSound (k:=(8605847550,false)) (pushSound (k:=(280156158,false)) (pushSound (k:=(6478846,false)) (pushSound (k:=(11722238,false)) (pushSound (k:=(282255102,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(11718590,false)) (pushSound (k:=(4348894,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step187) step1741) step730) step1683) step2130) step1839) step1934) step2131) step844) step1937) step1938) step2132) step1754) step2133) step2134) step2135) step1958) step2136) (by decide +kernel)

theorem step2138 : meaning (9008504830,false) :=
  row_sound (r:=⟨9008504830,false,[(27,0)]⟩)
    (pushSound (k:=(8874287102,true)) (emptySound) step2137) (by decide +kernel)

theorem step2139 : meaning (452124670,false) :=
  row_sound (r:=⟨452124670,false,[(21,0)]⟩)
    (pushSound (k:=(450027518,true)) (emptySound) step2126) (by decide +kernel)

theorem step2140 : meaning (9042059262,true) :=
  row_sound (r:=⟨9042059262,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15),(22,16),(23,17),(25,18),(27,19),(28,20),(33,21)]⟩)
    (pushSound (k:=(452124670,false)) (pushSound (k:=(8773623806,false)) (pushSound (k:=(8907841534,false)) (pushSound (k:=(9008504830,false)) (pushSound (k:=(9033670654,false)) (pushSound (k:=(9037864958,false)) (pushSound (k:=(9039962110,false)) (pushSound (k:=(451076094,false)) (pushSound (k:=(451993598,false)) (pushSound (k:=(183656446,false)) (pushSound (k:=(49455102,false)) (pushSound (k:=(8740065278,false)) (pushSound (k:=(313710590,false)) (pushSound (k:=(174251006,false)) (pushSound (k:=(11722238,false)) (pushSound (k:=(8905744126,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(8735870910,false)) (pushSound (k:=(138566622,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step187) step1589) step79) step1683) step465) step1839) step1686) step644) step1592) step1792) step1978) step2065) step1759) step2127) step2128) step2129) step2138) step1963) step2061) step2139) (by decide +kernel)

theorem step2141 : meaning (9058836478,false) :=
  row_sound (r:=⟨9058836478,false,[(24,0)]⟩)
    (pushSound (k:=(9042059262,true)) (emptySound) step2140) (by decide +kernel)

theorem step2142 : meaning (1102241278,false) :=
  row_sound (r:=⟨1102241278,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

theorem step2143 : meaning (56810494,false) :=
  row_sound (r:=⟨56810494,false,[(4,0)]⟩)
    (pushSound (k:=(35566,true)) (emptySound) step196) (by decide +kernel)

theorem step2144 : meaning (66215934,false) :=
  row_sound (r:=⟨66215934,false,[(11,0)]⟩)
    (pushSound (k:=(45242366,true)) (emptySound) step1613) (by decide +kernel)

theorem step2145 : meaning (334553086,false) :=
  row_sound (r:=⟨334553086,false,[(11,0)]⟩)
    (pushSound (k:=(45144062,true)) (emptySound) step642) (by decide +kernel)

theorem step2146 : meaning (1407377406,false) :=
  row_sound (r:=⟨1407377406,false,[(14,0)]⟩)
    (pushSound (k:=(65183742,true)) (emptySound) step1626) (by decide +kernel)

theorem step2147 : meaning (21126142,false) :=
  row_sound (r:=⟨21126142,false,[(8,0)]⟩)
    (pushSound (k:=(4348670,true)) (emptySound) step439) (by decide +kernel)

theorem step2148 : meaning (64102398,false) :=
  row_sound (r:=⟨64102398,false,[(24,0)]⟩)
    (pushSound (k:=(47325182,true)) (emptySound) step2074) (by decide +kernel)

theorem step2149 : meaning (63987710,false) :=
  row_sound (r:=⟨63987710,false,[(8,0)]⟩)
    (pushSound (k:=(5267198,true)) (emptySound) step1444) (by decide +kernel)

theorem step2150 : meaning (63070206,false) :=
  row_sound (r:=⟨63070206,false,[(17,0)]⟩)
    (pushSound (k:=(62939134,true)) (emptySound) step1500) (by decide +kernel)

theorem step2151 : meaning (59924478,false) :=
  row_sound (r:=⟨59924478,false,[(8,0)]⟩)
    (pushSound (k:=(34758398,true)) (emptySound) step1965) (by decide +kernel)

theorem step2152 : meaning (55730174,false) :=
  row_sound (r:=⟨55730174,false,[(11,0)]⟩)
    (pushSound (k:=(34756606,true)) (emptySound) step1859) (by decide +kernel)

theorem step2153 : meaning (47341566,false) :=
  row_sound (r:=⟨47341566,false,[(14,0)]⟩)
    (pushSound (k:=(47325182,true)) (emptySound) step2074) (by decide +kernel)

theorem step2154 : meaning (30564350,false) :=
  row_sound (r:=⟨30564350,false,[(24,0)]⟩)
    (pushSound (k:=(13787134,true)) (emptySound) step1947) (by decide +kernel)

theorem step2155 : meaning (64118782,true) :=
  row_sound (r:=⟨64118782,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(20,13),(22,14),(23,15),(24,16),(25,17)]⟩)
    (pushSound (k:=(30564350,false)) (pushSound (k:=(47341566,false)) (pushSound (k:=(55730174,false)) (pushSound (k:=(59924478,false)) (pushSound (k:=(63070206,false)) (pushSound (k:=(63987710,false)) (pushSound (k:=(64102398,false)) (pushSound (k:=(13783038,false)) (pushSound (k:=(43145214,false)) (pushSound (k:=(21126142,false)) (pushSound (k:=(9592318,false)) (pushSound (k:=(38952702,false)) (pushSound (k:=(16916350,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(4348894,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step249) step1741) step1819) step1179) step440) step1940) step2147) step1608) step1943) step2148) step2149) step2150) step2151) step2152) step2153) step2154) (by decide +kernel)

theorem step2156 : meaning (1406328830,false) :=
  row_sound (r:=⟨1406328830,false,[(15,0)]⟩)
    (pushSound (k:=(64118782,true)) (emptySound) step2155) (by decide +kernel)

theorem step2157 : meaning (1404231678,false) :=
  row_sound (r:=⟨1404231678,false,[(14,0)]⟩)
    (pushSound (k:=(62038014,true)) (emptySound) step1679) (by decide +kernel)

theorem step2158 : meaning (1400037374,false) :=
  row_sound (r:=⟨1400037374,false,[(14,0)]⟩)
    (pushSound (k:=(57843710,true)) (emptySound) step1232) (by decide +kernel)

theorem step2159 : meaning (23223294,false) :=
  row_sound (r:=⟨23223294,false,[(8,0)]⟩)
    (pushSound (k:=(4348670,true)) (emptySound) step439) (by decide +kernel)

theorem step2160 : meaning (15880190,false) :=
  row_sound (r:=⟨15880190,false,[(5,0)]⟩)
    (pushSound (k:=(19422,true)) (emptySound) step44) (by decide +kernel)

theorem step2161 : meaning (32645118,false) :=
  row_sound (r:=⟨32645118,false,[(20,0)]⟩)
    (pushSound (k:=(31596542,true)) (emptySound) step1326) (by decide +kernel)

theorem step2162 : meaning (31612926,false) :=
  row_sound (r:=⟨31612926,false,[(14,0)]⟩)
    (pushSound (k:=(31596542,true)) (emptySound) step1326) (by decide +kernel)

theorem step2163 : meaning (28467198,false) :=
  row_sound (r:=⟨28467198,false,[(14,0)]⟩)
    (pushSound (k:=(28450814,true)) (emptySound) step1187) (by decide +kernel)

theorem step2164 : meaning (24272894,false) :=
  row_sound (r:=⟨24272894,false,[(14,0)]⟩)
    (pushSound (k:=(24256510,true)) (emptySound) step1230) (by decide +kernel)

theorem step2165 : meaning (32661502,true) :=
  row_sound (r:=⟨32661502,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(17,12),(20,13),(21,14),(22,15),(23,16),(24,17)]⟩)
    (pushSound (k:=(15884286,false)) (pushSound (k:=(24272894,false)) (pushSound (k:=(28467198,false)) (pushSound (k:=(30564350,false)) (pushSound (k:=(31612926,false)) (pushSound (k:=(32530430,false)) (pushSound (k:=(32645118,false)) (pushSound (k:=(15880190,false)) (pushSound (k:=(11687934,false)) (pushSound (k:=(23223294,false)) (pushSound (k:=(11689470,false)) (pushSound (k:=(5398270,false)) (pushSound (k:=(16916350,false)) (pushSound (k:=(9588670,false)) (pushSound (k:=(4348894,false)) (pushSound (k:=(20206,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step249) step1741) step1819) step1179) step414) step1821) step2159) step1612) step2160) step2161) step1780) step2162) step2154) step2163) step2164) step1938) (by decide +kernel)

theorem step2166 : meaning (1374871550,false) :=
  row_sound (r:=⟨1374871550,false,[(15,0)]⟩)
    (pushSound (k:=(32661502,true)) (emptySound) step2165) (by decide +kernel)

theorem step2167 : meaning (1121115902,false) :=
  row_sound (r:=⟨1121115902,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step2168 : meaning (49340414,false) :=
  row_sound (r:=⟨49340414,false,[(11,0)]⟩)
    (pushSound (k:=(45144062,true)) (emptySound) step642) (by decide +kernel)

theorem step2169 : meaning (1122164734,false) :=
  row_sound (r:=⟨1122164734,false,[(11,0)]⟩)
    (pushSound (k:=(44226558,true)) (emptySound) step1699) (by decide +kernel)

theorem step2170 : meaning (1121116158,false) :=
  row_sound (r:=⟨1121116158,false,[(23,0)]⟩)
    (pushSound (k:=(1112727550,true)) (emptySound) step2010) (by decide +kernel)

theorem step2171 : meaning (49471486,false) :=
  row_sound (r:=⟨49471486,false,[(22,0)]⟩)
    (pushSound (k:=(45277182,true)) (emptySound) step1845) (by decide +kernel)

theorem step2172 : meaning (1123213310,true) :=
  row_sound (r:=⟨1123213310,true,[(2,0),(3,1),(4,2),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(14,11),(15,12),(17,13),(20,14),(21,15),(22,16),(23,17),(25,18),(30,19)]⟩)
    (pushSound (k:=(49471486,false)) (pushSound (k:=(1089658878,false)) (pushSound (k:=(1114824702,false)) (pushSound (k:=(1119019006,false)) (pushSound (k:=(1121116158,false)) (pushSound (k:=(1122164734,false)) (pushSound (k:=(49340414,false)) (pushSound (k:=(49438718,false)) (pushSound (k:=(49455102,false)) (pushSound (k:=(15912958,false)) (pushSound (k:=(45275134,false)) (pushSound (k:=(40033278,false)) (pushSound (k:=(1085464062,false)) (pushSound (k:=(1121115902,false)) (pushSound (k:=(4366206,false)) (pushSound (k:=(11718590,false)) (pushSound (k:=(4348894,false)) (pushSound (k:=(52974,false)) (pushSound (k:=(9588150,false)) (pushSound (k:=(2730,false)) (emptySound) step1) step2) step187) step1741) step730) step1683) step2167) step1791) step1744) step1798) step911) step1792) step1793) step2168) step2169) step2170) step1847) step2011) step1959) step2171) (by decide +kernel)

theorem step2173 : meaning (1139990526,false) :=
  row_sound (r:=⟨1139990526,false,[(24,0)]⟩)
    (pushSound (k:=(1123213310,true)) (emptySound) step2172) (by decide +kernel)

theorem step2174 : meaning (47374078,false) :=
  row_sound (r:=⟨47374078,false,[(12,0)]⟩)
    (pushSound (k:=(12766974,true)) (emptySound) step224) (by decide +kernel)

theorem step2175 : meaning (28499454,false) :=
  row_sound (r:=⟨28499454,false,[(4,0)]⟩)
    (pushSound (k:=(52462,true)) (emptySound) step193) (by decide +kernel)

end Sylver.FiniteStrategy.ThirteenCert
