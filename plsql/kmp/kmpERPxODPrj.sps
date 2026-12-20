CREATE OR REPLACE PACKAGE kmpERPxODPrj AS
-- =========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- PACKAGE:     kmpERPxODPrj
--
-- DESCRIPTION: call interface ERP_SIBB x OD
--
-- This package contains functions to exchange data between ERP_SIBB and
-- order dressing on API level
--
-- Procedures supported:
--
-- bookOrderToODL4
-- releaseOrderItem
-- rejectOrderItem
-- interruptOrderItem
-- cancelOrderItem
-- closeOrderItem
--
-- HISTORY:     bg 2012-06-08 created
--
-- =========================================================================

-- global constants
-- ----------------
-- sales order status
ERP_SO_RELEASED                 CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'R';
ERP_SO_UPDATE                   CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'U';
ERP_SO_CANCEL                   CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'D';
ERP_SO_BLOCK                    CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'B';
-- sales order item status
ERP_SOI_INSERT                  CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'I';
ERP_SOI_UPDATE                  CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'U';
ERP_SOI_RELEASED                CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'R';
ERP_SOI_QUANTITYUPDATE          CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Q';
ERP_SOI_DUEDATEUPDATE           CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'F';
ERP_SOI_CANCEL                  CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'D';
ERP_SOI_BLOCK                   CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'B';
-- sales order type
ERP_SOTYPE_SA                   CONSTANT  VARCHAR2(4) := 'ZSA';
ERP_SOTYPE_FEACHECK             CONSTANT  VARCHAR2(4) := 'ZFES';
ERP_SOTYPE_SPOTORDER            CONSTANT  VARCHAR2(4) := 'ZSOR';
ERP_SOTYPE_RUSHORDER            CONSTANT  VARCHAR2(4) := 'ZROR';
ERP_SOTYPE_SAMPLEORDER          CONSTANT  VARCHAR2(4) := 'ZSAM';
ERP_SOTYPE_TRIALORDER           CONSTANT  VARCHAR2(4) := 'ZTOR';
ERP_SOTYPE_SERVICEORDER         CONSTANT  VARCHAR2(4) := 'ZSEV';
ERP_SOTYPE_BUYSELL              CONSTANT  VARCHAR2(4) := 'ZBS';
ERP_SOTYPE_AVASTOCK             CONSTANT  VARCHAR2(4) := 'ZAOR';
ERP_SOTYPE_FREEOFCHARGE         CONSTANT  VARCHAR2(4) := 'ZFD';
ERP_SOTYPE_MTS                  CONSTANT  VARCHAR2(4) := 'ZMTS';

-- ERP so unit
ERP_UNIT_KG                     CONSTANT  VARCHAR2(4) := 'KG';
ERP_UNIT_TO                     CONSTANT  VARCHAR2(4) := 'TO';
ERP_UNIT_PC                     CONSTANT  VARCHAR2(4) := 'PC';

CHANGE_INDICATOR_SOI_INSERT     CONSTANT  VARCHAR2(3) := '001';
--CHANGE_INDICATOR_SOI_UPDATE     CONSTANT  VARCHAR2(3) := '002';
CHANGE_INDICATOR_SOI_UPDATE     CONSTANT  VARCHAR2(3) := '901';
CHANGE_INDICATOR_SOI_MR_ACCEPT  CONSTANT  VARCHAR2(3) := '902';
CHANGE_INDICATOR_SOI_MR_REJECT  CONSTANT  VARCHAR2(3) := '903';
CHANGE_INDICATOR_SOI_DELETE     CONSTANT  VARCHAR2(3) := '003';
CHANGE_INDICATOR_SOI_NOCHANGE   CONSTANT  VARCHAR2(3) := '999';
CHANGE_INDICATOR_SOI_MIGREDUCE  CONSTANT  VARCHAR2(3) := '800';

