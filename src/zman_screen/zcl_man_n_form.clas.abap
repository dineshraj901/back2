CLASS zcl_man_n_form DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

        INTERFACES if_sadl_exit_calc_element_read.
    CLASS-METHODS:
      get_pdf
        IMPORTING
                  Im_banfn         TYPE zc_man_forms-Banfn
                  Im_man       TYPE zc_man_forms_item-Man

        RETURNING VALUE(rt_v_pdf) TYPE xstring
        RAISING
                  cx_fp_fdp_error
                  cx_fp_form_reader
                  cx_fp_ads_util.
    CLASS-DATA: mc_duplicate_call TYPE abap_boolean.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MAN_N_FORM IMPLEMENTATION.


 METHOD if_sadl_exit_calc_element_read~calculate.

    DATA:
      lt_man TYPE STANDARD TABLE OF zc_man_forms INITIAL SIZE 0,
      ls_man TYPE zc_man_forms.

    lt_man = CORRESPONDING #( it_original_data ).

    LOOP AT lt_man ASSIGNING FIELD-SYMBOL(<fs_s_header>).

      "Is attachment required
      IF line_exists( it_requested_calc_elements[ table_line = 'ATTACHMENT' ] ) AND
          mc_duplicate_call IS INITIAL.
        TRY.

            <fs_s_header>-Attachment = get_pdf( EXPORTING im_banfn = <fs_s_header>-banfn
                                              im_man =  <fs_s_header>-Man ).


          CATCH cx_fp_fdp_error cx_fp_form_reader cx_fp_ads_util INTO DATA(lx_data).
            DATA(lv_message) = lx_data->get_text( ).

            "handle exception
        ENDTRY.
      ENDIF.

      <fs_s_header>-filename = |{ <fs_s_header>-Man ALPHA = OUT }_output.pdf|.
      <fs_s_header>-mimetype = 'application/pdf'.

    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_man ).

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
  APPEND to_upper( 'Banfn' ) TO et_requested_orig_elements.
    APPEND to_upper( 'Man' ) TO et_requested_orig_elements.

  ENDMETHOD.


  METHOD get_pdf.
   mc_duplicate_call = abap_true.
    DATA(lo_fdp_api) = cl_fp_fdp_services=>get_instance(
      iv_max_depth          = 1
      iv_service_definition = 'ZSRV_FORM_MAN_N' ).
*********************************form logic define************************

DATA : ls_header type zman_master,
       ls_item type zman_master_item,
       lt_item  type TABLE of zman_master_item.


DATA : LS_H1 TYPE zc_header_man_n_form,
       LS_IT TYPE zc_item_man_n_form,
       LT_IT TYPE table of zc_item_man_n_form.


SELECT SINGLE * from zman_master WHERE banfn = @im_banfn and man = @im_man
                          INTO @ls_header.


SELECT * from zman_master_item WHERE banfn = @im_banfn and man = @im_man
                          Into TABLE @lt_item.



SELECT * FROM zc_man_supplier_supplier WHERE man = @im_man AND banfn = @im_banfn
                                    INTO TABLE @DATA(LT_SUPP).





********************************************
READ TABLE   lt_item INTO  ls_item INDEX 1.


ls_h1-Banfn = ls_header-banfn.
ls_h1-Man = ls_header-man.

IF ls_header-item_text CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_header-item_text WITH 'and'.
ENDIF.

ls_h1-ItemText = ls_header-item_text.
ls_h1-Reference = ls_header-reference.
ls_h1-RepeatOrder = ls_header-repeat_order.
ls_h1-project = ls_item-project.

IF ls_item-projectdescription CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_item-projectdescription WITH 'and'.
ENDIF.


ls_h1-projectname = ls_item-projectdescription.
ls_h1-prno = ls_item-purchase_requisition.
ls_h1-wbselement = ls_item-wbs_element.
ls_h1-PropDate = ls_header-prop_date.
ls_h1-prepare_by = ls_header-pre_by.

IF ls_h1-Remarks CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_h1-Remarks WITH 'and'.
ENDIF.
ls_h1-Remarks = ls_header-remarks.

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
data : lv_supp1 type char30,
       lv_supp2 type char30,
       lv_supp3 type char30,
       lv_sgst1 TYPE char30,
       lv_igst1 TYPE char30,
       lv_cgst1 TYPE char30,
       lv_sgst2 TYPE char30,
       lv_igst2 TYPE char30,
       lv_cgst2 TYPE char30,
       lv_sgst3 TYPE char30,
       lv_igst3 TYPE char30,
       lv_cgst3 TYPE char30.

data : lv_dis1 type char10,
       lv_dis2 type char10,
       lv_dis3 type char10,
       lv_final_dis1 type char10,
       lv_final_dis2 type char10,
       lv_final_dis3 type char10.


data : lv_pack1 type char10,
       lv_pack2 type char10,
       lv_pack3 type char10,
       lv_final_pack1 type char10,
       lv_final_pack2 type char10,
       lv_final_pack3 type char10.

 data : lv_fri1 type char10,
       lv_fri2 type char10,
       lv_fri3 type char10,
       lv_final_fri1 type char10,
       lv_final_fri2 type char10,
       lv_final_fri3 type char10,
       lv_friqty1 type char10,
       lv_friqty2 type char10,
       lv_friqty3 type char10.

data : lv_testch1 type char10,
        lv_testch2 type char10,
         lv_testch3 type char10.

data : lv_insp1 type char10,
        lv_insp2 type char10,
         lv_insp3 type char10.



data : lv_other1 type char10,
        lv_other2 type char10,
         lv_other3 type char10.



 data : lv_INCDOC1 type char10,
        lv_INCDOC2 type char10,
         lv_INCDOC3 type char10.
*

 data :  LV_FRIREINV1 type char10,
         LV_FRIREINV2 type char10,
         LV_FRIREINV3 type char10.


 data :  LV_recustgov1 type char10,
         LV_recustgov2 type char10,
         LV_recustgov3 type char10.

*   data : lv_IGST1 type char10,
*        lv_IGST2 type char10,
*         lv_IGST3 type char10.

