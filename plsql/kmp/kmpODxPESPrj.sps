CREATE OR REPLACE PACKAGE kmpODxPESPrj AS
-- ===========================================================================
--
-- Copyright (C) 2012 PSImetals GmbH
--
-- PACKAGE:      kmpODxPESPrj
--
-- DESCRIPTION:  Interface between Order Dressing and PSImetals Master Data component.
--
--
-- HISTORY:     A.Turkot 2012-06-05 First implementation
--
-- last update $Author: LCMiao $ $Date:: 2013-11-19 17:42:47 +0800 #$ $Revision: 1105 $
--
-- ===========================================================================
--
-- global constants
-- ----------------
JN_OP_CODE_UPDATE            CONSTANT VARCHAR2(1)                   := 'U';
JN_OP_CODE_INSERT            CONSTANT VARCHAR2(1)                   := 'I';
JN_OP_CODE_DELETE            CONSTANT VARCHAR2(1)                   := 'D';

OD_DATATYPE_NUMBER           CONSTANT VARCHAR2(1)                   := 'N';
OD_DATATYPE_STRING           CONSTANT VARCHAR2(1)                   := 'T';
OD_DATATYPE_DATETIME         CONSTANT VARCHAR2(1)                   := 'D';
OD_DATATYPE_BOOLEAN          CONSTANT VARCHAR2(1)                   := 'B';

PPAR_VALUETYPE_NUMBER        CONSTANT VARCHAR2(1)                   := 'N';
PPAR_VALUETYPE_STRING        CONSTANT VARCHAR2(1)                   := 'C';
PPAR_VALUETYPE_DATETIME      CONSTANT VARCHAR2(1)                   := 'D';
PPAR_VALUETYPE_BOOLEAN       CONSTANT VARCHAR2(1)                   := 'C';

DD_DOMAINNAME_VLPPAR         CONSTANT VLGENERAL.DD_DOMAINNAME%TYPE  := 'VLPPAR';
PPAR_SYSTEM                  CONSTANT VLPPAR.SYSTEM%TYPE            := 'PDSMD';

DDATTROBJNAME_PPAR           CONSTANT DDSAP_ATTR.DDATTROBJNAME%TYPE := 'PPAR';
DDATTRNAME_SVALUETAR         CONSTANT DDSAP_ATTR.DDATTRNAME%TYPE    := 'SVALUETAR';
DDATTRNAME_VALUETAR          CONSTANT DDSAP_ATTR.DDATTRNAME%TYPE    := 'VALUETAR';
DDATTRNAME_DVALUETAR         CONSTANT DDSAP_ATTR.DDATTRNAME%TYPE    := 'DVALUETAR';
REMARK_OD                    CONSTANT DDSAP_ATTR.REMARK%TYPE        := 'Handover from Order Dressing';
RULESTORAGE_STANDARD         CONSTANT DDSAP_ATTR.RULESTORAGE%TYPE   := '%COLUMN%:=%VALUE%';

MAT_ST_PREFIX_GRADE          CONSTANT VARCHAR2(6)                   := 'GRADE';
MAT_ST_TYPE_GRADE            CONSTANT MAT_ST.MAT_ST_TYPE%TYPE       := 'GRADE';
MAT_STGRADE_REMARK_OD        CONSTANT MAT_STGRADE.REMARKS%TYPE      := 'Handover from Order Dressing';

OD_STARTUP                   CONSTANT DATE                          := TO_DATE('2012-03-01','YYYY-MM-DD');

RES_TYP_SCRAP                CONSTANT RESSOURCE.RES_TYP%TYPE        := 'SCRAP';
RES_TYP_AUX                  CONSTANT RESSOURCE.RES_TYP%TYPE        := 'AUX';

OBJNAME_GLOBALATTRPPAR       CONSTANT DD_ATTR.OBJNAME%TYPE          := 'GLOBALATTRPPAR';
DDSYSTEM_BASE4DD             CONSTANT DD_ATTR.DDSYSTEM%TYPE         := 'BASE4DD';
DDSYSTEM_OD                  CONSTANT DD_ATTR.DDSYSTEM%TYPE         := 'OD';

