@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view-cancel E-inv and E-way'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CANC_EINV_EWAY
  as select from    zdb_einv_resp     as _db
    left outer join I_BillingDocument as _Billing on _Billing.BillingDocument = _db.docno
{
  key _db.docno                    as Docno,
      _db.flag                     as Flag,
      _Billing.BillingDocumentDate as Docdate,
      _Billing.BillingDocumentType as BillingType,
      _db.ackno                    as Ackno,
      _db.ackdate                  as Ackdate,
      _db.message                  as Message,
      _db.irn                      as Irn,
      _db.signedinvoice            as Signedinvoice,
      _db.signedqrcode             as Signedqrcode,
      _db.einvstatus               as Einvstatus,
      _db.ewaystatus               as Ewaystatus,
      _db.dcrysignedinvoice        as Dcrysignedinvoice,
      _db.dcrysignedqrcode         as Dcrysignedqrcode,
      _db.error_log_ids            as ErrorLogIds,
      _db.ewbno                    as Ewbno,
      _db.ewbdt                    as Ewbdt,
      _db.ewbvalidtill             as Ewbvalidtill,
      _db.pdfurl                   as Pdfurl,
      _db.detailedpdfurl           as Detailedpdfurl,
      _db.infodtls                 as Infodtls,
      _db.doctype                  as Doctype,
      _db.pdfeinvurl               as Pdfeinvurl,
      _db.createdby                as Createdby,
      _db.createddt                as Createddt,
      _db.createdtime              as Createdtime,
      _db.json                     as Json,
      _db.einvcancrsn              as Einvcancrsn,
      _db.einvcancrmrk             as Einvcancrmrk,
      _db.einvcancdate             as Einvcancdate,
      _db.einvcanctime             as Einvcanctime,
      _db.ewaycancrsn              as Ewaycancrsn,
      _db.ewaycancrmrk             as Ewaycancrmrk,
      _db.ewaycancdate             as Ewaycancdate,
      _db.ewaycanctime             as Ewaycanctime,
      cast('' as abap.char(1))     as checkbox
}
