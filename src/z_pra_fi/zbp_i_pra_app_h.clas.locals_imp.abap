CLASS lhc_ZI_PRA_APP_H DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PUBLIC SECTION .

    CLASS-DATA : ls_header TYPE zpra_approval_h,
                 ls_item   TYPE zpra_approval_i,
                 lt_item   TYPE TABLE OF  zpra_approval_i.

  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pra_app_h RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_pra_app_h RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zi_pra_app_h.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_pra_app_h.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_pra_app_h.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_pra_app_h RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_pra_app_h.

    METHODS rba_Item FOR READ
      IMPORTING keys_rba FOR READ zi_pra_app_h\_Item FULL result_requested RESULT result LINK association_links.

    METHODS cba_Item FOR MODIFY
      IMPORTING entities_cba FOR CREATE zi_pra_app_h\_Item.

ENDCLASS.

CLASS lhc_ZI_PRA_APP_H IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.

    LOOP AT entities INTO DATA(ls_Entity).
      ls_header-pra_ref_no = ls_entity-PraRefNo.

      ls_header-purchasinggroup   = ls_entity-Purchasinggroup.
      ls_header-invoiceno    = ls_entity-InvoiceNo.
      ls_header-reject_ind   = ls_entity-RejectInd.
      IF ls_header-reject_ind IS NOT  INITIAL.
        ls_header-reject_on = sy-datum.
      ENDIF.

      IF ls_entity-ApprovalNo IS INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
               EXPORTING
                 nr_range_nr       = '30'
                 object            = 'ZPRA_APP'
                 quantity          = 1
               IMPORTING
                 number            = DATA(lv_app_id)
                 returncode        = DATA(lv_subrc)
                 returned_quantity = DATA(lv_total_quantity)
             ).
          CATCH cx_nr_object_not_found.
          CATCH cx_number_ranges.
        ENDTRY.
        ls_header-approval_no = |{ lv_app_id ALPHA = OUT }|.
      ELSE.
        ls_header-approval_no = ls_entity-ApprovalNo.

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

  METHOD rba_Item.
  ENDMETHOD.

  METHOD cba_Item.

    IF ls_header IS NOT INITIAL.

      LOOP   AT entities_cba[ 1 ]-%target INTO DATA(ls_entity).
        ls_item-pra_ref_no = ls_entity-PraRefNo.
        ls_item-approval_no = ls_header-approval_no.
        ls_item-reject_ind = ls_entity-RejectInd.
        IF ls_item-reject_ind IS NOT INITIAL.
          ls_item-reject_on = sy-datum.
        ENDIF.
        ls_item-rej_remarks = ls_entity-RejRemarks.
        ls_item-purchasinggroup = ls_entity-Purchasinggroup.
        ls_item-invoiceno = ls_entity-InvoiceNo.
        ls_item-level_no = ls_entity-LevelNo.

        SELECT  * FROM zpra_approval_i
        WHERE pra_ref_no = @ls_entity-PraRefNo AND level_no = @ls_entity-LevelNo AND status = 'X'
        INTO TABLE @DATA(it_status).
        IF sy-subrc = 0.
          SORT it_status DESCENDING BY pra_ref_no.
          READ TABLE it_status INTO DATA(wa_status)  INDEX 1.
          ls_item-status = wa_status-status.
          ls_item-approved_by = wa_status-Approved_By.
          ls_item-approved_on = wa_status-Approved_On.
          ls_item-approvername = wa_status-Approvername.
          ls_item-change_on = wa_status-Change_On.
          ls_item-change_by = wa_status-Change_By.
          CLEAR : wa_status.
        ELSE.
          ls_item-status = ls_entity-Status.
          ls_item-approved_by = ls_entity-ApprovedBy.
          ls_item-approved_on = ls_entity-ApprovedOn.
          ls_item-approvername = ls_entity-Approvername.
          ls_item-change_on = ls_entity-ChangeOn.
          ls_item-change_by = ls_entity-ChangeBy.
        ENDIF.

        APPEND ls_item TO lt_item.
        CLEAR : ls_item, ls_entity.
      ENDLOOP.

      IF ls_header IS NOT INITIAL.

*        DELETE FROM zpra_approval_h.
*        DELETE FROM zpra_approval_i.

        MODIFY zpra_approval_h FROM @ls_header.
        MODIFY zpra_APPROVAL_i FROM TABLE @lt_item.
      ENDIF.

      CLEAR lt_item.

    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_ZI_PRA_APP_I DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_pra_app_i.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_pra_app_i.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_pra_app_i RESULT result.

    METHODS rba_Header FOR READ
      IMPORTING keys_rba FOR READ zi_pra_app_i\_Header FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_ZI_PRA_APP_I IMPLEMENTATION.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD rba_Header.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_PRA_APP_H DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_PRA_APP_H IMPLEMENTATION.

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
