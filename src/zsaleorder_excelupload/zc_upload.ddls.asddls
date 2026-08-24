@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TESTING UPLOAD'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_UPLOAD as projection on ZI_UPLOAD
{
    key Slno,
    Name,
    CreatedBy,
    CreatedOn,
    ChangeOn,
    ChangeBy
}
