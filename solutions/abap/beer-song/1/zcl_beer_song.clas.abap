CLASS zcl_beer_song DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS recite
      IMPORTING
        !initial_bottles_count TYPE i
        !take_down_count       TYPE i
      RETURNING
        VALUE(result)          TYPE string_table.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_beer_song IMPLEMENTATION.

 METHOD recite.
    DATA lt_song TYPE string_table.
    DATA lwa_song TYPE string.
    IF take_down_count = 0.
    ELSEIF take_down_count = 1.
      IF initial_bottles_count < take_down_count.
        APPEND `No more bottles of beer on the wall, no more bottles of beer.` TO lt_song.
        APPEND `Go to the store and buy some more, 99 bottles of beer on the wall.` TO lt_song.
      ELSE.
        IF initial_bottles_count = 1.
          APPEND |{ initial_bottles_count } bottle of beer on the wall, { initial_bottles_count } bottle of beer.| TO lt_song.
        ELSE.
          APPEND |{ initial_bottles_count } bottles of beer on the wall, { initial_bottles_count } bottles of beer.| TO lt_song.
        ENDIF.
        IF initial_bottles_count = 1.
          APPEND `Take it down and pass it around, no more bottles of beer on the wall.` TO lt_song.
        ELSEIF initial_bottles_count = 2.
          APPEND |Take one down and pass it around, { initial_bottles_count - 1
                                                             } bottle of beer on the wall.| TO lt_song.
        ELSE.
          APPEND |Take one down and pass it around, { initial_bottles_count - 1
                                                             } bottles of beer on the wall.| TO lt_song.
        ENDIF.
      ENDIF.
      APPEND LINES OF lt_song TO result.
    ELSE.
      IF initial_bottles_count = 1.
        APPEND |{ initial_bottles_count } bottle of beer on the wall, { initial_bottles_count } bottle of beer.| TO lt_song.
      ELSE.
        APPEND |{ initial_bottles_count } bottles of beer on the wall, { initial_bottles_count } bottles of beer.| TO lt_song.
      ENDIF.
      IF initial_bottles_count = 1.
        APPEND `Take it down and pass it around, no more bottles of beer on the wall.` TO lt_song.
      ELSEIF initial_bottles_count = 2.
        APPEND |Take one down and pass it around, { initial_bottles_count - 1
                                                           } bottle of beer on the wall.| TO lt_song.
      ELSE.
        APPEND |Take one down and pass it around, { initial_bottles_count - 1
                                                           } bottles of beer on the wall.| TO lt_song.
      ENDIF.
      APPEND || TO lt_song.
      APPEND LINES OF recite(
               initial_bottles_count = initial_bottles_count - 1
               take_down_count       = take_down_count - 1
             ) TO lt_song.
      APPEND LINES OF lt_song TO result.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
