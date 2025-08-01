CLASS zcl_book_store DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    "! ID of book to buy from 1 to 5
    TYPES book_id TYPE i.

    TYPES basket_type TYPE SORTED TABLE OF book_id
      WITH NON-UNIQUE KEY table_line.

    TYPES total TYPE p LENGTH 3 DECIMALS 2.

    "! @parameter basket | E.g., buying two copies of the first book and one copy of the second book
    "!                     is equivalent to ( ( 1 ) ( 1 ) ( 2 ) )
    METHODS calculate_total
      IMPORTING basket       TYPE basket_type
      RETURNING VALUE(total) TYPE total.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_book_store IMPLEMENTATION.


 METHOD calculate_total.
    TYPES:
      BEGIN OF aggregated_basket_type,
        basket      TYPE string,
        basket_size TYPE i,
      END OF aggregated_basket_type,
      aggregated_baskets_type TYPE STANDARD TABLE OF aggregated_basket_type.
    DATA aggregated_baskets TYPE aggregated_baskets_type.
    FIELD-SYMBOLS <aggregated_basket> TYPE aggregated_basket_type.

*agregate books
    DATA last_book TYPE book_id.
    LOOP AT basket ASSIGNING FIELD-SYMBOL(<book>).
      IF last_book <> <book>.
        INSERT VALUE #( basket = <book> basket_size = 1 ) INTO TABLE  aggregated_baskets ASSIGNING <aggregated_basket>.
        CONDENSE <aggregated_basket>-basket NO-GAPS.
      ELSE.
        <aggregated_basket>-basket =  <aggregated_basket>-basket && <book>.
        <aggregated_basket>-basket_size = <aggregated_basket>-basket_size + 1.
      ENDIF.
      last_book = <book>.
    ENDLOOP.
    SORT aggregated_baskets BY basket_size DESCENDING.
    DATA aggregated_baskets_for_sale TYPE aggregated_baskets_type.
    DATA total_for_now TYPE total.
    CONSTANTS book_price TYPE i VALUE 8.
    DATA(aggregated_basket_copy) = aggregated_baskets.
    DATA(max_group_size) = 5.
    DATA aggregated_basket TYPE aggregated_basket_type.
    DATA(index) = 0.
    DATA(number_of_unique_books) = lines( aggregated_baskets ).
    total = '999.99'.

    DO 5 TIMES.
      REFRESH aggregated_baskets_for_sale.
      aggregated_basket_copy = aggregated_baskets.
      WHILE aggregated_basket_copy IS NOT INITIAL.
        LOOP AT aggregated_basket_copy ASSIGNING <aggregated_basket>.
          aggregated_basket-basket = aggregated_basket-basket && <aggregated_basket>-basket(1).
          SHIFT <aggregated_basket>-basket BY 1 PLACES.
          <aggregated_basket>-basket_size = <aggregated_basket>-basket_size - 1.
          aggregated_basket-basket_size = aggregated_basket-basket_size + 1.
          IF <aggregated_basket>-basket_size = 0.
            DELETE TABLE aggregated_basket_copy FROM <aggregated_basket>.
          ENDIF.
          IF aggregated_basket-basket_size >= max_group_size.
            EXIT.
          ENDIF.
        ENDLOOP.
        APPEND aggregated_basket TO aggregated_baskets_for_sale.
        CLEAR aggregated_basket.
        SORT aggregated_basket_copy BY basket_size DESCENDING..
      ENDWHILE.

*      calculate total
      CLEAR total_for_now.
      LOOP AT aggregated_baskets_for_sale ASSIGNING <aggregated_basket>.
        total_for_now = total_for_now + book_price * <aggregated_basket>-basket_size *
        SWITCH total( <aggregated_basket>-basket_size
        WHEN  2 THEN  '0.95 '
        WHEN  3 THEN  '0.90'
        WHEN  4 THEN  '0.80'
        WHEN  5 THEN  '0.75'
        ELSE 1
        ).
      ENDLOOP.
      max_group_size = max_group_size - 1.
      IF total_for_now < total.
        total = total_for_now.
      ENDIF.
    ENDDO.
  ENDMETHOD.

ENDCLASS.
