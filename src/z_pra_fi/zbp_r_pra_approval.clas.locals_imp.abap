CLASS lhc_zr_pra_approval DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR ZrPraApproval
        RESULT result,
      update_name FOR DETERMINE ON MODIFY
        IMPORTING keys FOR ZrPraApproval~update_name.
ENDCLASS.

CLASS lhc_zr_pra_approval IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.
  METHOD update_name.

    READ ENTITIES OF zr_pra_approval IN LOCAL MODE

    ENTITY zr_pra_approval

   FIELDS ( Users ) WITH CORRESPONDING #( keys )

   RESULT DATA(lt_name).

    LOOP AT lt_name INTO DATA(lr_name).
      IF lr_name-UserName IS INITIAL AND lr_name IS NOT INITIAL.


        SELECT SINGLE  * FROM I_BusinessUser  WHERE UserID = @lr_name-Users
         INTO @DATA(ls_usernameget).

        MODIFY ENTITIES OF zr_pra_approval IN LOCAL MODE

             ENTITY zr_pra_approval

             UPDATE

             FIELDS ( UserName ) WITH VALUE #( ( %tky = lr_name-%tky UserName = ls_usernameget-FirstName ) ).
      ENDIF.
    ENDLOOP.
  ENDMETHOD.


ENDCLASS.
