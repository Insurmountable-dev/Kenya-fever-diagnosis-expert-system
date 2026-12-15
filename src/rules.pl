%% ==========================================================
%%  rules.pl  -  the two diagnosis approaches
%%  Uses: facts.pl (data), certainity.pl (cf_total/3)
%% ==========================================================

%% ----------------------------------------------------------
%%  APPROACH 1 - STRICT: patient shows ALL core symptoms
%% ----------------------------------------------------------

% has_all(+List): every symptom in the list is present (recursion)
has_all([]).
has_all([S|T]) :-
    patient_has(S),
    has_all(T).

% diagnose_strict(?Disease)
diagnose_strict(D) :-
    disease(D),
    core_symptoms(D, Core),
    has_all(Core).

%% ----------------------------------------------------------
%%  APPROACH 2 - PARTIAL: enough symptoms, with certainty factor
%% ----------------------------------------------------------

% all_symptoms_of(+Disease, -List)
all_symptoms_of(D, List) :-
    findall(S, symptom_of(D, S, _), List).

% matched(+SymptomList, -Present): symptoms the patient has (recursion)
matched([], []).
matched([S|T], [S|M]) :-
    patient_has(S), !,
    matched(T, M).
matched([_|T], M) :-
    matched(T, M).

% diagnose_partial(?Disease, -CF, -Matched)
% Succeeds when the patient shows at least min_match/2 of the disease's
% symptoms; CF is the combined certainty of the symptoms present.
diagnose_partial(D, CF, Matched) :-
    disease(D),
    all_symptoms_of(D, All),
    matched(All, Matched),
    Matched \== [],
    length(All, N),
    length(Matched, M),
    Ratio is M / N,
    min_match(D, Min),
    Ratio >= Min,
    cf_total(D, Matched, CF).