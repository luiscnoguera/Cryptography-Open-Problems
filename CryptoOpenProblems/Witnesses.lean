set_option warningAsError true

namespace CryptoOpenProblems

/-- If two distinct inputs have the same encoding, no decoder recovers every input. -/
theorem noDecoderOfCollision {Message Code : Type} (encode : Message → Code)
    {x y : Message} (different : x ≠ y) (collision : encode x = encode y) :
    ¬ ∃ decode : Code → Message, ∀ m, decode (encode m) = m := by
  intro h
  obtain ⟨decode, correct⟩ := h
  exact different ((correct x).symm.trans ((congrArg decode collision).trans (correct y)))

#print axioms noDecoderOfCollision

end CryptoOpenProblems