CHANGE_INDICATOR_SL_INSERT      CONSTANT  VARCHAR2(3) := '001';
--CHANGE_INDICATOR_SL_UPDATE      CONSTANT  VARCHAR2(3) := '002';
CHANGE_INDICATOR_SL_UPDATE      CONSTANT  VARCHAR2(3) := '901';
CHANGE_INDICATOR_SL_MR_ACCEPT   CONSTANT  VARCHAR2(3) := '902';
CHANGE_INDICATOR_SL_MR_REJECT   CONSTANT  VARCHAR2(3) := '903';
CHANGE_INDICATOR_SL_DELETE      CONSTANT  VARCHAR2(3) := '003';
CHANGE_INDICATOR_SL_NOCHANGE    CONSTANT  VARCHAR2(3) := '999';
CHANGE_INDICATOR_SL_MIGREDUCE   CONSTANT  VARCHAR2(3) := '800';

ERPSOITYPE_SOI              CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := entL4Prj.ERPSOITYPE_SOI;
ERPSOITYPE_SL               CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := entL4Prj.ERPSOITYPE_SL;

TELEGRAMM_KZ_SAP            CONSTANT  PPC_SALES_ORDERS.TELEGRAMM_KZ%TYPE := 'SAP';

VALUE_TYPE_STRING           CONSTANT  PPC_SOI_PAR_VALUES.VALUE_TYPE%TYPE := 'C';
VALUE_TYPE_NUMBER           CONSTANT  PPC_SOI_PAR_VALUES.VALUE_TYPE%TYPE := 'N';
VALUE_TYPE_DATE             CONSTANT  PPC_SOI_PAR_VALUES.VALUE_TYPE%TYPE := 'D';

RELST_WAITING               CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Waiting';
RELST_RELEASED              CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Released';
RELST_INTERRUPTED           CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Interrupted';
RELST_CANCELED              CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Canceled';
RELST_CLOSED                CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Closed';

ERP_RELST_REJECT            CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'R';
ERP_RELST_CONFIRMED         CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'C';
ERP_RELST_INTERRUPTED       CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'I';
ERP_RELST_CANCELED          CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := '-';
ERP_RELST_DELIVERED         CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'D';

CRST_CREATED                CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Created';
CRST_ERROR                  CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Error';
CRST_OKAUTO                 CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'OkAuto';
CRST_OKMAN                  CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'OkMan';
CRST_NOK                    CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Nok';
CRST_FINISHED               CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'Finished';

TEST_USAGE_ADDITIONAL       CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'A';
TEST_USAGE_OVERWRITE        CONSTANT  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE := 'O';

SOI_STATUS_CREATED          CONSTANT  PPC_SO_ITEMS.SOI_STATUS%TYPE  := '1';
SOI_STATUS_ERROR            CONSTANT  PPC_SO_ITEMS.SOI_STATUS%TYPE  := '2';
SOI_STATUS_FINISHED         CONSTANT  PPC_SO_ITEMS.SOI_STATUS%TYPE  := '5';

L4_STATUS_HIDDEN            CONSTANT  PPC_SO_ITEMS.L4_STATUS%TYPE := '0';
L4_STATUS_CREATED           CONSTANT  PPC_SO_ITEMS.L4_STATUS%TYPE := '1';
L4_STATUS_FINISHED          CONSTANT  PPC_SO_ITEMS.L4_STATUS%TYPE := '5';

RELEASE_CODE_BLOCKED        CONSTANT  PPC_SO_ITEMS.RELEASE_CODE%TYPE := 'B';
RELEASE_CODE_UNBLOCKED      CONSTANT  PPC_SO_ITEMS.RELEASE_CODE%TYPE := 'U';

SO_TYPE_CUSTOMER            CONSTANT  PPC_SALES_ORDERS.SO_TYPE%TYPE := 'C';

VALUE_TYPE_CONSTANT         CONSTANT  PPC_SOI_PAR_VALUES.VALUE_TYPE%TYPE := 'C';

