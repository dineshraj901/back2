CLASS zpo_cl_pdf DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZPO_CL_PDF IMPLEMENTATION.


METHOD if_rap_query_provider~select.


*  DATA: lt_tab      TYPE STANDARD TABLE OF zsac_po_form,
*        lv_content  TYPE xstring.
*
*  TRY.
*
*      IF io_request->is_data_requested( ).
*
*        " Paging (optional but correct)
*        DATA(lo_paging) = io_request->get_paging( ).
*        DATA(lv_offset)    = lo_paging->get_offset( ).
*        DATA(lv_page_size) = lo_paging->get_page_size( ).
*
*        DATA(lv_max_rows) =
*          COND i(
*            WHEN lv_page_size = if_rap_query_paging=>page_size_unlimited
*            THEN 0
*            ELSE lv_page_size ).
*
*        " Read parameters
*        DATA(lt_parameters) = io_request->get_parameters( ).
*
*        DATA(lv_po) =
*          VALUE ebeln(
*            lt_parameters[ parameter_name = 'P_PURCHASEORDER' ]-value
*            OPTIONAL ).
*
*        " Get FDP service instance
*        DATA(lo_fdp_api) = cl_fp_fdp_services=>get_instance(
*          iv_max_depth          = 1
*          iv_service_definition = 'FDP_EF_PURCHASE_ORDER_GLO_GEN_SRV'
*        ).
*
*        " Set keys
*        DATA(lt_keys) = VALUE cl_fp_fdp_services=>tt_keys(
*          ( name = 'PurchaseOrder' value = lv_po )
*        ).
*
*        lo_fdp_api->set_keys( lt_keys ).
*
*        " Read PDF content
*        DATA(lo_reader) = cl_fp_form_reader=>create_form_reader(
*          iv_form_name = 'ZMM_PR_OUTPUT'
*        ).
*
*        lv_content = lo_reader->get_pdf( ).
*
*        " Fill response table
*        lt_tab = VALUE #( ( pdf = lv_content ) ).
*
*        io_response->set_total_number_of_records( 1 ).
*        io_response->set_data( lt_tab ).
*
*      ENDIF.
*
*    CATCH cx_rap_query_filter_no_range INTO DATA(lx_range).
*      " Optional: log or rethrow message
*      DATA(lv_msg) = lx_range->get_text( ).
*
*    CATCH cx_rap_query_provider INTO DATA(lx_provider).
*      " Optional: log provider error
*      DATA(lv_msg2) = lx_provider->get_text( ).
*
*  ENDTRY.

DATA: lo_http_client TYPE REF TO IF_WEB_HTTP_CLIENT,
     lv_response    TYPE string,
     lv_token       TYPE string,
     lv_auth        TYPE string,
     LV_JSON TYPE STRING.

DATA(lo_destination) =
  cl_http_destination_provider=>create_by_comm_arrangement(
    comm_scenario  = 'SAP_COM_0053'
    comm_system_id = 'MAN'
  ).

  DATA(lo_client) =
  cl_web_http_client_manager=>create_by_http_destination(
    lo_destination
  ).

"-----------------------------
" Prepare JSON payload
"-----------------------------
CONCATENATE
  '{'
  '"PostingDate":"2026-02-11T00:00:00",'
  '"DocumentDate":"2026-02-11T00:00:00",'
  '"GooSAP_COM_0053e":"04",'
  '"to_MaterialDocumentItem":['
    '{'
      '"Material":"10ME70030000010",'
      '"Plant":"2000",'
      '"StorageLocation":"RM01",'
      '"IssuingOrReceivingStorageLoc":"RM02",'
      '"MovementType":"311",'
      '"QuantityInEntryUnit":10,'
       '"RESERVATION":"68",'
        '"ReservationItem":"1",'
       '"EntryUnit":"KG"'
    '}'
  ']'
  '}'
INTO lv_json SEPARATED BY ''.

"-----------------------------
" Create BLE client
"-----------------------------


DATA(lo_request) = lo_client->get_http_request( ).


lo_request->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).
lo_request->set_text( lv_json ).

" HTTP method
DATA(lv_response1) = lo_client->execute(
  if_web_http_client=>post
).



"-----------------------------
" Create request and set properties
"-----------------------------








ENDMETHOD.
ENDCLASS.
