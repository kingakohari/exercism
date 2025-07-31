CLASS zcl_rna_transcription DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS
      transcribe
        IMPORTING
          strand             TYPE string
        RETURNING
          VALUE(result)      TYPE string.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_rna_transcription IMPLEMENTATION.

  METHOD transcribe.
    DATA: lv_char TYPE c.
    DATA: lv_length TYPE i.

    lv_length = strlen( strand ).

    DO lv_length TIMES.
      lv_char = substring( val = strand off = sy-index - 1 len = 1 ).

      CASE lv_char.
        WHEN 'G'.
          result = result && 'C'.
        WHEN 'C'.
          result = result && 'G'.
        WHEN 'T'.
          result = result && 'A'.
        WHEN 'A'.
          result = result && 'U'.
      ENDCASE.
    ENDDO.
  ENDMETHOD.

ENDCLASS.
