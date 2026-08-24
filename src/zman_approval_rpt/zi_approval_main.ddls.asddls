@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Final interface view for approval main'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_APPROVAL_MAIN
  as select from zapproval_main
{
  key purchasinggroup              as Purchasinggroup,
  key users                        as Users,
  key cast (level_no as abap.int4) as LevelNo,
      user_name                    as UserName,
      created_by                   as CreatedBy,
      created_on                   as CreatedOn,
      change_on                    as ChangeOn,
      change_by                    as ChangeBy
}
