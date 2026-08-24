CLASS zcl_mm_pr_form1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_sadl_exit_calc_element_read.
  CLASS-METHODS:
      get_pdf
        IMPORTING
                  im_v_pr         TYPE zmm_c_prheader-purchaserequisition
        RETURNING VALUE(rt_v_pdf) TYPE xstring
        RAISING
                  cx_fp_fdp_error
                  cx_fp_form_reader
                  cx_fp_ads_util.
    CLASS-DATA: mc_duplicate_call TYPE abap_boolean.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MM_PR_FORM1 IMPLEMENTATION.


METHOD if_sadl_exit_calc_element_read~calculate.

    DATA:
      lt_pr_header TYPE STANDARD TABLE OF zmm_c_prheader INITIAL SIZE 0,
      ls_pr_header TYPE zmm_c_prheader.

    lt_pr_header = CORRESPONDING #( it_original_data ).

    LOOP AT lt_pr_header ASSIGNING FIELD-SYMBOL(<fs_s_header>).

      "Is attachment required
      IF line_exists( it_requested_calc_elements[ table_line = 'ATTACHMENT' ] ) AND
          mc_duplicate_call IS INITIAL.
        TRY.

            <fs_s_header>-attachment = get_pdf( <fs_s_header>-purchaserequisition ).

          CATCH cx_fp_fdp_error cx_fp_form_reader cx_fp_ads_util INTO DATA(lx_data).
            DATA(lv_message) = lx_data->get_text( ).

            "handle exception
        ENDTRY.
      ENDIF.

      <fs_s_header>-filename = |{ <fs_s_header>-purchaserequisition ALPHA = OUT }_output.pdf|.
      <fs_s_header>-mimetype = 'application/pdf'.

    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_pr_header ).

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    APPEND to_upper( 'PurchaseRequisition' ) TO et_requested_orig_elements.
  ENDMETHOD.


  METHOD get_pdf.

    mc_duplicate_call = abap_true.




 TYPES: BEGIN OF ty_header,
         purchaserequisition        TYPE string,
         purreqndescription         TYPE string,
         purchaserequisitiontype    TYPE string,
         lastchangedatetime         TYPE string,
         filename                   TYPE string,
         mimetype                   TYPE string,
         attachment                 TYPE string,
       END OF ty_header.


       TYPES: BEGIN OF ty_item,
         purchaserequisition        TYPE string,
         purchaserequisitionitem    TYPE string,
         material                   TYPE string,
         productname                TYPE string,
         materialgroup              TYPE string,
         purchasingdocumentcategory TYPE string,
         requestedquantity          TYPE string,
         baseunit                   TYPE string,
         plant                      TYPE string,
         orderedquantity            TYPE string,
         creationtime               TYPE string,
         supplier                   TYPE string,
         requisitionername           TYPE string,
         createdbyuser               TYPE string,
         storagelocation             TYPE string,
       END OF ty_item.



       TYPES: BEGIN OF ty_form,
         header TYPE ty_header,
         item   TYPE ty_item,
       END OF ty_form.





    DATA lv_xml2 TYPE string.

CONCATENATE
'<?xml version="1.0"?>'
'<Form version="2">'
'<Header>'
'<PurchaseRequisition>10000001</PurchaseRequisition>'
'<PurReqnDescription></PurReqnDescription>'
'<PurchaseRequisitionType>NB</PurchaseRequisitionType>'
'<LastChangeDateTime>2026012/LastChangeDateTime>'
'<FileName>10000000_output.pdf</FileName>'
'<MimeType>application/pdf</MimeType>'
'<Attachment></Attachment>'
'<_Item>'
'<Item>'
'<PurchaseRequisition>10000001</PurchaseRequisition>'
'<PurchaseRequisitionItem>00010</PurchaseRequisitionItem>'
'<Material>10AA0000000344</Material>'
'<ProductName>Test material -1</ProductName>'
'<MaterialGroup>COMMON-RM</MaterialGroup>'
'<PurchasingDocumentCategory>B</PurchasingDocumentCategory>'
'<RequestedQuantity>10</RequestedQuantity>'
'<BaseUnit>EA</BaseUnit>'
'<Plant>2000</Plant>'
'<OrderedQuantity>10</OrderedQuantity>'
'<CreationTime>074418</CreationTime>'
'<Supplier>20000000</Supplier>'
'<RequisitionerName></RequisitionerName>'
'<CreatedByUser>CB9980000020</CreatedByUser>'
'<StorageLocation></StorageLocation>'
'</Item>'
'</_Item>'
'</Header>'
'</Form>'
INTO lv_xml2.







 DATA(xstring) = cl_abap_conv_codepage=>create_out( codepage = `UTF-16LE`
                                    )->convert( source = lv_xml2 ).





    DATA(lo_fdp_api) = cl_fp_fdp_services=>get_instance(
      iv_max_depth          = 1
      iv_service_definition = 'ZPRFORM_SER_DEF' ).

    DATA(lt_keys)    = lo_fdp_api->get_keys( ).

    lt_keys[ name = 'PURCHASEREQUISITION' ]-value = im_v_pr.

    DATA(lv_data) = lo_fdp_api->read_to_xml_v2(
      it_select = lt_keys
    ).


    DATA(lv_string) = cl_abap_conv_codepage=>create_in( )->convert( lv_data ).

    DATA(lv_xml) = lo_fdp_api->get_xsd_v2( ).

    DATA(lv_string2) = cl_abap_conv_codepage=>create_in( )->convert( lv_xml ).

    DATA(lo_reader) = cl_fp_form_reader=>create_form_reader( 'ZMM_PR_OUTPUT' ).

    DATA(ls_layout) = lo_reader->get_layout( ).


*       DATA(lv_XML3) = cl_abap_conv_codepage=>create_in( )->convert( lv_EV_XSTRING).

    cl_fp_ads_util=>render_pdf( EXPORTING iv_xml_data   = xstring
                                          iv_xdp_layout = ls_layout
                                          iv_locale     = 'en_US'
                                IMPORTING ev_pdf        = rt_v_pdf
                                         ).

    mc_duplicate_call = abap_false.

  ENDMETHOD.
ENDCLASS.
