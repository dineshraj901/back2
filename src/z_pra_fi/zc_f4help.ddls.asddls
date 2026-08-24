@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 Help for PRA'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_F4HELP
  as projection on ZI_F4HELP
{
  key Invoice_No,
      pra_ref_no
}
