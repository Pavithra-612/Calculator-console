CLASS zcit_cl_cal_22ec086 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcit_cl_cal_22ec086 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF ty_subject,
             subject_name TYPE string,
             credits      TYPE i,
             grade_point  TYPE i,
           END OF ty_subject.

* Internal table
    DATA: lt_subjects TYPE STANDARD TABLE OF ty_subject,
          ls_subject  TYPE ty_subject.

* Insert subjects
    ls_subject-subject_name = 'Data Structures and Algorithms'.
    ls_subject-credits = 4.
    ls_subject-grade_point = 9.
    APPEND ls_subject TO lt_subjects.

    ls_subject-subject_name = 'Database Management Systems'.
    ls_subject-credits = 3.
    ls_subject-grade_point = 8.
    APPEND ls_subject TO lt_subjects.

    ls_subject-subject_name = 'Computer Networks'.
    ls_subject-credits = 3.
    ls_subject-grade_point = 9.
    APPEND ls_subject TO lt_subjects.

    ls_subject-subject_name = 'ABAP Cloud Programming'.
    ls_subject-credits = 4.
    ls_subject-grade_point = 10.
    APPEND ls_subject TO lt_subjects.

    ls_subject-subject_name = 'Web Development Lab'.
    ls_subject-credits = 2.
    ls_subject-grade_point = 9.
    APPEND ls_subject TO lt_subjects.

* Variables
    DATA: lv_total_credits TYPE i VALUE 0,
          lv_total_points  TYPE i VALUE 0,
          lv_cgpa          TYPE p DECIMALS 2.

    out->write( '--- IT Semester Course Roster ---' ).

* Loop and display
    LOOP AT lt_subjects INTO ls_subject.

      out->write(
      |Course: { ls_subject-subject_name } - Credits: { ls_subject-credits } - Grade Point: { ls_subject-grade_point }|
      ).

      lv_total_credits += ls_subject-credits.
      lv_total_points += ls_subject-credits * ls_subject-grade_point.

    ENDLOOP.

    out->write( '---------------------------------' ).

* Calculate CGPA
    IF lv_total_credits = 0.
      out->write( 'Error: Total credits cannot be zero.' ).
    ELSE.
      lv_cgpa = lv_total_points / lv_total_credits.
    ENDIF.

    out->write( |Total Attempted Credits: { lv_total_credits }| ).
    out->write( |Total Earned Points: { lv_total_points }| ).
    out->write( |Final CGPA: { lv_cgpa }| ).

  ENDMETHOD.
ENDCLASS.
