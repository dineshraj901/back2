CLASS lhc_ZI_CANC_EINV DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_canc_einv RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_canc_einv RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zi_canc_einv.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_canc_einv.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_canc_einv.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_canc_einv RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_canc_einv.

ENDCLASS.

CLASS lhc_ZI_CANC_EINV IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
    TYPES: BEGIN OF ty_canceled_invoice,
             irn    TYPE string,
             cnlrem TYPE string,
             cnlrsn TYPE i,
           END OF ty_canceled_invoice.

    TYPES: BEGIN OF ty_json_root,
             clientcode            TYPE string,
             usercode              TYPE string,
             password              TYPE string,
             cancelledeinvoicelist TYPE TABLE OF ty_canceled_invoice WITH EMPTY KEY,
           END OF ty_json_root.

    TYPES : BEGIN OF ty_can,
              flag         TYPE string, ": true,
              message      TYPE string, ": "E-Invoice Cancelled Successfully!",
              irn          TYPE string, ": "1a863e3fea572d58e28efb83a02de9153f4956eefb0e79025f6d70da77317c14 ",
              canceldate   TYPE string, ": "2021-11-19 01:45:00",
              error_log_id TYPE string, ": null
            END OF ty_can.

    TYPES: BEGIN OF ty_info_dtls,
             infcd    TYPE string,
             "DESC is keyword, so use different field name
             descr    TYPE string,
             cancdesc TYPE string,
           END OF ty_info_dtls.

    TYPES: tt_info_dtls TYPE STANDARD TABLE OF ty_info_dtls WITH EMPTY KEY.

    TYPES: BEGIN OF ty_response,
             flag           TYPE abap_bool,
             message        TYPE string,
             irn            TYPE string,
             ewbno          TYPE string,
             ewbdt          TYPE string,
             ewbvalidtill   TYPE string,
             pdfurl         TYPE string,
             detailedpdfurl TYPE string,
             infodtls       TYPE tt_info_dtls,
             remarks        TYPE string,
             error_log_id   TYPE string,
           END OF ty_response.

    DATA : lt_resp TYPE TABLE OF ty_response,
           ls_resp TYPE ty_response.

    DATA : ls_json       TYPE ty_json_root,
           ls_can_json   TYPE ty_canceled_invoice,
           lv_jsonstatus TYPE string,
           rv_out        TYPE string,
           lv_in         TYPE string,
           lt_res        TYPE TABLE OF ty_can,
           ls_res        TYPE ty_can,
           lv_url        TYPE string.

    SELECT * FROM zdb_einvoice INTO TABLE @DATA(lt_einvoice).
    IF sy-subrc <> 0.
      CLEAR lt_einvoice.
    ENDIF.

    LOOP AT entities ASSIGNING FIELD-SYMBOL(<fs_entities>).
      READ TABLE lt_einvoice INTO DATA(ls_eninvoice) WHERE docno = <fs_entities>-documentno.
      IF sy-subrc = 0 AND <fs_entities>-Irn IS INITIAL.
        ls_can_json-irn = ls_eninvoice-irn.
        ls_can_json-cnlrem = <fs_entities>-Cancelrmk.
        ls_can_json-cnlrsn = <fs_entities>-Cancelrsn.
        APPEND  ls_can_json TO ls_json-cancelledeinvoicelist.

        IF sy-sysid = 'DUW'.
          ls_json-clientcode =  'ptmuT'.
          ls_json-usercode = 'ENEXIO_DEMO'.
          ls_json-password = 'Enexio@123' .
        ENDIF.

        DATA(lo_json) = NEW /ui2/cl_json( ).
        lv_jsonstatus = lo_json->serialize( data = ls_json ).
        lv_in = lv_jsonstatus.

        IF sy-sysid = 'DUW'.
          lv_url = 'https://uat-api.logitax.in/transext/v1/CancelEInvoice'.
        ELSE.
          lv_url = 'https://api.logitax.in/transext/v1/CancelEInvoice'.
        ENDIF.

        DATA(lo_http_destination) =
            cl_http_destination_provider=>create_by_url( lv_url ).

        DATA(lo_web_http_client) = cl_web_http_client_manager=>create_by_http_destination( lo_http_destination ) .
        DATA(lo_web_http_request) = lo_web_http_client->get_http_request( ).

**Payload

        lo_web_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_http_destination ) .

        lo_web_http_request = lo_web_http_client->get_http_request( ).

        lo_web_http_request->set_text(
                                 EXPORTING
                                 i_text   = lv_in  ).
        DATA(lo_web_http_response_post) = lo_web_http_client->execute( if_web_http_client=>post ).

        DATA(lv_response_post) = lo_web_http_response_post->get_text( ).

        DATA(lv_response_status) = lo_web_http_response_post->get_status( ).

        DATA(rv_response) = lv_response_post.

        /ui2/cl_json=>deserialize(
             EXPORTING
                 json = lv_response_post
             CHANGING
                 data = lt_resp
 ).
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_CANC_EINV DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_CANC_EINV IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
