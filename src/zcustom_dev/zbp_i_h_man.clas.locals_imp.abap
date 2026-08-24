CLASS lhc_ZI_H_MAN DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    CLASS-DATA : lt_item TYPE TABLE OF zman_master_item,
                 ls_item TYPE zman_master_item.

    CLASS-DATA :  ls_header TYPE zman_master.


    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_h_man RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_h_man RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zi_h_man.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_h_man.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_h_man.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_h_man RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_h_man.

    METHODS rba_Item FOR READ
      IMPORTING keys_rba FOR READ zi_h_man\_Item FULL result_requested RESULT result LINK association_links.

    METHODS cba_Item FOR MODIFY
      IMPORTING entities_cba FOR CREATE zi_h_man\_Item.

ENDCLASS.

CLASS lhc_ZI_H_MAN IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
    DATA : ls_man        TYPE zman_master,
           lt_man        TYPE TABLE OF zman_master,
           lv_man        TYPE i,
           i_destination TYPE REF TO if_http_destination.





        LOOP AT entities INTO DATA(ls_Entity).

    IF ls_entity-man IS  INITIAL.
      TRY.
          cl_numberrange_runtime=>number_get(
             EXPORTING
               nr_range_nr       = '02'
               object            = 'ZMAN_NUM'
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
      ls_header-man =   |{ lv_pur_id ALPHA = IN }|.
    ELSE.
      ls_header-man = ls_entity-Man.
    ENDIF.


      ls_header-man = ls_header-Man.
      ls_header-banfn = ls_entity-Banfn.
      ls_header-cancel  = ls_entity-cancel.
      ls_header-item_text = ls_entity-ItemText.
      ls_header-prop_date = ls_entity-PropDate.
      ls_header-pre_by = ls_entity-PreBy.
      ls_header-reference = ls_entity-Reference.
      ls_header-reason = ls_entity-Reason.
      ls_header-remarks = ls_entity-Remarks.
      ls_header-repeat_order = ls_entity-RepeatOrder.
      ls_header-purgrp = ls_entity-purgrp.
       APPEND VALUE #(
      %cid = ls_entity-%cid
      man  = ls_header-man
    ) TO mapped-zi_h_man.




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

  METHOD rba_Item.

    LOOP   AT keys_rba INTO DATA(ls_entity).
      ls_item-man = ls_entity-Man.
      ls_item-banfn = ls_entity-Banfn.


      APPEND ls_item TO lt_item.
      CLEAR : lt_item.
    ENDLOOP.

*  modIFY zman_master_item FROM TABLE @lt_item.
    CLEAR lt_item.
  ENDMETHOD.

  METHOD cba_Item.

***********************************************************************

 IF ls_header IS NOT INITIAL.



    LOOP   AT entities_cba[ 1 ]-%target INTO DATA(ls_entity).
      ls_item-man = ls_header-man.
      ls_item-banfn = ls_entity-Banfn.
      ls_item-rfqitem = ls_entity-Rfqitem.
      ls_item-quantity = ls_entity-Quantity.
      ls_item-quotation = ls_entity-quotation.
      ls_item-matnr = ls_entity-Matnr.
      ls_item-purchase_requisition = ls_entity-PurchaseRequisition.
      ls_item-purchase_requisition_item = ls_entity-PurchaseRequisitionItem.
      ls_item-amount = ls_entity-Amount.
      ls_item-approved_vendor = ls_entity-ApprovedVendor.
      ls_item-baseunit  = ls_entity-Baseunit.
      ls_item-client_approved_vendor  = ls_entity-ClientApprovedVendor.
      ls_item-delivery_offered_date = ls_entity-DeliveryOfferedDate.
      ls_item-delivery_required_date = ls_entity-DeliveryRequiredDate.
      ls_item-guarantee_warranty_period = ls_entity-GuaranteeWarrantyPeriod.
        ls_item-project = ls_entity-Project.
        ls_item-projectdescription = ls_entity-Projectdescription.
        ls_item-wbs_element = ls_entity-WbsElement.
        ls_item-last_po_no = ls_entity-LastPoNo.
        ls_item-old_po_price = ls_entity-OldPoPrice.
        ls_item-supplier = ls_entity-Supplier.
        ls_item-suppliername = ls_entity-Suppliername.
        ls_item-targetamount = ls_entity-Targetamount.
        ls_item-final_rate = ls_entity-FinalRate.
        ls_item-project = ls_entity-Project.
        ls_item-offer_validity_date = ls_entity-OfferValidityDate.
        ls_item-liquideted_damages = ls_entity-LiquidetedDamages.
        ls_item-price_variation = ls_entity-PriceVariation.
        ls_item-supplier_code = ls_entity-SupplierCode.
        ls_item-supplier_des = ls_entity-SupplierDes.
        ls_item-supplier_rate_unit = ls_entity-SupplierRateUnit.
        ls_item-recommened = ls_entity-Recommened.
        ls_item-productname = ls_entity-Productname.
        ls_item-qc_variation = ls_entity-QcVariation.
        ls_item-deviation = ls_entity-Deviation.
      APPEND ls_item TO lt_item.
      CLEAR : lS_item.
