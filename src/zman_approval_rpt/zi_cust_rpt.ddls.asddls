@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CUSTOM REPORT'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CUST_RPT
  as select from    zman_master           as H
    left outer join ZI_MAN_APPROVAL_RPT_N as L on H.man = L.man

    inner join      zapproval_main        as A on  A.purchasinggroup = H.purgrp
                                              // and A.level_no        = L.level_no

{
  key H.man,
      H.purgrp,
      H.banfn,
      //      A.users,
      //      A.user_name,
      //    coalesce( L.last_level, 1 ) as last_level
      min(coalesce( cast( L.level_no as abap.int4) , 1 ) ) as last_level
}
group by
  H.man,
  H.banfn,
  H.purgrp