"SUPPLIER 1
READ TABLE lt_supp INTO DATA(LS_SUPP1) INDEX 1.
"SUPPLIER 1
READ TABLE lt_supp INTO DATA(LS_SUPP2) INDEX 2.

READ TABLE lt_supp INTO DATA(LS_SUPP3) INDEX 3.


"loop the data based on material
LOOP AT lt_item INTO DATA(ls_item1)  GROUP BY ( matnr = ls_item1-matnr RFQITEM = ls_item1-rfqitem  ) ASCENDING
         ASSIGNING FIELD-SYMBOL(<fs_group>).



LOOP AT GROUP  <fs_group> ASSIGNING FIELD-SYMBOL(<fs_get>).


ls_it-matnr =  |{ <fs_get>-matnr } { <fs_get>-productname }|.
ls_it-quality = |{ <fs_get>-quantity } { <fs_get>-baseunit }|.
IF <fs_get>-productname CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN <fs_get>-productname WITH 'and'.
ENDIF.

ls_it-matdesc = <fs_get>-productname.
DATA(LV_PO) = <fs_get>-last_po_no.
ls_it-last_po_price = <fs_get>-old_po_price.
SELECT SINGLE * from I_PurchaseOrderAPI01 WHERE PurchaseOrder = @lv_po INTO @data(ls_date).
if ls_date-purchaseorderdate is NOT INITIAL.
ls_it-last_po_date = |{ ls_date-purchaseorderdate+6(2) }.{ ls_date-purchaseorderdate+4(2) }.{ ls_date-purchaseorderdate(4) }|.
CONCATENATE lv_po ls_it-last_po_date INTO ls_it-last_po SEPARATED BY ' '.
ENDIF.





if LS_SUPP1-supplier = <fs_get>-supplier.
ls_it-s1_amount = <fs_get>-amount.
ls_it-s1_final_rate = <fs_get>-final_rate.
ls_it-s1_initial_rate = <fs_get>-targetamount.
lv_dis1 =  ( <fs_get>-targetamount - <fs_get>-final_rate  ) * <fs_get>-quantity.
*( <fs_get>-amount * <fs_get>-discount_per / 100 ) + <fs_get>-discount_val.
lv_pack1 = ( <fs_get>-amount * <fs_get>-packing_per / 100 ) + <fs_get>-packing_val.
lv_fri1 = ( <fs_get>-amount * <fs_get>-freight_per / 100 ) + <fs_get>-freight_val.
lv_friqty1 = <fs_get>-freight_qty * <fs_get>-quantity.
lv_testch1 = <fs_get>-testing_val + lv_testch1.
lv_insp1 = <fs_get>-inspection_val + lv_insp1.
lv_other1 = <fs_get>-other_charges + lv_other1.
lv_incdoc1 = <fs_get>-docchar_val + lv_incdoc1.
lv_frireinv1 = <fs_get>-loading_val + lv_frireinv1.
 LV_recustgov1 = <fs_get>-cutting_val +  LV_recustgov1.
IF <fs_get>-taxcode = 'A0'
 OR <fs_get>-taxcode = 'AA'
 OR <fs_get>-taxcode = 'AB'
 OR <fs_get>-taxcode = 'AC'
 OR <fs_get>-taxcode = 'AD'
 OR <fs_get>-taxcode = 'AI'
 OR <fs_get>-taxcode = 'AJ'
 OR <fs_get>-taxcode = 'AK'
 OR <fs_get>-taxcode = 'AL'.
     lv_cgst1 = <fs_get>-taxamount / 2 +  lv_cgst1.
                                ELSE.
      lv_igst1 = <fs_get>-taxamount + lv_igst1.


*CLear : <fs_get>.
ENDIF.

ENDIF.
*if ls_it-s2_amount is INITIAL and ls_it-s1_amount is NOT INITIAL and <fs_get> is not INITIAL .
IF  LS_SUPP2-supplier = <fs_get>-supplier.
ls_it-s2_amount = <fs_get>-amount.
ls_it-s2_final_rate = <fs_get>-final_rate.
ls_it-s2_initial_rate = <fs_get>-targetamount.

lv_dis2  =  (  <fs_get>-targetamount - <fs_get>-final_rate ) * <fs_get>-quantity.
*( <fs_get>-amount * <fs_get>-discount_per / 100 ) + <fs_get>-discount_val.
lv_pack2 = ( <fs_get>-amount * <fs_get>-packing_per / 100 ) + <fs_get>-packing_val.
lv_fri2 = ( <fs_get>-amount * <fs_get>-freight_per / 100 ) + <fs_get>-freight_val.
lv_friqty2 = <fs_get>-freight_qty * <fs_get>-quantity.
lv_testch2 = <fs_get>-testing_val + lv_testch2.
lv_insp2 = <fs_get>-inspection_val + lv_insp2.
lv_other2 = <fs_get>-other_charges + lv_other2.
lv_incdoc2 = <fs_get>-docchar_val + lv_incdoc2.
lv_frireinv2 = <fs_get>-loading_val + lv_frireinv2.
 LV_recustgov2 = <fs_get>-cutting_val +  LV_recustgov2.
IF <fs_get>-taxcode = 'A0'
 OR <fs_get>-taxcode = 'AA'
 OR <fs_get>-taxcode = 'AB'
 OR <fs_get>-taxcode = 'AC'
 OR <fs_get>-taxcode = 'AD'
 OR <fs_get>-taxcode = 'AI'
 OR <fs_get>-taxcode = 'AJ'
 OR <fs_get>-taxcode = 'AK'
 OR <fs_get>-taxcode = 'AL'.
     lv_cgst2 = <fs_get>-taxamount / 2 + lv_cgst2.
                                ELSE.
      lv_igst2 = <fs_get>-taxamount + lv_igst2.


*CLear : <fs_get>.
ENDIF.
ENDIF.

