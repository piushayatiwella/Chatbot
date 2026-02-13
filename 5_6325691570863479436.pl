% Integrated Knowledge Base for BSc IT Support Chatbot

% University Details
university(ousl).
established_year(ousl, 1980).
location(central_campus, nawala).
teaching_method(open_distance_learning).

% Faculty and Department
faculty(natural_sciences).
department(computer_science).

% Contact Information
phone(dean_natural_sciences, '011-2822738').
phone(department_computer_science, '011-2881097').
website(ousl, 'http://www.ou.ac.lk').

% Programmes Offered
programme(bsc_it).
programme(bsc_hons_it).
programme(higher_diploma_it).
programme(bsc).
programme(higher_diploma_science).

% Department of Computer Science Staff
staff(lecturer, w_c_uduwela).
staff(lecturer, c_s_weliwita).
staff(lecturer, m_punchimudiyanse).
staff(lecturer, duminda_de_silva).
staff(lecturer, i_d_i_d_ariyasingha).

% Program Structure for BSc IT
duration(bsc_it, 3).  % in years
total_credits(bsc_it, 90).
medium(bsc_it, english).

% Levels
level(3).
level(4).
level(5).

% Credit Rules
max_credits_per_year(30).
min_credits_per_year(8).

% Continuing Education Courses (non-GPA)
continuing_edu_course(lte3413, 'English for General Academic Purposes', 4).
continuing_edu_course(fde3022, 'Empowering for Independent Learning', 0).
continuing_edu_course(ade3430, 'Foundational Mathematics', 4).
continuing_edu_course(coe3200, 'Communication Skills for Computing', 0).

% Sample Courses with Levels and Prerequisites
course(cou3300, 'Computer Organization and Communication', 3, compulsory, level3, []).
course(cou3301, 'Database Management Systems', 3, compulsory, level3, []).
course(cou3304, 'Fundamentals of Programming', 3, compulsory, level3, []).
course(cou3306, 'Data Structures and Algorithms', 3, compulsory, level3, [cou3304]).
course(cou4300, 'Object Oriented Programming', 3, compulsory, level4, []).
course(cou4302, 'Operating Systems', 3, compulsory, level4, []).
course(cou4303, 'Artificial Intelligence', 3, compulsory, level4, [cou4201]).
course(cou4305, 'Computer Networks', 3, compulsory, level4, [cou4302]).
course(itu5300, 'Human Computer Interaction', 3, compulsory, level5, []).

% Eligibility Check (Sample Student Data)
passed(john, cou3304).  % Example: John has passed COU3304

% Completed Prerequisites Check
completed_prerequisites(Student, Course) :-
    course(Course, _, _, _, _, Prereqs),
    forall(member(Pre, Prereqs), passed(Student, Pre)).

% Eligibility for a Course
eligible(Student, Course) :-
    course(Course, _, _, _, _, Prereqs),
    ( Prereqs = [] ; completed_prerequisites(Student, Course) ).

% Grade Scale
grade_scale(85, 100, 'A+', 4.00).
grade_scale(70, 84, 'A', 4.00).
grade_scale(65, 69, 'A-', 3.70).
grade_scale(60, 64, 'B+', 3.30).
grade_scale(55, 59, 'B', 3.00).
grade_scale(50, 54, 'B-', 2.70).
grade_scale(45, 49, 'C+', 2.30).
grade_scale(40, 44, 'C', 2.00).
grade_scale(35, 39, 'C-', 1.70).
grade_scale(30, 34, 'D+', 1.30).
grade_scale(20, 29, 'D', 1.00).
grade_scale(0, 19, 'E', 0.00).

% Admission Criteria
admission_criteria(a_level_passes(3)).
admission_criteria(foundation_science_ousl).
admission_criteria(senate_approval).

% Facilities
facility(library).
facility(online_support).
facility(laboratory).
facility(career_guidance_unit).
facility(temporary_residential_facilities).
facility(counselling).

% Scholarships
scholarship(mahapola).
scholarship(university_bursary).
scholarship(enhancement_bursary).

% OCAM Validity
ocam_validity(2).  % Valid for 2 academic years

% Chatbot Interface
chatbot :-
    write('Welcome to the BSc IT Support Chatbot!'), nl,
    write('Please select an option:'), nl,
    write('1. Program duration'), nl,
    write('2. Medium of instruction'), nl,
    write('3. Admission requirements'), nl,
    write('4. List courses at a specific level'), nl,
    write('5. Check eligibility for a course'), nl,
    write('6. University location'), nl,
    write('7. Facilities available'), nl,
    write('8. Staff members'), nl,
    write('9. Scholarships'), nl,
    write('10. Exit'), nl,
    read(Choice),
    handle_choice(Choice).

% Handle User Choices
handle_choice(1) :-
    duration(bsc_it, Years),
    format('The BSc IT program takes ~w years to complete.~n', [Years]),
    chatbot.

handle_choice(2) :-
    medium(bsc_it, Medium),
    format('The medium of instruction is ~w.~n', [Medium]),
    chatbot.

handle_choice(3) :-
    write('Admission requirements for BSc IT:'), nl,
    admission_criteria(Criteria),
    format('- ~w~n', [Criteria]),
    fail.
handle_choice(3) :- chatbot.

handle_choice(4) :-
    write('Enter the level (e.g., level3): '), read(Level),
    ( level(Level) ->
        write('Courses at '), write(Level), write(':'), nl,
        course(Code, Title, _, _, Level, _),
        format('~w - ~w~n', [Code, Title]),
        fail
    ; write('Invalid level.'), nl
    ),
    chatbot.

handle_choice(5) :-
    write('Enter student name (e.g., john): '), read(Student),
    write('Enter course code (e.g., cou3306): '), read(Course),
    ( eligible(Student, Course) ->
        format('Yes, ~w is eligible to register for ~w.~n', [Student, Course])
    ; format('No, ~w is not eligible to register for ~w.~n', [Student, Course])
    ),
    chatbot.

handle_choice(6) :-
    location(central_campus, Location),
    format('The university is located in ~w.~n', [Location]),
    chatbot.

handle_choice(7) :-
    write('Facilities available:'), nl,
    facility(Facility),
    format('- ~w~n', [Facility]),
    fail.
handle_choice(7) :- chatbot.

handle_choice(8) :-
    write('Computer Science Department Staff:'), nl,
    staff(_, Name),
    format('- ~w~n', [Name]),
    fail.
handle_choice(8) :- chatbot.

handle_choice(9) :-
    write('Scholarships available:'), nl,
    scholarship(Scholarship),
    format('- ~w~n', [Scholarship]),
    fail.
handle_choice(9) :- chatbot.

handle_choice(10) :-
    write('Thank you for using the BSc IT Support Chatbot. Goodbye!'), nl, !.

handle_choice(_) :-
    write('Invalid choice. Please try again.'), nl,
    chatbot.

% Start the chatbot
:- initialization(chatbot).
