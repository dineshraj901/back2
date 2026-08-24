@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Approval Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_APPROVALITEM
  as select from zdbworkflow_nfa
  //composition of target_data_source_name as _association_name
{
  key    nfa             as Nfa,
  key    purchasinggroup as Purchasinggroup,
  key    message         as Message,
  key    purchaseorder   as Purchaseorder,
         users           as Users,
         level_no        as LevelNo,
         nextuser        as Nextuser,
         approvedstatus  as Approvedstatus,
         rejection       as Rejection,
         createdby       as Createdby,
         createdat       as Createdat,
         rejectedby      as Rejectedby,
         rejectedat      as Rejectedat,
         rejectionrsn    as Rejectionrsn,
         user_name       as UserName
         //  _association_name // Make association public
}
