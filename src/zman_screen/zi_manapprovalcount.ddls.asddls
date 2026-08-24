@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'man approval count'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_manapprovalcount as select from zman_approval_i
{
      count(*) as TotalCount,
    purchasinggroup, 
      approved_by
     
} where status is initial //approved_by = $session.user 
 group by purchasinggroup ,  approved_by 
  
