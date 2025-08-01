CLASS zcl_raindrops DEFINITION PUBLIC.
  PUBLIC SECTION.
    METHODS raindrops
      IMPORTING
        input         TYPE i
      RETURNING
        VALUE(result) TYPE string.
ENDCLASS.

CLASS zcl_raindrops IMPLEMENTATION.

  METHOD raindrops.
if input mod 3 = 0 and input mod 5 = 0 and input mod 7 = 0.
  result  = 'PlingPlangPlong'.
elseif input mod 3 = 0 and input mod 5 = 0.
  result  = 'PlingPlang'.
elseif input mod 3 = 0 and input mod 7 = 0.
  result  = 'PlingPlong'.
elseif input mod 5 = 0 and input mod 7 = 0.
  result  = 'PlangPlong'.
 elseif input mod 3 = 0.
  result = 'Pling'.
  elseif input mod 5 = 0.
    result = 'Plang'.
    elseif input mod 7 = 0.
    result = 'Plong'.
    else. 
      result = input.
endif.

  ENDMETHOD.

ENDCLASS.
