@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECTION view - MAN APPROVAL REPORT'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_APPROVAL_RPT as projection on ZI_APPROVAL_RPT
{
                key Man,
                key RfqNo,
                key LevelNo,
                ApprovedBy,
                Approvername,
                Purchasinggroup,
                Status,
                ApprovedOn
    
}
