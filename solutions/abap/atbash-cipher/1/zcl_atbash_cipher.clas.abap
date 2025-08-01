CLASS zcl_atbash_cipher DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS decode
      IMPORTING
        cipher_text TYPE string
      RETURNING
        VALUE(plain_text)  TYPE string .
    METHODS encode
      IMPORTING
        plain_text        TYPE string
      RETURNING
        VALUE(cipher_text) TYPE string .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_atbash_cipher IMPLEMENTATION.
  METHOD decode.
    plain_text = me->encode( cipher_text ).
    CONDENSE plain_text NO-GAPS.
  ENDMETHOD.
  METHOD encode.
    CONSTANTS: c_alphabet  TYPE c LENGTH 26 VALUE 'abcdefghijklmnopqrstuvwxyz'.
    DATA:
      lt_words               TYPE STANDARD TABLE OF string,
      lv_raw                 TYPE string,
      lv_iterations          TYPE i,
      lv_offset              TYPE i,
      lv_alpha_offset        TYPE i,
      lv_char_index          TYPE i,
      lv_char_cipher_index   TYPE i,
      lv_chunk               TYPE c LENGTH 5,
      lv_cipher_chunk        TYPE string,
      lv_char                TYPE c LENGTH 1.
    lv_raw = plain_text.
    REPLACE ALL OCCURRENCES OF : 
      '.' IN lv_raw WITH '',
      ',' IN lv_raw WITH '',
      ';' IN lv_raw WITH '',
      ':' IN lv_raw WITH '',
      '!' IN lv_raw WITH '',
      '?' IN lv_raw WITH ''.
    CONDENSE lv_raw NO-GAPS.
    WRITE : / lv_raw.
    lv_iterations = strlen( lv_raw ) / 5 + 1.
    WHILE lv_raw IS NOT INITIAL.
      CLEAR:
        lv_char_index,
        lv_char_cipher_index,
        lv_cipher_chunk.
      IF strlen( lv_raw ) >= 5.
        lv_chunk = lv_raw+0(5).
        lv_raw   = lv_raw+5.
      ELSE.
        lv_chunk = lv_raw.
        lv_raw = ''.
      ENDIF.
      DO strlen( lv_chunk ) TIMES.
        lv_offset = sy-index - 1.
        lv_char = lv_chunk+lv_offset(1).
        TRANSLATE lv_char TO LOWER CASE.
        lv_char_index = -1.
        DO 26 TIMES.
          lv_alpha_offset = sy-index - 1.
          IF lv_char = c_alphabet+lv_alpha_offset(1).
            lv_char_index = lv_alpha_offset.
            EXIT.
          ENDIF.
        ENDDO.
        
        IF lv_char_index < 0.  " special character are just forwarded
          lv_cipher_chunk = lv_cipher_chunk &&  lv_char.
        ELSE.
          lv_char_cipher_index = 25 - lv_char_index.        
          lv_cipher_chunk = lv_cipher_chunk && c_alphabet+lv_char_cipher_index(1).
        ENDIF.
      ENDDO.
      TRANSLATE lv_cipher_chunk TO LOWER CASE.
      cipher_text = cipher_text && lv_cipher_chunk && ` `.
    ENDWHILE.
    DATA: lv_last_character  TYPE c LENGTH 1.
    lv_char_index     = strlen( cipher_text ) - 1.
    IF lv_char_index > 0.
      lv_last_character = cipher_text+lv_char_index(1).
      IF lv_last_character EQ ' '.
        cipher_text = cipher_text(lv_char_index).
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
