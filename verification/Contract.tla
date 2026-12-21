---- MODULE Contract ----
\* sync: 4e7e4dab5cfff1b6641ebada01859acd72ee9e03
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4e7e4da
\* anchor accepted: verification/model.k:5@4e7e4da
\* anchor post: verification/model.k:5@4e7e4da
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,8,10}
Observed == {1,2,3,4,5,6,8,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4e7e4da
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
