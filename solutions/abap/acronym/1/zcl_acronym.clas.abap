CLASS zcl_acronym DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS parse IMPORTING phrase         TYPE string
                  RETURNING VALUE(acronym) TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_acronym IMPLEMENTATION.

    METHOD parse.
    DATA: lv_phrase_no_punct TYPE string,
          lv_words TYPE STANDARD TABLE OF string,
          lv_acronym TYPE string,
          lv_compound_word TYPE string.

    " Remove punctuation from the input string

    lv_phrase_no_punct = replace( val = phrase regex = '[^a-zA-Z\s\-]' with = '' ).
    REPLACE ALL OCCURRENCES OF '_' IN lv_phrase_no_punct WITH ' '.

    " Split the string into individual words
    SPLIT lv_phrase_no_punct AT space INTO TABLE lv_words.

        " Construct the acronym from the first letter of each word
    LOOP AT lv_words INTO DATA(lv_word).
      " Check if the word contains a hyphen
      IF lv_word CS '-'.
        " Split compound word connected by hyphen
        SPLIT lv_word AT '-' INTO TABLE DATA(lv_word_parts).

        " Process each part of the compound word separately
        LOOP AT lv_word_parts INTO DATA(lv_word_part).
          lv_acronym = lv_acronym && lv_word_part(1).
        ENDLOOP.
      ELSE.
        " Remove underscores
        lv_compound_word = replace( val = lv_word regex = '_' with = ' ' ).

        " Add the first letter of the compound word
        lv_acronym = lv_acronym && lv_compound_word(1).
      ENDIF.
    ENDLOOP.

    lv_acronym = to_upper( lv_acronym ).
    acronym = lv_acronym.
  ENDMETHOD.
ENDCLASS.







