CLASS zcit_console_22ec086 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcit_console_22ec086 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: stud_int_table TYPE TABLE OF zcit_std_22ec086,
          stud_struct_var  TYPE zcit_std_22ec086.


    SELECT *
      FROM zcit_std_22ec086
      INTO CORRESPONDING FIELDS OF TABLE @stud_int_table.

    out->write( '----- Student Grade Report -----' ).

    LOOP AT stud_int_table INTO stud_struct_var.

      out->write(
      |Student ID : { stud_struct_var-student_id } | &&
      |Subject : { stud_struct_var-subject_name } | &&
      |Credits : { stud_struct_var-credits } | &&
      |Grade : { stud_struct_var-grade_point }|
      ).

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
