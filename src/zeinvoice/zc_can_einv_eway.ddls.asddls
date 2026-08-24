@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view-cancel einv,eway'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_CAN_EINV_EWAY
  provider contract transactional_query
  as projection on ZI_CANC_EINV_EWAY
{
  key Docno,
      Docdate,
      Irn,
      Message,
      Einvstatus,
      Ewaystatus,
      checkbox,
      Doctype,
      BillingType,
      Einvcancdate,
      Einvcanctime,
      Ewaycancdate,
      Ewaycanctime
}
