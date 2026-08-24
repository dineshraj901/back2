@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'a perent entity'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_a_parent as select from I_Product
{
key Product,
Division
}
