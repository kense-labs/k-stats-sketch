---- MODULE Contract ----
\* sync: 92c34c0b2c2913e5956605cba25a1c7a5bee361e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@92c34c0
\* anchor accepted: verification/model.k:6@92c34c0
\* anchor post: verification/model.k:6@92c34c0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6,7,8,9,10,11,12}
Observed == {4,5,6,7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@92c34c0
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
