@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item Data Consumption'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZMM_C_PrItem_SK as projection on ZMM_I_PRITEM_SK
{
    key PurchaseRequisition,
    key PurchaseRequisitionItem,
    Material,
    MaterialGroup,
    PurchasingDocumentCategory,
     @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    RequestedQuantity,
    BaseUnit,
    Plant,
     @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    OrderedQuantity,
    CreationTime,
    Supplier,
    RequisitionerName,
    CreatedByUser,
    StorageLocation,
    /* Associations */
    _Header,
    _Product,
    _PurchaseRequisition,
    _PurReqnAcctAssgmt
}