MERGERESULT_MERGE_NOT_NEEDED CONSTANT VARCHAR2(80)                  := 'no merge needed';
MERGERESULT_MERGE_OK         CONSTANT VARCHAR2(80)                  := 'merge successful';
MERGERESULT_MERGE_FAILED     CONSTANT VARCHAR2(80)                  := 'merge failed';
MERGERESULT_MERGE_WAIT4SAP   CONSTANT VARCHAR2(80)                  := 'merge wait for SAP';

-- global types
-- ------------
TYPE typrDOMAIN  IS RECORD (
     DOM_ID         PPC_MD_DOMAINS.DOM_ID%TYPE
    ,SYN_ID         PPC_MD_PAR_SYNONYMS.SYN_ID%TYPE
    ,PAR_NAME       PPC_MD_PARAMETERS.PAR_NAME%TYPE
);
TYPE typTabDOMAIN  IS TABLE OF typrDOMAIN INDEX BY BINARY_INTEGER;

TYPE typrPARAMETER  IS RECORD (
     SYN_ID         PPC_MD_PAR_SYNONYMS.SYN_ID%TYPE
    ,PAR_ID         PPC_MD_PARAMETERS.PAR_ID%TYPE
    ,PAR_NAME       PPC_MD_PARAMETERS.PAR_NAME%TYPE
    ,PAR_TYPE       PPC_MD_PARAMETERS.PAR_TYPE%TYPE
    ,UOM_ID         PPC_MD_PARAMETERS.UOM_ID%TYPE
    ,DATA_TYPE      PPC_MD_PARAMETERS.DATA_TYPE%TYPE
    ,PAR_CAT_ID     PPC_MD_PAR_CLASSIFICATIONS.PAR_CAT_ID%TYPE
);
TYPE typTabPARAMETER IS TABLE OF typrPARAMETER INDEX BY BINARY_INTEGER;

TYPE typrANALYSIS  IS RECORD (
     JN_OP_CODE     PPC_MD_CHEM_ANALYSES_JN.JN_OP_CODE%TYPE
    ,CA_ID          PPC_MD_CHEM_ANALYSES.CA_ID%TYPE
    ,CA_NAME        PPC_MD_CHEM_ANALYSES.CA_NAME%TYPE
);
TYPE typTabANALYSIS IS TABLE OF typrANALYSIS INDEX BY BINARY_INTEGER;

TYPE typrELEMENT  IS RECORD (
     CA_ID          PPC_MD_CA_ELEMENTS.CA_ID%TYPE
    ,CA_EL_NO       PPC_MD_CA_ELEMENTS.CA_EL_NO%TYPE
    ,CEL_NO         PPC_MD_CHEM_ELEMENTS.CEL_NO%TYPE
    ,PAR_ID         PPC_MD_CHEM_ELEMENTS.PAR_ID%TYPE
    ,AIM_LOW_VALUE  PPC_MD_CA_ELEMENTS.AIM_LOW_VALUE%TYPE
    ,AIM_HIGH_VALUE PPC_MD_CA_ELEMENTS.AIM_HIGH_VALUE%TYPE
    ,LOW_VALUE      PPC_MD_CA_ELEMENTS.LOW_VALUE%TYPE
    ,HIGH_VALUE     PPC_MD_CA_ELEMENTS.HIGH_VALUE%TYPE
    ,AIM_VALUE      PPC_MD_CA_ELEMENTS.AIM_VALUE%TYPE
);
TYPE typTabELEMENT IS TABLE OF typrELEMENT INDEX BY BINARY_INTEGER;

-- global variables
-- -----------------
vgDDRecList  gloDefDDSAPPrj.typRecordList;

-- empty table structures for using as default parameters
vgtPOHEADERCHAR         tabODT_POHeaderChar.typTabRow;
vgtPOOPERATION          tabODT_POOperation.typTabRow;
vgtPOOPERATIONCHAR      tabODT_POOperationChar.typTabRow;
vgtPOLINEOPERATIONCHAR  tabODT_POLineOperationChar.typTabRow;
vgtINPUTMATCHAR         tabODT_InputMatChar.typTabRow;
vgtOUTPUTMATCHAR        tabODT_OutputMatChar.typTabRow;

