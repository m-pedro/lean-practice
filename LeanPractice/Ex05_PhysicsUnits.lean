namespace Ex05

/-- A physical quantity tagged with its SI exponents: `m` (meters) and `s` (seconds). -/
structure Qty (m s : Int) where
  val : Int
  deriving Repr, DecidableEq

abbrev Meters         := Qty 1 0
abbrev Seconds        := Qty 0 1
abbrev MetersPerSec   := Qty 1 (-1)
abbrev MetersPerSecSq := Qty 1 (-2)

/-- Addition requires identical dimensions; adding `Meters` to `Seconds` won't compile. -/
def add {m s : Int} (a b : Qty m s) : Qty m s :=
  ⟨a.val + b.val⟩

/-- Multiplication adds dimension exponents automatically. -/
def mul {m1 s1 m2 s2 : Int} (a : Qty m1 s1) (b : Qty m2 s2) :
    Qty (m1 + m2) (s1 + s2) :=
  ⟨a.val * b.val⟩

/-- Constant-velocity distance: `d = v * t`. -/
def distance (v : MetersPerSec) (t : Seconds) : Meters :=
  mul v t

/-- Constant-acceleration velocity: `v = v0 + a * t`. -/
def finalVelocity (v0 : MetersPerSec) (a : MetersPerSecSq) (t : Seconds) : MetersPerSec :=
  add v0 (mul a t)

/-- Concrete check: accelerating at 10 m/s^2 for 3 s from rest gives 30 m/s. -/
theorem drop_speed : finalVelocity ⟨0⟩ ⟨10⟩ ⟨3⟩ = ⟨30⟩ :=
  rfl

/-- Kinematics law: `v * (t1 + t2) = v * t1 + v * t2`. -/
theorem distance_add_time (v : MetersPerSec) (t1 t2 : Seconds) :
    distance v (add t1 t2) = add (distance v t1) (distance v t2) := by
  simp [distance, mul, add, Int.mul_add]

end Ex05
