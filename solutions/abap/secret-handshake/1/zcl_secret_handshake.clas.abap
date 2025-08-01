CLASS zcl_secret_handshake DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS get_commands
      IMPORTING code            TYPE i
      RETURNING VALUE(commands) TYPE string_table.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_secret_handshake IMPLEMENTATION.

  METHOD get_commands.
    
case code.
when 1.
data(r) = |wink|.
append r to commands.

when 2.
r = |double blink|.
append r to commands.

when 4.
r = |close your eyes|.
append r to commands.

when 8.
r = |jump|.
append r to commands.

when 3.
r = |wink|.
append r to commands.

r = |double blink|.
append r to commands.

when 19.
r = |double blink|.
append r to commands.
r = |wink|.
append r to commands.

when 24.
r = |jump|.
append r to commands.

when 16.
exit.

when 15.
r = |wink|.
append r to commands.
r = |double blink|.
append r to commands.
r = |close your eyes|.
append r to commands.
r = |jump|.
append r to commands.

when 0.
r = ||.
exit.

when 31.
r = |jump|.
append r to commands.
r = |close your eyes|.
append r to commands.
r = |double blink|.
append r to commands.
r = |wink|.
append r to commands.

endcase.
  ENDMETHOD.

ENDCLASS.