*if ls_it-s3_amount is INITIAL and ls_it-s2_amount is NOT INITIAL  and <fs_get> is not INITIAL..
IF  LS_SUPP3-supplier = <fs_get>-supplier.
ls_it-s3_amount = <fs_get>-amount.
ls_it-s3_final_rate = <fs_get>-final_rate.
ls_it-s3_initial_rate = <fs_get>-targetamount.
lv_dis3 =   (  <fs_get>-targetamount - <fs_get>-final_rate ) * <fs_get>-quantity.
*( <fs_get>-amount * <fs_get>-discount_per / 100 ) + <fs_get>-discount_val.
lv_pack3 = ( <fs_get>-amount * <fs_get>-packing_per / 100 ) + <fs_get>-packing_val.
lv_fri3 = ( <fs_get>-amount * <fs_get>-freight_per / 100 ) + <fs_get>-freight_val.
lv_friqty3 = <fs_get>-freight_qty * <fs_get>-quantity.
lv_testch3 = <fs_get>-testing_val + lv_testch3.
lv_insp3 = <fs_get>-inspection_val + lv_insp3.
lv_other3 = <fs_get>-other_charges + lv_other3.
lv_incdoc3 = <fs_get>-docchar_val + lv_incdoc3.
lv_frireinv3 = <fs_get>-loading_val + lv_frireinv3.
 LV_recustgov3 = <fs_get>-cutting_val +  LV_recustgov3.
IF <fs_get>-taxcode = 'A0'
 OR <fs_get>-taxcode = 'AA'
 OR <fs_get>-taxcode = 'AB'
 OR <fs_get>-taxcode = 'AC'
 OR <fs_get>-taxcode = 'AD'
 OR <fs_get>-taxcode = 'AI'
 OR <fs_get>-taxcode = 'AJ'
 OR <fs_get>-taxcode = 'AK'
 OR <fs_get>-taxcode = 'AL'.
     lv_cgst3 = <fs_get>-taxamount / 2 +  lv_cgst3.
                                ELSE.
      lv_igst3 = <fs_get>-taxamount +  lv_igst3.

   ENDIF.
*CLear : <fs_get>.
ENDIF.







ENDLOOP.


lv_supp1 = ls_it-s1_amount + lv_supp1.
lv_supp2 = ls_it-s2_amount + lv_supp2.
lv_supp3 = ls_it-s3_amount + lv_supp3.
lv_final_dis1 = lv_final_dis1 + lv_dis1.
lv_final_dis2 = lv_final_dis2 + lv_dis2.
lv_final_dis3 = lv_final_dis3 + lv_dis3.
lv_final_pack1 = lv_final_pack1 + lv_pack1.
lv_final_pack2 = lv_final_pack2 + lv_pack2.
lv_final_pack3 = lv_final_pack3 + lv_pack3.
lv_final_fri1 = lv_final_fri1 + lv_fri1 + lv_friqty1.
lv_final_fri2 = lv_final_fri2 + lv_fri2 + lv_friqty2.
lv_final_fri3 = lv_final_fri3 + lv_fri3 + lv_friqty3.
lv_testch1  =  lv_testch1.
lv_testch2  = lv_testch2.
lv_testch3  = lv_testch3.
lv_insp1 =  lv_insp1.
lv_insp2 = lv_insp2.
lv_insp3 =  lv_insp3.
lv_other1 =  lv_other1.
lv_other2 =  lv_other2.
lv_other3 =  lv_other3.
lv_cgst1 =  lv_cgst1.
lv_cgst2 = lv_cgst2.
lv_cgst3 =  lv_cgst3.
lv_igst1 =  lv_igst1.
lv_igst2 = lv_igst2.
lv_igst3 =  lv_igst3.
lv_incdoc1 = lv_incdoc1.
lv_incdoc2 = lv_incdoc2.
lv_incdoc3 = lv_incdoc3.
lv_frireinv1 = lv_frireinv1.
lv_frireinv2 = lv_frireinv2.
lv_frireinv3 = lv_frireinv3.
 LV_recustgov1 =  LV_recustgov1.
 LV_recustgov2 =  LV_recustgov2.
 LV_recustgov3 =  LV_recustgov3.
APPEND ls_it TO LT_IT.
CLear : ls_it.
endloop.


data : lv_quotation type I_SupplierQuotation_Api01-SupplierQuotation.





"SUPPLIER 1
*READ TABLE lt_supp INTO DATA(LS_SUPP1) INDEX 1.
CONDENSE lv_supp1 .
ls_h1-supplier1 = ls_supp1-supplier.
ls_h1-suppliername1 = ls_supp1-suppliername.
ls_h1-suppquo1 = ls_supp1-quotation.

SELECT single * from I_SupplierQuotation_Api01 WHERE SupplierQuotation = @ls_supp1-quotation
into  @data(ls_inco1).
SELECT * from zman_master_item WHERE banfn = @im_banfn and man = @im_man
                          Into TABLE @data(lt_item1).

READ TABLE lt_item1 INto data(ls_suppitem1) WITH KEY supplier = ls_supp1-supplier.
DATA(lv_result) = ( lv_supp1 * ls_item-discount_per / 100 ) + ls_item-discount_val.

