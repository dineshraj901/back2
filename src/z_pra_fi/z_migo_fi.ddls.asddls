@AbapCatalog.sqlViewName: 'Z_MIGO'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Z_MIGO_FI'
@Metadata.ignorePropagatedAnnotations: true
define view Z_MIGO_FI as select from I_MaterialDocumentItem_2 as a
left outer join I_MaterialDocumentHeader_2 as b on b.MaterialDocument = a.MaterialDocument     /// 27.05.2026
                                           and b.MaterialDocumentYear = a.MaterialDocumentYear

{
    key a.MaterialDocument ,
   a.DocumentDate,
   a.PurchaseOrder,
   a.PurchaseOrderItem,
   //27.05.2026
   b.BillOfLading,
  right( b.BillOfLading, 10) as LRDate,
  (length(b.BillOfLading)-10) as len,
  a.YY1_LRDate_Migo_MMI

                       
    
}
