CLASS zcl_state_of_tic_tac_toe DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES player_type TYPE c LENGTH 1.
    "! E.g., ( ( `XOO` ) ( ` X ` ) ( `  X` ) )
    TYPES board_type TYPE TABLE OF string INITIAL SIZE 3.

    CONSTANTS: BEGIN OF player_enum,
                 one TYPE player_type VALUE 'X',
                 two TYPE player_type VALUE 'O',
               END OF player_enum.

    CONSTANTS: BEGIN OF state_enum,
                 ongoing_game TYPE string VALUE `Ongoing game`,
                 draw         TYPE string VALUE `Draw`,
                 win          TYPE string VALUE `Win`,
               END OF state_enum.

    "! @parameter state | Possible values are enumerated in state_enum
    "! @raising cx_parameter_invalid | Board is invalid
    METHODS get_state
      IMPORTING board        TYPE board_type
      RETURNING VALUE(state) TYPE string
      RAISING   cx_parameter_invalid.

  PROTECTED SECTION.
   PRIVATE SECTION.
    DATA : nb_one  TYPE i,
           nb_two  TYPE i,
           line1   TYPE string,
           line2   TYPE string,
           line3   TYPE string.
ENDCLASS.



CLASS zcl_state_of_tic_tac_toe IMPLEMENTATION.

    METHOD get_state.
    LOOP AT board ASSIGNING FIELD-SYMBOL(<line>).
      FIND ALL OCCURRENCES OF player_enum-one IN <line> MATCH COUNT DATA(nb_one_line).
      FIND ALL OCCURRENCES OF player_enum-two IN <line> MATCH COUNT DATA(nb_two_line).
      nb_one += nb_one_line.
      nb_two += nb_two_line.  
      IF nb_one_line EQ 3 OR nb_two_line EQ 3.
        IF state = state_enum-win.
          RAISE EXCEPTION TYPE cx_parameter_invalid.
        ELSE.
          state = state_enum-win.
        ENDIF.
      ENDIF.
    ENDLOOP.
    line1 = board[ 1 ].
    line2 = board[ 2 ].
    line3 = board[ 3 ].
    
    IF ( ( line1(1)   = line2(1)   AND line1(1)   = line3(1)   AND line1(1)   IS NOT INITIAL )
      OR ( line1+1(1) = line2+1(1) AND line1+1(1) = line3+1(1) AND line1+1(1) IS NOT INITIAL )
      OR ( line1+2(1) = line2+2(1) AND line1+2(1) = line3+2(1) AND line1+2(1) IS NOT INITIAL )
      OR ( line1(1)   = line2+1(1) AND line2+1(1) = line3+2(1) AND line2+1(1) IS NOT INITIAL AND line2+1(1) IS NOT INITIAL )
      OR ( line1+2(1) = line2+1(1) AND line2+1(1) = line3(1)   AND line2+1(1) IS NOT INITIAL AND line2+1(1) IS NOT INITIAL ) )
      AND ( nb_one > 2 OR nb_two > 2 ).
          state = state_enum-win.
    ENDIF.
    IF state IS INITIAL.
      IF nb_one < nb_two OR ( nb_one - nb_two ) > 1.
        RAISE EXCEPTION TYPE cx_parameter_invalid.
      ENDIF.
    
      IF nb_one = 5 AND nb_two = 4.
        state = state_enum-draw.
      ELSE.
        state = state_enum-ongoing_game.
      ENDIF.
    ENDIF.
  ENDMETHOD.


ENDCLASS.
