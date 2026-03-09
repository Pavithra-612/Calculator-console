CLASS zcit_insert_22ec086 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcit_insert_22ec086 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  DATA: stud_int_table TYPE TABLE OF zcit_std_22ec086,
          stud_struct_var TYPE zcit_std_22ec086.


    CLEAR stud_struct_var.
    stud_struct_var-client = sy-mandt.
    stud_struct_var-student_id = '10001'.
    stud_struct_var-subject_name = 'Data Structures'.
    stud_struct_var-credits = 4.
    stud_struct_var-grade_point = 9.
    APPEND stud_struct_var TO stud_int_table.


    CLEAR stud_struct_var.
    stud_struct_var-client = sy-mandt.
    stud_struct_var-student_id = '10001'.
    stud_struct_var-subject_name = 'Database Systems'.
    stud_struct_var-credits = 3.
    stud_struct_var-grade_point = 8.
    APPEND stud_struct_var TO stud_int_table.


    CLEAR stud_struct_var.
    stud_struct_var-client = sy-mandt.
    stud_struct_var-student_id = '10001'.
    stud_struct_var-subject_name = 'Computer Networks'.
    stud_struct_var-credits = 3.
    stud_struct_var-grade_point = 9.
    APPEND stud_struct_var TO stud_int_table.


    CLEAR stud_struct_var.
    stud_struct_var-client = sy-mandt.
    stud_struct_var-student_id = '10001'.
    stud_struct_var-subject_name = 'ABAP Cloud'.
    stud_struct_var-credits = 4.
    stud_struct_var-grade_point = 10.
    APPEND stud_struct_var TO stud_int_table.


    CLEAR stud_struct_var.
    stud_struct_var-client = sy-mandt.
    stud_struct_var-student_id = '10001'.
    stud_struct_var-subject_name = 'Web Development Lab'.
    stud_struct_var-credits = 2.
    stud_struct_var-grade_point = 9.
    APPEND stud_struct_var TO stud_int_table.


    INSERT zcit_std_22ec086 FROM TABLE @stud_int_table.

    out->write( 'Sample student data inserted successfully.' ).
  ENDMETHOD.
ENDCLASS.
