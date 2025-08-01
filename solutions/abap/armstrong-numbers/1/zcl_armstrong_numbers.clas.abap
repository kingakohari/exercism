CLASS zcl_armstrong_numbers DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS is_armstrong_number IMPORTING num           TYPE i
                                RETURNING VALUE(result) TYPE abap_bool.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_armstrong_numbers IMPLEMENTATION.
    METHOD is_armstrong_number.
    
    DATA numbers TYPE string.
    DATA sum TYPE i.
    DATA n TYPE i.
    " wrong input
    result = abap_false.
    IF num < 0.
      RETURN.
    ENDIF.
    " always false between 10 and 152
    IF num > 10 AND num < 153.
      RETURN.
    ENDIF.
    " simple case ** 1: < 10 is always true
    IF num < 10.
      result = abap_true.
      RETURN.
    ENDIF.
    " normal case
    numbers = |{ num }|. "stringified integer
    DATA(len) = strlen( numbers ).
    n = 0.
    DO len TIMES.
      sum = sum + ( numbers+n(1) ** len ).
      n = n + 1.
    ENDDO.
    IF sum = num.
      result = abap_true.
    ENDIF.
  ENDMETHOD.

ENDCLASS.

