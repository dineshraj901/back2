CLASS zcl_pra_form DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_sadl_exit_calc_element_read.
    CLASS-METHODS:
      get_pdf
        IMPORTING
                  Im_pra          TYPE zpratable-pra_ref_no

        RETURNING VALUE(rt_v_pdf) TYPE xstring
        RAISING
                  cx_fp_fdp_error
                  cx_fp_form_reader
                  cx_fp_ads_util.
    CLASS-DATA: mc_duplicate_call TYPE abap_boolean.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PRA_FORM IMPLEMENTATION.


  METHOD if_sadl_exit_calc_element_read~calculate.

    DATA:
      lt_pra TYPE STANDARD TABLE OF zc_pra_form INITIAL SIZE 0,
      ls_pra TYPE zc_pra_form.

    lt_pra = CORRESPONDING #( it_original_data ).

    LOOP AT lt_pra ASSIGNING FIELD-SYMBOL(<fs_s_header>).

      "Is attachment required
      IF line_exists( it_requested_calc_elements[ table_line = 'ATTACHMENT' ] ) AND
          mc_duplicate_call IS INITIAL.
        TRY.

            <fs_s_header>-Attachment = get_pdf( EXPORTING im_pra = <fs_s_header>-PraRefNo ).



          CATCH cx_fp_fdp_error cx_fp_form_reader cx_fp_ads_util INTO DATA(lx_data).
            DATA(lv_message) = lx_data->get_text( ).

            "handle exception
        ENDTRY.
      ENDIF.

      <fs_s_header>-filename = |{ <fs_s_header>-PraRefNo ALPHA = IN }_output.pdf|.
      <fs_s_header>-mimetype = 'application/pdf'.

    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_pra ).

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    APPEND to_upper( 'PraRefNo' ) TO et_requested_orig_elements.


  ENDMETHOD.


  METHOD get_pdf.
    mc_duplicate_call = abap_true.

    DATA(lo_fdp_api) = cl_fp_fdp_services=>get_instance(
      iv_max_depth          = 1
      iv_service_definition = 'ZSRV_PRA_FORM' ).

    DATA: lv_curr TYPE string.
    DATA: lv_preby_dt TYPE string.
    DATA: lv_paytrm   TYPE string.
    DATA: lv_invnodt  TYPE string.
    DATA: lv_suppcdnm TYPE string.
    DATA: lv_appname1 TYPE string.
    DATA: lv_appdt1   TYPE string.
    DATA: lv_appname2 TYPE string.
    DATA: lv_appdt2   TYPE string.
    DATA: lv_appname3 TYPE string.
    DATA: lv_appdt3   TYPE string.
    DATA: lv_appname4 TYPE string.
    DATA: lv_appdt4   TYPE string.
    DATA: lv_appname5 TYPE string.
    DATA: lv_appdt5   TYPE string.
    DATA: lv_appname6 TYPE string.
    DATA: lv_appdt6   TYPE string.
    DATA: lv_appdt    TYPE string.

    SELECT SINGLE * FROM zc_pra_form WHERE PraRefNo = @im_pra
           INTO @DATA(wa_data).

    SELECT SINGLE * FROM I_BusinessUserBasic WHERE  UserID = @wa_data-Creationby
          INTO @DATA(wa_user).

*    lv_invnodt  = |<SuppNameCode>{ wa_data-Nameofparty } - { wa_data-Suppliernumber }</SuppNameCode>|.
    lv_invnodt  = |<VenInv_Dt>{ wa_data-InvoiceRef } - { wa_data-InvoiceDt }</VenInv_Dt>|.
    lv_paytrm   = |<PayTerms>{ wa_data-Paymenttermsname } - { wa_data-PayDesc }</PayTerms>|.
    lv_curr     = |<CurrExhg>{ wa_data-Currency } / { wa_data-Exchangerate }</CurrExhg>|.
