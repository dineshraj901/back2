CLASS lhc_z_pra_datadef DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PUBLIC SECTION.

    CLASS-DATA :  ls_header TYPE zpratable.

  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR z_pra_datadef RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR z_pra_datadef RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE z_pra_datadef.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE z_pra_datadef.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE z_pra_datadef.

    METHODS read FOR READ
      IMPORTING keys FOR READ z_pra_datadef RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK z_pra_datadef.

ENDCLASS.

CLASS lhc_z_pra_datadef IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.

    LOOP AT entities INTO DATA(ls_entity).
      IF ls_entity-pra_ref_no IS INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
               EXPORTING
                 nr_range_nr       = '30'
                 object            = 'ZPRAAUTONO'
                 quantity          = 1
               IMPORTING
                 number            = DATA(lv_pur_id)
                 returncode        = DATA(lv_subrc)
                 returned_quantity = DATA(lv_total_quantity)
             ).
          CATCH cx_nr_object_not_found.
          CATCH cx_number_ranges.
        ENDTRY.
      ENDIF.

      IF lv_pur_id  IS NOT INITIAL.
        ls_header-pra_ref_no =   |{ lv_pur_id ALPHA = IN }|.
      ELSE.
        ls_header-pra_ref_no = ls_entity-pra_ref_no.
      ENDIF.

      ls_header-invoiceno           =  ls_entity-invoiceno.
      ls_header-pradocno            =  ls_entity-pradocno.
      ls_header-projectname         =  ls_entity-projectname.
      ls_header-projectno           =  ls_entity-projectno.
      ls_header-nameofparty         =  ls_entity-nameofparty.
      ls_header-itemservice         =  ls_entity-itemservice.
      ls_header-purchaseorderitem   =  ls_entity-purchaseorderitem.
      ls_header-ponumber            =  ls_entity-ponumber.
      ls_header-podate              =  ls_entity-podate.
      ls_header-grnno               =  ls_entity-grnno.
      ls_header-grndate             =  ls_entity-grndate.
      ls_header-actualdate          =  ls_entity-actualdate.
      ls_header-invoicebasic        =  ls_entity-invoicebasic.
      ls_header-basicvalue          =  ls_entity-basicvalue.
      ls_header-cgst                =  ls_entity-cgst.
      ls_header-sgst                =  ls_entity-sgst.
      ls_header-igst                =  ls_entity-igst.
      ls_header-gst                 =  ls_entity-gst.
      ls_header-freightamount       =  ls_entity-freightamount.
      ls_header-basiccd             =  ls_entity-basiccd.
      ls_header-tax                 =  ls_entity-tax.
      ls_header-tds                 =  ls_entity-tds.
      ls_header-typeofpayment       =  ls_entity-typeofpayment.
      ls_header-paymenttermsname    =  ls_entity-paymenttermsname.
      ls_header-currency            =  ls_entity-currency.
      ls_header-exchangerate        =  ls_entity-exchangerate.
      ls_header-accountingdocument  =  ls_entity-accountingdocument.
      ls_header-accountingdocitem   =  ls_entity-accountingdocitem.
      ls_header-accountingdoctype   =  ls_entity-accountingdoctype.
      ls_header-documenttype        =  ls_entity-documenttype.
      ls_header-suppliernumber      =  ls_entity-suppliernumber.
      ls_header-bgvalue             =  ls_entity-bgvalue.
      ls_header-bgno                =  ls_entity-bgno.
      ls_header-bgissuedby          =  ls_entity-bgissuedby.
      ls_header-bgdate              =  ls_entity-bgdate.
      ls_header-bgvalidtill         =  ls_entity-bgvalidtill.
      ls_header-claimperiodupto     =  ls_entity-claimperiodupto.
      ls_header-accountingdocument1 =  ls_entity-accountingdocument1.
      ls_header-purchasegroup       =  ls_entity-purchasegroup.
      ls_header-bcd                 =  ls_entity-bcd.
      ls_header-cess                =  ls_entity-cess.
      ls_header-addduty             =  ls_entity-addduty.
      ls_header-others              =  ls_entity-others.
      ls_header-remarks             =  ls_entity-remarks.
      ls_header-othersded           =  ls_entity-othersded.
      ls_header-lrno                =  ls_entity-lrno.
      ls_header-dlvasperpo          =  ls_entity-dlvasperpo.
      ls_header-lrdate              =  ls_entity-lrdate.
      ls_header-advance             =  ls_entity-advance.
      ls_header-paymentdt           =  ls_entity-paymentdt.
      ls_header-amtpaid             =  ls_entity-amtpaid.
      ls_header-man                 =  ls_entity-man.
      ls_header-creationdate        =  ls_entity-creationdate.
      ls_header-createdby           =  ls_entity-createdby.
      ls_header-taxrb               =  ls_entity-taxrb.
      ls_header-freightrb           =  ls_entity-freightrb.
      ls_header-billrb              =  ls_entity-billrb.
      ls_header-netamtpay           =  ls_entity-netamtpay.
      ls_header-mop                 =  ls_entity-mop.
      ls_header-subtot              =  ls_entity-subtot.
      ls_header-subtotded           =  ls_entity-subtotded.
      ls_header-pracancel           =  ls_entity-pracancel.
      ls_header-dedremarks          =  ls_entity-dedremarks.
      ls_header-retention1          =  ls_entity-retention.
      ls_header-prepby              =  ls_entity-prepby.
      ls_header-prepon              =  ls_entity-prepon.
      ls_header-paytermdesc         =  ls_entity-paytermdesc.
      ls_header-packagingamount     =  ls_entity-packagingamount.
      ls_header-supplierinvdocdt    =  ls_entity-supplierinvdocdt.
      ls_header-supplierinvoiceidbyinvcgparty = ls_entity-supplierinvoiceidbyinvcgparty.
      ls_header-mandate = ls_entity-mandate.
      APPEND VALUE #(
     %cid = ls_entity-%cid
     pra_ref_no   = ls_header-pra_ref_no
   ) TO mapped-z_pra_datadef.

    ENDLOOP.

    IF ls_header IS NOT INITIAL.
      MODIFY zpratable FROM @ls_header.
    ENDIF.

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

CLASS lsc_z_pra_datadef DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_z_pra_datadef IMPLEMENTATION.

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
