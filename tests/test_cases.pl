%% ==========================================================
%%  test_cases.pl  -  queries for the screenshots
%%
%%  Run from the tests folder:
%%      swipl test_cases.pl
%%      ?- run_all_tests.
%%  or run one at a time, e.g.  ?- approach1_success.
%% ==========================================================

:- ensure_loaded('../src/main').

%% ---------- helpers ----------
% with_symptoms(+List): clear the patient, then assert the given symptoms
with_symptoms(List) :-
    reset_patient,
    assert_all(List).

assert_all([]).
assert_all([S|T]) :-
    assertz(patient_has(S)),
    assert_all(T).

banner(Title) :-
    nl, write('##### '), write(Title), write(' #####'), nl.

%% ---------- Approach 1 (all core symptoms) ----------

% SUCCESS: all four typhoid core symptoms present -> typhoid
approach1_success :-
    banner('Approach 1 - success (expect typhoid)'),
    with_symptoms([fever, headache, abdominal_pain, loss_of_appetite]),
    findall(D, diagnose_strict(D), Ds),
    report_strict(Ds).

% FAIL: only two symptoms, no disease has all its core symptoms
approach1_fail :-
    banner('Approach 1 - failure (expect no diagnosis)'),
    with_symptoms([fever, headache]),
    findall(D, diagnose_strict(D), Ds),
    report_strict(Ds).

%% ---------- Approach 2 (enough symptoms + certainty) ----------

% SUCCESS: flu symptoms -> influenza with a confidence, then explanation
approach2_success :-
    banner('Approach 2 - success (expect influenza)'),
    with_symptoms([fever, cough, muscle_ache, sore_throat, fatigue]),
    ranked_diagnoses(R),
    report_ranked(R),
    explain.

% FAIL: a single symptom is not enough for any disease
approach2_fail :-
    banner('Approach 2 - failure (expect no diagnosis)'),
    with_symptoms([headache]),
    ranked_diagnoses(R),
    report_ranked(R).

%% ---------- Overlap test: two diseases compete ----------
% Malaria and influenza both fit; the certainty factors rank them.
overlap_test :-
    banner('Overlap - malaria vs influenza ranked by certainty'),
    with_symptoms([fever, headache, chills, muscle_ache, fatigue, vomiting]),
    ranked_diagnoses(R),
    report_ranked(R),
    explain.

%% ---------- run everything ----------
run_all_tests :-
    approach1_success,
    approach1_fail,
    approach2_success,
    approach2_fail,
    overlap_test.