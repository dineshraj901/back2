@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN FORM FOR NEW'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_HEADER_MAN_N_FORM
  as select from zman_master
  composition [0..*] of ZI_ITEM_MAN_N_FORM as _Item
{
  key man                         as Man,
  key banfn                       as Banfn,
      purgrp                      as Purgrp,
      remarks                     as Remarks,
      reason                      as Reason,
      prop_date                   as PropDate,
      pre_by                      as PreBy,
      item_text                   as ItemText,
      repeat_order                as RepeatOrder,
      reference                   as Reference,
      purchaseordertype           as Purchaseordertype,
      purchasingorganization      as Purchasingorganization,
      cast('' as abap.char( 10 )) as prno,
      cast('' as abap.char( 20 )) as wbselement,
      cast('' as abap.char( 20 )) as PROJECT,
      cast('' as abap.char( 40 )) as PROJECTNAME,
      cast('' as abap.char( 10 )) as supplier1,
      cast('' as abap.char( 30 )) as suppliername1,
      cast('' as abap.char( 20 )) as city1,
      cast('' as abap.char( 20 )) as suppquo1,
      cast('' as abap.char( 10 )) as supplier2,
      cast('' as abap.char( 30 )) as suppliername2,
      cast('' as abap.char( 20 )) as city2,
      cast('' as abap.char( 20 )) as suppquo2,
      cast('' as abap.char( 10 )) as supplier3,
      cast('' as abap.char( 30 )) as suppliername3,
      cast('' as abap.char( 20 )) as city3,
      cast('' as abap.char( 20 )) as suppquo3,
      cast('' as abap.char( 20 )) as s1_curr1,
      cast('' as abap.char( 20 )) as s1_dis1,
      cast('' as abap.char( 20 )) as s1_dis_pri1,
      cast('' as abap.char( 20 )) as s1_tot,
      cast('' as abap.char( 20 )) as s1_packfor1,
      cast('' as abap.char( 20 )) as s1_friginv,
      cast('' as abap.char( 20 )) as s1_testchr,
      cast('' as abap.char( 20 )) as s1_cus_duty,
      cast('' as abap.char( 20 )) as s1_othercharge,
      cast('' as abap.char( 20 )) as s1_edcvb,
      cast('' as abap.char( 20 )) as s1_cst,
      cast('' as abap.char( 20 )) as s1_cgst,
      cast('' as abap.char( 20 )) as s1_sgst,
      cast('' as abap.char( 20 )) as s1_igst,
      cast('' as abap.char( 20 )) as s1_insudoc,
      cast('' as abap.char( 20 )) as s1_frireim,
      cast('' as abap.char( 20 )) as s1_reimbursecust,
      cast('' as abap.char( 20 )) as s1_evalcost,
      cast('' as abap.char( 20 )) as s1_vendrate,
      cast('' as abap.char( 20 )) as s1_venrecomm,
      cast('' as abap.char( 20 )) as s1_commwbs,
      cast('' as abap.char( 20 )) as s1_projtotbudget,
      cast('' as abap.char( 20 )) as s1_commit,
      cast('' as abap.char( 20 )) as s1_saleest,
      cast('' as abap.char( 20 )) as s1_delioff,
      cast('' as abap.char( 50 )) as s1_liqdam,
      cast('' as abap.char( 20 )) as s1_landing,
      cast('' as abap.char( 20 )) as s1_reimcust, //"s2 end
      cast('' as abap.char( 20 )) as s1_delivreq, //s2 end
      cast('' as abap.char( 20 )) as s1_offervalid, //s2 end
      cast('' as abap.char( 50 )) as s1_payterms, //s2 end
      cast('' as abap.char( 40 )) as s1_gupero, //s2 end
      cast('' as abap.char( 20 )) as s1_suppterms, //s2 end
      cast('' as abap.char( 20 )) as s1_pricevar, //s2 end
      cast('' as abap.char( 20 )) as s1_deviation, //s2 end
      cast('' as abap.char( 20 )) as s1_qcvari, //s2 end
      cast('' as abap.char( 20 )) as s1_enexioapp, //s2 end
      cast('' as abap.char( 20 )) as s1_clinetapp, //s2 end
       cast('' as abap.char( 20 )) as s1_VENOVAL,

      cast('' as abap.char(20))   as s2_curr1,
      cast('' as abap.char(20))   as s2_dis1,
      cast('' as abap.char(20))   as s2_dis_pri1,
      cast('' as abap.char(20))   as s2_tot,
      cast('' as abap.char(20))   as s2_packfor1,
      cast('' as abap.char(20))   as s2_friginv,
      cast('' as abap.char(20))   as s2_testchr,
      cast('' as abap.char(20))   as s2_cus_duty,
      cast('' as abap.char(20))   as s2_othercharge,
      cast('' as abap.char(20))   as s2_edcvb,
      cast('' as abap.char(20))   as s2_cst,
      cast('' as abap.char(20))   as s2_cgst,
      cast('' as abap.char(20))   as s2_sgst,
      cast('' as abap.char(20))   as s2_igst,
      cast('' as abap.char(20))   as s2_insudoc,
      cast('' as abap.char(20))   as s2_frireim,
      cast('' as abap.char(20))   as s2_reimbursecust,
      cast('' as abap.char(20))   as s2_evalcost,
      cast('' as abap.char(20))   as s2_vendrate,
      cast('' as abap.char(20))   as s2_venrecomm,
      cast('' as abap.char(20))   as s2_commwbs,
      cast('' as abap.char(20))   as s2_projtotbudget,
      cast('' as abap.char(20))   as s2_commit,
      cast('' as abap.char(20))   as s2_saleest,
      cast('' as abap.char(20))   as s2_delioff,
      cast('' as abap.char(40))   as s2_liqdam,
      cast('' as abap.char( 20 )) as s2_landing,
      cast('' as abap.char( 20 )) as s2_reimcust, //"s2 end
      cast('' as abap.char( 20 )) as s2_delivreq, //s2 end
      cast('' as abap.char( 20 )) as s2_offervalid, //s2 end
      cast('' as abap.char( 50 )) as s2_payterms, //s2 end
      cast('' as abap.char( 50 )) as s2_gupero, //s2 end
      cast('' as abap.char( 20 )) as s2_suppterms, //s2 end
      cast('' as abap.char( 20 )) as s2_pricevar, //s2 end
      cast('' as abap.char( 20 )) as s2_deviation, //s2 end
      cast('' as abap.char( 20 )) as s2_qcvari, //s2 end
      cast('' as abap.char( 20 )) as s2_enexioapp, //s2 end
      cast('' as abap.char( 20 )) as s2_clinetapp, //s2 end
      cast('' as abap.char( 20 )) as s2_VENOVAL,
 
      cast('' as abap.char(20))   as s3_curr1,
      cast('' as abap.char(20))   as s3_dis1,
      cast('' as abap.char(20))   as s3_dis_pri1,
      cast('' as abap.char(20))   as s3_tot,
      cast('' as abap.char(20))   as s3_packfor1,
      cast('' as abap.char(20))   as s3_friginv,
      cast('' as abap.char(20))   as s3_testchr,
      cast('' as abap.char(20))   as s3_cus_duty,
      cast('' as abap.char(20))   as s3_othercharge,
      cast('' as abap.char(20))   as s3_edcvb,
      cast('' as abap.char(20))   as s3_cst,
      cast('' as abap.char(20))   as s3_cgst,
      cast('' as abap.char(20))   as s3_sgst,
      cast('' as abap.char(20))   as s3_igst,
      cast('' as abap.char(20))   as s3_insudoc,
      cast('' as abap.char(20))   as s3_frireim,
      cast('' as abap.char(20))   as s3_reimbursecust,
      cast('' as abap.char(20))   as s3_evalcost,
      cast('' as abap.char(20))   as s3_vendrate,
      cast('' as abap.char(20))   as s3_venrecomm,
      cast('' as abap.char(20))   as s3_commwbs,
      cast('' as abap.char(20))   as s3_projtotbudget,
      cast('' as abap.char(20))   as s3_commit,
      cast('' as abap.char(20))   as s3_saleest,
      cast('' as abap.char(20))   as s3_delioff,
      cast('' as abap.char(50))   as s3_liqdam,
      cast('' as abap.char( 20 )) as s3_landing,
      cast('' as abap.char( 20 )) as s3_reimcust,
      cast('' as abap.char( 20 )) as s3_delivreq, //s2 end
      cast('' as abap.char( 20 )) as s3_offervalid, //s2 end
      cast('' as abap.char( 50 )) as s3_payterms, //s2 end
      cast('' as abap.char( 50 )) as s3_gupero, //s2 end
      cast('' as abap.char( 20 )) as s3_suppterms, //s2 end
      cast('' as abap.char( 20 )) as s3_pricevar, //s2 end
      cast('' as abap.char( 20 )) as s3_deviation, //s2 end
      cast('' as abap.char( 20 )) as s3_qcvari, //s2 end
      cast('' as abap.char( 20 )) as s3_enexioapp, //s2 end
      cast('' as abap.char( 20 )) as s3_clinetapp, //s2 end
      cast('' as abap.char( 20 )) as prepare_by, //s2 end
      cast('' as abap.char( 20 )) as s3_VENOVAL,
     


      _Item



}