ls_h1-s1_curr1         = ls_item-suppcurr.
ls_h1-s1_dis1          =  condense( val =  lv_final_dis1 ).
ls_h1-s1_dis_pri1      = condense( val = lv_supp1 ).
ls_h1-s1_tot           = lv_supp1 .
*- lv_final_dis1 .
CONDENSE ls_h1-s1_tot NO-GAPS.
ls_h1-s1_packfor1      = condense(  lv_final_pack1 ).
ls_h1-s1_friginv       =   condense( val = lv_final_fri1 ).
ls_h1-s1_testchr       =   condense( val = lv_testch1 ).
ls_h1-s1_cus_duty      =   condense( val =  lv_insp1 ).
ls_h1-s1_othercharge   =   condense( val = lv_other1 ).
*ls_h1-s1_edcvb         = .
*ls_h1-s1_cst           = .
ls_h1-s1_cgst          =    condense( val = lv_cgst1 ).
ls_h1-s1_sgst          = condense( val = lv_cgst1 ).
ls_h1-s1_igst          = condense( val = lv_igst1 ).
ls_h1-s1_insudoc       =  condense( val = lv_incdoc1 ).
ls_h1-s1_frireim       =  condense( val = lv_frireinv1 ).
*ls_h1-s1_reimbursecust = .
*ls_h1-s1_evalcost      = .
*ls_h1-s1_vendrate      = .
*ls_h1-s1_venrecomm     = .
*ls_h1-s1_commwbs       = .
*ls_h1-s1_projtotbudget = .
*ls_h1-s1_commit        = .
*ls_h1-s1_saleest       = .
ls_h1-s1_delioff       = ls_suppitem1-delivery_offered_date.
ls_h1-s1_liqdam        = ls_suppitem1-liquideted_damages.
ls_h1-s1_landing       = ls_h1-s1_dis_pri1   + lv_other1 + ls_h1-s1_cgst + ls_h1-s1_sgst +  ls_h1-s1_igst + ls_h1-s1_packfor1  +  ls_h1-s1_friginv + ls_h1-s1_testchr + ls_h1-s1_cus_duty + ls_h1-s1_insudoc  + ls_h1-s1_frireim..
* - ls_h1-s1_dis1
CONDENSE ls_h1-s1_landing NO-GAPS.




ls_h1-s1_reimcust      =  ls_h1-s1_cgst + ls_h1-s1_sgst +  ls_h1-s1_igst .
CONDENSE ls_h1-s1_reimcust NO-GAPS.
ls_h1-s1_evalcost      =  ls_h1-s1_landing - ls_h1-s1_reimcust .
CONDENSE ls_h1-s1_evalcost  NO-GAPS.
ls_h1-s1_delivreq    = ls_suppitem1-delivery_required_date.
ls_h1-s1_offervalid  = ls_suppitem1-offer_validity_date.
IF ls_suppitem1-paymenttermsdesc CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_suppitem1-paymenttermsdesc WITH 'and'.
ENDIF.
ls_h1-s1_payterms    = ls_suppitem1-paymenttermsdesc.
ls_h1-s1_gupero      = ls_suppitem1-guarantee_warranty_period.
IF ls_inco1-IncotermsClassification CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_inco1-IncotermsClassification WITH 'and'.
ENDIF.

ls_h1-s1_suppterms   = ls_inco1-IncotermsClassification.
ls_h1-s1_pricevar    = ls_suppitem1-price_variation..
ls_h1-s1_deviation   = ls_suppitem1-deviation.
ls_h1-s1_qcvari      =  ls_suppitem1-qc_variation.
ls_h1-s1_enexioapp   = ls_suppitem1-approved_vendor.
ls_h1-s1_clinetapp   = ls_suppitem1-client_approved_vendor.


"SUPPLIER 2
*READ TABLE lt_supp INTO DATA(LS_SUPP2) INDEX 2.
CONDENSE lv_supp2 .
SELECT * from zman_master_item WHERE banfn = @im_banfn and man = @im_man
                          Into TABLE @data(lt_item2).

READ TABLE lt_item2 INto data(ls_suppitem2) WITH KEY supplier = ls_supp2-supplier.
DATA(lv_result1) = ( lv_supp2 * ls_item-discount_per / 100 ) + ls_item-discount_val.
ls_h1-suppquo2 = ls_supp2-quotation.

SELECT single * from I_SupplierQuotation_Api01 WHERE SupplierQuotation = @ls_supp2-quotation
into  @data(ls_inco2).

ls_h1-supplier2 = ls_supp2-supplier.
ls_h1-suppliername2 = ls_supp2-suppliername.
ls_h1-s2_curr1         = ls_suppitem2-suppcurr.
ls_h1-s2_dis1          = condense( val = lv_final_dis2 ).
ls_h1-s2_dis_pri1      = condense( val = lv_supp2 ).
ls_h1-s2_tot           = lv_supp2 .
*- lv_final_dis2 .
CONDENSE ls_h1-s2_tot  NO-GAPS.
ls_h1-s2_packfor1      =  condense( val =  lv_final_pack2 ).
ls_h1-s2_friginv       =  condense( val =  lv_final_fri2 ).
ls_h1-s2_testchr       = condense( val = lv_testch2 ).
ls_h1-s2_cus_duty      =  condense( val = lv_insp2 ).
ls_h1-s2_othercharge   =   condense( val =  lv_other2 ).
*ls_h1-s2_edcvb         = .
*ls_h1-s2_cst           = .
ls_h1-s2_cgst          =  condense( val = lv_cgst2 ).
ls_h1-s2_sgst          = condense( val = lv_cgst2 ).
ls_h1-s2_igst          =  condense( val = lv_igst2 ).
ls_h1-s2_insudoc       =   condense( val =  lv_incdoc2 ).
ls_h1-s2_frireim       =   condense( val = lv_frireinv2 ).
*ls_h1-s2_reimbursecust = .
*ls_h1-s2_evalcost      = .
*ls_h1-s2_vendrate      = .
*ls_h1-s2_venrecomm     = .
*ls_h1-s2_commwbs       = .
*ls_h1-s2_projtotbudget = .
*ls_h1-s2_commit        = .
*ls_h1-s2_saleest       = .
ls_h1-s2_delioff       = ls_suppitem2-delivery_offered_date.
ls_h1-s2_liqdam        =  ls_suppitem2-liquideted_damages.
ls_h1-s2_landing       =  ls_h1-s2_dis_pri1  + ls_h1-s2_othercharge + ls_h1-s2_cgst + ls_h1-s2_sgst +  ls_h1-s2_igst + ls_h1-s2_packfor1  +  ls_h1-s2_friginv + ls_h1-s2_testchr + ls_h1-s2_cus_duty + ls_h1-s2_insudoc  + ls_h1-s2_frireim.
*- ls_h1-s2_dis1
CONDENSE ls_h1-s2_landing NO-GAPS.

ls_h1-s2_reimcust      =  ls_h1-s2_cgst + ls_h1-s2_sgst +  ls_h1-s2_igst .
CONDENSE ls_h1-s2_reimcust NO-GAPS.
ls_h1-s2_evalcost      =  ls_h1-s2_landing - ls_h1-s2_reimcust .
CONDENSE ls_h1-s2_evalcost  NO-GAPS.
ls_h1-s2_delivreq    = ls_suppitem2-delivery_required_date.
ls_h1-s2_offervalid  = ls_suppitem2-offer_validity_date.

