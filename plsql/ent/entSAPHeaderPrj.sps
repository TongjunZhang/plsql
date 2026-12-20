CREATE OR REPLACE PACKAGE entSAPHeaderPrj AS
-- =========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- PACKAGE:     entSAPHeaderPrj
--
-- DESCRIPTION: User exits for handling related to ERPHeader table
--
--   To be used with  ERPControl core packages without a need to
--   take care of the the project specific naming of the ERP
--   header table
--
-- USAGE EXAMPLE:
--
-- HISTORY:     wf 2010-02-01 created
--              moer 2010-06-23 rename entSAPHeaderPrj -> entERPHeaderPrj
--                              add existSAPHeader2ControlId (moved from kmpERPCheck)
--              moer 2010-06-28 add insSAPHeader, updSAPHeaderOnSend (moved from kmpSAP)
--              moer 2010-07-02 rename entERPHeaderPrj -> entSAPHeaderPrj
--              bgi  2011-0808  getSendControl and updateSendControl for synchronous calls
--              wf   2012 March enhanced for MultiSystem use COM-ERPSIBB-175
--
-- last update $Author: LCMiao $ $Date:: 2013-11-12 12:52:48 +0800 #$ $Revision: 1046 $
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------
-- definig a subtype for the used SAP header table header structure can be
-- used within other packages regardles to the project specific name the
-- SAP header is defined with  e.g. for pregenerated business packages
--
 SUBTYPE  typSAPHEADER  IS SAPT_SAPHEADER%ROWTYPE; -- <<< SIBB-CUSTOMIZE >>>
--
-- -- <<< SIBB-CUSTOMIZE >>>  replace type def for SAP header by Subtype to SAPT_SAPHEADER%ROWTYPE

--TYPE typSAPHEADER IS RECORD (
--        SIBBID       NUMBER
--       ,TlgMsgId     VARCHAR2(20)
--       ,TlgEnqDate   DATE
--       ,ControlId    NUMBER
--       ,TLGNAME      VARCHAR2(30)
--       ,TLGID        VARCHAR2(12)
--       ,TLGTYPE      VARCHAR2(4)
--       ,TLGLEN       VARCHAR2(4)
--       ,DTSEND       DATE
--       ,SENDER       VARCHAR2(3)
--       ,RECEIVER     VARCHAR2(3)
--       ,STATUS       VARCHAR2(3)
--       ,ERRORID      VARCHAR2(30)
--       ,ERRINFO      VARCHAR2(255)
--       ,FREEUSE1     VARCHAR2(100)
--       ,FREEUSE2     VARCHAR2(100)
--       ,FREEUSE3     VARCHAR2(100)
--       ,FREEUSE4     VARCHAR2(100)
--       ,FREEUSE5     VARCHAR2(100)
--       ,XCONTROLID   VARCHAR2(12)
--       ,ERSTELLER    VARCHAR2(32)
--       ,ERSTELLDATUM DATE
--       ,AENDERER     VARCHAR2(32)
--       ,AENDDATUM    DATE
--       ,ARCHIVDATUM  DATE
--  );

-- global variables
-- -----------------

-- =========================================================================
--
-- FUNCTION:    getHeaderTlgId
--
-- DESCRIPTION: returns a TlgId used with SAP header.
--              default is taken as 'P'||ERP_HEADER_TLGID_SQ
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     wf 2010-01-22 created
--
-- @param pi_EC    ERP_CONTROL rowtype for project decisions to TlgId
-- @return         VARCHAR2 containing TlgID
--
-- @throws none
--
-- =========================================================================
FUNCTION getHeaderTlgId (
  pi_EC   IN  ERP_CONTROL%ROWTYPE
)
RETURN VARCHAR2;


-- =========================================================================
--
-- PROCEDURE:    ins
--
-- DESCRIPTION:  insert into SAPT_SAPHEADER table

--
-- HISTORY:      nk 2008-05-30  created
--               wf 2010-01-22  moved from kmpSAP, pi_SapHeaer added
--
-- @param pi_ControlId  ERP_CONTROL table identification
-- @param pi_SAPHeader  SAP HEADER type, Default is null
--                      if NULL  init values are taken from ERP_CONTROL row
--
-- @throws gloErr4GLO.raiseRowNotExist
--
-- =========================================================================
PROCEDURE ins(
  pi_ControlId IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_SAPHeader IN typSAPHeader  DEFAULT NULL
)
;

-- =========================================================================
--
-- FUNCTION:    existHeader4ControlId
--
-- DESCRIPTION: returns TRUE if SAPHeader entry exists
--
--
-- HISTORY:     nk 2009-10-02 created
--              wf 2010-01-22 moved from kmpSAP
--
-- @param pi_ControlId  ERP_CONTROL identifyer used with SAPT_SAPHEADER to be checked
-- @return BOOLEAN      TRUE if header exists to ControlID otherwise FALSE
--
-- @throws none
--
-- =========================================================================
FUNCTION existHeader4ControlId(
 pi_ControlId   IN  ERP_CONTROL.CONTROLID%TYPE
)
RETURN  BOOLEAN
;

