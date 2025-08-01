CLASS zcl_isogram DEFINITION PUBLIC.

  PUBLIC SECTION.
    METHODS is_isogram
      IMPORTING
        VALUE(phrase)        TYPE string
      RETURNING
        VALUE(result) TYPE abap_bool.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_isogram IMPLEMENTATION.

  METHOD is_isogram.
    
    DATA: lv_index  TYPE i,
          lv_phrase TYPE string,
          lv_char   TYPE c.

    result = abap_false.
    lv_phrase = to_lower( phrase ).
    lv_index  = strlen( lv_phrase ). 
    WHILE lv_index > 1 . "decrement lv_index by 1 until it reaches 1"
      lv_phrase = lv_phrase(lv_index). "substring of lv_phrase starting from lv_index to low end"
      lv_index  = lv_index - 1.
      lv_char   = phrase+lv_index(1). "lv_char is assigned the character at position lv_index in the original phrase

      IF     find( val = lv_phrase sub = lv_char ) <> lv_index  "checks if the current lv_char is found in lv_phrase at any index other than lv_index
           AND lv_char <> '-'. " excludes this character.
        RETURN. "abap_false = not an isogram
      ENDIF.
    ENDWHILE.

    result = abap_true. " = isogram
  ENDMETHOD.

ENDCLASS.
