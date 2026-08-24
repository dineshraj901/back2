CLASS LHC_ZR_APPROVAL_MAIN DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrApprovalMain
        RESULT result,
      updatename FOR DETERMINE ON SAVE
            IMPORTING keys FOR ZrApprovalMain~updatename.
ENDCLASS.

CLASS LHC_ZR_APPROVAL_MAIN IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD updatename.

  READ ENTITIES OF ZR_APPROVAL_MAIN in local mode

   ENTITY ZR_APPROVAL_MAIN

   FIELDS ( Users ) WITH CORRESPONDING #( keys )

   RESULT data(lt_name).

  LOOP AT lt_name INTO data(lr_name).
  if lr_name-UserName is INITIAL and lr_name is NOT INITIAL.


      select SINGLE  * from I_BusinessUser  WHERE UserID = @lr_name-Users
       into @data(ls_usernameget).

  MODIFY ENTITIES OF ZR_APPROVAL_MAIN in LOCAL MODE

       ENTITY ZR_APPROVAL_MAIN

       UPDATE

       FIELDS ( UserName ) with VALUE #( ( %tky = lr_name-%tky UserName = ls_usernameget-FirstName ) ).
ENDIF.
  ENDLOOP.
  ENDMETHOD.

ENDCLASS.
