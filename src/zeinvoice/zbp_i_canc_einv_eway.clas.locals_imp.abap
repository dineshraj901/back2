CLASS lhc_zi_canc_einv_eway DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_canc_einv_eway RESULT result.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_canc_einv_eway RESULT result.

    METHODS canceinv FOR MODIFY
      IMPORTING keys FOR ACTION zi_canc_einv_eway~canceinv RESULT result.

    METHODS canceway FOR MODIFY
      IMPORTING keys FOR ACTION zi_canc_einv_eway~canceway RESULT result.

ENDCLASS.

CLASS lhc_zi_canc_einv_eway IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zi_canc_einv_eway IN LOCAL MODE
    ENTITY zi_canc_einv_eway ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(results).

    result = VALUE #( FOR ls_result IN results
            ( %tky = ls_result-%tky
              %features-%action-canceinv = COND #( WHEN ls_result-einvcancdate IS NOT INITIAL
                                                            THEN if_abap_behv=>fc-o-disabled
                                                            ELSE if_abap_behv=>fc-o-enabled )
              %features-%action-canceway = COND #( WHEN ls_result-ewaycancdate IS NOT INITIAL
                                                            THEN if_abap_behv=>fc-o-disabled
                                                            ELSE if_abap_behv=>fc-o-enabled )
             ) ).
  ENDMETHOD.

  METHOD canceinv.
    DELETE FROM zdb_einv_resp WHERE docno = ''.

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
             canceldate     TYPE string,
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

    SELECT * FROM zdb_einv_resp INTO TABLE @DATA(lt_einvoice).
    IF sy-subrc <> 0.
      CLEAR lt_einvoice.
    ENDIF.
*     data(lt_entities) = CORRESPONDING #( keys ).
    LOOP AT keys ASSIGNING FIELD-SYMBOL(<fs_entities>).
      READ TABLE lt_einvoice INTO DATA(ls_eninvoice) WITH KEY docno = <fs_entities>-docno.
      IF sy-subrc = 0.
        ls_can_json-irn = ls_eninvoice-irn.
        ls_can_json-cnlrem = 'Duplicate'.
        ls_can_json-cnlrsn = '1'.
        APPEND  ls_can_json TO ls_json-cancelledeinvoicelist.

        IF sy-sysid = 'DUW' OR sy-sysid = 'FDN'.
          ls_json-clientcode =  'ptmuT'.
          ls_json-usercode = 'ENEXIO_DEMO'.
          ls_json-password = 'Enexio@123' .
        ENDIF.

        DATA(lo_json) = NEW /ui2/cl_json( ).
        lv_jsonstatus = lo_json->serialize( data = ls_json ).
        lv_in = lv_jsonstatus.

        IF sy-sysid = 'DUW' OR sy-sysid = 'FDN'.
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
                 data = lt_resp ).
      ENDIF.
      READ TABLE lt_resp INTO DATA(ls_re) INDEX 1.
      IF sy-subrc EQ 0.
        IF ls_re-canceldate IS NOT INITIAL.
          SPLIT ls_re-canceldate AT space INTO DATA(lv_date) DATA(lv_time) DATA(lv_ampm).
          DATA:lv_dats TYPE dats.
*               lv_tims TYPE tims.
          " Convert DD/MM/YYYY -> YYYYMMDD
          lv_dats = |{ lv_date+0(4) }{ lv_date+5(2) }{ lv_date+8(2) }|.

          " Remove colons
          REPLACE ALL OCCURRENCES OF ':' IN lv_time WITH ''.

          " Convert 12-hour to 24-hour format
          DATA(lv_hour) = lv_time(2).

          IF lv_ampm = 'PM' AND lv_hour <> '12'.
            lv_hour = CONV string( CONV i( lv_hour ) + 12 ).
          ELSEIF lv_ampm = 'AM' AND lv_hour = '12'.
            lv_hour = '00'.
          ENDIF.
          DATA(lv_tims) = |{ lv_hour WIDTH = 2 PAD = '0' }{ lv_time+2(4) }|.
          CONDENSE lv_tims NO-GAPS.

          MODIFY ENTITIES OF zi_canc_einv_eway IN LOCAL MODE
          ENTITY zi_canc_einv_eway
          UPDATE FIELDS ( message einvcancdate einvcanctime einvstatus )
          WITH VALUE #( (
              %tky         = <fs_entities>-%tky
