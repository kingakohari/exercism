CLASS zcl_nth_prime DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS prime
      IMPORTING
        input         TYPE i
      RETURNING
        VALUE(result) TYPE i
      RAISING
        cx_parameter_invalid.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_nth_prime IMPLEMENTATION.
  METHOD prime.

    DATA: primes TYPE TABLE OF i,
          is_prime TYPE abap_bool,
          i TYPE i,
          count TYPE i.

      IF input < 1.
      RAISE EXCEPTION TYPE cx_parameter_invalid.
      ENDIF.

    count = 0.
    i = 2.

    WHILE count < input.
      is_prime = abap_true.

      LOOP AT primes ASSIGNING FIELD-SYMBOL(<prime>).
        IF i MOD <prime> = 0.
          is_prime = abap_false.
          EXIT.
        ENDIF.
      ENDLOOP.

      IF is_prime = abap_true.
        APPEND i TO primes.
        count = count + 1.
      ENDIF.

      i = i + 1.
    ENDWHILE.

    result = primes[ input ].

  ENDMETHOD.


ENDCLASS.