-- ===========================================================================
--
-- PROCEDURE:   replicateMasterData
--
-- DESCRIPTION: load master data from OD into Quality
--
-- @param       pi_LastConfig last configuration date
-- @param       pi_replicatePOLinterface replicate DD_SAP
-- @param       pi_replicateDD           replicate dats dictionary
-- @param       pi_replicateDomains      replicate domains
-- @param       pi_replicateGrades       replicate grades
--
-- HISTORY:     A.Turkot 2012-06-05 First implementation
--              BGi      2012-11-20 Update after integration test
--
-- ===========================================================================
PROCEDURE replicateMasterData(
   pi_LastConfig             IN DATE     DEFAULT NULL
  ,pi_replicatePOLinterface IN BOOLEAN  DEFAULT FALSE
  ,pi_replicateDD           IN BOOLEAN  DEFAULT FALSE
  ,pi_replicateDomains      IN BOOLEAN  DEFAULT FALSE
  ,pi_replicateGrades       IN BOOLEAN  DEFAULT FALSE
)
;
-- ===========================================================================
--
-- PROCEDURE:   replicateGradeData
--
-- DESCRIPTION: load grade data from OD into Quality
--
-- PARAMETER
-- @param       pi_LastConfig last configuration date
--
-- HISTORY:     BGi 2012-10-07 first implementation
--
-- ===========================================================================
PROCEDURE replicateGradeData(
  pi_LastConfig IN DATE DEFAULT NULL
)
;

--
-- ===========================================================================
--
-- PROCEDURE:   replicateOrderData
--
-- DESCRIPTION: replicate order data to L4 tables in OD
--
-- PARAMETER
-- @param       pio_FAU PO header line
-- @param       pi_Ek   event context
--
-- HISTORY:     B. Gimbott 2012-06-13 First implementation
--
-- ===========================================================================
PROCEDURE replicateOrderData (
  pio_FAU IN OUT  FAU%ROWTYPE
 ,pi_EK   IN      gloDefPrj.typEreigniskontextPrj
)
;
--
-- ===========================================================================
--
-- PRECEDURE:   checkParameters
--
-- DESCRIPTION: checks DDSAP_ATTR and PPAR2CAT environment,
--              insert from Order Dressing if necessary
--
-- PARAMETER
-- @param       pi_tINPUTMATCHAR     list of input MAT parameters
-- @param       pi_tOUTPUTMATCHAR    list of output MAT parameters
-- @param       pi_tPOHEADERCHAR     list of PO header parameters
-- @param       pi_tPOOPERATIONCHAR  list of PO operation parameters
-- @param       pi_tPOLINEOPERATION  list of PO line operation parameters
--
-- EXCEPTIONS:   none
--
-- HISTORY:     B. Gimbott 2012-06-16 First implementation
--
-- ===========================================================================
PROCEDURE checkParameters (
   pi_tPOHEADERCHAR         IN  tabODT_POHeaderChar.typTabRow
                            DEFAULT  vgtPOHEADERCHAR
  ,pi_tPOOPERATION          IN  tabODT_POOperation.typTabRow
                            DEFAULT  vgtPOOPERATION
  ,pi_tPOOPERATIONCHAR      IN  tabODT_POOperationChar.typTabRow
                            DEFAULT  vgtPOOPERATIONCHAR
  ,pi_tPOLINEOPERATIONCHAR  IN  tabODT_POLineOperationChar.typTabRow
                            DEFAULT  vgtPOLINEOPERATIONCHAR
  ,pi_tINPUTMATCHAR         IN  tabODT_InputMatChar.typTabRow
                            DEFAULT  vgtINPUTMATCHAR
  ,pi_tOUTPUTMATCHAR        IN  tabODT_OutputMatChar.typTabRow
                            DEFAULT  vgtOUTPUTMATCHAR
)
;
--
-- ===========================================================================
--
-- PRECEDURE:   checkAGTyp2Anlage
--
-- DESCRIPTION: checks AGTyp2Anlage table, insert if necessary
--
-- PARAMETER
-- @param       pi_tFAG   list of operations
-- @param       pi_tFAGVP list of line operations
--
-- EXCEPTIONS:   none
--
-- HISTORY:     B. Gimbott 2012-06-16 First implementation
--
-- ===========================================================================
PROCEDURE checkAGTyp2Anlage (
   pi_tFAG    IN tabFAG.typTabRow
  ,pi_tFAGVP  IN tabFAGVP.typTabRow
)
;
--
-- =========================================================================
--
-- PROCEDURE:    fillFAGR
--
-- DESCRIPTION:  fill resource table for scrap and aux material from PPAR
--
-- PARAMETER
-- @param       pi_tFAGVP   list of operations
-- @param       pio_tPPAR   list parameters
-- @param       po_tFAGR    list of resources
--
-- EXCEPTIONS:   none
--
-- HISTORY:      BG 2012-07-24 created
--
-- =========================================================================
PROCEDURE fillFAGR(
   pi_tFAGVP  IN      kmpERPDefPrj.typTabFAGVP
  ,pio_tPPAR  IN OUT  kmpERPDefPrj.typTabPPAR
  ,po_tFAGR   OUT     kmpERPDefPrj.typTabFAGR
)
;