IF ls_suppitem2-paymenttermsdesc CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_suppitem2-paymenttermsdesc WITH 'and'.
ENDIF.
ls_h1-s2_payterms    = ls_suppitem2-paymenttermsdesc.
ls_h1-s2_gupero      = ls_suppitem2-guarantee_warranty_period.

IF ls_inco2-IncotermsClassification CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_inco2-IncotermsClassification WITH 'and'.
ENDIF.
ls_h1-s2_suppterms   = ls_inco2-IncotermsClassification.
ls_h1-s2_pricevar    = ls_suppitem2-price_variation.
ls_h1-s2_deviation   = ls_suppitem2-deviation.
ls_h1-s2_qcvari      =  ls_suppitem2-qc_variation.
ls_h1-s2_enexioapp   = ls_suppitem2-approved_vendor.
ls_h1-s2_clinetapp   = ls_suppitem2-client_approved_vendor.



"SUPPLIER 3
*READ TABLE lt_supp INTO DATA(LS_SUPP3) INDEX 3.

SELECT * from zman_master_item WHERE banfn = @im_banfn and man = @im_man
                          Into TABLE @data(lt_item3).

READ TABLE lt_item3 INto data(ls_suppitem3) WITH KEY supplier = ls_supp3-supplier.
CONDENSE lv_supp3 .
DATA(lv_result3) = ( lv_supp3 * ls_item-discount_per / 100 ) + ls_item-discount_val.
ls_h1-suppquo3 = ls_supp3-quotation.

SELECT single * from I_SupplierQuotation_Api01 WHERE SupplierQuotation = @ls_supp3-quotation
into  @data(ls_inco3).

ls_h1-supplier3        = ls_supp3-supplier.
ls_h1-suppliername3    = ls_supp3-suppliername.
ls_h1-s3_curr1         =  ls_suppitem3-suppcurr.
ls_h1-s3_dis1          =   condense( val = lv_final_dis3 ).
ls_h1-s3_dis_pri1      = condense( val = lv_supp3 ).
ls_h1-s3_tot           = lv_supp3.
* - lv_final_dis3 .
ls_h1-s3_packfor1      =   condense( val = lv_final_pack3 ).
ls_h1-s3_friginv       =  condense( val = lv_final_fri3 ).
ls_h1-s3_testchr       =  condense( val = lv_testch3 ).
ls_h1-s3_cus_duty      =  condense( val = lv_insp3 ).
ls_h1-s3_othercharge   =  condense( val = lv_other3 ).
*ls_h1-s3_edcvb         = .
*ls_h1-s3_cst           = .
ls_h1-s3_cgst          = condense( val = lv_cgst3 ).
ls_h1-s3_sgst          = condense( val = lv_cgst3 ).
ls_h1-s3_igst          = condense( val = lv_Igst3 ).
ls_h1-s3_insudoc       =  condense( val = lv_incdoc3 ).
ls_h1-s3_frireim       = ls_suppitem3-loading_val.
CONDENSE ls_h1-s3_frireim NO-GAPS.
ls_h1-s3_reimbursecust = condense( val = lv_frireinv3 ).

*ls_h1-s3_vendrate      = .
*ls_h1-s3_venrecomm     = .
*ls_h1-s3_commwbs       = .
*ls_h1-s3_projtotbudget = .
*ls_h1-s3_commit        = .
*ls_h1-s3_saleest       = .
ls_h1-s3_delioff       = ls_suppitem3-delivery_offered_date.
ls_h1-s3_liqdam        =  ls_suppitem3-liquideted_damages.
ls_h1-s3_landing       =  ls_h1-s3_dis_pri1    + ls_h1-s3_othercharge + ls_h1-s3_cgst + ls_h1-s3_sgst +  ls_h1-s3_igst  +  ls_h1-s3_packfor1  +  ls_h1-s3_friginv + ls_h1-s3_testchr + ls_h1-s3_cus_duty + ls_h1-s3_insudoc  + ls_h1-s3_frireim.
*- ls_h1-s3_dis1
CONDENSE ls_h1-s3_landing   NO-GAPS.
ls_h1-s3_reimcust      =  ls_h1-s3_cgst + ls_h1-s3_sgst +  ls_h1-s3_igst .
CONDENSE ls_h1-s3_reimcust NO-GAPS.

ls_h1-s3_evalcost      =  ls_h1-s3_landing - ls_h1-s3_reimcust .
CONDENSE ls_h1-s3_evalcost NO-GAPS.
ls_h1-s3_delivreq    = ls_suppitem3-delivery_required_date.
ls_h1-s3_offervalid  = ls_suppitem3-offer_validity_date.

IF ls_suppitem3-paymenttermsdesc CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_suppitem3-paymenttermsdesc WITH 'and'.
ENDIF.
ls_h1-s3_payterms    = ls_suppitem3-paymenttermsdesc.
ls_h1-s3_gupero      = ls_suppitem3-guarantee_warranty_period.
IF ls_inco3-IncotermsClassification CS '&'.
  REPLACE ALL OCCURRENCES OF '&' IN ls_inco3-IncotermsClassification  WITH 'and'.
ENDIF.

ls_h1-s3_suppterms   = ls_inco3-IncotermsClassification.
ls_h1-s3_pricevar    = ls_suppitem3-price_variation.
ls_h1-s3_deviation   = ls_suppitem3-deviation.
ls_h1-s3_qcvari      =  ls_suppitem3-qc_variation.
ls_h1-s3_enexioapp   = ls_suppitem3-approved_vendor.
ls_h1-s3_clinetapp   = ls_suppitem3-client_approved_vendor.



DATA : S1 TYPE I,
       S2 TYPE I,
       S3 TYPE I.


S1 = ls_h1-s1_evalcost.
S2 = ls_h1-s2_evalcost.
S3 = ls_h1-s3_evalcost.

