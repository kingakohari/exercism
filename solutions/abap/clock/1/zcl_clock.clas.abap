CLASS zcl_clock DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        !hours   TYPE i
        !minutes TYPE i DEFAULT 0.
    METHODS get
      RETURNING
        VALUE(result) TYPE string.
    METHODS add
      IMPORTING
        !minutes TYPE i.
    METHODS sub
      IMPORTING
        !minutes TYPE i.

       PRIVATE SECTION.
    DATA mytime TYPE t.
ENDCLASS.

CLASS zcl_clock IMPLEMENTATION.

  METHOD constructor.
    " mytime is number of seconds
    mytime = hours * 60 * 60 + minutes * 60.
  ENDMETHOD.

  METHOD get.
    " hh:mm:ss
    result = |{ mytime TIME = ISO }|.
    " return only hh:mm
    result = result(5).
  ENDMETHOD.

   METHOD add.
    mytime = mytime + minutes * 60.
  ENDMETHOD.

  METHOD sub.
    mytime = mytime - minutes * 60.
  ENDMETHOD.

ENDCLASS.