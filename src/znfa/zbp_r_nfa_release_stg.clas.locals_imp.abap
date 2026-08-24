CLASS LHC_ZR_NFA_RELEASE_STG DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrNfaReleaseStg
        RESULT result,
      updateusername FOR DETERMINE ON MODIFY
            IMPORTING keys FOR ZrNfaReleaseStg~updateusername.
ENDCLASS.

CLASS LHC_ZR_NFA_RELEASE_STG IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD updateusername.

  READ ENTITIES OF zr_nfa_release_stg in local mode

   ENTITY ZrNfaReleaseStg

   FIELDS ( Users ) WITH CORRESPONDING #( keys )

   RESULT data(lt_user).

   LOOP AT lt_user INTO data(ls_user).

if ls_user is NOT INITIAL AND ls_user-UserName IS   INITIAL.
    select SINGLE  * from I_BusinessUser  WHERE UserID = @ls_user-Users
       into @data(ls_usernameget).

       MODIFY ENTITIES OF zr_nfa_release_stg  in LOCAL MODE

       ENTITY ZrNfaReleaseStg

       UPDATE

       FIELDS ( UserName ) with VALUE #( ( %tky = ls_user-%tky UserName = ls_usernameget-FirstName ) ).
endif.
   ENDLOOP.

  ENDMETHOD.

ENDCLASS.