-- =========================================================================
--
-- PROCEDURE:    fillFAGR
--
-- DESCRIPTION:  work around to fill resource table for scrap and aux material from PPAR
--
-- PARAMETER
-- @param        pi_FA_NR PO number
--
-- EXCEPTIONS:   none
--
-- HISTORY:      BG 2012-09-27 created
--
-- =========================================================================
PROCEDURE fillFAGR(
   pi_FA_NR   IN  FAU.FA_NR%TYPE
)
;
--
-- =========================================================================
--
-- PROCEDURE:    calculateProdTime
--
-- DESCRIPTION:  calculates the production time
--
-- PARAMETER
-- @param       pi_tFAG         list of operations
-- @param       pio_tFAGVP      list of line operations
--
-- EXCEPTIONS:   none
--
-- HISTORY:      BG 2012-07-27 created
--
-- =========================================================================
PROCEDURE calculateProdTime(
   pi_tFAG      IN      tabFAG.typTabRow
  ,pio_tFAGVP   IN OUT tabFAGVP.typTabRow
)
;
--
-- =========================================================================
--
-- FUNCTION:    getERPMaterialNr
--
-- DESCRIPTION: get the ERP material number from MAT_ST
--
-- PARAMETER
-- @param       pi_ProductId   Order Dressing Product ID
--
-- @return      ERPMaterialNr
--
-- EXCEPTIONS:  none
--
-- HISTORY:     BG 2012-08-01 created
--
-- =========================================================================
FUNCTION getERPMaterialNr(
   pi_ProductId IN  MAT_ST.PRODUCTID%TYPE
)
RETURN MAT_ST.ERPMATERIALNR%TYPE;
--
-- =========================================================================
--
-- PROCEDURE:    createIndRequirement
--
-- DESCRIPTION:  creates an independend requirement
--               - fill L4 tables in OD
--               - calls SAP to create sales order item
--
-- PARAMETER
-- @param        pi_FA_NR      FA_NR of FAU
--
-- EXCEPTIONS:   none
--
-- HISTORY:      NK 2012-09-27 created
--
-- =========================================================================
PROCEDURE createIndRequirement(
   pi_FA_NR       IN      FAU.FA_NR%TYPE
)
;

-- =========================================================================
--
-- PROCEDURE:   informOD4delete
--
-- DESCRIPTION: inform OD that a PO was logically deleted. This has to be
--              send only if the logically deleted PO has not the same
--              ODPOIdExternal as the PO which should be merged.
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2012-11-15 created
--
-- @param pi_FAUToBeMerged   PO which should be merged
-- @param pi_FAUToBeDeleted  PO which should be deleted
-- @param pio_EK             eventcontext
--
-- @throws none
--
-- =========================================================================
PROCEDURE informOD4delete (
  pi_FAUToBeMerged   IN      FAU%ROWTYPE
 ,pi_FAUToBeDeleted  IN      FAU%ROWTYPE
 ,pio_EK             IN OUT  gloDefPrj.typEreigniskontextPrj
);

