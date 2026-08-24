CLASS zcl_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .


  PUBLIC SECTION.
   TYPES: BEGIN OF ty_item,
         material                       TYPE string,
         plant                          TYPE string,
         storagelocation                TYPE string,
         issuingorreceivingstorageloc   TYPE string,
         goodsmovementtype              TYPE string,
         quantityinentryunit            TYPE string,
         entryunit                      TYPE string,
         reservation                    TYPE string,
         reservationitem                TYPE string,
       END OF ty_item.
  TYPES: BEGIN OF ty_payload,
         postingdate             TYPE string,
         documentdate            TYPE string,
         goodsmovementcode       TYPE string,
         to_materialdocumentitem TYPE ty_item,
       END OF ty_payload.

  METHODS test importing lv_json type string.
  "method test importing lv_json type string.
  "EXPORTING test1.

  "METHODS test importing item_st type ty_item
   "                  header type ty_payload.


methods check.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST IMPLEMENTATION.


method check.



"obj->test(
"  item_st = lv_item_json.
"  header  = lv_json.
")



endMETHOD.


method test.


 TYPES: BEGIN OF ty_item,
         material                       TYPE string,
         plant                          TYPE string,
         storagelocation                TYPE string,
         issuingorreceivingstorageloc   TYPE string,
         goodsmovementtype              TYPE string,
         quantityinentryunit            TYPE string,
         entryunit                      TYPE string,
         reservation                    TYPE string,
         reservationitem                TYPE string,
       END OF ty_item.

TYPES ty_items TYPE STANDARD TABLE OF ty_item WITH EMPTY KEY.

TYPES: BEGIN OF ty_payload,
         postingdate             TYPE string,
         documentdate            TYPE string,
         goodsmovementcode       TYPE string,
         to_materialdocumentitem TYPE ty_items,
       END OF ty_payload.

*       DATA(ls_payload) = VALUE ty_payload(
*  postingdate       = '2026-02-12T00:00:00'
*  documentdate      = '2026-02-11T00:00:00'
*  goodsmovementcode = '04'
*  to_materialdocumentitem = VALUE ty_items(
*    ( material                     = '10ME70030000010'
*      plant                        = '2000'
*      storagelocation              = 'RM01'
*      issuingorreceivingstorageloc = 'RM02'
*      goodsmovementtype            = '311'
*      quantityinentryunit          = '2.00'
*      entryunit                    = 'KG'
*      reservation                  = '68'
*      reservationitem              = '1' )
*  )
*).
*
*
* lv_payload = xco_cp_json=>data->from_abap( ls_payload )->to_string( ).




 data : lv_payload type string.


 data:  url type string.
 DATA: lo_http_client TYPE REF TO IF_WEB_HTTP_CLIENT.


  DATA(lo_http_destination) =
  cl_http_destination_provider=>create_by_url( 'https://my432649-api.s4hana.cloud.sap/sap/opu/odata/sap/API_MATERIAL_DOCUMENT_SRV/A_MaterialDocumentHeader' ).

DATA(lo_web_http_client) = cl_web_http_client_manager=>create_by_http_destination( lo_http_destination ) .



  DATA(lo_web_http_request) = lo_web_http_client->get_http_request( ).

  lo_web_http_request->set_authorization_basic(

          EXPORTING

            i_username = 'API_FORMS'

            i_password = '{>j65lfuDxy(hE3<HU)4[o<[#=LLpgyFJqlspBqv' ).


            lo_web_http_client->accept_cookies( i_allow = 'X' ).


            lo_web_http_request->set_header_fields( VALUE #(

              (  name = 'x-csrf-token'   value = 'fetch'      )
*              (  name = 'Accept' value = 'application/json' )
              ) ).

              DATA(lo_web_http_response) = lo_web_http_client->execute( if_web_http_client=>get ).
              DATA(lv_response) = lo_web_http_response->get_text( ).


    DATA(lv_response_status1) = lo_web_http_response->get_status( ).



***lv_json*******************************************************************



daTA(lt_header) = lo_web_http_response->get_header_fields( ).



        DATA(lv_csrf) = lo_web_http_response->get_header_field( 'x-csrf-token' ).

        DATA(lv_cookie) = lo_web_http_response->get_header_field( 'set-cookie' ).


lo_web_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_http_destination ) .




lo_web_http_request = lo_web_http_client->get_http_request( ).



  lo_web_http_request->set_authorization_basic(

          EXPORTING

            i_username = 'API_FORMS'

            i_password = '{>j65lfuDxy(hE3<HU)4[o<[#=LLpgyFJqlspBqv' ).


            lo_web_http_request->set_header_fields( VALUE #(

    (  name = 'x-csrf-token' value = lv_csrf )

    (  name = 'config_authType' value = 'Basic' )

    (  name = 'config_packageName' value = 'SAPS4HANACloud' )
    (  name = 'Accept' value = 'application/json' )
    (  name = 'Content-type' value = 'application/json' ) ) ).

        lo_web_http_client->set_csrf_token( ).
        lo_web_http_request->set_form_field(

      EXPORTING

        i_name  = 'Cookie'

        i_value = lv_cookie ).



      CONCATENATE
  '{'
 '"PostingDate":"2026-02-23T00:00:00",'
 '"DocumentDate":"2026-02-23T00:00:00",'
 '"GoodsMovementCode":"04",'
 '"to_MaterialDocumentItem":['
   '{'
     '"Material":"10ME70030000010",'
     '"Plant":"2000",'
     '"StorageLocation":"RM01",'
     '"IssuingOrReceivingStorageLoc":"RM02",'
     '"GoodsMovementType":"311",'
     '"QuantityInEntryUnit":"10",'
      '"Reservation":"68",'
       '"ReservationItem":"1",'
      '"EntryUnit":"KG"'
   '}'
  ']'
  '}'
INTO lv_payload SEPARATED BY ''.
***************************************************************




***************************************************************
lo_web_http_request->set_form_field(
      EXPORTING
        i_name  = 'Cookie'
        i_value = lv_cookie ).



lo_web_http_request->set_text(
                         EXPORTING
                         i_text   =  lv_json ). "lv_payload " lv_json
 DATA(lo_web_http_response_post) = lo_web_http_client->execute( if_web_http_client=>post ).

    DATA(lv_response_post) = lo_web_http_response_post->get_text( ).

    DATA(lv_response_status) = lo_web_http_response_post->get_status( ).





endMETHOD.
ENDCLASS.
