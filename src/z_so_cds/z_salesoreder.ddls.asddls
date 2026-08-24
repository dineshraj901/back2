@AbapCatalog.sqlViewName: 'ZSALESORDERS'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SO'
@Metadata.ignorePropagatedAnnotations: true
define view Z_SalesOreder as select from I_SalesDocument
{
    key SalesDocument,
    SDDocumentCategory,
    SalesDocumentType,
    SalesDocumentProcessingType,
    
    SalesOrganization as SO_Org,
    PurchaseOrderByCustomer as Pur_Ref,
    SoldToParty as Customer,
    TotalNetAmount as NetAmount,
    Store,
    YY1_Plant_SDH
    
    }
