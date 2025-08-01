CLASS zcl_phone_number DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS clean
      IMPORTING
        !number       TYPE string
      RETURNING
        VALUE(result) TYPE string
      RAISING
        cx_parameter_invalid.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_phone_number IMPLEMENTATION.


  METHOD clean.
    REPLACE ALL OCCURRENCES OF '(' IN number WITH space.
    REPLACE ALL OCCURRENCES OF ')' IN number WITH space.
    REPLACE ALL OCCURRENCES OF '-' IN number WITH space.
    REPLACE ALL OCCURRENCES OF '.' IN number WITH space.
    REPLACE ALL OCCURRENCES OF '+' IN number WITH space.
    
    CONDENSE number NO-GAPS.
    
    DATA(length) = strlen( number ).
    
    IF length <= 9 OR length > 11.
      RAISE EXCEPTION TYPE cx_parameter_invalid.
    ENDIF.

    IF length = 11 AND number(1) <> '1'.
      RAISE EXCEPTION TYPE cx_parameter_invalid.
    ENDIF.

    IF length = 11 AND number(1) = '1'.
      length = length - 1.
      number = number+1(length).
    ENDIF.
    
    IF number CO '0123456789'.
    
      IF length = 10.
        DATA(area_code) = number(3).
        DATA(exchange_code) = number+3(length).
      ELSEIF length = 11.
        area_code = number+1(3).
        exchange_code = number+4(length).
      ENDIF.
    
      IF area_code(1) CO '01'.
        RAISE EXCEPTION TYPE cx_parameter_invalid.
      ENDIF.
      IF exchange_code(1) CO '01'.
        RAISE EXCEPTION TYPE cx_parameter_invalid.
      ENDIF.
    ELSE.
      RAISE EXCEPTION TYPE cx_parameter_invalid.
    ENDIF.
    
    result = number.
  ENDMETHOD.
ENDCLASS.
