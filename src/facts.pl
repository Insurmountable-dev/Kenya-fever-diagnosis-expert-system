%% ==========================================================
%%  facts.pl  -  FACTS of the Kenya Fever Diagnosis Expert System
%%  Diseases: malaria, typhoid, influenza
%%  (data only, no rules)
%% ==========================================================

%% ---------- Dynamic facts: what the patient reports ----------
%% NOT pre-loaded. Asserted at run time from the user's answers
%% (see interaction.pl).
:- dynamic patient_has/1.      % patient_has(Symptom)  -> answered yes
:- dynamic patient_no/1.       % patient_no(Symptom)   -> answered no

%% ---------- Diseases modelled ----------
disease(malaria).
disease(typhoid).
disease(influenza).

%% ---------- symptom_of(Disease, Symptom, CF) ----------
%% CF = certainty factor (0..1): how strongly the symptom points to the
%% disease. Distinctive symptoms get high CFs, shared symptoms low CFs.

% Malaria
symptom_of(malaria, fever,        0.40).
symptom_of(malaria, chills,       0.50).
symptom_of(malaria, sweating,     0.50).
symptom_of(malaria, cyclic_fever, 0.70).   % fever returning every 2-3 days
symptom_of(malaria, headache,     0.30).
symptom_of(malaria, muscle_ache,  0.30).
symptom_of(malaria, fatigue,      0.30).
symptom_of(malaria, vomiting,     0.30).

% Typhoid
symptom_of(typhoid, fever,            0.40).
symptom_of(typhoid, headache,         0.30).
symptom_of(typhoid, fatigue,          0.30).
symptom_of(typhoid, abdominal_pain,   0.50).
symptom_of(typhoid, loss_of_appetite, 0.40).
symptom_of(typhoid, constipation,     0.40).
symptom_of(typhoid, diarrhoea,        0.30).
symptom_of(typhoid, rose_spots,       0.80).  % rash on chest/abdomen

% Influenza
symptom_of(influenza, fever,       0.40).
symptom_of(influenza, chills,      0.30).
symptom_of(influenza, headache,    0.30).
symptom_of(influenza, muscle_ache, 0.50).
symptom_of(influenza, fatigue,     0.40).
symptom_of(influenza, cough,       0.60).
symptom_of(influenza, sore_throat, 0.50).
symptom_of(influenza, runny_nose,  0.50).

%% ---------- core_symptoms(Disease, List) ----------
%% Approach 1 (strict): the patient must present ALL of these.
core_symptoms(malaria,   [fever, chills, sweating, cyclic_fever]).
core_symptoms(typhoid,   [fever, headache, abdominal_pain, loss_of_appetite]).
core_symptoms(influenza, [fever, cough, muscle_ache, sore_throat]).

%% ---------- min_match(Disease, Ratio) ----------
%% Approach 2 (partial): minimum fraction of the disease's symptoms the
%% patient must show for the disease to be considered.
min_match(malaria,   0.50).
min_match(typhoid,   0.50).
min_match(influenza, 0.50).

%% ---------- question(Symptom, Text) ----------
%% Wording used when the program interviews the patient.
%% The order here is the order of the questions.
question(fever,            'Do you have a fever (high body temperature)?').
question(cyclic_fever,     'Does the fever come and go, returning every 2-3 days?').
question(chills,           'Do you have chills or shivering?').
question(sweating,         'Do you have heavy sweating?').
question(headache,         'Do you have a headache?').
question(muscle_ache,      'Do you have muscle or body aches?').
question(fatigue,          'Do you feel unusually tired or weak?').
question(vomiting,         'Have you been vomiting?').
question(abdominal_pain,   'Do you have abdominal (stomach) pain?').
question(loss_of_appetite, 'Have you lost your appetite?').
question(constipation,     'Are you constipated?').
question(diarrhoea,        'Do you have diarrhoea?').
question(rose_spots,       'Do you have small pink/rose-coloured spots on your chest or abdomen?').
question(cough,            'Do you have a cough?').
question(sore_throat,      'Do you have a sore throat?').
question(runny_nose,       'Do you have a runny nose?').

%% ---------- confidence_label(LowerBound, Label) ----------
%% Turns a numeric certainty into words (highest bound first).
confidence_label(0.90, 'very high').
confidence_label(0.75, 'high').
confidence_label(0.50, 'moderate').
confidence_label(0.00, 'low').