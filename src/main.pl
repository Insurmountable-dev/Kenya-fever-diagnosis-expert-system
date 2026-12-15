
%% ==========================================================
%%  main.pl - Entry point of the
%%  Kenya Fever Diagnosis Expert System
%%
%%  Run from the project root:
%%      swipl ./src/main.pl
%%
%%  Or run interactively:
%%      swipl -s ./src/main.pl
%%      ?- start.
%% ==========================================================


%% ---------- Load every module (order matters: facts first) ----------

:- ensure_loaded(facts).        % Data: diseases, symptoms, CFs, questions
:- ensure_loaded(interaction).  % reset_patient/0, ask_all/1
:- ensure_loaded(certainity).   % cf_total/3, confidence_word/2
:- ensure_loaded(rules).        % diagnose_strict/1, diagnose_partial/3
:- ensure_loaded(diagnosis).    % ranked_diagnoses/1, diagnose_report/0
:- ensure_loaded(explantion).   % explain/0, explain/1


%% ---------- start/0: The whole consultation ----------

start :-
    reset_patient,
    welcome,
    findall(S, question(S, _), Symptoms),
    ask_all(Symptoms),
    diagnose_report,
    offer_explanation,
    goodbye.


%% ---------- Helper predicates ----------

welcome :-
    nl,
    write('=============================================='), nl,
    write('  Kenya Fever Diagnosis Expert System'), nl,
    write('  Covers: malaria, typhoid and influenza'), nl,
    write('=============================================='), nl,
    write('Answer each question with yes. or no.'), nl,
    write('(Type the full stop and press Enter)'), nl, nl.


% Explanation facility: shown only when the user asks

offer_explanation :-
    nl,
    write('Do you want an explanation of the diagnosis? (yes/no): '),
    read(Answer),
    (   memberchk(Answer, [yes, y])
    ->  explain
    ;   true
    ).


goodbye :-
    nl,
    write('Note: this is a student project for learning, not medical advice.'), nl,
    write('If you are unwell, please visit a health facility.'), nl.


%% ---------- Automatic startup ----------

:- initialization(start, main).