*            docno        = ls_eninvoice-docno
              message      = ls_re-message
              einvcancdate = lv_dats
              einvcanctime = lv_tims
              einvstatus   = 'Cancelled'
            )
          ).

          READ ENTITIES OF zi_canc_einv_eway IN LOCAL MODE
            ENTITY zi_canc_einv_eway
            ALL FIELDS
            WITH VALUE #(
              (
                %tky = <fs_entities>-%tky
              )
            )
            RESULT DATA(lt_updated).

          READ TABLE lt_updated INTO DATA(ls_updated) INDEX 1.
          IF sy-subrc = 0.
            APPEND VALUE #(
              %tky   = ls_updated-%tky
              %param = CORRESPONDING #( ls_updated )
            ) TO result.
          ENDIF.

          APPEND VALUE #( %tky = <fs_entities>-%tky
                           %msg = new_message_with_text(
                                    severity = if_abap_behv_message=>severity-success
                                    text     = ls_re-message
                                  ) ) TO reported-zi_canc_einv_eway.
        ELSE.
          APPEND VALUE #( %tky = <fs_entities>-%tky ) TO failed-zi_canc_einv_eway.
          APPEND VALUE #( %tky = <fs_entities>-%tky
                           %msg = new_message_with_text(
                                    severity = if_abap_behv_message=>severity-error
                                    text     = ls_re-message
                                  ) ) TO reported-zi_canc_einv_eway.
        ENDIF.
      ENDIF.
      CLEAR: lv_date,lv_time,lv_ampm,lv_dats,lv_tims,lt_resp,ls_re.
*      CLEAR: lv_dats,lt_resp,ls_re.
    ENDLOOP.
  ENDMETHOD.

  METHOD canceway.
    TYPES: BEGIN OF ty_cancel_json,
             ewbno            TYPE string,         " Invoice Reference Number
             cancelledreason  TYPE string,      " Cancellation Remarks
             cancelledremarks TYPE string,           " Cancellation Reason Code
           END OF ty_cancel_json.

    TYPES: BEGIN OF ty_json,
             clientcode       TYPE string,  " Client Code
             usercode         TYPE string,   " User Code
             password         TYPE string,   " Password
             cancelledewblist TYPE TABLE OF ty_cancel_json WITH  EMPTY KEY, " Table of canceled invoices
           END OF ty_json.

    TYPES : BEGIN OF ty_can,
              flag         TYPE string, ": true,
              vbeln        TYPE vbeln,
              message      TYPE string, ": "EWB no cancelled successfully!",
              ewaybillno   TYPE string, ": "521008824521",
              canceldate   TYPE string, ": "28/11/2021 12:39:00 AM",
              error_log_id TYPE string, ": null
            END OF ty_can.

    DATA : ls_json       TYPE ty_json,
           ls_eway_can   TYPE ty_cancel_json,
           lv_jsonstatus TYPE string,
           lv_in         TYPE string,
           rv_out        TYPE string,
*           lt_get        TYPE TABLE OF ty_can,
*           lt_can_res    TYPE TABLE OF ty_can,
*           ls_can_res    TYPE ty_can,
           lt_res        TYPE TABLE OF ty_can,
           ls_res        TYPE ty_can,
