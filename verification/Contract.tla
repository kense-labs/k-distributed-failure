---- MODULE Contract ----
\* sync: b006969da9805167b8160c4127c8c46b761480a6
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b006969
\* anchor accepted: verification/model.k:5@b006969
\* anchor post: verification/model.k:5@b006969
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,10,11,12,13,14,16,17,18,19,20,21}
Observed == {9,10,11,12,13,14,16,17,18,19,20,21}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b006969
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
