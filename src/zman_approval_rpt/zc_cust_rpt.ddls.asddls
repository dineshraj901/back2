@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for custom rpt'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_CUST_RPT
  as projection on ZI_CUST_RPT2
{
  key man,
      purgrp,
      banfn,
      last_level,
      UserName,
       Users 
      
}
