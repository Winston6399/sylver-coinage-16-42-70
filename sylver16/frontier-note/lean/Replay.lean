import Std

/- Operational replay. File records supply candidate N moves; all labels and
   transitions are recomputed. This executable's exit status is not an axiom. -/
namespace Replay

def gapMask (coins : List Nat) (limit : Nat) : Nat := Id.run do
  let mut members := 1
  for i in [1:limit+1] do
    if coins.any (fun c => c≤i && members.testBit (i-c)) then
      members := members ||| (1 <<< i)
  return ((1 <<< (limit+1))-1) ^^^ members

def after (g m : Nat) : Nat := Id.run do
  let mut out := g
  let mut shift := m
  for _ in [0:g.log2+1] do
    if shift > g.log2 then break
    out := out &&& ((out <<< shift) ||| ((1 <<< shift)-1))
    shift := 2*shift
  return out

def countBits (n : Nat) : Nat := Id.run do
  let mut bits := n
  let mut total := 0
  for _ in [0:n.log2+1] do
    if bits==0 then break
    bits := bits &&& (bits-1)
    total := total+1
  return total

def key (g : Nat) : UInt64 := Id.run do
  let mut out : UInt64 := 0
  for r in [1:16] do
    let mut lo := 0
    let mut hi := 15
    for _ in [0:4] do
      let mid := (lo+hi)/2
      if g.testBit (r+16*mid) then lo := mid+1 else hi := mid
    out := out ||| (lo.toUInt64 <<< (4*r).toUInt64)
  return out

def wordAt (b : ByteArray) (p : Nat) : UInt64 := Id.run do
  let mut n : UInt64 := 0
  for j in [0:8] do
    n := n ||| (b[p+j]!.toUInt64 <<< (8*j).toUInt64)
  return n

/-- Avalanche packed residue heights before indexing a power-of-two table. -/
private def scramble (k : UInt64) : UInt64 :=
  let z := (k ^^^ (k >>> 30)) * 0xbf58476d1ce4e5b9
  let z := (z ^^^ (z >>> 27)) * 0x94d049bb133111eb
  z ^^^ (z >>> 31)

local instance : Hashable UInt64 where hash := scramble
local instance : Hashable Nat where
  hash n := scramble (mixHash n.toUInt64 (mixHash (n >>> 64).toUInt64
    (mixHash (n >>> 128).toUInt64 (n >>> 192).toUInt64)))

abbrev Replies := Std.HashMap UInt64 UInt8
def decode (bytes : ByteArray) : Except String Replies := do
  if bytes.size % 9 != 0 then throw "truncated records"
  let mut entries : Replies := .emptyWithCapacity (bytes.size/9)
  for j in [0:bytes.size/9] do
    let k := wordAt bytes (9*j)
    if entries.contains k then throw "duplicate witness key"
    entries := entries.insert k bytes[9*j+8]!
  return entries

structure Seen where
  labels : Std.HashMap Nat Bool := {}
  explicitMoves : Nat := 0

abbrev Check := StateT Seen (Except String)

partial def visit (answers : Replies) (g : Nat) (expectP : Bool) : Check Unit := do
  if let some p := (←get).labels[g]? then
    if p != expectP then throw "inconsistent visited label"
    return
  modify fun s => { s with labels := s.labels.insert g expectP }
  if g &&& 12 != 12 then
    if (g &&& 12 == 0) != expectP then throw "bad terminal label"
  else if 2*countBits g == g.log2+1 then
    if expectP then throw "symmetric root claimed P"
  else if expectP then
    for m in [2:g.log2+1] do
      if g.testBit m then visit answers (after g m) false
  else
    let some m := answers[key g]? | throw "missing reply"
    let m := m.toNat
    if m<2 || !g.testBit m then throw "illegal reply"
    modify fun s => { s with explicitMoves := s.explicitMoves+1 }
    visit answers (after g m) true

partial def brute (g : Nat) : StateM (Std.HashMap Nat Bool) Bool := do
  if let some b := (←get)[g]? then return b
  if g &&& 12 != 12 then return g &&& 12 == 0
  if 2*countBits g == g.log2+1 then return false
  for m in [2:g.log2+1] do
    if g.testBit m then
      if ← brute (after g m) then
        modify (·.insert g false)
        return false
  modify (·.insert g true)
  return true

def root (coins : List Nat) : Except String Nat := do
  let mut used := []
  for c in coins do
    if c<2 || !(gapMask used c).testBit c then throw "illegal history"
    used := c::used
  if !used.contains 16 then throw "expected generator 16"
  let g := gapMask used 255
  if g.log2 ≥ 240 then throw "no conductor proved in packing range"
  return g

end Replay

def main (args : List String) : IO Unit := do
  let path::nums := args | throw (IO.userError "usage: replay RAW-or-brute moves...")
  let some coins := nums.mapM String.toNat? | throw (IO.userError "invalid coin")
  let g ← IO.ofExcept (Replay.root coins)
  if path == "brute" then
    if Id.run ((Replay.brute g).run' {}) then IO.println s!"P {coins}"
    else throw (IO.userError "claimed P failed")
  else
    let table ← IO.ofExcept (Replay.decode (← IO.FS.readBinFile path))
    let (_,s) ← IO.ofExcept ((Replay.visit table g true).run {})
    if s.explicitMoves != table.size then throw (IO.userError "unused witness")
    IO.println s!"P {coins} nodes={s.labels.size} witnesses={s.explicitMoves}"
