CLASS zcl_hamming DEFINITION PUBLIC.
  PUBLIC SECTION.
    METHODS hamming_distance
      IMPORTING
        first_strand  TYPE string
        second_strand TYPE string
      RETURNING
        VALUE(result) TYPE i
      RAISING
        cx_parameter_invalid.
ENDCLASS.

CLASS zcl_hamming IMPLEMENTATION.

 METHOD hamming_distance.
    DATA: length TYPE i,
          distance TYPE i.


    length = strlen( first_strand ).
    distance = 0.

   IF length <> strlen( second_strand ).
      RAISE EXCEPTION TYPE cx_parameter_invalid.
    ENDIF.

    DO length TIMES.            
      IF first_strand+distance(1) <> second_strand+distance(1).
        result = result + 1.
      ENDIF.
      distance = distance + 1.
    ENDDO.
  

  ENDMETHOD.


ENDCLASS.