-- =========================================================================
--
-- PROCEDURE:   mergeIfNeeded
--
-- DESCRIPTION: the procedure checks if the given PO has to be merged with
--              an already existing PO. It also deletes unneeded variants
--              with FA_TYP "AF".
--
--  A compare / merge situation exists when there is already a PO with the
--  same AU_NR / UPOS_NR. In this case it must be distinguished between an
--  update which was caused by SAP (SOIVersion or SOLVersion is different)
--  and an update caused by OD independently from SAP by re-elaboration of
--  the PO (SOIVersion and SLVersion are equal).
--
--  So the following cases may occur:
--    1) Only the given PO exists with the current AU_NR / UPOS_NR
--       In this case nothing more has to be done
--    2) There exists more then 1 other matching PO's
--       Logically delete all matching PO's with FA_TYP AF. If there is no
--       PO with FA_TYP PR then the oldest AF PO (based on ERSTELLDATUM)
--       has to be kept as the "real" one.
--       If there are still more then 1 other matching PO's then raise an
--       exception because in this case we have multiple PR PO's for the same
--       AU_NR/UPOS_NR and this should not happen!
--       Otherwise go on with case 3 respectively 4 depending from data
--       constellation.
--    3) There exists exact 1 other matching PO with FA_Typ PR (released PO)
--       Depending from the given parameters the merge is done (if possible)
--       or postponed until confirmation from SAP comes.
--    4) There exists exact 1 other matching PO with FA_Typ AF (unreleased PO)
--       If the update was caused by SAP an exception is raised because this
--       should not happen. Otherwise the old AF PO is deleted and the new
--       is kept
--
-- SEE:
--
-- HISTORY:     cw 2012-11-15 created
--
-- @param pi_FA_Nr        FA_NR of the PO which should be merged (new data)
-- @param pi_CalledBySAP  TRUE if procedure is called during processing of SAP tlg
-- @param pi_CRST
-- @param pi_ForceMerge   TRUE if merge should be forced
-- @param pi_FA_NrActive  FA_NR of the PO which should be updated
-- @param pi_TestOnly     If TRUE then only verify the merge
-- @param pio_EK          Event context
-- @param po_MergeResult  Result of the merge (free text)
--
-- @throws none
--
-- =========================================================================
PROCEDURE mergeIfNeeded (
  pi_FA_Nr        IN      FAU.FA_Nr%TYPE
 ,pi_CalledBySAP  IN      BOOLEAN
 ,pi_CRST         IN      PPC_SOI_PAR_VALUES.LOW_VALUE%TYPE
 ,pi_ForceMerge   IN      BOOLEAN
 ,pi_FA_NrActive  IN      FAU.FA_Nr%TYPE DEFAULT NULL
 ,pi_TestOnly     IN      BOOLEAN := FALSE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
 ,po_MergeResult     OUT  VARCHAR2
);

-- =========================================================================
--
-- PROCEDURE:   postMergeIfNeeded
--
-- DESCRIPTION: the procedure is called at the end of mergeIfNeeded but only
--              if a merge was done (with or without force)
--
-- SEE:
--
-- HISTORY:     cw 2012-11-15 created
--
-- @param pi_FA_Nr        FA_NR of the merged PO
-- @param pi_CalledBySAP  TRUE if procedure is called during processing of SAP tlg
-- @param pi_ForceMerge   TRUE if merge should be forced
-- @param pio_EK          Event context
--
-- @throws none
--
-- =========================================================================
PROCEDURE postMergeIfNeeded (
  pi_FA_Nr        IN      FAU.FA_Nr%TYPE
 ,pi_CalledBySAP  IN      BOOLEAN
 ,pi_ForceMerge   IN      BOOLEAN
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
);

