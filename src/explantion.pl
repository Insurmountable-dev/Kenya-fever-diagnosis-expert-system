%% ==========================================================
%%  explantion.pl  -  explanation facility
%%  Lists which symptoms led to a diagnosis.
%% ==========================================================

% explain/0: explain the current best diagnosis
explain :-
    (   best_diagnosis(D, _)
    ->  explain(D)
    ;   write('There is no diagnosis to explain.'), nl
    ).

% explain(+Disease): symptoms for and missing from a given disease
explain(D) :-
    \+ disease(D), !,
    format('I do not know a disease called ~w.~n', [D]).
explain(D) :-
    all_symptoms_of(D, All),
    matched(All, Present),
    (   Present == []
    ->  format('The patient reported none of the symptoms of ~w.~n', [D])
    ;   format('~nWhy ~w?~n', [D]),
        write('Symptoms reported that point to it:'), nl,
        list_evidence(D, Present),
        cf_total(D, Present, CF),
        confidence_percent(CF, Pct),
        confidence_word(CF, Word),
        format('Combined certainty: ~w% (~w)~n', [Pct, Word])
    ),
    subtract(All, Present, Missing),
    (   Missing == []
    ->  true
    ;   write('Symptoms of this disease NOT reported:'), nl,
        list_names(Missing)
    ).

% list_evidence(+Disease, +Symptoms): each symptom with its CF (recursion)
list_evidence(_, []).
list_evidence(D, [S|T]) :-
    symptom_of(D, S, C),
    format('  - ~w (certainty ~w)~n', [S, C]),
    list_evidence(D, T).

% list_names(+Symptoms)
list_names([]).
list_names([S|T]) :-
    format('  - ~w~n', [S]),
    list_names(T).