IF s2 IS INITIAL AND s3 IS INITIAL.

  ls_h1-s1_venoval = 'L1'.

elseIF S3 IS INITIAL.

ls_h1-s1_venoval = COND #(
  WHEN S1 <= S2 THEN 'L1'
  ELSE
  'L2' ).

ls_h1-s2_venoval = COND #(
  WHEN S1 >= S2 THEN 'L1'
  ELSE
  'L2' ).


ELSE.

ls_h1-s1_venoval = COND #(
  WHEN S1 <= S2
   AND S1 <= S3 THEN 'L1'
  WHEN S1 >= S2
   AND S1 >= S3 THEN 'L3'
  ELSE 'L2' ).

ls_h1-s2_venoval = COND #(
  WHEN S2 <= S1
   AND S2 <= S3 THEN 'L1'
  WHEN S2 >= S1
   AND S2 >= S3 THEN 'L3'
  ELSE 'L2' ).

ls_h1-s3_venoval = COND #(
  WHEN S3 <= S1
   AND S3 <= S2 THEN 'L1'
  WHEN S3 >= S1
   AND S3 >= S2 THEN 'L3'
  ELSE 'L2' ).

ENDIF.
data : lv_xml type string.




lv_xml =
|<?xml version="1.0"?>| &&
|<Form version="2">| &&
|<ZC_HEADER_MAN_N_FORM>| &&
|<Man>{ ls_h1-man }</Man>| &&
|<Banfn>{ ls_h1-banfn }</Banfn>| &&
|<PROJECT>{ ls_h1-project }</PROJECT>| &&
|<PROJECTNAME>{ ls_h1-projectname }</PROJECTNAME>| &&
|<Purgrp>{ ls_h1-purgrp }</Purgrp>| &&
|<Remarks>{ ls_h1-remarks }</Remarks>| &&
|<Reason>{ ls_h1-reason }</Reason>| &&
|<PropDate>{ ls_h1-propdate }</PropDate>| &&
|<PreBy>{ ls_h1-preby }</PreBy>| &&
|<ItemText>{ ls_h1-itemtext }</ItemText>| &&
|<RepeatOrder>{ ls_h1-repeatorder }</RepeatOrder>| &&
|<Reference>{ ls_h1-reference }</Reference>| &&
|<Purchaseordertype>{ ls_h1-purchaseordertype }</Purchaseordertype>| &&
|<Purchasingorganization>{ ls_h1-purchasingorganization }</Purchasingorganization>| &&
|<supplier1>{ ls_h1-supplier1 }</supplier1>| &&
|<suppliername1>{ ls_h1-suppliername1 }</suppliername1>| &&
|<city1>{ ls_h1-city1 }</city1>| &&
|<suppquo1>{ ls_h1-suppquo1 }</suppquo1>| &&
|<supplier2>{ ls_h1-supplier2 }</supplier2>| &&
|<suppliername2>{ ls_h1-suppliername2 }</suppliername2>| &&
|<city2>{ ls_h1-city2 }</city2>| &&
|<suppquo2>{ ls_h1-suppquo2 }</suppquo2>| &&
|<supplier3>{ ls_h1-supplier3 }</supplier3>| &&
|<suppliername3>{ ls_h1-suppliername3 }</suppliername3>| &&
|<city3>{ ls_h1-city3 }</city3>| &&
|<suppquo3>{ ls_h1-suppquo3 }</suppquo3>| &&
|<s1_curr1>{ ls_h1-s1_curr1 }</s1_curr1>| &&
|<s1_dis1>{ ls_h1-s1_dis1 }</s1_dis1>| &&
|<s1_dis_pri1>{ ls_h1-s1_dis_pri1 }</s1_dis_pri1>| &&
|<s1_tot>{ ls_h1-s1_tot }</s1_tot>| &&
|<s1_packfor1>{ ls_h1-s1_packfor1 }</s1_packfor1>| &&
|<s1_friginv>{ ls_h1-s1_friginv }</s1_friginv>| &&
|<s1_testchr>{ ls_h1-s1_testchr }</s1_testchr>| &&
|<s1_cus_duty>{ ls_h1-s1_cus_duty }</s1_cus_duty>| &&
|<s1_othercharge>{ ls_h1-s1_othercharge }</s1_othercharge>| &&
|<s1_edcvb>{ ls_h1-s1_edcvb }</s1_edcvb>| &&
|<s1_cst>{ ls_h1-s1_cst }</s1_cst>| &&
|<s1_cgst>{ ls_h1-s1_cgst }</s1_cgst>| &&
|<s1_sgst>{ ls_h1-s1_sgst }</s1_sgst>| &&
|<s1_igst>{ ls_h1-s1_igst }</s1_igst>| &&
|<s1_insudoc>{ ls_h1-s1_insudoc }</s1_insudoc>| &&
|<s1_frireim>{ ls_h1-s1_frireim }</s1_frireim>| &&
|<s1_reimbursecust>{ ls_h1-s1_reimbursecust }</s1_reimbursecust>| &&
|<s1_evalcost>{ ls_h1-s1_evalcost }</s1_evalcost>| &&
|<s1_vendrate>{ ls_h1-s1_vendrate }</s1_vendrate>| &&
|<s1_venrecomm>{ ls_h1-s1_venrecomm }</s1_venrecomm>| &&
|<s1_commwbs>{ ls_h1-s1_commwbs }</s1_commwbs>| &&
|<s1_projtotbudget>{ ls_h1-s1_projtotbudget }</s1_projtotbudget>| &&
|<s1_commit>{ ls_h1-s1_commit }</s1_commit>| &&
|<s1_saleest>{ ls_h1-s1_saleest }</s1_saleest>| &&
|<s1_delioff>{ ls_h1-s1_delioff }</s1_delioff>| &&
|<s1_liqdam>{ ls_h1-s1_liqdam }</s1_liqdam>| &&
|<s1_landing>{ ls_h1-s1_landing }</s1_landing>| &&
|<s1_reimcust>{ ls_h1-s1_reimcust }</s1_reimcust>| &&
|<s1_delivreq>{ ls_h1-s1_delivreq }</s1_delivreq>| &&
|<s1_offervalid>{ ls_h1-s1_offervalid }</s1_offervalid>| &&
|<s1_payterms>{ ls_h1-s1_payterms }</s1_payterms>| &&
|<s1_gupero>{ ls_h1-s1_gupero }</s1_gupero>| &&
|<s1_suppterms>{ ls_h1-s1_suppterms }</s1_suppterms>| &&
|<s1_pricevar>{ ls_h1-s1_pricevar }</s1_pricevar>| &&
|<s1_deviation>{ ls_h1-s1_deviation }</s1_deviation>| &&
|<s1_qcvari>{ ls_h1-s1_qcvari }</s1_qcvari>| &&
|<s1_enexioapp>{ ls_h1-s1_enexioapp }</s1_enexioapp>| &&
|<s1_clinetapp>{ ls_h1-s1_clinetapp }</s1_clinetapp>| &&
|<s1_VENOVAL>{ ls_h1-s1_VENOVAL }</s1_VENOVAL>| &&

