CREATE OR REPLACE PACKAGE kmpERPPPPrj AS
-- =========================================================================
--
-- Copyright (C) 2009 PSI BT
--
-- PACKAGE:     kmpERPPPPrj
--
-- DESCRIPTION: Handling for ERP production order
--
-- USAGE EXAMPLE:
--
-- HISTORY:     moer 2010-06-23 created
--                              Functions/Procedures moved from kmpERPCheck
--                              (old: kmpSAPCheck)
--              moer 2010-06-28 add getCostCenterToPOType  (moved from kmpSAP)
--              moer 2010-07-07 add processActivityValues (moved from kmpERPPP)
--              wf   2011-01-12 rename keepSAPPONo for ERP, add write POEvent
--              wf   2011-07-26 move to kmpSAPPPPRJ: getInputWeightFromPOComp
--                              and processActivityValues
--              bgi  2011-08-09 add new function for order confirmation
--
-- last update $Author: LCMiao $ $Date:: 2013-11-28 15:40:49 +0800 #$ $Revision: 1244 $
--
-- =========================================================================
-- @NOWRAP
-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------

-- =========================================================================
--
-- FUNCTION:    checkKStatusChange
--
-- DESCRIPTION: returns true if SAP KStatus change is allowed
--
--                  |REL |PLA |INP |SCH |CLS |OPN
--              ----|----|----|----|----|----|----
--              REL | F  | T  | T  | T  | T  | F
--              ----|----|----|----|----|----|----
--              PLA | T  | F  | T  | T  | T  | F
--              ----|----|----|----|----|----|----
--              INP | F  | 1) | F  | T  | T  | F
--              ----|----|----|----|----|----|----
--              SCH | F  | 1) | F  | F  | T  | F
--              ----|----|----|----|----|----|----
--              CLS | F  | F  | F  | F  | F  | F
--              ----|----|----|----|----|----|----
--              OPN | F  | F  | F  | F  | F  | F
--              ----|----|----|----|----|----|----
--
--              1) true if no Mat is allocated or produced to FA_NR
--
-- HISTORY:     wf 2006-05-26 created
--
-- =========================================================================
FUNCTION checkKStatusChange(
  pi_FA_Nr          IN FAU.FA_NR%TYPE
 ,pi_SAPKStatusNew  IN VARCHAR2 --FAU_PRJ.SAPKSTATUS%TYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:     isRework
--
-- DESCRIPTION:  checks, if the given ERPAuftragsArt (ERP order type) is a
--               kind of a rework order
--
-- PARAMETER:    pi_ERPAuftragsArt  ERP order type
--
-- EXCEPTIONS:   none
--
-- RETURNS:      TRUE = is rework order type, FALSE = is no rework order type
--
-- HISTORY:      cw  2009-03-12  created
--               wf  2009-03-19  moved from kmpSAP
--==========================================================================
FUNCTION isRework(
  pi_ERPAuftragsart  IN  VLAuftragsart.ERPAuftragsArt%TYPE
)
RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isFAGVP2FAG
--
-- DESCRIPTION: check FAGVP belonging to the current FAG.
--
-- HISTORY:     moer 2010-06-24 created
--              wf   2013-07-31 SIBB SYSTEM added COM-ERPSIBB-203
--
-- @param pi_tFAGVP       kmpERPDefPrj.typTABFAGVP
-- @param pi_tFAG         kmpERPDefPrj.typTABFAG
-- @param pi_SIBBSystem   for multiple system use DEFAULT NULL
-- @return                TRUE: if FAGVP belongs to FAG; FALSE: else
--
-- @throws none
--
-- =========================================================================
FUNCTION isFAGVP2FAG (
  pi_FAGVP       IN  FAGVP%ROWTYPE
 ,pi_FAG         IN  FAG%ROWTYPE
 ,pi_SIBBSYSTEM  IN  ERP_CONTROL.SIBBSYSTEM%TYPE
) RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isFAGVP2FAG
--
-- DESCRIPTION: check FAGVP belonging to the current FAG.
--
-- HISTORY:     moer 2010-06-24 created
--
--              !!! overloaded Function with old signature !!!
--              !!! Only used for old Package kmpERPPPPOL  !!!
--
-- @param pi_tFAGVP  kmpERPDefPrj.typTABFAGVP
-- @param pi_tFAG    kmpERPDefPrj.typTABFAG
-- @return           TRUE: if FAGVP belongs to FAG; FALSE: else
--
-- @throws none
--
-- =========================================================================
FUNCTION isFAGVP2FAG (
  pi_FAGVP    IN     FAGVP%ROWTYPE,
  pi_FAG      IN     FAG%ROWTYPE)
 RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    getCostCenterToPOType
--
-- DESCRIPTION: returns costcenter according to PO_Type
--
-- Please ajust to projects specifications
--
-- Example:
--
--     FAU.AuftragsArt | cost center         | decription
--     ----------------|---------------------|------------------------------
--     AUFTRAGSART_*   | COSTCENTER_SCRAP    | default, own plant production
--     AUFTRAGSART_*CC | COSTCENTER_SCRAP_CC | all cross company production
--
-- EXCEPTION:   NONE
--
-- HISTORY:     wf 2006-06-22 created
--              wf 2008-05-06 adjusted to SIBB
-- =========================================================================
FUNCTION getCostCenterToPOType(
  pi_FA_NR        IN  FAU.FA_NR%TYPE
 ,pi_AuftragsArt  IN  FAU.AuftragsArt%TYPE := NULL
)
RETURN  VARCHAR;

-- =========================================================================
--
-- FUNCTION:    keepERPPONo
--
-- DESCRIPTION: RETURNS TRUE if ERP given PO number should be used with FAU.FA_NR
--
--
-- EXCEPTION:   none
--
-- HISTORY:     wf 2009-07-11 created
--              wf 2011-01-12 renamed from keepSAPPONo
--              wf   2013-07-31 SIBB SYSTEM added COM-ERPSIBB-203
--
-- =========================================================================
FUNCTION keepERPPONo(
  pi_ProcessingFlag IN   VARCHAR2
 ,pi_SIBBSYSTEM     IN  ERP_CONTROL.SIBBSYSTEM%TYPE
)
RETURN  BOOLEAN
;

-- =========================================================================
--
-- FUNCTION:    keepERPPONo
--
-- DESCRIPTION: RETURNS TRUE (=Default) if ERP given PO number should be
--              used with FAU.FA_NR
--
--              !!! overloaded Function with old signature !!!
--              !!! Only used for old Package kmpERPPPPOL  !!!
--
-- EXCEPTION:   none
--
-- HISTORY:     wf 2009-07-11   created
--              wf 2011-01-12   renamed from keepSAPPONo
--              moer 2012-04-23 set Default = TRUE (old: FALSE)
-- =========================================================================
FUNCTION keepERPPONo(
 pi_ProcessingFlag   VARCHAR2
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- PROCEDURE:    writePoEvent
--
-- DESCRIPTION:  writes a new PO event taking data from Event kontext
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2009-12-10  created
--
--==========================================================================
PROCEDURE writePoEvent(
  pi_AETyp IN     AUFTRAGSEREIGNIS.AETYP%TYPE
 ,pio_EK   IN OUT gloDefPrj.typEreigniskontextPrj
)
;


-- =========================================================================
--
-- FUNCTION:     isPjReady2Confirm
--
-- DESCRIPTION:  checks PJ is ready to confirm
--               to adapt project specific
-- PARAMETER:
-- @param pi_PJ  PRODUCTIONJOURNAL%ROWTYPE production journal record
-- @return       TRUE: if ready for confirm; FALSE: else
--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-04-28 created
--
--==========================================================================
FUNCTION isPjReady2Confirm(
  pi_PJ  IN PRODUCTIONJOURNAL%ROWTYPE
) RETURN BOOLEAN;



-- =========================================================================
--
-- FUNCTION:    isERPoperation
--
-- DESCRIPTION: Checks if the operation is a ERP operation
--              reads order header and operation record
--
-- PARAMETER:
-- @param     pi_FA_NR   IN  FAG.FA_NR%TYPE PO ID
-- @param     pi_AG_ID   IN  FAG.AG_ID%TYPE PO step ID
-- @param     po_FAU     OUT FAU%ROWTYPE    PO record
-- @param     po_FAG     OUT FAG%ROWTYPE    PO step record
-- @param     po_isFirst OUT BOOLEAN        true if step = first operation
-- @param     po_isLast  OUT BOOLEAN        true if step = last operation
--
-- @return    BOOLEAN    if step is ERP operation TRUE; else FALE
-- EXCEPTION:   none
--
-- HISTORY:     bg 2011-05-05 created
--
-- =========================================================================
FUNCTION isERPoperation(
   pi_FA_NR   IN  FAG.FA_NR%TYPE
  ,pi_AG_ID   IN  FAG.AG_ID%TYPE
  ,po_FAU     OUT FAU%ROWTYPE
  ,po_FAG     OUT FAG%ROWTYPE
  ,po_isFirst OUT BOOLEAN
  ,po_isLast  OUT BOOLEAN
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isPOswitch
--
-- DESCRIPTION: PO switch actions has to be checked and identified by
--              getting last connected PO to mat from MATHIST.
--              For different POs existing in Mat.FA_NR and MatHist.FA_NrIst
--              to max(MatHistId) a switch is detected.
--              Both PO need to have a value in FAU.AuftragsArt that is
--              related to a value?in column VLAuftragsArt.ERPAUFTRAGSART
--
--              NOTE: PO switch identification is a default identification
--                    and need to be adjusted to project requirements
--
-- PARAMETER:
-- @param       pi_MAT      IN MAT%ROWTYPE    material record
-- @param       pi_FauNew   IN  FAU%ROWTYPE   new PO record
-- @param       po_FauOld   OUT FAU%ROWTYPE   old PO record
--
-- @return      BOOLEAN if PO swiched TRUE; else FALSE
--
-- EXCEPTION:   none
--
-- HISTORY:     wf 2008-03-11 created
--              bg 2011-06-10 move to kmpERPPPPrj
--
-- =========================================================================
FUNCTION isPOswitch(
  pi_MAT      IN  MAT%ROWTYPE
 ,pi_FauNew   IN  FAU%ROWTYPE
 ,po_FauOld   OUT FAU%ROWTYPE
)
RETURN  BOOLEAN;

-- ============================================================================
--
-- FUNCTION:    isERPPoSwitch
--
-- DESCRIPTION: Checks if the ERP PO was switched between MAT and MATHIST
--
--              NOTE: ERP PO switch identification is a default identification
--                    and need to be adjusted to project requirements
-- PARAMETER:
-- @param       pi_MAT IN MAT%ROWTYPE    material record
--
-- @return      BOOLEAN if PO swiched TRUE; else FALSE
--
-- EXCEPTION:   none
--
-- HISTORY:     bg 2011-04-30 change to ERP
--
-- =========================================================================
FUNCTION isERPPoSwitch(
  pi_MAT      IN  MAT%ROWTYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isTT2Confirm
--
-- DESCRIPTION: checks PJ relevance for production step
--              to adapt project specific
--
-- PARAMETER:
-- @param       pi_FA_NR IN FAG.FA_NR%TYP   production order number
-- @param       pi_AG_ID IN FAG.AG_ID%TYP   production step id
-- @return      TRUE: if ready for confirm; FALSE: else
--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-04-28 created
--
--==========================================================================
FUNCTION isTT2Confirm(
   pi_FA_NR  IN FAG.FA_NR%TYPE
  ,pi_AG_ID  IN FAG.AG_ID%TYPE
) RETURN BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isERPPOopen4Booking
--
-- DESCRIPTION: Checks if an ERP PO  condition allows to store
--              the goods movements or time tickets to the ERP PO
--
--
-- HISTORY:     bg 2011-05-05 created
--
-- @param  pi_ERPFA_NR  ERP PO number to check
-- @return BOOLEAN      TRUE if ERP PO open for booking ; else FALSE
--
-- -- @throws none
--
-- =========================================================================
FUNCTION isERPPOopen4Booking(
   pi_ERPFA_NR   IN  FAG.ERPFA_NR%TYPE
)
RETURN BOOLEAN;

-- =========================================================================
--
-- PROCEDURE:   bookTT
--
-- DESCRIPTION: book time ticket
--
-- PARAMETER:
-- @param       pi_PJ       IN  PRODUCTIONJOURNAL%ROWTYPE       productionjournal record
-- @param       pi_ERPFA_NR IN  FAU.ERPFA_NR%TYPE               booking to ERP order
-- @param       pi_ContId   IN  ERP_CONTROL.CONTAINERID%TYPE    control container ID
-- @param       pi_EK       IN  gloDefPrj.typEreigniskontextPrj event context
-- @param       po_EC       OUT ERP_CONTROL%ROWTYPE             new ERP control

--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-06-10 created
--
--==========================================================================
PROCEDURE bookTT(
  pi_PJ       IN  PRODUCTIONJOURNAL%ROWTYPE
 ,pi_ERPFA_NR IN  FAU.ERPFA_NR%TYPE
 ,pi_ContId   IN  ERP_CONTROL.CONTAINERID%TYPE
 ,pi_EK       IN  gloDefPrj.typEreigniskontextPrj
 ,po_EC       OUT ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- PROCEDURE:   cancelTT
--
-- DESCRIPTION: do the time ticket cancellation
--
-- PARAMETER:
-- @param       pi_ECCancel IN  ERP_CONTROL%ROWTYPE             ERP control to cancel
-- @param       pi_ContId   IN  ERP_CONTROL.CONTAINERID%TYPE    control container ID
-- @param       pi_EK       IN  gloDefPrj.typEreigniskontextPrj event context
-- @param       po_EC       OUT ERP_CONTROL%ROWTYPE             new ERP control

--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-05-03 created
--
--==========================================================================
PROCEDURE cancelTT(
  pi_ECCancel IN  ERP_CONTROL%ROWTYPE
 ,pi_ContId   IN  ERP_CONTROL.CONTAINERID%TYPE
 ,pi_EK       IN  gloDefPrj.typEreigniskontextPrj
 ,po_EC       OUT ERP_CONTROL%ROWTYPE
);

-- =========================================================================
--
-- FUNCTION:    getSalesOrderVersion
--
-- DESCRIPTION: gets the lastest TAUP version
--
-- PARAMETER:
-- @param       pi_AU_NR   IN  TAUP.AU_NR%TYPE    sales order
-- @param       pi_UPOS_NR IN  TAUP.UPOS_NR%TYPE  sales order item
--
-- @return      TAUP.TAPVersion%TYPE sales order version
--
-- HISTORY:     BG 2011-04-18 created
--
-- =========================================================================
FUNCTION getSalesOrderVersion(
   pi_AU_NR   IN  TAUP.AU_NR%TYPE
  ,pi_UPOS_NR IN  TAUP.UPOS_NR%TYPE
)
RETURN TAUP.TAPVersion%TYPE;



-- =========================================================================
--
-- PROCEDURE:   logtFag
--
-- DESCRIPTION: write logging for entries of FAG array.
--
--
-- HISTORY:     wf 2012-01-21 created
--
-- @param pi_tFAG  Array of FAG row entries
--
-- @throws none
--
-- =========================================================================
PROCEDURE logtFag (
  pi_tFAG         IN      tabFAG.typTabRow
)
;
-- =========================================================================
--
-- PROCEDURE:   logtFau
--
-- DESCRIPTION: write logging for entries of FAU array.
--
--
-- HISTORY:     wf 2013-07-05 created
--
-- @param pi_tFAU  Array of FAU row entries
--
-- @throws none
--
-- =========================================================================
PROCEDURE logtFau (
  pi_tFAU         IN      tabFAU.typTabRow
);

-- =========================================================================
--
-- PROCEDURE:   logtERP_FAUZ_V
--
-- DESCRIPTION: writelogging for entries of ERP_FAUZ_V array.
--
--
-- HISTORY:     wf 2013-07-05 created
--
-- @param pi_tERP_FAUZ_V  Array of ERP_FAUZ_V row entries
--
-- @throws none
--
-- =========================================================================
PROCEDURE logtERP_FAUZ_V (
  pi_tERP_FAUZ_V         IN      kmpERPDefPrj.typtabERP_FAUZ_V
);

-- =========================================================================
--
-- PROCEDURE:   logtFAGVP
--
-- DESCRIPTION: writelogging for entries of FAGVP array.
--
--
-- HISTORY:     wf 2013-07-05 created
--
-- @param pi_tFAGVP  Array of FAGVP row entries
--
-- @throws none
--
-- =========================================================================
PROCEDURE logtFAGVP (
  pi_tFAGVP         IN      tabFAGVP.typTabRow
)
;

-- =========================================================================
--
-- PROCEDURE:   logtFauAnalysis
--
-- DESCRIPTION: write logging for entries of FAUAnalysis
--
--
-- HISTORY:     wf 2013-07-05 created
--
-- @param pi_tFAUAnalysisof FAUAnalysis ies
--
-- @throws none
--
-- =========================================================================
PROCEDURE logtFauAnalysis (
  pi_tFAUAnalysis         IN      tabFAUAnalysis.typTabRow
);

-- =========================================================================
--
-- FUNCTION:    keepERPPOStepNo
--
-- DESCRIPTION: RETURNS TRUE if ERP given PO step number should be
--              used with FAG.AG_ID
--
--              Return DEFAULT IS FALSE
--
--
-- HISTORY:     wf 2013-07-31 created
--
-- @param pi_AG_ID          Value ofthe given POStep number
-- @param pi_ERPVORGANGSNR  ERP step identification
-- @param pi_SIBBSystem     for multiple system use DEFAULT NULL
-- @return  BOOLEAN         TRUE if the stepnumber should be kept
--                          otherwise and DEFAULT FALSE
--
-- @throws none
--
-- =========================================================================
FUNCTION keepERPPOStepNo(
  pi_AG_ID          IN  FAG.AG_ID%TYPE
 ,pi_ERPVORGANGSNR  IN  FAG.ERPVORGANGSNR%TYPE
 ,pi_SIBBSYSTEM     IN  ERP_CONTROL.SIBBSYSTEM%TYPE
)
RETURN  BOOLEAN
;
-- =========================================================================
END kmpERPPPPrj;



/

