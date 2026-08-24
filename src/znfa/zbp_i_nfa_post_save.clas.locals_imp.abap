CLASS lhc_zi_nfa_post_save DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PUBLIC SECTION.

    CLASS-DATA : ls_header  TYPE znfa_header,
                 lt_item    TYPE TABLE OF znfa_item,
                 lt_release TYPE TABLE OF zdbworkflow_nfa.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_nfa_post_save RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_nfa_post_save RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zi_nfa_post_save.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_nfa_post_save.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_nfa_post_save.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_nfa_post_save RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_nfa_post_save.

    METHODS rba_item FOR READ
      IMPORTING keys_rba FOR READ zi_nfa_post_save\_item FULL result_requested RESULT result LINK association_links.

    METHODS cba_item FOR MODIFY
      IMPORTING entities_cba FOR CREATE zi_nfa_post_save\_item.

ENDCLASS.

CLASS lhc_zi_nfa_post_save IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD create.




    LOOP AT entities INTO DATA(ls_entity).

      IF ls_entity-nfa IS  INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
               EXPORTING
                 nr_range_nr       = '01'
                 object            = 'ZNFA_RANGE'
                 quantity          = 1
               IMPORTING
                 number            = DATA(lv_pur_id)
                 returncode        = DATA(lv_subrc)
                 returned_quantity = DATA(lv_total_quantity)
             ).

            ls_header-nfa            = |{ lv_pur_id ALPHA = OUT }|.
            ls_header-client         = sy-mandt.
            ls_header-purchasedoc    = ls_entity-purchasedoc.
            ls_header-notedate       = ls_entity-notedate.
            ls_header-item           = ls_entity-item.
            ls_header-projectno      = ls_entity-projectno.
            ls_header-projectname    = ls_entity-projectname.
            ls_header-purchasereq    = ls_entity-purchasereq.
            ls_header-wbselement     = ls_entity-wbselement.
            ls_header-vendorreqref   = ls_entity-vendorreqref.
            ls_header-currency       = ls_entity-currency.
            ls_header-approvalamt    = ls_entity-approvalamt.
            ls_header-podate         = ls_entity-podate.
            ls_header-povalue        = ls_entity-povalue.
            ls_header-budget_wbs     = ls_entity-budgetwbs.
            ls_header-poorg          = ls_entity-poorg.
            ls_header-pogroup        = ls_entity-pogroup.
            ls_header-vendor         = |{ ls_entity-vendor ALPHA = IN }|.
            ls_header-vendorname     = ls_entity-vendorname.
            ls_header-paytermsasper  = ls_entity-paytermsasper.
            ls_header-paytermsactual = ls_entity-paytermsactual.
            ls_header-edcgstasper    = ls_entity-edcgstasper.
            ls_header-edcgstactua    = ls_entity-edcgstactua.
            ls_header-taxasper       = ls_entity-taxasper.
            ls_header-taxactua       = ls_entity-taxactua.
            ls_header-igstasper      = ls_entity-igstasper.
            ls_header-igstactua      = ls_entity-igstactua.
            ls_header-pandfasper     = ls_entity-pandfasper.
            ls_header-pandfactua     = ls_entity-pandfactua.
            ls_header-longtext       = ls_entity-longtext.
            ls_header-createdby      = sy-uname.
            ls_header-createdname    = sy-uname.
            ls_header-createdt       = sy-datum.
            ls_header-createdtime    = sy-uzeit.


          CATCH cx_nr_object_not_found.
          CATCH cx_number_ranges.
        ENDTRY.

      ELSE.

        ls_header-nfa            = |{ ls_entity-nfa ALPHA = IN }|.

        SELECT SINGLE * FROM znfa_header WHERE nfa = @ls_entity-nfa INTO @DATA(ls_nfaheader).
        ls_header-client         = sy-mandt.
        ls_header-purchasedoc    = ls_entity-purchasedoc.
        ls_header-notedate       = ls_entity-notedate.
        ls_header-item           = ls_entity-item.
        ls_header-projectno      = ls_entity-projectno.
        ls_header-projectname    = ls_entity-projectname.
        ls_header-purchasereq    = ls_entity-purchasereq.
        ls_header-wbselement     = ls_entity-wbselement.
        ls_header-vendorreqref   = ls_entity-vendorreqref.
        ls_header-currency       = ls_entity-currency.
        ls_header-approvalamt    = ls_entity-approvalamt.
        ls_header-podate         = ls_entity-podate.
        ls_header-povalue        = ls_entity-povalue.
        ls_header-budget_wbs     = ls_entity-budgetwbs.
        ls_header-poorg          = ls_entity-poorg.
        ls_header-pogroup        = ls_entity-pogroup.
        ls_header-vendor         = |{ ls_entity-vendor ALPHA = IN }|.
        ls_header-vendorname     = ls_entity-vendorname.
        ls_header-paytermsasper  = ls_entity-paytermsasper.
        ls_header-paytermsactual = ls_entity-paytermsactual.
        ls_header-edcgstasper    = ls_entity-edcgstasper.
        ls_header-edcgstactua    = ls_entity-edcgstactua.
        ls_header-taxasper       = ls_entity-taxasper.
        ls_header-taxactua       = ls_entity-taxactua.
        ls_header-igstasper      = ls_entity-igstasper.
        ls_header-igstactua      = ls_entity-igstactua.
        ls_header-pandfasper     = ls_entity-pandfasper.
        ls_header-pandfactua     = ls_entity-pandfactua.
        ls_header-longtext       = ls_entity-longtext.
        ls_header-createdby      = ls_nfaheader-createdby.
        ls_header-createdname    = ls_nfaheader-createdname.
        ls_header-createdt       = ls_nfaheader-createdt.
        ls_header-createdtime    = ls_nfaheader-createdtime.
        ls_header-lastchangeddby = sy-uname.
        ls_header-lastchangeddt  = sy-datum.
        ls_header-lastchangedname = sy-uname.
        ls_header-lastchangedtime = sy-uzeit.
      ENDIF.

    ENDLOOP.
    IF ls_header-nfa IS NOT INITIAL.
      SELECT * FROM znfa_release_stg WHERE purchasinggroup = @ls_header-pogroup INTO TABLE @DATA(lt_rel).
      SELECT * FROM i_businessuser INTO TABLE @DATA(lt_user).
