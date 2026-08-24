CLASS lhc_zi_workflowhead DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PUBLIC SECTION.

    CLASS-DATA : ls_header    TYPE zdb_app_head,
                 lt_item      TYPE TABLE OF zdb_app_item,
                 lt_itemrej   TYPE TABLE OF zdb_app_item,
                 lt_rejection TYPE TABLE OF zdb_rej_history.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_workflowhead RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_workflowhead RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zi_workflowhead.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_workflowhead.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_workflowhead.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_workflowhead RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_workflowhead.

    METHODS rba_item FOR READ
      IMPORTING keys_rba FOR READ zi_workflowhead\_item FULL result_requested RESULT result LINK association_links.

    METHODS cba_item FOR MODIFY
      IMPORTING entities_cba FOR CREATE zi_workflowhead\_item.

ENDCLASS.

CLASS lhc_zi_workflowhead IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.
    LOOP AT entities INTO DATA(ls_entity).

      ls_header-message = 'Records Inserted Sucessfully'.
      ls_header-nfa = ls_entity-nfa.
      ls_header-purchaseorder = ls_entity-purchaseorder.
*      SELECT SINGLE * FROM zdbworkflow_nfa  WHERE nfa = @ls_header-nfa INTO  @DATA(ls_head).
*      ls_header-purchaseorder = ls_head-purchaseorder.
      APPEND VALUE #(
                    %cid = ls_entity-%cid
                    purchasinggroup   = ls_entity-purchasinggroup
                    nfa = ls_entity-nfa
                    purchaseorder = ls_entity-purchaseorder
                    message = ls_header-message
                    ) TO mapped-zi_workflowhead.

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

  METHOD rba_item.
  ENDMETHOD.

  METHOD cba_item.
    DELETE FROM zdb_app_item.
    SELECT * FROM zdb_app_item  WHERE nfa = @ls_header-nfa INTO TABLE @lt_item.

    LOOP AT entities_cba[ 1 ]-%target INTO DATA(ls_item).
      IF lt_item IS NOT INITIAL.
        READ TABLE lt_item ASSIGNING FIELD-SYMBOL(<ls_approval>) WITH KEY nfa = ls_item-nfa
                                                           purchasinggroup = ls_item-purchasinggroup
                                                           level_no = ls_item-levelno.
*                                                         user_name = ls_item-username.
        IF sy-subrc IS INITIAL.
          <ls_approval>-appstatus       = ls_item-approvalind.
          <ls_approval>-rejstatus       = ls_item-rejectionind.
          <ls_approval>-createdat       = <ls_approval>-user_name."ls_item-createdat.
*          <ls_approval>-createdby       = ls_item-createdby.
*          <ls_approval>-rejectedby      = ls_item-rejectedby.
*          <ls_approval>-rejectedat      = ls_item-rejectedat.
*          <ls_approval>-rejectionrsn    = ls_item-rejectionreason.

          IF <ls_approval>-rejstatus    = abap_true.
            APPEND <ls_approval> TO lt_itemrej.
          ENDIF.

          UPDATE zdb_app_item SET appstatus    =  @<ls_approval>-appstatus ,
                                  rejstatus    =  @<ls_approval>-rejstatus,
                                  rejectedby   =  @<ls_approval>-rejectedby,
                                  rejectedat   =  @<ls_approval>-rejectedat,
                                  rejectionrsn =  @<ls_approval>-rejectionrsn
                         WHERE    nfa          =  @<ls_approval>-nfa
                          AND   level_no       =  @<ls_approval>-level_no.
        ENDIF.
      ENDIF.
    ENDLOOP.
    IF lt_itemrej IS INITIAL.
*      MODIFY zdbworkflow_nfa FROM TABLE @lt_item.
*      MODIFY  zdbworkflow_head FROM @ls_header.
    ELSE.
      LOOP AT lt_itemrej INTO DATA(ls_itemrej).
        APPEND VALUE #( nfa             = ls_itemrej-nfa
                        purchasinggroup = ls_itemrej-purchasinggroup
                        users           = ls_itemrej-users
                        level_no        = ls_itemrej-level_no
                        rejectionrsn    = ls_itemrej-rejectionrsn
                        rejectedby      = ls_itemrej-rejectedby
                        rejectedat      = ls_itemrej-rejectedat
                        ) TO lt_rejection.
      ENDLOOP.
      MODIFY zdb_rej_history FROM TABLE @lt_rejection.

      UPDATE zdb_app_item SET appstatus  = '',
                                    rejstatus    = '',
                                    rejectedby   = '',
                                    rejectedat   = '00000000',
                                    rejectionrsn = ''
                                    WHERE    nfa = @ls_itemrej-nfa.
    ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_workflowitem DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_workflowitem.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_workflowitem.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_workflowitem RESULT result.

    METHODS rba_header FOR READ
      IMPORTING keys_rba FOR READ zi_workflowitem\_header FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_zi_workflowitem IMPLEMENTATION.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD rba_header.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_workflowhead DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_workflowhead IMPLEMENTATION.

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
