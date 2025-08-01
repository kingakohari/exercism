CLASS zcl_matrix DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES integertab TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS matrix_row
      IMPORTING
        string        TYPE string
        index         TYPE i
      RETURNING
        VALUE(result) TYPE integertab.
    METHODS matrix_column
      IMPORTING
        string        TYPE string
        index         TYPE i
      RETURNING
        VALUE(result) TYPE integertab.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_matrix IMPLEMENTATION.
  METHOD matrix_row.
    " add solution here
    TRY.
        SPLIT string AT '\n' INTO TABLE DATA(segments).
        DATA(l_line) =  segments[ index ] .
        SPLIT l_line AT space INTO TABLE DATA(result_c).
        result = CONV #( result_c ).
      CATCH cx_root INTO DATA(l_cx).
    ENDTRY.
  ENDMETHOD.
  METHOD matrix_column.
    " add solution here
    TRY.
        SPLIT string AT '\n' INTO TABLE DATA(segments).
        LOOP AT segments INTO DATA(l_line).
          SPLIT l_line AT space INTO TABLE DATA(result_c).
          APPEND conv #( result_c[ index ]  ) TO result.  "
        ENDLOOP.
      CATCH cx_root INTO DATA(l_cx).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
