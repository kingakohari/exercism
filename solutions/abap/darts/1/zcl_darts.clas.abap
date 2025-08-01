CLASS zcl_darts DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS score
      IMPORTING
        x             TYPE f
        y             TYPE f
      RETURNING
        VALUE(result) TYPE i.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_darts IMPLEMENTATION.
 METHOD score.
    
    data(radius) = sqrt( ( x * x ) + ( y * y ) ).
    if radius <= 1.
      result = 10.
    elseif radius <= 5.
      result = 5.
    elseif radius <= 10.
      result = 1.
    endif.
  ENDMETHOD.


ENDCLASS.