*      LOOP AT lt_rel INTO DATA(ls_rel).
*
*        APPEND VALUE #( client = sy-mandt
*                        nfa = ls_header-nfa
*                        purchasinggroup = ls_rel-purchasinggroup
*                        users = ls_rel-users
*                        level_no = ls_rel-level_no
*                        nextuser = ''
*                        approvedstatus = ''
*                        rejection = ''
*                        user_name = '' ) TO lt_release.
*      ENDLOOP.

      lt_release = VALUE #(
        FOR ls_rel IN lt_rel
         LET ls_user = VALUE #( lt_user[ userid = ls_rel-users ] OPTIONAL )
         IN
        ( client           = sy-mandt
          nfa              = ls_header-nfa
          purchasinggroup  = ls_rel-purchasinggroup
          purchaseorder    = |{ ls_entity-purchasedoc  ALPHA = IN }|
          users            = ls_rel-users
          level_no         = ls_rel-level_no
          nextuser         = ''
          approvedstatus   = ''
          rejection        = ''
          user_name        = ls_user-personfullname ) ).
      MODIFY zdb_app_item FROM TABLE @lt_release.

    ENDIF.
    APPEND VALUE #(
   %cid = ls_entity-%cid
   nfa   = ls_header-nfa
   purchasedoc = ls_header-purchasedoc
 ) TO mapped-zi_nfa_post_save.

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

    LOOP AT entities_cba[ 1 ]-%target INTO DATA(ls_item).
      APPEND VALUE #(  client           = sy-mandt
                       nfa              = ls_header-nfa
                       purchasedoc      = ls_item-purchasedoc
                       purchasedocitem  = ls_item-purchasedocitem
                       materialcode     = ls_item-materialcode
                       materialdesc     = ls_item-materialdesc
                       actualqty        = ls_item-actualqty
                       uom              = ls_item-uom
                       amended_qty      = ls_item-amendedqty
                       auom             = ls_item-auom
                       unitprice        = ls_item-unitprice
                       actualpoprice    = ls_item-actualpoprice
                       amendedunitprice = ls_item-amendedunitprice
                       actualtaxcode    = ls_item-actualtaxcode
                       taxdesc          = ls_item-taxdesc
                       taxamount        = ls_item-taxamount
                       amendedtaxcode   = ls_item-amendedtaxcode ) TO lt_item.

      APPEND VALUE #( %cid          = ls_item-%cid
                      nfa           = ls_header-nfa
                      purchasedoc   = ls_header-purchasedoc
                    ) TO mapped-zi_nfa_post_item_save.
    ENDLOOP.

    MODIFY znfa_header FROM @ls_header.
    MODIFY znfa_item FROM TABLE @lt_item.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_nfa_post_item_save DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_nfa_post_item_save.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_nfa_post_item_save.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_nfa_post_item_save RESULT result.

    METHODS rba_header FOR READ
      IMPORTING keys_rba FOR READ zi_nfa_post_item_save\_header FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_zi_nfa_post_item_save IMPLEMENTATION.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD rba_header.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_nfa_post_save DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_nfa_post_save IMPLEMENTATION.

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