--
-- =========================================================================
--
-- PROCEDURE:   calculateRanges
--
-- DESCRIPTION: calculates possible weight and lenght tolerance ranges
--
-- PARAMETER
-- @param       pio_FAG   production order step record
--
-- EXCEPTIONS:  none
--
-- HISTORY:     BG 2012-11-26 created
--
-- =========================================================================
PROCEDURE calculateRanges(
   pio_FAG IN OUT FAG%ROWTYPE
)
;

--
-- =========================================================================
--
-- PROCEDURE:   calculateMTFdata
--
-- DESCRIPTION: Update main material transformation data from PPC_PO_MATERIALS
--
-- PARAMETER
-- @param       pio_FAG   production order step record
--
-- EXCEPTIONS:  none
--
-- HISTORY:     BG 2012-12-04 created
--
-- =========================================================================
PROCEDURE calculateMTFdata(
   pio_FAG IN OUT FAG%ROWTYPE
)
;
--
-- =========================================================================
--
-- PROCEDURE:    bookCutPlanOD2POL
--
-- DESCRIPTION:  book into DB according to business process for telegram
--               ProdOrderOD2POL
--
-- EXCEPTIONS:   gloERR4ERP.raiseERPError
--
-- HISTORY:      CW 2012-12-06 created as adjusted copy from SSABMOB project
--
-- =========================================================================
PROCEDURE bookCutPlanOD2POL(
  pi_tCUTPLAN  IN     kmpERPDefPrj.typTabCUTPLAN
 ,pio_EK       IN OUT gloDefPrj.typEreigniskontextPrj
);

--
-- =========================================================================
--
-- PROCEDURE:    createStockOrder
--
-- DESCRIPTION:  creates a stock order based on input material
--
-- PARAMETER:
-- @PARAM        pi_Pgz       Input row of the sequence
-- @PARAM        pi_Pgza      Ouput row of the sequence
-- @PARAM        pi_MatPrjIn  Input material
-- @PARAM        po_FauPrj    stock order
--
-- EXCEPTIONS:   None
--
-- HISTORY:      BG 2013-01-09 created
--
-- =========================================================================
PROCEDURE createStockOrder(
   pi_Pgz       IN  PGZ%ROWTYPE
  ,pi_Pgza      IN  PGZA%ROWTYPE
  ,pi_MatPrjIn  IN  gloDefPrj.typMatPrjRec
  ,po_FauPrjRec OUT gloDefPrj.typFauPrjRec
);

-- =========================================================================
--
-- PROCEDURE:    releaseStockOrder
--
-- DESCRIPTION:  creates the sales order key and
--               calls SAP and OD to create the order
--
-- PARAMETER:
-- @PARAM        pi_PoId  stock order number
-- @PARAM        po_TAUP  customer order data
--
-- EXCEPTIONS:   None
--
-- HISTORY:      BG 2013-01-16 created
--
-- =========================================================================
PROCEDURE releaseStockOrder(
  pi_PoId IN  FAU.FA_NR%TYPE
 ,po_TAUP OUT TAUP%ROWTYPE
);
--
-- =========================================================================
--
-- FUNCTION:    getAuftragsart
--
-- DESCRIPTION: determines the internal OrderKind from VLAuftragsart based
--              on the given ODAuftragsArt
--
-- PARAMETER
-- @param       pi_ODAuftragsArt   OrderKind given from OD
--
-- @return      AuftragsArt (OrderKind)
--
-- EXCEPTIONS:  none
--
-- HISTORY:     CW 2013-02-14 created
--
-- =========================================================================
FUNCTION getAuftragsart(
  pi_ODAuftragsArt  IN  VLAuftragsart.ODAuftragsArt%TYPE
)
RETURN VLAuftragsart.AuftragsArt%TYPE;

-- =========================================================================
--
-- PROCEDURE:   initERPSoiData
--
-- DESCRIPTION: init AU_NR, UPOS_NR
--
-- @param       pio_FAU     FAU record
--
-- @throws      none
--
-- HISTORY:     bg 2012-07-19 created
--
-- =========================================================================
PROCEDURE initERPSoiData (
  pio_FAU  IN OUT FAU%ROWTYPE
)
;


END kmpODxPESPrj;
/