*           ls_repon      TYPE zsd_t_inv_rsp,
           lv_url        TYPE string.
    SELECT * FROM zdb_einv_resp INTO TABLE @DATA(lt_eway).
    LOOP AT keys INTO DATA(ls_can).
      IF ls_can-docno IS NOT INITIAL.
        IF sy-sysid = 'DUW'.
          ls_json-clientcode =  'ptmuT'.
          ls_json-usercode = 'ENEXIO_DEMO'.
          ls_json-password = 'Enexio@123' .
        ENDIF.
        READ TABLE lt_eway INTO DATA(ls_eway) WITH KEY docno = ls_can-docno.
        IF sy-subrc EQ 0.
          ls_eway_can-ewbno = ls_eway-ewbno.
          ls_eway_can-cancelledreason = '1'.
          ls_eway_can-cancelledremarks = 'Duplicate'.
          APPEND ls_eway_can TO ls_json-cancelledewblist.
        ENDIF.

        DATA(lo_json) = NEW /ui2/cl_json( ).
        lv_jsonstatus = lo_json->serialize( data = ls_json ).
        lv_in = lv_jsonstatus.

        IF sy-sysid = 'DUW'.
          lv_url = 'https://uat-api.logitax.in/EWBExt/v1/CancelEWB'.
        ELSE.
          lv_url = 'https://api.logitax.in/EWBExt/v1/CancelEWB'.
        ENDIF .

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
                 data = lt_res ).
        READ TABLE lt_res INTO DATA(ls_response) INDEX 1.
        IF sy-subrc EQ 0.
          IF ls_response-canceldate IS NOT INITIAL.
            SPLIT ls_response-canceldate AT space INTO DATA(lv_date) DATA(lv_time) DATA(lv_ampm).
            DATA:lv_dats TYPE dats.
*               lv_tims TYPE tims.
            " Convert DD/MM/YYYY -> YYYYMMDD
            lv_dats = |{ lv_date+6(4) }{ lv_date+3(2) }{ lv_date(2) }|.

            " Remove colons
            REPLACE ALL OCCURRENCES OF ':' IN lv_time WITH ''.

            " Convert 12-hour to 24-hour format
            DATA(lv_hour) = lv_time(2).

            IF lv_ampm = 'PM' AND lv_hour <> '12'.
              lv_hour = CONV string( CONV i( lv_hour ) + 12 ).
            ELSEIF lv_ampm = 'AM' AND lv_hour = '12'.
              lv_hour = '00'.
            ENDIF.

            DATA(lv_tims) = |{ lv_hour WIDTH = 2 PAD = '0' }{ lv_time+2(4) }|.
            CONDENSE lv_tims NO-GAPS.

            MODIFY ENTITIES OF zi_canc_einv_eway IN LOCAL MODE
            ENTITY zi_canc_einv_eway
           UPDATE FIELDS ( message ewaycancdate ewaycanctime ewaystatus )
           WITH VALUE #( (
          %tky         = ls_can-%tky
*          docno        = ls_can-docno
          message      = ls_response-message
          ewaycancdate = lv_dats
          ewaycanctime = lv_tims
          ewaystatus   = 'Cancelled'
    )
  ).
            READ ENTITIES OF zi_canc_einv_eway IN LOCAL MODE
                       ENTITY zi_canc_einv_eway
                       ALL FIELDS
                       WITH VALUE #(
                         (
                           %tky = ls_can-%tky
                         )
                       )
                       RESULT DATA(lt_updated).

            READ TABLE lt_updated INTO DATA(ls_updated) INDEX 1.
            IF sy-subrc = 0.
              APPEND VALUE #(
                %tky   = ls_updated-%tky
                %param = CORRESPONDING #( ls_updated )
              ) TO result.
            ENDIF.

            APPEND VALUE #( %tky = ls_can-%tky
                        %msg = new_message_with_text(
                                 severity = if_abap_behv_message=>severity-success
                                 text     = ls_response-message
                               ) ) TO reported-zi_canc_einv_eway.
          ELSE.
            APPEND VALUE #( %tky = ls_can-%tky ) TO failed-zi_canc_einv_eway.
            APPEND VALUE #( %tky = ls_can-%tky
                             %msg = new_message_with_text(
                                      severity = if_abap_behv_message=>severity-error
                                      text     = ls_response-message
                                    ) ) TO reported-zi_canc_einv_eway.
          ENDIF.
        ENDIF.
        CLEAR: lv_date,lv_time,lv_ampm,lv_dats,lv_tims,lt_res,ls_res.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
