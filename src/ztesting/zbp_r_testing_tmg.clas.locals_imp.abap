CLASS lhc_ZrTestingTmg DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR ZrTestingTmg RESULT result.

    METHODS ExcelUpload FOR MODIFY
      IMPORTING keys FOR ACTION ZrTestingTmg~ExcelUpload.

ENDCLASS.

CLASS lhc_ZrTestingTmg IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD ExcelUpload.


   TYPES : BEGIN OF ty_sheet_data,
            slno  TYPE STRING,
            name    TYPE STRING,
           END OF ty_sheet_data.

            DATA lv_file_content   TYPE xstring.
    DATA lt_sheet_data     TYPE STANDARD TABLE OF ty_sheet_data.
lv_file_content = VALUE #( keys[ 1 ]-%param-_streamproperties-StreamProperty OPTIONAL ).

    DATA(lo_document) = xco_cp_xlsx=>document->for_file_content( lv_file_content )->read_access( ).

    DATA(lo_worksheet) = lo_document->get_workbook( )->worksheet->at_position( 1 ).

     DATA(o_sel_pattern) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
      )->from_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'A' )  " Start reading from Column A
      )->to_column( xco_cp_xlsx=>coordinate->for_alphabetic_value( 'N' )   " End reading at Column N
      )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 2 )    " *** Start reading from ROW 2 to skip the header ***
      )->get_pattern( ).

lo_worksheet->select( o_sel_pattern
                                     )->row_stream(
                                     )->operation->write_to( REF #( lt_sheet_data )
                                     )->set_value_transformation(
                                         xco_cp_xlsx_read_access=>value_transformation->string_value
                                     )->execute( ).
*                                     lt_listing_create = CORRESPONDING #( lt_sheet_data ).



  ENDMETHOD.

ENDCLASS.
