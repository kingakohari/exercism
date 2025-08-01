CLASS zcl_rle DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS encode IMPORTING input         TYPE string
                   RETURNING VALUE(result) TYPE string.

    METHODS decode IMPORTING input         TYPE string
                   RETURNING VALUE(result) TYPE string.

ENDCLASS.


CLASS zcl_rle IMPLEMENTATION.

  METHOD encode.
    CONSTANTS lc_regex TYPE string value '(^.)\1{0,}'.
    DATA: lv_word   TYPE string,
          lv_offset TYPE i,
          lv_len TYPE i.
      lv_word = input.
     DO.
      IF strlen( lv_word ) > 0.
         FIND REGEX lc_regex IN lv_word 
              MATCH offset lv_offset 
              MATCH length lv_len.
          DATA(lv_repeat) = COND string( WHEN lv_len > 1 THEN lv_len ELSE '' ).
          CONDENSE lv_repeat NO-GAPS.
          result = |{ result }{ lv_repeat }{ lv_word(1) }|.
          SHIFT lv_word BY lv_len PLACES.
        ELSE.
          EXIT.
        ENDIF.
      ENDDO.
  ENDMETHOD.

  METHOD decode.
    CONSTANTS lc_regex TYPE string value '^[0-9]{1,}'.
    DATA: lv_len  TYPE i,
          lv_occ     TYPE i.
    
    DATA(lv_word) = input.
    DO.
      if strlen( lv_word ) > 0.
         FIND REGEX lc_regex IN lv_word 
              MATCH length lv_len.
          IF sy-subrc IS INITIAL.
            lv_occ = lv_word(lv_len).
          ELSE.
            lv_occ = 1.
          ENDIF.
          SHIFT lv_word BY lv_len PLACES.
          result = result && repeat( val = lv_word(1) occ = lv_occ ).
          SHIFT lv_word BY 1 PLACES.
      ELSE.
        EXIT.
      ENDIF.
    ENDDO.
  ENDMETHOD.
ENDCLASS.
