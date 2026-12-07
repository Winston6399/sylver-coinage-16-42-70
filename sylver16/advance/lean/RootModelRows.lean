import LastEven

namespace Sylver.RootModels
open LastEven
structure Row where
  m : Int
  w : Int
  divisor : Nat
  F : Nat
  gaps : Nat
  deriving DecidableEq

def rows : List Row := [
  ⟨2,3,1,1,0x2⟩,
  ⟨4,6,2,1,0x2⟩,
  ⟨6,7,1,17,0x28f3e⟩,
  ⟨8,14,2,17,0x2266e⟩,
  ⟨10,9,1,33,0x281e2f9fe⟩,
  ⟨12,14,2,17,0x20e3e⟩,
  ⟨14,9,1,47,0x804aa57abdfe⟩,
  ⟨18,5,1,29,0x294a7bde⟩,
  ⟨20,34,2,39,0x80a0e8fafe⟩,
  ⟨22,15,1,73,0x202060e0e9e3fbe7ffe⟩,
  ⟨24,10,2,19,0x84ade⟩,
  ⟨26,11,1,61,0x2204e29cf3bef7fe⟩,
  ⟨28,38,2,45,0x2020a6a6befe⟩,
  ⟨30,17,1,75,0x8a02cf03ef8bffcfffe⟩,
  ⟨34,79,1,189,0x2000280028202a282a286aaa7aaa7aeafefafefafffefffe⟩,
  ⟨36,50,2,55,0x8080a8e8eafefe⟩,
  ⟨38,79,1,177,0x2020202022a0a2a0a2aae2eae2eaefebefebefffefffe⟩,
  ⟨42,41,1,135,0xa000a088a0f8a0f8eef8fef8fefffefffe⟩,
  ⟨44,33,1,127,0x88008880cca8cce8eefceefcfffefffe⟩,
  ⟨46,19,1,117,0x2020242424a4a4b4b6beb6fff6fffe⟩,
  ⟨50,61,1,171,0x8000a000a880a8a4a8adaaadeeadefafefefffefffe⟩,
  ⟨52,21,1,99,0xa088a58ce5acefadeffdefffe⟩,
  ⟨54,52,2,65,0x2020222e2e2eefefe⟩,
  ⟨58,87,1,197,0x200028022822282a2a2a2aea2afa2efaeefafefefefffefffe⟩,
  ⟨60,127,1,265,0x2020202220222022222222a2a2a2aaa2eae2eaeeeaeeeaeeeeeeefefefefffefffe⟩,
  ⟨62,85,1,223,0x800080808082808288828e8a8e8eae8ebe8ebeeebefefefefffefffe⟩,
  ⟨66,515,1,625,0x20002a002a202a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaafeaafeeafefefefefffefffe⟩,
  ⟨70,21,1,115,0xa000a508a5a8e5adefadeffdefffe⟩,
  ⟨74,91,1,201,0x2002280228222a2a2a2a2aae2aef2aefaeefefefefefffefffe⟩,
  ⟨76,83,1,229,0x2020202022202220222226a6a6a6a6eea6eea6eeeefefefefefffefffe⟩,
  ⟨78,83,1,221,0x202020202020a020a222a6a6a6a6aea6bea6beeefefefefefffefffe⟩,
  ⟨82,53,1,163,0x8000a800a888aca8ade8afecefedefefefffefffe⟩,
  ⟨90,89,1,203,0x88008a008a888a8a8a8a8aee8aef8aefeeefefefefefffefffe⟩,
  ⟨92,645,1,807,0x800080808080888088808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeaeaeaeeeaeeeaefeeefefefefefffefffe⟩,
  ⟨94,189,1,335,0x80808080808082808a888a8a8a8a8aaa8aaa8aaaaaaaaaaeaeaeaeaeaeaebeaefeeefefefefefffefffe⟩,
  ⟨98,261,1,383,0x8008800a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaeeaafeaefeeefefefefefffefffe⟩,
  ⟨106,199,1,329,0x2000220022a022a222a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaeaaaeeaaefeaefeeefefefefefffefffe⟩,
  ⟨110,277,1,439,0x80008080808080808a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeaeaeaeaeaefeaefeeefefefefefffefffe⟩,
  ⟨114,67,1,205,0x200020022022a022a622a6a2e6a6fea6fee6fefefefefffefffe⟩,
  ⟨122,109,1,255,0x8000800088808a808a888a8a8a8e8aae8aaeceaefeaefeeefefefefefffefffe⟩,
  ⟨130,59,1,197,0x200020222022a026a226a6e6a6f6aef6eef6fefefefffefffe⟩,
  ⟨138,271,1,433,0x200020002020222022a022a222a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨146,317,1,455,0x80808088808a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨162,137,1,283,0x8080808088808a808a888a8a8a8a8aaa8aeacaeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨178,139,1,301,0x200020202020222022a022a222a2a2a2a2aea2aea6aeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨3,2,1,1,0x2⟩,
  ⟨5,18,1,29,0x294a7bde⟩,
  ⟨7,6,1,17,0x28f3e⟩,
  ⟨9,10,1,33,0x281e2f9fe⟩,
  ⟨11,26,1,61,0x2204e29cf3bef7fe⟩,
  ⟨13,18,1,59,0x8084a6a5bfadffe⟩,
  ⟨15,22,1,73,0x202060e0e9e3fbe7ffe⟩,
  ⟨17,27,1,79,0x8020c4b0e6f8f7fcfffe⟩,
  ⟨19,26,1,81,0x28022d0a6dab6fbf6fffe⟩,
  ⟨21,52,1,99,0xa088a58ce5acefadeffdefffe⟩,
  ⟨23,145,1,129,0x20602060e260e3e4e3e7ebe7eff7efffe⟩,
  ⟨25,46,1,101,0x288028b468bcfabcfefdfefffe⟩,
  ⟨27,17,1,79,0x8020c4b0e6f8f7fcfffe⟩,
  ⟨29,71,1,123,0xa004a08da0eda4edafedefedffefffe⟩,
  ⟨31,30,1,113,0x20202022e0e2e0efe3efe3ffefffe⟩,
  ⟨33,44,1,127,0x88008880cca8cce8eefceefcfffefffe⟩,
  ⟨35,39,1,101,0x2632263226fe76fe76fffefffe⟩,
  ⟨37,41,1,107,0x888988898cefcdefcdefffefffe⟩,
  ⟨39,35,1,101,0x2632263226fe76fe76fffefffe⟩,
  ⟨41,11,1,69,0x202424e4bcf7bef7fe⟩,
  ⟨45,11,1,74,0x4208634c6bcf7bef7fe⟩,
  ⟨47,51,1,129,0x22622262236267ee67ef67efefffefffe⟩,
  ⟨49,22,1,123,0x80008288828ae28aebceebeffbefffe⟩,
  ⟨53,82,1,163,0x8000a800a888aca8ade8afecefedefefefffefffe⟩,
  ⟨55,42,1,149,0x28002822282a287a2afa6efa7efafefffefffe⟩,
  ⟨57,155,1,179,0x8008800a80ca88ca8ecacfcaefceefcfefefefffefffe⟩,
  ⟨61,50,1,171,0x8000a000a880a8a4a8adaaadeeadefafefefffefffe⟩,
  ⟨65,141,1,203,0x8000808880888088c88acacecacfeacfeecfefefefefffefffe⟩,
  ⟨69,111,1,163,0xe000e088e0e8e4e8efe8efecefefefefefffefffe⟩,
  ⟨73,50,1,183,0x8000a000a880a8a0a8e8aaf8aafceafefafefefffefffe⟩,
  ⟨81,114,1,219,0x80008008808a808a888aca8aca8eeacfeacfeeefefefefefffefffe⟩,
  ⟨89,90,1,203,0x88008a008a888a8a8a8a8aee8aef8aefeeefefefefefffefffe⟩]

