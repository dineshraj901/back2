@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Final Interface view fo custom report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CUST_RPT_1
  as select from    ZI_CUST_RPT    as c
    left outer join ZI_APPROVAL_MAIN as d on  d.Purchasinggroup = c.purgrp
                                        and d.LevelNo        = c.last_level

{
  key c.man,
      c.purgrp,
      c.banfn,
      c.last_level,
      d.UserName,
      d.Users
}
