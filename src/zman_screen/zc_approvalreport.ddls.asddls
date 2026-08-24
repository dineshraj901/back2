@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVAL REPORT - PROJECTION VIEW'
@Metadata.allowExtensions: true

 @ObjectModel.supportedCapabilities: [
   #CDS_MODELING_DATA_SOURCE,
   #CDS_MODELING_ASSOCIATION_TARGET
]

define root view entity ZC_APPROVALREPORT as projection on ZI_APPROVALREPORT
{
    key Man,
    key RfqNo,
    key LevelNo,
    Status,
    ApprovedBy,
    Approvername,
    Purchasinggroup,
    ApprovedOn,
    ChangeOn,
    ChangeBy
}