-- =========================================================================
--
-- FUNCTION:    existSAPHeader2ControlId
--
-- DESCRIPTION: returns TRUE if a SAPT_SAPHEADER exists to ControlId
--
--
-- EXCEPTION:   none
--
-- HISTORY:     wf 2009-03-29 created
--
-- =========================================================================
FUNCTION existSAPHeader2ControlId(
  pi_ControlId   IN  ERP_CONTROL.CONTROLID%TYPE
)
RETURN  BOOLEAN;
-- =========================================================================
--
-- FUNCTION:    existHeaderRow
--
-- DESCRIPTION: returns TRUE if header row exists and
--              fetch entry from header table to unique TlgId of telegram header
--
-- EXCEPTION:   gloERR4ERP.raiseERPMsgError
--
-- HISTORY:     wf 2008-07-10 created
--
-- =========================================================================
FUNCTION existHeaderRow(
  pi_TlgId      IN      SAPT_SAPHeader.TlgId%TYPE
 ,pio_HeaderRow IN  OUT SAPT_SAPHeader%ROWTYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isTlgHandled4Resent
--
-- DESCRIPTION: returns TRUE if a telegram is identified as resent telegram
--              and handled as resent in ERP_CONTROL. Values for checking are
--              retrieved from global variable by gloTlg.getTlgInfo:
--
--              1.  resent by process again from TlgView
--                  MsgId/EnqDate/TlgId of SAPT_HEADERROW eaquals incomming message
--                  so  flag for resent is set because the telegram must not
--                  be stored again into SAPT_tables.
--                  ERP_CONTROL for controlId and this msg id is updated to
--                  state received.
--
--              2.  resent by enqeuing again from TlgView
--                  MsgId/EnqDate/TlgId of SAPT_HEADERROW is not eaqual to incomming message
--                  the telegram is stored again into SAPT_tables with new
--                  message Id and new  control ID
--
--
-- HISTORY:       wf 2008-07-10 created
--                wf 2009-02-26 parameter reduced, exceptions added
--                            checking adjusted to TlgMsgId, TlgId, TlgEnqDate
--                wf 2012-04-11 with Mulitsystem  the procedure is used with
--                              dynamic SQL the return value  BOOLEAN is not allowed
--                              and must be changed to VARCHAR2
--
--
-- @param pi_TlgId      string for TlgID containing e.g. SAPT_SAPHEADER.TLGID
-- @param po_ControlID  ERP_CONTROL.ControlId for the telegram detected as resent
--                      otherwise NULL
-- @return              VARCHAR2 = Y: telegram is resent, N = telegram is handled as a new one
--
-- @throws  gloERR4ERP.raiseERPMsgError
--              raised: if pi_TlgId is NULL
--                      if ERP_CONTROL to header row is missing
--
-- =========================================================================
FUNCTION isTlgHandled4Resent(
  pi_TlgId         IN  SAPT_SAPHEADER.TLGID%TYPE
 ,po_ControlID     OUT ERP_CONTROL.ControlId%TYPE
)
RETURN  VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:    updSAPHeaderOnSend
--
-- DESCRIPTION:  update for SAPT_SAPHEADER table on telegram send
--               default is true for setting tlgId from sequence
--               ERP_HEADER_TLGID_SQ and DTSend from sysdate formated
--               as defined in kmpERPDefPrj
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-07  created
--
--==========================================================================
PROCEDURE updSAPHeaderOnSend(
  pi_ControlId IN ERP_CONTROL.CONTROLID%TYPE
 ,pi_setTlgId  IN BOOLEAN  := TRUE
 ,pi_setDtSend IN BOOLEAN  := TRUE
);

-- =========================================================================
--
-- PROCEDURE:    insSAPHeader
--
-- DESCRIPTION:  insert for SAPT-SAPHEADER table
--
-- EXCEPTIONS:   none
--
-- HISTORY:      nk 2008-05-30  created
--
--==========================================================================
PROCEDURE insSAPHeader(
  pi_ControlId IN ERP_CONTROL.CONTROLID%TYPE
);

-- =========================================================================
--
-- FUNCTION:    getSendControl
--
-- DESCRIPTION: returns the ERP Control record to XCONTROLID of the answer
--              message.
--              Used for synchronous service calls in the ARB/ANW process
--
-- HISTORY:     bg 2010-07-27 created
--
-- @param pi_EC IN ERP_CONTROL%ROWTYPE  control record of answer message
-- @return      ERP_CONTROL             control record of send message
--
-- @throws none
--
-- =========================================================================
FUNCTION getSendControl (
  pi_EC   IN ERP_CONTROL%ROWTYPE
)
RETURN ERP_CONTROL%ROWTYPE;

-- =========================================================================
--
-- PROCEDURE:   updateSendControl
--
-- DESCRIPTION: handover header data from answer to send message control
--              and reverse.
--              Used for synchronous service calls in the ARB/ANW process

--
-- HISTORY:     bg 2010-07-27 created
--
-- @param pi_EC IN ERP_CONTROL%ROWTYPE control record of answer message
--
-- @throws none
--
-- =========================================================================
PROCEDURE updateSendControl (
  pio_EC   IN OUT ERP_CONTROL%ROWTYPE
)
;

-- =========================================================================
END entSAPHeaderPrj;





