CLASS zcl_itab_aggregation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES group TYPE c LENGTH 1.
    TYPES: BEGIN OF initial_numbers_type,
             group  TYPE group,
             number TYPE i,
           END OF initial_numbers_type,
           initial_numbers TYPE STANDARD TABLE OF initial_numbers_type WITH EMPTY KEY.

    TYPES: BEGIN OF aggregated_data_type,
             group   TYPE group,
             count   TYPE i,
             sum     TYPE i,
             min     TYPE i,
             max     TYPE i,
             average TYPE f,
           END OF aggregated_data_type,
           aggregated_data TYPE STANDARD TABLE OF aggregated_data_type WITH EMPTY KEY.

    METHODS perform_aggregation
      IMPORTING
        initial_numbers        TYPE initial_numbers
      RETURNING
        VALUE(aggregated_data) TYPE aggregated_data.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_itab_aggregation IMPLEMENTATION.
 
    METHOD perform_aggregation.

     DATA: lt_initial_numbers TYPE STANDARD TABLE OF initial_numbers_type,
          lt_aggregated      TYPE aggregated_data,
          wa_initial_numbers TYPE initial_numbers_type,
          wa_aggregated      TYPE aggregated_data_type.

    lt_initial_numbers = initial_numbers.

    SORT lt_initial_numbers BY group.

    DATA: current_group TYPE group,
          count         TYPE i VALUE 0,
          sum           TYPE i VALUE 0,
          min           TYPE i VALUE 999999999999999999999,
          max           TYPE i VALUE -99999999999999999999.

    CLEAR: current_group.

    LOOP AT lt_initial_numbers INTO wa_initial_numbers.

      IF current_group IS INITIAL.
        current_group = wa_initial_numbers-group.
      ELSEIF wa_initial_numbers-group <> current_group.
        wa_aggregated-group   = current_group.
        wa_aggregated-count   = count.
        wa_aggregated-sum     = sum.
        wa_aggregated-min     = min.
        wa_aggregated-max     = max.
        wa_aggregated-average = sum / count.

        APPEND wa_aggregated TO lt_aggregated.

        CLEAR: count, sum.
        min = 999999999999999999999.
        max = -999999999999999999999.

        current_group = wa_initial_numbers-group.
      ENDIF.

      count = count + 1.
      sum = sum + wa_initial_numbers-number.
      min = COND #( WHEN wa_initial_numbers-number < min THEN wa_initial_numbers-number ELSE min ).
      max = COND #( WHEN wa_initial_numbers-number > max THEN wa_initial_numbers-number ELSE max ).
    ENDLOOP.

    IF current_group IS NOT INITIAL.
      wa_aggregated-group   = current_group.
      wa_aggregated-count   = count.
      wa_aggregated-sum     = sum.
      wa_aggregated-min     = min.
      wa_aggregated-max     = max.
      wa_aggregated-average = sum / count.

      APPEND wa_aggregated TO lt_aggregated.
    ENDIF.

    aggregated_data = lt_aggregated.

    ENDMETHOD.

ENDCLASS.
