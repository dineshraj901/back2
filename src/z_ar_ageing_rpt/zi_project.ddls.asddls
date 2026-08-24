@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PROJECT ELEMNTS F4 HELP'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_PROJECT as select from I_EnterpriseProjectElement
{
    key ProjectElementUUID,
    ProjectElement,
    ProjectUUID,
    ProjectElementDescription
}
