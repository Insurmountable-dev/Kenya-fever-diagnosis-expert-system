%% ==========================================================
%%  certainity.pl  -  certainty factor (CF) calculations
%% ==========================================================

% cf_total(+Disease, +PresentSymptoms, -CF)
% Combines the certainty factors of all supporting symptoms, recursively:
%     CF = C + Rest * (1 - C)          (equivalent to 1 - (1-C1)(1-C2)...)
% Each extra symptom raises confidence but never above 1.0.
cf_total(_, [], 0.0).
cf_total(D, [S|T], CF) :-
    symptom_of(D, S, C),
    cf_total(D, T, Rest),
    CF is C + Rest * (1 - C).

% confidence_word(+CF, -Word)
% Turns a number into a label using confidence_label/2 from facts.pl.
confidence_word(CF, Word) :-
    confidence_label(Bound, Word),
    CF >= Bound, !.

% confidence_percent(+CF, -Percent)
confidence_percent(CF, Percent) :-
    Percent is round(CF * 100).