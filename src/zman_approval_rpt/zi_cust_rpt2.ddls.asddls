@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FINAL INTERFACE VIEW FOR CUSTOM RPT FOR PENDING'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CUST_RPT2 as select from ZI_CUST_RPT_1 as A
 left outer join zman_approval_i as B on A.man = B.man  
                                             
 {
    key A.man,
    A.purgrp,
    A.banfn,
    A.last_level,
    A.UserName,
    A.Users,
    B.status
}
//where B.status is null
