%% ==========================================================
%%  diagnosis.pl  -  combines the rules into a final diagnosis
%%  and reports it to the user
%% ==========================================================

% ranked_diagnoses(-List): candidates as CF-Disease, most certain first
ranked_diagnoses(Ranked) :-
    findall(CF-D, diagnose_partial(D, CF, _), Pairs),
    keysort(Pairs, Ascending),
    reverse(Ascending, Ranked).

% best_diagnosis(-Disease, -CF): the most certain candidate
best_diagnosis(D, CF) :-
    ranked_diagnoses([CF-D|_]).

% diagnose_report/0: report using the symptoms already stored as facts.
% Used by start/0 in main.pl and directly by the tests.
diagnose_report :-
    nl, write('--- Approach 1: all core symptoms present ---'), nl,
    findall(D, diagnose_strict(D), Strict),
    report_strict(Strict),
    nl, write('--- Approach 2: enough symptoms, with certainty ---'), nl,
    ranked_diagnoses(Ranked),
    report_ranked(Ranked).

%% ---------- Approach 1 report ----------
report_strict([]) :-
    write('No disease matches ALL of its core symptoms. Diagnosis failed.'), nl.
report_strict([D|T]) :-
    format('Diagnosis: ~w (all core symptoms present)~n', [D]),
    report_strict_more(T).

report_strict_more([]).
report_strict_more([D|T]) :-
    format('Also possible: ~w~n', [D]),
    report_strict_more(T).

%% ---------- Approach 2 report ----------
report_ranked([]) :-
    write('Not enough symptoms for any disease. Diagnosis failed.'), nl.
report_ranked([CF-D|T]) :-
    confidence_percent(CF, Pct),
    confidence_word(CF, Word),
    format('Most likely: ~w - ~w% confidence (~w)~n', [D, Pct, Word]),
    report_others(T).

report_others([]).
report_others([CF-D|T]) :-
    confidence_percent(CF, Pct),
    format('Also possible: ~w - ~w%~n', [D, Pct]),
    report_others(T).