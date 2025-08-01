CLASS zcl_high_scores DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES integertab TYPE STANDARD TABLE OF i WITH EMPTY KEY.
    METHODS constructor
      IMPORTING
        scores TYPE integertab.

    METHODS list_scores
      RETURNING
        VALUE(result) TYPE integertab.

    METHODS latest
      RETURNING
        VALUE(result) TYPE i.

    METHODS personalbest
      RETURNING
        VALUE(result) TYPE i.

    METHODS personaltopthree
      RETURNING
        VALUE(result) TYPE integertab.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA scores_list TYPE integertab.

ENDCLASS.


CLASS zcl_high_scores IMPLEMENTATION.

  METHOD constructor.
    me->scores_list = scores.
  ENDMETHOD.

  METHOD list_scores.
    result = me->scores_list.
  ENDMETHOD.

  METHOD latest.
    result = me->scores_list[ lines( me->scores_list ) ].
  ENDMETHOD.

  METHOD personalbest.
   SORT me->scores_list DESCENDING.
    result = me->scores_list[ 1 ].
  ENDMETHOD.

METHOD personaltopthree.

  DATA(counter) = 0.

 SORT me->scores_list DESCENDING.
  LOOP AT me->scores_list INTO DATA(current_score).
    counter = counter + 1.
    IF counter <= 3.
      INSERT current_score INTO TABLE result.
    ELSE.
      EXIT.
    ENDIF.
  ENDLOOP.
   
ENDMETHOD.

ENDCLASS.
