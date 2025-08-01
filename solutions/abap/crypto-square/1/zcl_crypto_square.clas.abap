CLASS zcl_crypto_square DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS encode IMPORTING plain_text         TYPE string
                   RETURNING VALUE(crypto_text) TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_crypto_square IMPLEMENTATION.
  METHOD encode.
        DATA(text) = to_lower( replace( val = plain_text regex = '\W' with = || occ = 0 ) ).
    DATA(c) = 1.
    DATA(r) = 1.
    DATA(sum) = c * r.
    WHILE sum < strlen( text ).
      IF c = r.
        c = c + 1.
      ELSE.
        r = r + 1.
      ENDIF.
      sum = c * r.
    ENDWHILE.
    DATA(off) = 0.
    IF text IS NOT INITIAL.
      DO ( r * c ) TIMES.
        crypto_text = COND #( WHEN off < strlen( text ) THEN |{ crypto_text }{ text+off(1) }|
                              ELSE |{ crypto_text } | ).
        off = off + c.
        IF sy-index MOD r = 0 AND sy-index <> r * c.
          off = sy-index / r.
          crypto_text = |{ crypto_text } |.
        ENDIF.
      ENDDO.
    ENDIF.
  ENDMETHOD.
ENDCLASS.