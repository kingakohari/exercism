CLASS zcl_kindergarten_garden DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS plants
      IMPORTING
        diagram        TYPE string
        student        TYPE string
      RETURNING
        VALUE(results) TYPE string_table.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA students TYPE string_table.

ENDCLASS.


CLASS zcl_kindergarten_garden IMPLEMENTATION.


  METHOD plants.
        DATA(number) = FIND( val = sy-abcde  sub = to_upper( student+0(1) )  ).
    SPLIT diagram AT `\n` INTO TABLE DATA(t_plants).
    LOOP AT t_plants REFERENCE INTO DATA(ptr).
     
      ptr->* = to_upper( ptr->* ).
      DO 2 TIMES. 
        DATA(plant) = substring( val = ptr->*  off = number * 2 + sy-index - 1  len = 1 ).
        DATA(plant_name) = SWITCH #(  plant 
                                      WHEN `C` THEN `clover`                             
                                      WHEN `G` THEN `grass` 
                                      WHEN `R` THEN `radishes` 
                                      WHEN `V` THEN `violets` ).  
        INSERT plant_name INTO TABLE results.
      ENDDO.
    ENDLOOP.
  ENDMETHOD.


ENDCLASS.