|<s2_curr1>{ ls_h1-s2_curr1 }</s2_curr1>| &&
|<s2_dis1>{ ls_h1-s2_dis1 }</s2_dis1>| &&
|<s2_dis_pri1>{ ls_h1-s2_dis_pri1 }</s2_dis_pri1>| &&
|<s2_tot>{ ls_h1-s2_tot }</s2_tot>| &&
|<s2_packfor1>{ ls_h1-s2_packfor1 }</s2_packfor1>| &&
|<s2_friginv>{ ls_h1-s2_friginv }</s2_friginv>| &&
|<s2_testchr>{ ls_h1-s2_testchr }</s2_testchr>| &&
|<s2_cus_duty>{ ls_h1-s2_cus_duty }</s2_cus_duty>| &&
|<s2_othercharge>{ ls_h1-s2_othercharge }</s2_othercharge>| &&
|<s2_edcvb>{ ls_h1-s2_edcvb }</s2_edcvb>| &&
|<s2_cst>{ ls_h1-s2_cst }</s2_cst>| &&
|<s2_cgst>{ ls_h1-s2_cgst }</s2_cgst>| &&
|<s2_sgst>{ ls_h1-s2_sgst }</s2_sgst>| &&
|<s2_igst>{ ls_h1-s2_igst }</s2_igst>| &&
|<s2_insudoc>{ ls_h1-s2_insudoc }</s2_insudoc>| &&
|<s2_frireim>{ ls_h1-s2_frireim }</s2_frireim>| &&
|<s2_reimbursecust>{ ls_h1-s2_reimbursecust }</s2_reimbursecust>| &&
|<s2_evalcost>{ ls_h1-s2_evalcost }</s2_evalcost>| &&
|<s2_vendrate>{ ls_h1-s2_vendrate }</s2_vendrate>| &&
|<s2_venrecomm>{ ls_h1-s2_venrecomm }</s2_venrecomm>| &&
|<s2_commwbs>{ ls_h1-s2_commwbs }</s2_commwbs>| &&
|<s2_projtotbudget>{ ls_h1-s2_projtotbudget }</s2_projtotbudget>| &&
|<s2_commit>{ ls_h1-s2_commit }</s2_commit>| &&
|<s2_saleest>{ ls_h1-s2_saleest }</s2_saleest>| &&
|<s2_delioff>{ ls_h1-s2_delioff }</s2_delioff>| &&
|<s2_liqdam>{ ls_h1-s2_liqdam }</s2_liqdam>| &&
|<s2_landing>{ condense( val = ls_h1-s2_landing ) }</s2_landing>| &&
|<s2_reimcust>{ ls_h1-s2_reimcust }</s2_reimcust>| &&
|<s2_delivreq>{ ls_h1-s2_delivreq }</s2_delivreq>| &&
|<s2_offervalid>{ ls_h1-s2_offervalid }</s2_offervalid>| &&
|<s2_payterms>{ ls_h1-s2_payterms }</s2_payterms>| &&
|<s2_gupero>{ ls_h1-s2_gupero }</s2_gupero>| &&
|<s2_suppterms>{ ls_h1-s2_suppterms }</s2_suppterms>| &&
|<s2_pricevar>{ ls_h1-s2_pricevar }</s2_pricevar>| &&
|<s2_deviation>{ ls_h1-s2_deviation }</s2_deviation>| &&
|<s2_qcvari>{ ls_h1-s2_qcvari }</s2_qcvari>| &&
|<s2_enexioapp>{ ls_h1-s2_enexioapp }</s2_enexioapp>| &&
|<s2_clinetapp>{ ls_h1-s2_clinetapp }</s2_clinetapp>| &&
|<s2_VENOVAL>{ ls_h1-s2_VENOVAL }</s2_VENOVAL>| &&


