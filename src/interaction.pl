%% ==========================================================
%%  interaction.pl  -  interactive input using read/1
%%  The patient's symptoms are NOT pre-loaded: they are asserted
%%  here as the user answers each question.
%% ==========================================================

% reset_patient/0: forget all answers from a previous consultation
reset_patient :-
    retractall(patient_has(_)),
    retractall(patient_no(_)).

% ask_all(+SymptomList): recursively ask about every symptom
ask_all([]).
ask_all([S|T]) :-
    ask(S),
    ask_all(T).

% ask(+Symptom): skip if already answered, otherwise ask the user
ask(S) :- patient_has(S), !.
ask(S) :- patient_no(S), !.
ask(S) :-
    question(S, Q),
    format('~w (yes/no): ', [Q]),
    read(Answer),
    record(S, Answer).

% record(+Symptom, +Answer): store the answer as a fact
record(S, A) :- memberchk(A, [yes, y]), !, assertz(patient_has(S)).
record(S, A) :- memberchk(A, [no, n]),  !, assertz(patient_no(S)).
record(S, _) :-
    write('Please answer yes. or no. (end with a full stop).'), nl,
    ask(S).