@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VALUE REQUEST FOR RFQ'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_RFQVALUE as select from I_Requestforquotation_Api01 as _RFQ
left outer join zman_master as _MAN on _MAN.banfn = _RFQ.RequestForQuotation and _MAN.cancel <> 'X'
{
       
    key _RFQ.RequestForQuotation,
   _RFQ.CorrespncInternalReference ,
    _MAN.man
}