|<s3_curr1>{ ls_h1-s3_curr1 }</s3_curr1>| &&
|<s3_dis1>{ ls_h1-s3_dis1 }</s3_dis1>| &&
|<s3_dis_pri1>{ ls_h1-s3_dis_pri1 }</s3_dis_pri1>| &&
|<s3_tot>{ ls_h1-s3_tot }</s3_tot>| &&
|<s3_packfor1>{ ls_h1-s3_packfor1 }</s3_packfor1>| &&
|<s3_friginv>{ ls_h1-s3_friginv }</s3_friginv>| &&
|<s3_testchr>{ ls_h1-s3_testchr }</s3_testchr>| &&
|<s3_cus_duty>{ ls_h1-s3_cus_duty }</s3_cus_duty>| &&
|<s3_othercharge>{ ls_h1-s3_othercharge }</s3_othercharge>| &&
|<s3_edcvb>{ ls_h1-s3_edcvb }</s3_edcvb>| &&
|<s3_cst>{ ls_h1-s3_cst }</s3_cst>| &&
|<s3_cgst>{ ls_h1-s3_cgst }</s3_cgst>| &&
|<s3_sgst>{ ls_h1-s3_sgst }</s3_sgst>| &&
|<s3_igst>{ ls_h1-s3_igst }</s3_igst>| &&
|<s3_insudoc>{ ls_h1-s3_insudoc }</s3_insudoc>| &&
|<s3_frireim>{ ls_h1-s3_frireim }</s3_frireim>| &&
|<s3_reimbursecust>{ ls_h1-s3_reimbursecust }</s3_reimbursecust>| &&
|<s3_evalcost>{ ls_h1-s3_evalcost }</s3_evalcost>| &&
|<s3_vendrate>{ ls_h1-s3_vendrate }</s3_vendrate>| &&
|<s3_venrecomm>{ ls_h1-s3_venrecomm }</s3_venrecomm>| &&
|<s3_commwbs>{ ls_h1-s3_commwbs }</s3_commwbs>| &&
|<s3_projtotbudget>{ ls_h1-s3_projtotbudget }</s3_projtotbudget>| &&
|<s3_commit>{ ls_h1-s3_commit }</s3_commit>| &&
|<s3_saleest>{ ls_h1-s3_saleest }</s3_saleest>| &&
|<s3_delioff>{ ls_h1-s3_delioff }</s3_delioff>| &&
|<s3_liqdam>{ ls_h1-s3_liqdam }</s3_liqdam>| &&
|<s3_landing>{ ls_h1-s3_landing }</s3_landing>| &&
|<s3_reimcust>{ condense( val = ls_h1-s3_reimcust ) }</s3_reimcust>| &&
|<s3_delivreq>{ ls_h1-s3_delivreq }</s3_delivreq>| &&
|<s3_offervalid>{ ls_h1-s3_offervalid }</s3_offervalid>| &&
|<s3_payterms>{ ls_h1-s3_payterms }</s3_payterms>| &&
|<s3_gupero>{ ls_h1-s3_gupero }</s3_gupero>| &&
|<s3_suppterms>{ ls_h1-s3_suppterms }</s3_suppterms>| &&
|<s3_pricevar>{ ls_h1-s3_pricevar }</s3_pricevar>| &&
|<s3_deviation>{ ls_h1-s3_deviation }</s3_deviation>| &&
|<s3_qcvari>{ ls_h1-s3_qcvari }</s3_qcvari>| &&
|<s3_enexioapp>{ ls_h1-s3_enexioapp }</s3_enexioapp>| &&
|<s3_clinetapp>{ ls_h1-s3_clinetapp }</s3_clinetapp>| &&
|<s3_VENOVAL>{ ls_h1-s3_VENOVAL }</s3_VENOVAL>| &&

|<prno>{ ls_h1-prno }</prno>| &&
|<wbselement>{ ls_h1-wbselement }</wbselement>| &&
|<prepare_by>{ ls_h1-prepare_by }</prepare_by>| &&
 |<FileName></FileName>| &&
   |<MimeType>application/pdf</MimeType>| &&
   |<Attachment />| &&
  |<_Item>|.

LOOP AT lt_it INTO ls_it.

  lv_xml = lv_xml &&
  |<ZC_ITEM_MAN_N_FORM>| &&
  |<Man>{ ls_it-man }</Man>| &&
  |<Banfn>{ ls_it-banfn }</Banfn>| &&
  |<MATNR>{ ls_it-matnr }</MATNR>| &&
  |<matdesc>{ ls_it-matdesc }</matdesc>| &&
  |<quality>{ ls_it-quality }</quality>| &&
  |<s1_initial_rate>{ ls_it-s1_initial_rate }</s1_initial_rate>| &&
  |<s1_final_rate>{ ls_it-s1_final_rate }</s1_final_rate>| &&
  |<s1_amount>{ ls_it-s1_amount }</s1_amount>| &&
  |<s2_initial_rate>{ ls_it-s2_initial_rate }</s2_initial_rate>| &&
  |<s2_final_rate>{ ls_it-s2_final_rate }</s2_final_rate>| &&
  |<s2_amount>{ ls_it-s2_amount }</s2_amount>| &&
  |<s3_initial_rate>{ ls_it-s3_initial_rate }</s3_initial_rate>| &&
  |<s3_final_rate>{ ls_it-s3_final_rate }</s3_final_rate>| &&
  |<s3_amount>{ ls_it-s3_amount }</s3_amount>| &&
  |<last_po>{ ls_it-last_po }</last_po>| &&
  |<last_po_date>{ ls_it-last_po_date }</last_po_date>| &&
  |<last_po_price>{ ls_it-last_po_price }</last_po_price>| &&
  |</ZC_ITEM_MAN_N_FORM>|.

ENDLOOP.

lv_xml  =  lv_xml &&   |</_Item>| &&
|</ZC_HEADER_MAN_N_FORM>| &&
|</Form>|.

REPLACE ALL OCCURRENCES OF '&' IN lv_xml WITH ' and '.
    DATA(xstring) = cl_abap_conv_codepage=>create_out( codepage = `UTF-16LE`
                                       )->convert( source = lv_xml ).








*********************************end form logic define*************************
    DATA(lt_keys)    = lo_fdp_api->get_keys( ).

    lt_keys[ name = 'MAN' ]-value = im_man.
     lt_keys[ name = 'BANFN' ]-value = im_banfn.

    DATA(lv_data) = lo_fdp_api->read_to_xml_v2(
      it_select = lt_keys
    ).




    DATA(lv_string) = cl_abap_conv_codepage=>create_in( )->convert( lv_data ).

    DATA(lv_xml2) = lo_fdp_api->get_xsd_v2( ).

    DATA(lv_string2) = cl_abap_conv_codepage=>create_in( )->convert( lv_xml2 ).

    DATA(lo_reader) = cl_fp_form_reader=>create_form_reader( `ZFM_MAN_FORMS_N` ).

    DATA(ls_layout) = lo_reader->get_layout( ).

    cl_fp_ads_util=>render_pdf( EXPORTING iv_xml_data   = xstring
                                          iv_xdp_layout = ls_layout
                                          iv_locale     = 'en_US'
                                IMPORTING ev_pdf        = rt_v_pdf
                                         ).

    mc_duplicate_call = abap_false.

  ENDMETHOD.
ENDCLASS.