*      APPEND VALUE #(
*     %cid = ls_entity-%cid
*     man  = ls_entity-man
*   ) TO mapped-zi_i_man .
APPEND VALUE #(
  %cid = ls_entity-%cid
   MAN = ls_entity-Man
  %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-success
            text     = |Record { ls_entity-man } created successfully|
          )
) TO reported-zi_i_man.


*DELETE FROM zman_master .
*deleTE FROM zman_master_item.
*MODIFY mapped-zi_h_man FROM VALUE #(
*  %cid = ls_entity-%cid
*  man  = ls_header-man
*).
*
*MODIFY mapped-zi_i_man FROM VALUE #(
*  %cid = ls_entity-%cid
*  man  = ls_header-man
*).


    ENDLOOP.

ENDIF.



IF ls_header IS NOT INITIAL.

  MODIFY ZMAN_MASTER FROM @ls_header.
  modIFY zman_master_item FROM TABLE @lt_item.
  ENDIF.
    CLEAR lt_item.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZI_I_MAN DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_i_man.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_i_man.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_i_man RESULT result.

    METHODS rba_Header FOR READ
      IMPORTING keys_rba FOR READ zi_i_man\_Header FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_ZI_I_MAN IMPLEMENTATION.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD rba_Header.

    DATA : ls_man        TYPE zman_master,
           lt_man        TYPE TABLE OF zman_master,
           lv_man        TYPE i,
           i_destination TYPE REF TO if_http_destination.

*
*SELECT MAX( ZMAN ) AS VALUE FROM zman_master INTO TABLE @DATA(LS_MAX).
*READ TABLE ls_max INTO DATA(lv_man1) INDEX 1.
*
*
    LOOP AT keys_rba INTO DATA(ls_Entity).
**********************************************************************
*try.
*   cl_numberrange_runtime=>number_get(
*      EXPORTING
*        nr_range_nr       = '01'
*        object            = 'ZMAN_NUM'
*        quantity          = 1
*      IMPORTING
*        number            = data(lv_pur_id)
*        returncode        = DATA(lv_subrc)
*        returned_quantity = DATA(lv_total_quantity)
*    ).
*  CATCH cx_nr_object_not_found.
*  CATCH cx_number_ranges.
*ENDTRY.
*
**********************************************************************
      IF ls_entity IS NOT INITIAL.
        ls_man-banfn = ls_entity-Banfn.
        ls_man-man = ls_entity-man.
        ls_man-banfn = ls_entity-banfn.
*ls_man-remarks = ls_entity-remarks.
*
*ls_entity-zman = lv_man + 1.
*ls_man-zman = ls_entity-zman .
*append ls_man TO lt_man.
*CLEAR : ls_man.
      ENDIF.
    ENDLOOP.
*
*insert zman_master from TABLE @lt_man[].
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_H_MAN DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_H_MAN IMPLEMENTATION.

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