def coins (r : Row) : List Int := [16,40,68,86,r.m,r.w]
def reduced (r : Row) := (coins r).map (·/(r.divisor:Int))
def ok (r : Row) :=
  ((reduced r).map ((r.divisor:Int)*·)==coins r) &&
  ((reduced r).all (fun c => decide (0<c))) &&
  ((reduced r).contains ((16/r.divisor:Nat):Int)) &&
  Model.valid (reduced r) r.gaps r.F (16/r.divisor)

set_option maxRecDepth 20000

private theorem r0 : ok ⟨2,3,1,1,0x2⟩=true := by decide +kernel
private theorem r1 : ok ⟨4,6,2,1,0x2⟩=true := by decide +kernel
private theorem r2 : ok ⟨6,7,1,17,0x28f3e⟩=true := by decide +kernel
private theorem r3 : ok ⟨8,14,2,17,0x2266e⟩=true := by decide +kernel
private theorem r4 : ok ⟨10,9,1,33,0x281e2f9fe⟩=true := by decide +kernel
private theorem r5 : ok ⟨12,14,2,17,0x20e3e⟩=true := by decide +kernel
private theorem r6 : ok ⟨14,9,1,47,0x804aa57abdfe⟩=true := by decide +kernel
private theorem r7 : ok ⟨18,5,1,29,0x294a7bde⟩=true := by decide +kernel
private theorem r8 : ok ⟨20,34,2,39,0x80a0e8fafe⟩=true := by decide +kernel
private theorem r9 : ok ⟨22,15,1,73,0x202060e0e9e3fbe7ffe⟩=true := by decide +kernel
private theorem r10 : ok ⟨24,10,2,19,0x84ade⟩=true := by decide +kernel
private theorem r11 : ok ⟨26,11,1,61,0x2204e29cf3bef7fe⟩=true := by decide +kernel
private theorem r12 : ok ⟨28,38,2,45,0x2020a6a6befe⟩=true := by decide +kernel
private theorem r13 : ok ⟨30,17,1,75,0x8a02cf03ef8bffcfffe⟩=true := by decide +kernel
private theorem r14 : ok ⟨34,79,1,189,0x2000280028202a282a286aaa7aaa7aeafefafefafffefffe⟩=true := by decide +kernel
private theorem r15 : ok ⟨36,50,2,55,0x8080a8e8eafefe⟩=true := by decide +kernel
private theorem r16 : ok ⟨38,79,1,177,0x2020202022a0a2a0a2aae2eae2eaefebefebefffefffe⟩=true := by decide +kernel
private theorem r17 : ok ⟨42,41,1,135,0xa000a088a0f8a0f8eef8fef8fefffefffe⟩=true := by decide +kernel
private theorem r18 : ok ⟨44,33,1,127,0x88008880cca8cce8eefceefcfffefffe⟩=true := by decide +kernel
private theorem r19 : ok ⟨46,19,1,117,0x2020242424a4a4b4b6beb6fff6fffe⟩=true := by decide +kernel
private theorem r20 : ok ⟨50,61,1,171,0x8000a000a880a8a4a8adaaadeeadefafefefffefffe⟩=true := by decide +kernel
private theorem r21 : ok ⟨52,21,1,99,0xa088a58ce5acefadeffdefffe⟩=true := by decide +kernel
private theorem r22 : ok ⟨54,52,2,65,0x2020222e2e2eefefe⟩=true := by decide +kernel
private theorem r23 : ok ⟨58,87,1,197,0x200028022822282a2a2a2aea2afa2efaeefafefefefffefffe⟩=true := by decide +kernel
private theorem r24 : ok ⟨60,127,1,265,0x2020202220222022222222a2a2a2aaa2eae2eaeeeaeeeaeeeeeeefefefefffefffe⟩=true := by decide +kernel
private theorem r25 : ok ⟨62,85,1,223,0x800080808082808288828e8a8e8eae8ebe8ebeeebefefefefffefffe⟩=true := by decide +kernel
private theorem r26 : ok ⟨66,515,1,625,0x20002a002a202a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaafeaafeeafefefefefffefffe⟩=true := by decide +kernel
private theorem r27 : ok ⟨70,21,1,115,0xa000a508a5a8e5adefadeffdefffe⟩=true := by decide +kernel
private theorem r28 : ok ⟨74,91,1,201,0x2002280228222a2a2a2a2aae2aef2aefaeefefefefefffefffe⟩=true := by decide +kernel
private theorem r29 : ok ⟨76,83,1,229,0x2020202022202220222226a6a6a6a6eea6eea6eeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r30 : ok ⟨78,83,1,221,0x202020202020a020a222a6a6a6a6aea6bea6beeefefefefefffefffe⟩=true := by decide +kernel
private theorem r31 : ok ⟨82,53,1,163,0x8000a800a888aca8ade8afecefedefefefffefffe⟩=true := by decide +kernel
private theorem r32 : ok ⟨90,89,1,203,0x88008a008a888a8a8a8a8aee8aef8aefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r33 : ok ⟨92,645,1,807,0x800080808080888088808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeaeaeaeeeaeeeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r34 : ok ⟨94,189,1,335,0x80808080808082808a888a8a8a8a8aaa8aaa8aaaaaaaaaaeaeaeaeaeaeaebeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r35 : ok ⟨98,261,1,383,0x8008800a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaeeaafeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r36 : ok ⟨106,199,1,329,0x2000220022a022a222a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaeaaaeeaaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r37 : ok ⟨110,277,1,439,0x80008080808080808a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeaeaeaeaeaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r38 : ok ⟨114,67,1,205,0x200020022022a022a622a6a2e6a6fea6fee6fefefefefffefffe⟩=true := by decide +kernel
private theorem r39 : ok ⟨122,109,1,255,0x8000800088808a808a888a8a8a8e8aae8aaeceaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r40 : ok ⟨130,59,1,197,0x200020222022a026a226a6e6a6f6aef6eef6fefefefffefffe⟩=true := by decide +kernel
private theorem r41 : ok ⟨138,271,1,433,0x200020002020222022a022a222a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeaeaeeeaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r42 : ok ⟨146,317,1,455,0x80808088808a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaeaeaeeeaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r43 : ok ⟨162,137,1,283,0x8080808088808a808a888a8a8a8a8aaa8aeacaeaeaeeeaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r44 : ok ⟨178,139,1,301,0x200020202020222022a022a222a2a2a2a2aea2aea6aeaeaeeeaefeaefeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r45 : ok ⟨3,2,1,1,0x2⟩=true := by decide +kernel
private theorem r46 : ok ⟨5,18,1,29,0x294a7bde⟩=true := by decide +kernel
private theorem r47 : ok ⟨7,6,1,17,0x28f3e⟩=true := by decide +kernel
private theorem r48 : ok ⟨9,10,1,33,0x281e2f9fe⟩=true := by decide +kernel
private theorem r49 : ok ⟨11,26,1,61,0x2204e29cf3bef7fe⟩=true := by decide +kernel
private theorem r50 : ok ⟨13,18,1,59,0x8084a6a5bfadffe⟩=true := by decide +kernel
private theorem r51 : ok ⟨15,22,1,73,0x202060e0e9e3fbe7ffe⟩=true := by decide +kernel
private theorem r52 : ok ⟨17,27,1,79,0x8020c4b0e6f8f7fcfffe⟩=true := by decide +kernel
private theorem r53 : ok ⟨19,26,1,81,0x28022d0a6dab6fbf6fffe⟩=true := by decide +kernel
private theorem r54 : ok ⟨21,52,1,99,0xa088a58ce5acefadeffdefffe⟩=true := by decide +kernel
private theorem r55 : ok ⟨23,145,1,129,0x20602060e260e3e4e3e7ebe7eff7efffe⟩=true := by decide +kernel
private theorem r56 : ok ⟨25,46,1,101,0x288028b468bcfabcfefdfefffe⟩=true := by decide +kernel
private theorem r57 : ok ⟨27,17,1,79,0x8020c4b0e6f8f7fcfffe⟩=true := by decide +kernel
private theorem r58 : ok ⟨29,71,1,123,0xa004a08da0eda4edafedefedffefffe⟩=true := by decide +kernel
private theorem r59 : ok ⟨31,30,1,113,0x20202022e0e2e0efe3efe3ffefffe⟩=true := by decide +kernel
private theorem r60 : ok ⟨33,44,1,127,0x88008880cca8cce8eefceefcfffefffe⟩=true := by decide +kernel
private theorem r61 : ok ⟨35,39,1,101,0x2632263226fe76fe76fffefffe⟩=true := by decide +kernel
private theorem r62 : ok ⟨37,41,1,107,0x888988898cefcdefcdefffefffe⟩=true := by decide +kernel
private theorem r63 : ok ⟨39,35,1,101,0x2632263226fe76fe76fffefffe⟩=true := by decide +kernel
private theorem r64 : ok ⟨41,11,1,69,0x202424e4bcf7bef7fe⟩=true := by decide +kernel
private theorem r65 : ok ⟨45,11,1,74,0x4208634c6bcf7bef7fe⟩=true := by decide +kernel
private theorem r66 : ok ⟨47,51,1,129,0x22622262236267ee67ef67efefffefffe⟩=true := by decide +kernel
private theorem r67 : ok ⟨49,22,1,123,0x80008288828ae28aebceebeffbefffe⟩=true := by decide +kernel
private theorem r68 : ok ⟨53,82,1,163,0x8000a800a888aca8ade8afecefedefefefffefffe⟩=true := by decide +kernel
private theorem r69 : ok ⟨55,42,1,149,0x28002822282a287a2afa6efa7efafefffefffe⟩=true := by decide +kernel
private theorem r70 : ok ⟨57,155,1,179,0x8008800a80ca88ca8ecacfcaefceefcfefefefffefffe⟩=true := by decide +kernel
private theorem r71 : ok ⟨61,50,1,171,0x8000a000a880a8a4a8adaaadeeadefafefefffefffe⟩=true := by decide +kernel
private theorem r72 : ok ⟨65,141,1,203,0x8000808880888088c88acacecacfeacfeecfefefefefffefffe⟩=true := by decide +kernel
private theorem r73 : ok ⟨69,111,1,163,0xe000e088e0e8e4e8efe8efecefefefefefffefffe⟩=true := by decide +kernel
private theorem r74 : ok ⟨73,50,1,183,0x8000a000a880a8a0a8e8aaf8aafceafefafefefffefffe⟩=true := by decide +kernel
private theorem r75 : ok ⟨81,114,1,219,0x80008008808a808a888aca8aca8eeacfeacfeeefefefefefffefffe⟩=true := by decide +kernel
private theorem r76 : ok ⟨89,90,1,203,0x88008a008a888a8a8a8a8aee8aef8aefeeefefefefefffefffe⟩=true := by decide +kernel

theorem checked : rows.all ok=true := by
  simp only [rows,List.all_cons,List.all_nil,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10,r11,r12,r13,r14,r15,r16,r17,r18,r19,r20,r21,r22,r23,r24,r25,r26,r27,r28,r29,r30,r31,r32,r33,r34,r35,r36,r37,r38,r39,r40,r41,r42,r43,r44,r45,r46,r47,r48,r49,r50,r51,r52,r53,r54,r55,r56,r57,r58,r59,r60,r61,r62,r63,r64,r65,r66,r67,r68,r69,r70,r71,r72,r73,r74,r75,r76,Bool.true_and]

end Sylver.RootModels
