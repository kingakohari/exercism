CLASS zcl_minesweeper DEFINITION PUBLIC.
  PUBLIC SECTION.
    TYPES:
      integertab TYPE STANDARD TABLE OF i WITH EMPTY KEY,
      charactertab TYPE STANDARD TABLE OF c WITH EMPTY KEY.
    METHODS annotate
        IMPORTING
          !input        TYPE string_table
        RETURNING
          VALUE(result) TYPE string_table.
  PRIVATE SECTION.
ENDCLASS.
CLASS zcl_minesweeper IMPLEMENTATION.
  METHOD annotate.
    CONSTANTS:
      ZERO     TYPE c VALUE '0',
      MINESYM  TYPE c VALUE '*',
      MINECODE TYPE i VALUE -9.
    DATA:
      lv_input_rows     TYPE i VALUE 0,
      lv_input_cols     TYPE i VALUE 0,
      wa_input_row      TYPE string,
      wa_result_row     TYPE string,
      lv_tbl_idx        TYPE i,
      lv_str_idx        TYPE i,
      lt_symbol_tbl     TYPE charactertab,
      lv_symbol_idx     TYPE i,
      lv_symbol_row_idx TYPE i,
      lv_symbol_col_idx TYPE i,
      lv_symbol_rows    TYPE i VALUE 0,
      lv_symbol_cols    TYPE i VALUE 0,
      lv_symbol_size    TYPE i VALUE 0,
      lt_score_tbl      TYPE integertab,
      lv_score_idx      TYPE i,
      lv_score_row_idx  TYPE i,
      lv_score_col_idx  TYPE i,
      lv_score_rows     TYPE i VALUE 0,
      lv_score_cols     TYPE i VALUE 0,
      lv_score_size     TYPE i VALUE 0.
    lv_input_rows = LINES( input ).
    " Reject empty table
    IF lv_input_rows LT 1.
      result = VALUE #( ). RETURN.
    ENDIF.
    " Determine column length (accept maximum as length)
    lv_tbl_idx = 1.
    WHILE lv_tbl_idx LE lv_input_rows.
      IF STRLEN( input[ lv_tbl_idx ] ) GT lv_input_cols.
        lv_input_cols = STRLEN( input[ lv_tbl_idx ] ).
      ENDIF.
      lv_tbl_idx = lv_tbl_idx + 1.
    ENDWHILE.
    " Build and initialize SYMBOL table by loading input
    "  table data into it
    lv_symbol_rows = lv_input_rows.
    lv_symbol_cols = lv_input_cols.
    lv_symbol_size = lv_symbol_rows * lv_symbol_cols.
    LOOP AT input INTO wa_input_row.
      lv_str_idx = 0.
      WHILE lv_str_idx LT lv_input_cols.
        APPEND wa_input_row+lv_str_idx(1) TO lt_symbol_tbl.
        lv_str_idx = lv_str_idx + 1.
      ENDWHILE.
    ENDLOOP.
    " Build and initialize SCORE table
    lv_score_rows = lv_input_rows + 2.
    lv_score_cols = lv_input_cols + 2.
    lv_score_size = lv_score_rows * lv_score_cols.
    DO lv_score_size TIMES.
      APPEND VALUE #( 0 ) TO lt_score_tbl.
    ENDDO.
    "
    " 2D <-> 1D offset calculations
    "
    "     k <- i,j : (i - 1) * rowlen + j
    " (i,j) <- k   : i = k div rowlen + 1, j = k mod rowlen
    "
    " Place MINECODE in lt_score_tbl corresponding to MINESYM
    "  in lt_symbol_tbl
    lv_score_row_idx = 2. lv_symbol_row_idx = 1.
    WHILE lv_symbol_row_idx LE lv_symbol_rows.
      lv_score_col_idx = 2. lv_symbol_col_idx = 1. 
      WHILE lv_symbol_col_idx LE lv_symbol_cols.
        " Compute offsets
        lv_score_idx =
          ( lv_score_row_idx - 1 )
          * lv_score_cols + lv_score_col_idx.
        lv_symbol_idx =
          ( lv_symbol_row_idx - 1 )
          * lv_symbol_cols + lv_symbol_col_idx.
        " Use MINECODE (a large negative integer) to mark mine
        "  locations in the score table
        IF lt_symbol_tbl[ lv_symbol_idx ] EQ MINESYM.
          lt_score_tbl[ lv_score_idx ] = MINECODE. 
        ENDIF.
        lv_score_col_idx = lv_score_col_idx + 1.
        lv_symbol_col_idx = lv_symbol_col_idx + 1.
      ENDWHILE.
      lv_score_row_idx = lv_score_row_idx + 1.
      lv_symbol_row_idx = lv_symbol_row_idx + 1.
    ENDWHILE.
    " Scan *ENTIRE* of lt_score_tbl selectively updating scores
    DATA(i) = -1. DATA(j) = -1. DATA(k) = -1.
    lv_score_row_idx = 1.
    WHILE lv_score_row_idx LE lv_score_rows.
      lv_score_col_idx = 1. 
      WHILE lv_score_col_idx LE lv_score_cols.
        " Compute offset
        lv_score_idx =
          ( lv_score_row_idx - 1 )
          * lv_score_cols + lv_score_col_idx.
        " Perform scores update if a mine location. There will be 
        "  8 updates for each mine
        IF lt_score_tbl[ lv_score_idx ] LT 0.
          i = lv_score_row_idx - 1.
          j = lv_score_col_idx - 1. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx - 1.
          j = lv_score_col_idx. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx - 1.
          j = lv_score_col_idx + 1. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx.
          j = lv_score_col_idx - 1. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx.
          j = lv_score_col_idx + 1. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx + 1.
          j = lv_score_col_idx - 1. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx + 1.
          j = lv_score_col_idx. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
          i = lv_score_row_idx + 1.
          j = lv_score_col_idx + 1. 
          k = ( i - 1 ) * lv_score_cols + j.
          lt_score_tbl[ k ] = lt_score_tbl[ k ] + 1.
        ENDIF.
        lv_score_col_idx = lv_score_col_idx + 1.
      ENDWHILE.
      lv_score_row_idx = lv_score_row_idx + 1.
    ENDWHILE.
    " Mirror scores in symbols matrix
    lv_score_row_idx = 2. lv_symbol_row_idx = 1.
    WHILE lv_symbol_row_idx LE lv_symbol_rows.
      lv_score_col_idx = 2. lv_symbol_col_idx = 1. 
      WHILE lv_symbol_col_idx LE lv_symbol_cols.
        " Compute offsets
        lv_score_idx =
          ( lv_score_row_idx - 1 )
          * lv_score_cols + lv_score_col_idx.
        lv_symbol_idx =
          ( lv_symbol_row_idx - 1 )
          * lv_symbol_cols + lv_symbol_col_idx.
        " Update all non-mine locations with the score
        IF lt_symbol_tbl[ lv_symbol_idx ] NE MINESYM.
          lt_symbol_tbl[ lv_symbol_idx ] =
            lt_score_tbl[ lv_score_idx ].
        ENDIF.
        lv_score_col_idx = lv_score_col_idx + 1.
        lv_symbol_col_idx = lv_symbol_col_idx + 1.
      ENDWHILE.
      lv_score_row_idx = lv_score_row_idx + 1.
      lv_symbol_row_idx = lv_symbol_row_idx + 1.
    ENDWHILE.
    " Copy symbol table into string table for return
    result = VALUE #( ).
    lv_symbol_row_idx = 1.
    WHILE lv_symbol_row_idx LE lv_symbol_rows.
      wa_result_row = ''.
      lv_symbol_col_idx = 1. 
      WHILE lv_symbol_col_idx LE lv_symbol_cols.
        lv_symbol_idx =
          ( lv_symbol_row_idx - 1 )
          * lv_symbol_cols + lv_symbol_col_idx.
        wa_result_row = 
          wa_result_row && lt_symbol_tbl[ lv_symbol_idx ].
        lv_symbol_col_idx = lv_symbol_col_idx + 1.
      ENDWHILE.
      " Replace zeroes with spaces here to ensure spaces preserved
      TRANSLATE wa_result_row USING `0 `.
      APPEND wa_result_row TO result.
      lv_symbol_row_idx = lv_symbol_row_idx + 1.
    ENDWHILE.
  ENDMETHOD.
ENDCLASS.
