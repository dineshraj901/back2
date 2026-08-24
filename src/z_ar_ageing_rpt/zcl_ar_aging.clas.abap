CLASS zcl_ar_aging DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  iNTERFACES if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_AR_AGING IMPLEMENTATION.


methOD if_sadl_exit_calc_element_read~calculate.

DATA : lt_sr_header TYPE TABLE OF Z_AgingDD_view,
           ls_sr_header TYPE Z_AgingDD_view.

    lt_sr_header = CORRESPONDING #( it_original_data ).

    SELECT * FROM Z_AgingDD_view
  FOR ALL ENTRIES IN  @lt_sr_header
  WHERE accountingdocument = @lt_sr_header-accountingdocument
  "AND companycode = @lt_sr_header-companycode
  "AND fiscalyear = @lt_sr_header-fiscalyear
 " AND accountingdocumentitem = @lt_sr_header-accountingdocumentitem
  INTO  TABLE @DATA(it_get).

    ct_calculated_data = CORRESPONDING #( lt_sr_header ).
  ENDMETHOD.


 METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    APPEND to_upper( 'AccountingDocument' ) TO et_requested_orig_elements.
    "APPEND to_upper( 'AccountingDocumentItem' ) TO et_requested_orig_elements.
   " APPEND to_upper( 'CompanyCode' ) TO et_requested_orig_elements.
    "APPEND to_upper( 'FiscalYear' ) TO et_requested_orig_elements.
  ENDMETHOD.
ENDCLASS.
