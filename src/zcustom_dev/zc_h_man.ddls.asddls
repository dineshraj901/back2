@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MAN HEADER TABLE - CDS  PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define root view entity ZC_H_MAN
  provider contract transactional_query
  as projection on ZI_H_MAN
{
key Man,
key Banfn as RequestForQuotation,
purgrp,
Remarks,
Reason,
PropDate,
PreBy,
ItemText,
RepeatOrder,
Reference,
cancel,
    _item : redirected to composition child ZC_I_MAN
}
where cancel <> 'X' 
