import Mathlib.Data.Finset.Union
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Fin

abbrev Pos37 := ℤ × ℤ × ℤ
abbrev Animal37 := Finset Pos37
abbrev Axis37 := Fin 6 × Bool × Bool × Bool

def level37 (v : Pos37) := v.1 + v.2.1 + v.2.2

def roots37 (g : Fin 3) : Animal37 :=
  if g = 0 then {(1,0,0),(1,1,0)} else {(0,0,0)}

def adj37 (g : Fin 3) (v : Pos37) : Animal37 :=
  let (x,y,z) := v
  if g = 0 then
    let d : ℤ := if level37 v = 1 then 1 else -1
    {(x+d,y,z),(x,y+d,z),(x,y,z+d)}
  else if g = 1 then
    {(x+1,y-1,z),(x-1,y+1,z),(x+1,y,z-1),(x-1,y,z+1),(x,y+1,z-1),(x,y-1,z+1)}
  else {(x+1,y,z),(x-1,y,z),(x,y+1,z),(x,y-1,z),(x,y,z+1),(x,y,z-1)}

def conn37 (g : Fin 3) (r : Pos37) (s : Animal37) : Prop :=
  r ∈ s ∧ ∀ u : Animal37, r ∈ u → (∃ z ∈ s, z ∉ u) →
    ∃ x ∈ s, x ∈ u ∧ ∃ y ∈ s, y ∉ u ∧ y ∈ adj37 g x

def addCell37 (g : Fin 3) (s : Animal37) : Finset Animal37 :=
  ((s.biUnion (adj37 g)).filter fun t => t ∉ s).image (fun t => insert t s)

def animals37 (g : Fin 3) : ℕ → Finset Animal37
  | 0 => (roots37 g).image fun r => {r}
  | k+1 => (animals37 g k).biUnion (addCell37 g)

def axes37 (g m : Fin 3) : Finset Axis37 :=
  Finset.univ.filter fun a =>
    let (i,b,c,d) := a
    let planar := b == c && c == d
    let direct := if g = 2 then ((i.val < 3 : Bool) == (b == (c != d))) else decide (i.val < 3)
    (g = 2 ∨ planar = true) ∧
      (if m = 0 then a = (0,false,false,false) else m = 2 ∨ direct = true)

def sign37 (g : Fin 3) (b : Bool) (x : ℤ) :=
  if b then (if g = 0 then 1 else 0) - x else x

def view37 (g : Fin 3) (a : Axis37) (p : Pos37) : Pos37 :=
  let (i,b,c,d) := a
  let (x,y,z) := p
  let q := match i.val with
    | 0 => (x,y,z)
    | 1 => (y,z,x)
    | 2 => (z,x,y)
    | 3 => (y,x,z)
    | 4 => (x,z,y)
    | _ => (z,y,x)
  (sign37 g b q.1,sign37 g c q.2.1,sign37 g d q.2.2)

def shift37 (d v : Pos37) : Pos37 := (v.1+d.1,v.2.1+d.2.1,v.2.2+d.2.2)
def diff37 (r p : Pos37) : Pos37 := (r.1-p.1,r.2.1-p.2.1,r.2.2-p.2.2)

def allowed37 (g : Fin 3) (d : Pos37) : Bool := g == 2 || level37 d == 0

def placements37 (g m : Fin 3) (s : Animal37) : Finset Animal37 :=
  (axes37 g m).biUnion fun a =>
    let u := s.image (view37 g a)
    u.biUnion fun p =>
      ((roots37 g).filter fun r => allowed37 g (diff37 r p)).image
        fun r => u.image (shift37 (diff37 r p))

def same37 (g m : Fin 3) (s t : Animal37) : Prop :=
  (∃ r ∈ roots37 g, r ∈ t) ∧ ∃ a ∈ axes37 g m, ∃ d, allowed37 g d ∧
    (s.image (view37 g a)).image (shift37 d) = t

def number37 (g m : Fin 3) (k : ℕ) :=
  ((animals37 g k).image (placements37 g m)).card

def wishpool_target_prop : Prop :=
  ∀ (g m : Fin 3) (k : ℕ),
    (∀ s, s ∈ animals37 g k ↔ s.card = k+1 ∧ ∃ r ∈ roots37 g, conn37 g r s) ∧
    (∀ s t, t ∈ placements37 g m s ↔ same37 g m s t) ∧
    ∃ C : Finset (Finset Animal37), C.card = number37 g m k ∧
      ∀ c, c ∈ C ↔ ∃ s : Animal37, s.card = k+1 ∧ (∃ r ∈ roots37 g, conn37 g r s) ∧
        ∀ t, t ∈ c ↔ same37 g m s t