MODE_SUCCESS                CONSTANT VARCHAR2(20) := 'SUCCESS';
MODE_FAIL                   CONSTANT VARCHAR2(20) := 'FAIL';

-- global types
-- -----------
TYPE typrTEST IS RECORD (
    TESTNAME    VARCHAR(100)
   ,TEST_ID     PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
   ,TEST_USAGE  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
   ,SAMPLEID    NUMBER(2)
);
TYPE typTabTEST IS TABLE OF typrTEST INDEX BY BINARY_INTEGER;

-- global variables
-- ----------------
--
-- =========================================================================
--
-- PROCEDURE:   isTAPELEMCHARBookable
--
-- DESCRIPTION: check whether a mechanical test parameter should be booked or nor
--
-- @param       pi_TAPELEMCHAR  parameter
-- @param       pi_ExtQuality   external quality
-- @return      BOOLEAN - TRUE => can be bookek
--
-- HISTORY:     nk 2013-07-26 created
--              bg 2013-07-31 search for special external quality
--
-- @throws      none
--
-- =========================================================================
--FUNCTION isTAPELEMCHARBookable (
--   pi_TAPELEMCHAR IN  kmpERPDefPrj.typrTAPELEM
--  ,pi_ExtQuality  IN  FAU.PRODUCTSPECIFICATION%TYPE
--)
--RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:    getProdFAU4AU_NR
--
-- DESCRIPTION:  get Prod FAU for AU_NR
--
-- EXCEPTIONS:   gloERR4ERP.raiseERPError
--
-- HISTORY:      2013-05-17 nk cretaed
--
-- =========================================================================
PROCEDURE getProdFAU4AU_NR(
  pi_AU_NR      IN      FAU.AU_NR%TYPE
 ,po_Found      OUT     BOOLEAN
 ,po_FAU        OUT     FAU%ROWTYPE
);
--
-- =========================================================================
--
-- PROCEDURE:   bookOrderToODL4
--
-- DESCRIPTION: books sales orders in the PPC oder dressing scheme
--
-- @param       pi_tTAPSOI  list of sales order items
-- @param       pi_tTAPPAR  list of sales order item chars
-- @param       pi_tTAUP    list of schedule lines
-- @param       po_tTransactionNo transaction number in OD
--
-- @throws      none
--
-- HISTORY:     nk 2013-02-19 created
--
-- =========================================================================
PROCEDURE bookOrderToODL4 (
  pi_tTAPSOI        IN kmpERPDefPrj.typTabTAPSOI
 ,pi_tTAPPAR        IN kmpERPDefPrj.typTabTAPPAR
 ,pi_tTAUP          IN kmpERPDefPrj.typTabTAUP
 ,po_TransactionNo  OUT NUMBER
)
;
--
-- =========================================================================
--
-- PROCEDURE:   releaseOrderItem
--
-- DESCRIPTION: release order item or schedule line in L4 scheme and POL
--
-- @param       pi_TAUP TAUP to update & replicate
-- @param       pio_Ek   event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-06-11 created
--
-- =========================================================================
PROCEDURE releaseOrderItem (
  pi_TAUP IN  TAUP%ROWTYPE
 ,pio_EK  IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
-- =========================================================================
--
-- PROCEDURE:   rejectOrderItem
--
-- DESCRIPTION: reject order item or schedule line in L4 scheme and POL
--
-- @param       pi_TAUP TAUP to update & replicate
-- @param       pi_Ek   event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-06-11 created
--
-- =========================================================================
PROCEDURE rejectOrderItem(
  pi_TAUP IN  TAUP%ROWTYPE
 ,pio_EK  IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
-- =========================================================================
--
-- PROCEDURE:   interruptOrderItem
--
-- DESCRIPTION: interup order item in L4 scheme and POL
--
-- @param       pi_TAUP TAUP to update & replicate
-- @param       pi_Ek   event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-06-11 created
--
-- =========================================================================
PROCEDURE interruptOrderItem (
  pi_TAUP IN  TAUP%ROWTYPE
 ,pio_EK  IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
-- =========================================================================
--
-- PROCEDURE:   cancelOrderItem
--
-- DESCRIPTION: cancel order item or schedule line in L4 scheme and POL
--
-- @param       pi_TAUP TAUP to update & replicate
-- @param       pi_Ek   event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-06-11 created
--
-- =========================================================================
PROCEDURE cancelOrderItem (
  pi_TAUP IN  TAUP%ROWTYPE
 ,pio_EK  IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
-- =========================================================================
--
-- PROCEDURE:   closeOrderItem
--
-- DESCRIPTION: close order item or schedule line in L4 scheme and POL
--
-- @param       pi_TAUP TAUP to update & replicate
-- @param       pi_Ek   event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-06-11 created
--
-- =========================================================================
PROCEDURE closeOrderItem (
  pi_TAUP IN  TAUP%ROWTYPE
 ,pio_EK  IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
-- =========================================================================
--
-- FUNCTION:    check4ODError
--
-- DESCRIPTION: check for errors in OD
--
-- @param       pi_Transaction  transaction number
--
-- @throws      none
--
-- HISTORY:     nk 2013-02-21 created
--
-- =========================================================================
FUNCTION check4ODError (
  pi_Transaction IN  PPC_SO_ITEMS.TRANSAKTION_NO%TYPE
)
RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:   sendError2ERP
--
-- DESCRIPTION: update chenge request status to Error
--              and send change request status to ERP
--
-- @param       pi_SoId         L4_SO_ID of the schedule line
-- @param       pi_SoiNo        L4_SOI_NO of the schedule line
-- @param       pi_Transaction  transaction number
-- @param       pio_EK          event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-17 created
--
-- =========================================================================
PROCEDURE sendError2ERP (
   pi_SoId        IN  PPC_SO_ITEMS.L4_SO_ID%TYPE
  ,pi_SoiNo       IN  PPC_SO_ITEMS.L4_SOI_NO%TYPE
  ,pi_Transaction IN  PPC_SO_ITEMS.TRANSAKTION_NO%TYPE
  ,pio_EK         IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
--
-- =========================================================================
--
-- PROCEDURE:   sendSuccess2ERP
--
-- DESCRIPTION: update chenge request status to OkAuto
--              and send change request status to ERP
--
-- @param       pi_SoId         L4_SO_ID of the schedule line
-- @param       pi_SoiNo        L4_SOI_NO of the schedule line
-- @param       pi_SoiVersion   sales order item version
-- @param       pi_SlVersion    schedule line version
-- @param       pio_EK          event context
-- @param       pi_CRST         CRST stae value
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-17 created
--
-- =========================================================================
PROCEDURE sendSuccess2ERP (
   pi_SoId        IN  PPC_SO_ITEMS.L4_SO_ID%TYPE
  ,pi_SoiNo       IN  PPC_SO_ITEMS.L4_SOI_NO%TYPE
  ,pi_SoiVersion  IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pi_SlVersion   IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pio_EK         IN  OUT gloDefPrj.typEreigniskontextPrj
  ,pi_CRST        IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);
--
-- =========================================================================
--
-- PROCEDURE:   sendSuccess2ERP
--
-- DESCRIPTION: update chenge request status to OkAuto
--              and send change request status to ERP
--
-- @param       pi_FAU          FAU
-- @param       pio_EK          event context
-- @param       pi_CRST         CRST stae value
--
-- @throws      none
--
-- HISTORY:     nk 2013-01-30 created
--
-- =========================================================================
PROCEDURE sendSuccess2ERP (
   pi_FAU         IN  FAU%ROWTYPE
  ,pio_EK         IN  OUT gloDefPrj.typEreigniskontextPrj
  ,pi_CRST        IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);
--
--
-- =========================================================================
--
-- PROCEDURE:   sendFail2ERP
--
-- DESCRIPTION: update chenge request status to OkAuto
--              and send change request status to ERP
--
-- @param       pi_SoId         L4_SO_ID of the schedule line
-- @param       pi_SoiNo        L4_SOI_NO of the schedule line
-- @param       pi_SoiVersion   sales order item version
-- @param       pi_SlVersion    schedule line version
-- @param       pio_EK          event context
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-17 created
--
-- =========================================================================
PROCEDURE sendFail2ERP (
   pi_SoId        IN  PPC_SO_ITEMS.L4_SO_ID%TYPE
  ,pi_SoiNo       IN  PPC_SO_ITEMS.L4_SOI_NO%TYPE
  ,pi_SoiVersion  IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pi_SlVersion   IN  PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
  ,pio_EK         IN  OUT gloDefPrj.typEreigniskontextPrj
);
--
-- =========================================================================
--
-- PROCEDURE:   createSOStructure4SAP
--
-- DESCRIPTION: read L4 tables and creates SO structure
--
-- @param       pi_AU_NR        sales order number + sales order item number
-- @param       pi_UPOS_NR      schedule line
-- @param       pi_TAUP_VERSION
-- @param       pio_EK          event context
-- @param       po_tTAPSOI      list of sales order items
-- @param       po_tTAPPAR      list of sales order item chars
-- @param       po_tTAUP        list of schedule lines
-- @param       po_tTAPTEXT     list of sales order item texts
-- @param       po_tTAPCHEMELEM
-- @param       po_tTAPELEMCHAR
--
-- @throws      none
--
-- HISTORY:     NK 2012-09-27 created
--
-- =========================================================================
--PROCEDURE createSOStructure4SAP (
--  pi_AU_NR          IN      TAUP.AU_NR%TYPE
-- ,pi_UPOS_NR        IN      TAUP.UPOS_NR%TYPE
-- ,pi_TAUP_VERSION   IN      TAUP.TAUP_VERSION%TYPE
-- ,po_tTAPSOI        OUT     kmpERPDefPrj.typTabTAPSOI
-- ,po_tTAPPAR        OUT     kmpERPDefPrj.typTabTAPPAR
-- ,po_tTAUP          OUT     kmpERPDefPrj.typTabTAUP
-- ,po_tTAPTEXT       OUT     kmpERPDefPrj.typTabTAPTEXT
-- ,po_tTAPCHEMELEM   OUT     kmpERPDefPrj.typTabTAPCHEMELEM
-- ,po_tTAPELEMCHAR   OUT     kmpERPDefPrj.typTabTAPELEMCHAR
--);
-- =========================================================================
--
-- PROCEDURE:   informSAP
--
-- DESCRIPTION: sends a positive (SUCCESS) or negative (FAIL) message to
--              SAP if needed.
--
--              Message in general is only send when pi_InformSAP is TRUE.
--              If pi_Mode = SUCCESS then sendSuccess2ERP is used.
--              If pi_Mode = FAIL    then sendFail2ERP    is used.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2012-11-15 created
--
-- @param       pi_SoId         L4_SO_ID of the schedule line
-- @param       pi_SoiNo        L4_SOI_NO of the schedule line
-- @param       pi_SoiVersion   sales order item version
-- @param       pi_SlVersion    schedule line version
-- @param       pi_Mode         SUCCESS, FAIL (package constants)
-- @param       pi_InformSAP    TRUE if message should be send
-- @param       pio_EK          event context
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE informSAP (
  pi_SoId        IN      PPC_SO_ITEMS.L4_SO_ID%TYPE
 ,pi_SoiNo       IN      PPC_SO_ITEMS.L4_SOI_NO%TYPE
 ,pi_SoiVersion  IN      PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
 ,pi_SlVersion   IN      PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
 ,pi_Mode        IN      VARCHAR2 -- SUCCESS, FAIL
 ,pi_CalledBySAP IN      BOOLEAN
 ,pio_EK         IN OUT  gloDefPrj.typEreigniskontextPrj
 ,pi_CRST        IN      PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
);
--
END kmpERPxODPrj;
