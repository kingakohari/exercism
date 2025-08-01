CLASS zcl_etl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES:
      BEGIN OF ty_legacy_data,
        number TYPE i,
        string TYPE string,
      END OF ty_legacy_data,
      BEGIN OF ty_new_data,
        letter TYPE c LENGTH 1,
        number TYPE i,
      END OF ty_new_data,
      tty_legacy_data TYPE SORTED TABLE OF ty_legacy_data WITH UNIQUE KEY number,
      tty_new_data    TYPE SORTED TABLE OF ty_new_data WITH UNIQUE KEY letter.

    METHODS transform IMPORTING legacy_data     TYPE tty_legacy_data
                      RETURNING VALUE(new_data) TYPE tty_new_data.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_etl IMPLEMENTATION.
    METHOD transform.
    LOOP AT legacy_data REFERENCE INTO DATA(rdata).
      DO strlen( rdata->string ) TIMES.
        DATA(i) = sy-index - 1.
        DATA(c) = rdata->string+i(1).
        IF c CN sy-abcde.
          CONTINUE.
        ENDIF.
        " ABAP automatically manages at which index entries need to be inserted
        INSERT
          VALUE #(
            letter = to_lower( c )
            number = rdata->number )
          INTO TABLE new_data.
      ENDDO.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