*    lv_preby_dt = |<PredBy_Dt>{ wa_data-Creationby } / { wa_data-Creationdt }</PredBy_Dt>|.
    lv_preby_dt = |<PredBy_Dt>{ wa_user-PersonFullName } / { wa_data-Creationdt }</PredBy_Dt>|.
    lv_suppcdnm = |<SuppNameCode>{ wa_data-Nameofparty } - { wa_data-Suppliernumber }</SuppNameCode>|.


    " To Fetch Approval List
    SELECT * FROM zpra_approval_i WHERE pra_ref_no = @im_pra AND status = 'X'
           INTO TABLE @DATA(it_app).

    LOOP AT it_app INTO DATA(wa_app).
      lv_appdt = wa_app-approved_on.
      IF sy-tabix = '1'.
        lv_appname1 = |<AppName1>{ wa_app-approvername }</AppName1>|.
        lv_appdt1   = |<AppName1Date>{ lv_appdt+6(2) }.{ lv_appdt+4(2) }.{ lv_appdt+0(4) }</AppName1Date>|.

      ELSEIF sy-tabix = '2'.
        lv_appname2 = |<AppName2>{ wa_app-approvername }</AppName2>|.
        lv_appdt2   = |<AppName2Date>{ lv_appdt+6(2) }.{ lv_appdt+4(2) }.{ lv_appdt+0(4) }</AppName2Date>|.

      ELSEIF sy-tabix = '3'.
        lv_appname3 = |<AppName3>{ wa_app-approvername }</AppName3>|.
        lv_appdt3   = |<AppName3Date>{ lv_appdt+6(2) }.{ lv_appdt+4(2) }.{ lv_appdt+0(4) }</AppName3Date>|.

      ELSEIF sy-tabix = '4'.
        lv_appname4 = |<AppName4>{ wa_app-approvername }</AppName4>|.
        lv_appdt4   = |<AppName4Date>{ lv_appdt+6(2) }.{ lv_appdt+4(2) }.{ lv_appdt+0(4) }</AppName4Date>|.

      ELSEIF sy-tabix = '5'.
        lv_appname5 = |<AppName5>{ wa_app-approvername }</AppName5>|.
        lv_appdt5   = |<AppName5Date>{ lv_appdt+6(2) }.{ lv_appdt+4(2) }.{ lv_appdt+0(4) }</AppName5Date>|.

      ELSEIF sy-tabix = '6'.
        lv_appname6 = |<AppName6>{ wa_app-approvername }</AppName6>|.
        lv_appdt6   = |<AppName6Date>{ lv_appdt+6(2) }.{ lv_appdt+4(2) }.{ lv_appdt+0(4) }</AppName6Date>|.

      ENDIF.
      CLEAR : lv_appdt, wa_app.
    ENDLOOP.

    DATA(lt_keys)    = lo_fdp_api->get_keys( ).

    lt_keys[ name = 'PRAREFNO' ]-value = im_pra.

    DATA(lv_data) = lo_fdp_api->read_to_xml_v2(
      it_select = lt_keys
    ).

    DATA(lv_string) = cl_abap_conv_codepage=>create_in( )->convert( lv_data ).
    " Currency / Exchange Rate
    REPLACE ALL OCCURRENCES OF '<CurrExhg></CurrExhg>' IN lv_string WITH lv_curr.

    " Inv Ref / Inv Date
    REPLACE ALL OCCURRENCES OF '<VenInv_Dt></VenInv_Dt>' IN lv_string WITH lv_invnodt.

    " Payment Terms Code / Payment Terms Desc
    REPLACE ALL OCCURRENCES OF '<PayTerms></PayTerms>' IN lv_string WITH lv_paytrm.

    " Createdby / Created Dt
    REPLACE ALL OCCURRENCES OF '<PredBy_Dt></PredBy_Dt>' IN lv_string WITH lv_preby_dt.

    " Supplier Name & Code
    REPLACE ALL OCCURRENCES OF '<SuppNameCode></SuppNameCode>' IN lv_string WITH lv_suppcdnm.

    " Approver1 Name & Dt
    REPLACE ALL OCCURRENCES OF '<AppName1></AppName1>' IN lv_string WITH lv_appname1.
    REPLACE ALL OCCURRENCES OF '<AppName1Date></AppName1Date>' IN lv_string WITH lv_appdt1.

    " Approver2 Name & Dt
    REPLACE ALL OCCURRENCES OF '<AppName2></AppName2>' IN lv_string WITH lv_appname2.
    REPLACE ALL OCCURRENCES OF '<AppName2Date></AppName2Date>' IN lv_string WITH lv_appdt2.

    " Approver3 Name & Dt
    REPLACE ALL OCCURRENCES OF '<AppName3></AppName3>' IN lv_string WITH lv_appname3.
    REPLACE ALL OCCURRENCES OF '<AppName3Date></AppName3Date>' IN lv_string WITH lv_appdt3.

    " Approver4 Name & Dt
    REPLACE ALL OCCURRENCES OF '<AppName4></AppName4>' IN lv_string WITH lv_appname4.
    REPLACE ALL OCCURRENCES OF '<AppName4Date></AppName4Date>' IN lv_string WITH lv_appdt4.

    " Approver5 Name & Dt
    REPLACE ALL OCCURRENCES OF '<AppName5></AppName5>' IN lv_string WITH lv_appname5.
    REPLACE ALL OCCURRENCES OF '<AppName5Date></AppName5Date>' IN lv_string WITH lv_appdt5.

    " Approver6 Name & Dt
    REPLACE ALL OCCURRENCES OF '<AppName6></AppName6>' IN lv_string WITH lv_appname6.
    REPLACE ALL OCCURRENCES OF '<AppName6Date></AppName6Date>' IN lv_string WITH lv_appdt6.

    DATA(xstring) = cl_abap_conv_codepage=>create_out( codepage = `UTF-16LE`
                                       )->convert( source = lv_string ).

    DATA(lv_xml2) = lo_fdp_api->get_xsd_v2( ).

    DATA(lv_string2) = cl_abap_conv_codepage=>create_in( )->convert( lv_xml2 ).

    DATA(lo_reader) = cl_fp_form_reader=>create_form_reader( `ZPRA_FORM` ).

    DATA(ls_layout) = lo_reader->get_layout( ).

    cl_fp_ads_util=>render_pdf( EXPORTING iv_xml_data   = xstring
                                          iv_xdp_layout = ls_layout
                                          iv_locale     = 'en_US'
                                IMPORTING ev_pdf        = rt_v_pdf
                                         ).

  ENDMETHOD.
ENDCLASS.
