CREATE OR REPLACE PACKAGE kmpERPMatPrj AS
-- =========================================================================
--
-- Copyright (C) 2009 PSI BT
--
-- PACKAGE:     kmpERPMatPrj
--
-- DESCRIPTION: Mat related handling with ERP interface.
--
-- USAGE EXAMPLE:
--
-- HISTORY:     moer 2010-06-23 created
--                              Functions/Procedures moved from kmpERPCheck
--                              (old: kmpSAPCheck)
--              moer 2010-06-28 add blockMatForSAP, checkAndSetMatToBlocked,
--                              unblockMatForSAP, setStockOwner2Mat, getInspectionUsage,
--                              getInspectionChType, getSatzart4IData,
--                              getMatTypForMatMaster (moved from kmpSAP)
--              bgi  2011-08-09 add GM data functions
--              wf   2013-01-14 COM-ERPSIBB-291 EventId with reference to gloDef
--
-- last update $Author: LCMiao $ $Date:: 2013-12-08 19:36:34 +0800 #$ $Revision: 1345 $
--
-- =========================================================================

-- global constants
-- ----------------

-- global types
-- ------------

-- global variables
-- -----------------

-- =========================================================================
--
-- PROCEDURE:    checkAndBookMatLeavesPlant
--
-- DESCRIPTION:  Returns TRUE if  Matearial leaves the plant
--               and therefore material is booked out to P_status 'AU'
--               if parameters pi_*From and pi_*To  are set the checking is
--               according to project defintions
--
--               please adjust to project specification
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf  2006-05-29  created
--               wen 2007-01-19  copy this function from KMPSAPANSWER
--               wf  2008-05-06  adjusted for SIBB
--==========================================================================
PROCEDURE checkAndBookMatLeavesPlant(
  pi_ME_ID IN MAT.ME_ID%TYPE
 ,pi_PlantFrom   IN MAT.ERPWERK%TYPE     := NULL
 ,pi_StorLocFrom IN MAT.ERPLAGERORT%TYPE := NULL
 ,pi_PlantTo     IN MAT.ERPWERK%TYPE     := NULL
 ,pi_StorLocTo   IN MAT.ERPLAGERORT%TYPE := NULL
);

-- =========================================================================
--
-- FUNCTION:    getPreviousFA_NrConnect2Mat
--
-- DESCRIPTION:  returns last FA_NRIst to which material has been
--               connected before current state
--
--
-- EXCEPTION:
--
-- HISTORY:     wf 2006-07-17 created
--
-- =========================================================================
FUNCTION getPreviousFA_NrConnect2Mat(
  pi_ME_ID   IN  MAT.ME_ID%TYPE
)
RETURN  MATHIST.FA_NRIST%TYPE;

-- =========================================================================
--
-- FUNCTION:    check4RawMatInspection
--
-- DESCRIPTION:  raw material inspection ist NOT necessary for material with
--               - 1 step subcontracting
--               - rework for finished goods batches
--
--
-- RETURNS:     TRUE    if raw material inspection should be done
--              FALSE   for no raw material inspection
--
-- HISTORY:     wf 2006-05-08 created
--
-- =========================================================================
FUNCTION check4RawMatInspection(
  pi_ME_ID   IN  MAT.ME_ID%TYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    checkSendMatDecharge
-- DESCRIPTION:   Returns true if
--                - material is decharged to first AG of FAU
--                  and
--                - not production has been done on this material
--                  (checked against FAG_ME4CONFIRM)
--
-- EXCEPTION:
--
-- HISTORY:     wf 2006-05-27 created
--
-- =========================================================================
FUNCTION checkSendMatDecharge(
  pi_ME_ID   IN  MAT.ME_ID%TYPE
 ,pi_FA_Nr   IN  FAU.FA_NR%TYPE
 ,pi_AG_ID   IN  FAG.AG_ID%TYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    existProductionToMat
--
-- DESCRIPTION:  returns true if there has been done any production on this
--               material
--
-- EXCEPTION:
--
-- HISTORY:     wf 2006-07-16 created
--
-- =========================================================================
FUNCTION existProductionToMat(
  pi_ME_Id   IN  MAT.ME_ID%TYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    existChargingToMat
--
-- DESCRIPTION: returns TRUE if there is any NOT cancelled charging to mat
--
--
-- EXCEPTION:
--
-- HISTORY:     wf 2006-10-31 created
--
-- =========================================================================
FUNCTION existChargingToMat(
  pi_ME_Id   IN  MAT.ME_ID%TYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- FUNCTION:    isMatKnownToPES
--
-- DESCRIPTION:  returns true if Mat was found to ERPCHARGENR, ERPWERK
--               and  ERPMaterialNr
--
-- EXCEPTION:
--
-- HISTORY:     wf 2006-07-21 created
--
-- =========================================================================
FUNCTION isMatKnownToPES(
  pi_ERPChargeNr     IN   MAT.ERPCHARGENR%TYPE
 ,pi_ERPWerk         IN   MAT.ERPWERK%TYPE
 ,pi_ERPMaterialNr   IN   MAT.ERPMATERIALNR%TYPE
 ,po_MAT             OUT  MAT%ROWTYPE
)
RETURN  BOOLEAN;

-- =========================================================================
--
-- PROCEDURE:    blockMatForSAP
--
-- DESCRIPTION:  books given defect type for blocking Mat
--               if mat already got this defect do nothing
--
--               EK.Bemerkung and Mat.Sperrgrund will be used, if set outside
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2007-02-22 created
--
--==========================================================================
PROCEDURE blockMatForSAP(
  pi_FehlerTyp  IN     MATFEHLER.FEHLERTYP%TYPE
 ,pio_Mat       IN OUT MAT%ROWTYPE
 ,pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj
);

-- =========================================================================
--
-- PROCEDURE:    checkAndSetMatToBlocked
--
-- DESCRIPTION:  check and block material if pi_action leads to block material
--               defect for block has to be set project specific according
--               pi_Action, default defect for blockinng material is
--               kmpERPDefPrj.FEHLERTYP_WAIT4SAPANSWER
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-05  created
--
--==========================================================================
PROCEDURE checkAndSetMatToBlocked(
  pi_ME_ID  IN     ERP_CONTROL.ME_ID%TYPE
 ,pi_Action IN     ERP_CONTROL.Action%TYPE
 ,pio_EK    IN OUT gloDefPrj.typEreigniskontextPrj
);

-- =========================================================================
--
-- PROCEDURE:    unblockMatForSAP
--
-- DESCRIPTION:  settles all SAP related blocks to material
--               IF Fehlertyp is set, than only blocks on this Fehlertyp
--               will be settled
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2006-08-09  created
--               wf 2007-03-12  handling of FEHLERTYP added
--==========================================================================
PROCEDURE unblockMatForSAP(
  pi_ME_ID      IN      MAT.ME_ID%Type
 ,pio_EK        IN OUT  gloDefPrj.typEreigniskontextPrj
 ,po_KZGesperrt    OUT  MAT.KZGesperrt%Type
 ,pi_Fehlertyp  IN      MATFEHLER.FEHLERTYP%TYPE := NULL
);

-- =========================================================================
--
-- PROCEDURE:    setStockOwner2Mat
--
-- DESCRIPTION:  updates Mat.StockOwner according to pi_Action
--
-- PARAMETER:    pi_WithMatEvent =TRUE write a material event to table
--               MatEreignis on StockOwner change
--               Default is  FALSE  for plain update
--               No update if Action does not contain a stockowner,
--               or DDSAP_Action.Stockowner == Mat.Stockowner
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-05  created
--
--==========================================================================
PROCEDURE setStockOwner2Mat(
  pi_ME_ID        IN     ERP_CONTROL.ME_ID%TYPE
 ,pi_Action       IN     ERP_CONTROL.Action%TYPE
 ,pio_EK          IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_WithMatEvent IN     BOOLEAN := FALSE
);

-- =========================================================================
--
-- FUNCTION:    getInspectionUsage
--
-- DESCRIPTION: get MES-Usage for Inspectionplan.INSPECPLNUSAGE or
--              InspectionLot.USAGE
--
-- HISTORY:     wf 2006-05-21 created
--              wf 2008-05-06 adjusted for SiBB
-- =========================================================================
FUNCTION getInspectionUsage(
  pi_SAPUsage   IN  VARCHAR2
)
RETURN  InspectionLot.USAGE%TYPE;

-- =========================================================================
--
-- FUNCTION:    getInspectionChType
--
-- BESCHREIBUNG:  Gets SAP-Inspection Type  for Inspection LOT from
--                Telegramm: The field ERFASSART defines the type of
--                inspection characteristic.
--
--                ERFASSART   Description
--                    A       quantitative, multiple result recording
--                    B       qualitative,  multiple result recording
--                    G       quantitative, single result recording
--                    H       qualitative,  single result recording
--
--                We just use single result recording,
--                anyhow the function gives all known types
--
--                for internal checking also characteristic type of
--                inpection plan is evaluated
--                    N       quantitative, single result recording
--                    C       qualitative,  single result recording
--
-- EXCEPTIONS:   keine
--
-- HISTORIE:     wf 2008-05-06 adjusted for SIBB
--
--=========================================================================
FUNCTION getInspectionChType(
  pi_ErfassArt IN VARCHAR2
)
RETURN  INSPECTIONLOTCH.InspectionChType%TYPE;

-- =========================================================================
--
-- FUNCTION:    getSatzart4IData
--
-- DECRIPTION:  Gets SAP-SATZART to Inspection characteristic Type
--              for upload Inspection LOT  type
--
--
-- EXCEPTIONS:  none
--
-- HISTORIE:    wf2006-04-29 created
--              wf 2008-05-06 adjusted for SIBB
--==========================================================================
FUNCTION getSatzart4IData(
  pi_InspectionCHType IN INSPECTIONLOTCH.INSPECTIONCHTYPE%Type
)
RETURN  VARCHAR2;

-- =========================================================================
--
-- FUNCTION:    getMatTypForMatMaster
--
-- DESCRIPTION: MATYP  of PSImetals is  not known in SAP but coded
--              indirectly - echs Project may have its own coding, but
--              most common is to decode it from material  group
--              given by SAP:
--
--              Rules to project shpould be described here:
-- EXCEPTION:
--
-- HISTORY:     wf 2006-05-10 created
--              wf 2006-05-22 add ERPMaterialType
--              wf 2008-05-05 add ERPMaterialgroup
-- =========================================================================
FUNCTION getMatTypForMatMaster(
  pi_ERPMaterialNr    IN MAT.ERPMATERIALNR%TYPE
 ,pi_ERPMaterialType  IN VARCHAR2
 ,pi_ERPMaterialgroup IN VARCHAR2
)
RETURN  MAT.TYP%TYPE;

-- =========================================================================
--
-- FUNCTION:    getMatArtForMatMaster
--
-- DESCRIPTION: MATART  of PSImetals is  not known in SAP but coded
--              indirectly - echs Project may have its own coding, but
--              most common is to decode it from material  group
--              given by SAP:
-- PARAMETER:
-- @param       pi_ERPMaterialNr    IN MAT.ERPMATERIALNR%TYPE material master
-- @param       pi_ERPMaterialType  IN VARCHAR2               ERP material type
-- @param       pi_ERPMaterialgroup IN VARCHAR2               ERP material group
--
-- @return      MAT.MATART%TYPE kind of material
--
-- EXCEPTION:
--
-- HISTORY:     bg 2011-04-18 created
--
-- =========================================================================
FUNCTION getMatArtForMatMaster(
  pi_ERPMaterialNr    IN MAT.ERPMATERIALNR%TYPE
 ,pi_ERPMaterialType  IN VARCHAR2
 ,pi_ERPMaterialgroup IN VARCHAR2
)
RETURN  MAT.MATART%TYPE;

-- =========================================================================
--
-- FUNCTION:    getMaterialSTVersion
--
-- DESCRIPTION: gets the lastest MaterialVersion for a given ERP material master
--
-- PARAMETER:
-- @param       pi_MATStId IN MAT_ST.MAT_ST_ID%TYPE material master
-- @param       pi_checkIsReleased IN  BOOLEAN      only active records
-- @param       pi_createDefault   IN  BOOLEAN      create version 0, if not exist
--
-- @return      MAT_ST.MAT_ST_VERSION%TYPE material master version
--
-- HISTORY:     bgi 2010-07-12 created
--
-- =========================================================================
FUNCTION getMaterialSTVersion(
  pi_MATStId          IN  MAT_ST.MAT_ST_ID%TYPE
 ,pi_checkIsReleased  IN  BOOLEAN DEFAULT TRUE
 ,pi_createDefault    IN  BOOLEAN DEFAULT TRUE
)
RETURN  MAT_ST.MAT_ST_VERSION%TYPE;

-- =========================================================================
--
-- FUNCTION:    getFieldByStLoc
--
-- DESCRIPTION: gets FELDBEZ by ERPLAGERORT
--
-- PARAMETER:
-- @param       pi_ERPLAGERORT   IN  MAT.ERPLAGERORT%TYPE ERP storage location
--
-- @return      FELD.FELDBEZ%TYPE FELDBEZ in PSImetals
--
-- HISTORY:     bg 2010-09-23 created
--
-- =========================================================================
FUNCTION getFieldByStLoc(
  pi_ERPLAGERORT   IN  MAT.ERPLAGERORT%TYPE
)
RETURN  FELD.FELDBEZ%TYPE;

-- =========================================================================
--
-- FUNCTION:    getERPGmCode
--
-- DESCRIPTION: gets the ERP goods movement code
--
-- PARAMETER:
-- @param       pi_GmCode IN  VLGMCODE.GMCODE%TYPE PSImetals GM code
--
-- @return      VLGMCODE.ERPGMCODE%TYPE ERP GM code
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bgi 2011-05-03 created
--
--==========================================================================
FUNCTION getERPGmCode(
  pi_GmCode IN  VLGMCODE.GMCODE%TYPE
)
RETURN VLGMCODE.ERPGMCODE%TYPE;

-- =========================================================================
--
-- FUNCTION:    getERPMoveType
--
-- DESCRIPTION: gets the ERP goods movement type
--
-- PARAMETER:
-- @param       pi_MoveType IN  VLMOVETYPE.MOVETYPE%TYPE PSImetals move type
--
-- @return      VLMOVETYPE.ERPMOVETYPE%TYPE ERP move type
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bgi 2011-05-03 created
--
--==========================================================================
FUNCTION getERPMoveType(
  pi_MoveType IN  VLMOVETYPE.MOVETYPE%TYPE
)
RETURN VLMOVETYPE.ERPMOVETYPE%TYPE;

-- =========================================================================
--
-- FUNCTION:    getERPStockType
--
-- DESCRIPTION: gets the ERP stock type
--
-- PARAMETER:
-- @param       pi_BestandsArt IN  VLBESTANDSART.BESTANDSART%TYPE PSImetals stock type
--
-- @return      VLBESTANDSART.ERPSTOCKTYPE%TYPE ERP stock type
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bgi 2011-05-03 created
--
--==========================================================================
FUNCTION getERPStockType(
  pi_StockType IN  VLSTOCKTYPE.STOCKTYPE%TYPE
)
RETURN VLSTOCKTYPE.ERPSTOCKTYPE%TYPE;

-- =========================================================================
--
-- FUNCTION:    getERPMoveIndicator
--
-- DESCRIPTION: gets the ERP move indicator
--
-- PARAMETER:
-- @param       pi_MoveType IN  VLMOVETYPE.MOVETYPE%TYPE PSImetals move type
--
-- @return      VARCHAR2 ERP move indicator
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bgi 2011-05-03 created
--
--==========================================================================
FUNCTION getERPMoveIndicator(
  pi_MoveType IN  ERP_GMDATA.MOVETYPE%TYPE
)
RETURN VARCHAR2;
--
-- =========================================================================
--
-- FUNCTION:    getERPMaterialMaster4Scrap
--
-- DESCRIPTION: Function calculates material master for scrap
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN OUT  gloDefPrj.typMatPrjRec     material record
-- @param       pio_EK IN OUT  gloDefPrj.typEreigniskontextPrj   event context
-- @patam       po_MatMaster OUT  MAT.ERPMATERIALNR%TYPE         original material master
--
-- @return      MAT.ERPMATERIALNR%TYPE scrap material master
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-05  created
--
--==========================================================================
FUNCTION getERPMaterialMaster4Scrap(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_ME         IN  MATEREIGNIS%ROWTYPE
 ,po_MatMaster  OUT MAT.ERPMATERIALNR%TYPE
)
RETURN MAT.ERPMATERIALNR%TYPE;
--
-- =========================================================================
--
-- PROCEDURE:   bookChar2GM
--
-- DESCRIPTION: send batch chars to a goods movement
--
-- PARAMETER:
-- @param       pi_ECGM IN  ERP_CONTROL%ROWTYPE           control goods movement
-- @param       pi_EK IN  gloDefPrj.typEreigniskontextPrj event context
-- @param       pi_Buffer IN  BOOLEAN DEFAULT FALSE       buffer message
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE             control batch chars
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-28 created
--
--==========================================================================
PROCEDURE bookChar2GM(
  pi_ECGM   IN  ERP_CONTROL%ROWTYPE
 ,pi_EK     IN  gloDefPrj.typEreigniskontextPrj
 ,pi_Buffer IN  BOOLEAN DEFAULT FALSE
 ,po_EC     OUT ERP_CONTROL%ROWTYPE
);
--
-- =========================================================================
--
-- FUNCTION:    isMatReConnected4update
--
-- DESCRIPTION: handle reconnected material
--              before changing material master or weight
--              return true, if done
--
-- PARAMETER:
-- @oaram       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec     material record
-- @param       pi_EK  IN  gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId         event id
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE   container
--
-- @returns     BOOLEAN true if goods issue has to sent; else FALSE
--
-- EXCEPTION:   none
--
-- HISTORY:     bg 2011-05-05 created
--
-- =========================================================================
FUNCTION isMatReConnected4update(
  pio_MatPrjRec IN OUT  gloDefPrj.typMatPrjRec
 ,pio_EK        IN OUT  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
)

RETURN  BOOLEAN;
--
-- =========================================================================
--
-- FUNCTION:    isGM2Confirm
--
-- DESCRIPTION: checks PJ is relevant for goods movements
--              to adapt project specific
--
-- PARAMETER:
-- @param       pi_FA_NR  IN FAG.FA_NR%TYPE  PO id
-- @param       pi_AG_ID  IN FAG.AG_ID%TYPE  PO step id
--
-- @return      RETURN BOOLEAN if goods movments have to confirm TRUE; else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-28 created
--
--==========================================================================
FUNCTION isGM2Confirm(
   pi_FA_NR  IN FAG.FA_NR%TYPE
  ,pi_AG_ID  IN FAG.AG_ID%TYPE
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- FUNCTION:    isGI2ME
--
-- DESCRIPTION: checks, it goods issue has to be send to mat event
--
-- PARAMETER:
-- @oaram       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec     material record
-- @param       pi_EK  IN  gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId         event id
-- @param       pi_Action IN  VARCHAR2  DEFAULT NULL        action
--
-- @return      BOOLEAN if goods issue has to be sent TRUE; else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-28 created
--
-- =========================================================================
FUNCTION isGI2ME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
 ,pi_Action     IN  VARCHAR2  DEFAULT NULL
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:   bookGI2ME
--
-- DESCRIPTION: book goods issue to mat event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_complete IN  BOOLEAN DEFAULT TRUE            issue of whole material
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          GM created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-29 created
--
--==========================================================================
PROCEDURE bookGI2ME(
  pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK        IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_complete   IN      BOOLEAN DEFAULT TRUE
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC         OUT     ERP_CONTROL%ROWTYPE
 ,po_created    OUT     BOOLEAN
);
--
-- =========================================================================
--
-- FUNCTION:    isGIWIP2ME
--
-- DESCRIPTION: check, it goods issue of WIB batch has to be send to mat event
--
-- PARAMETER
-- @param       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec   material record
-- @param       pi_EK IN  gloDefPrj.typEreigniskontextPrj event context
-- @param       pi_EventId IN  gloDef.typEventId       event id
-- @param       pi_Action IN  VARCHAR2                    action
--
-- @return      BOOLEAN if goods issue WIP has to be sent TRUE, else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-28 created
--
--==========================================================================
FUNCTION isGIWIP2ME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
 ,pi_Action     IN  VARCHAR2
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:   bookGIWIP2ME
--
-- DESCRIPTION: book goods issue WIP to mat event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          GM created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-29 created
--
--==========================================================================
PROCEDURE bookGIWIP2ME(
  pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK        IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC         OUT     ERP_CONTROL%ROWTYPE
 ,po_created    OUT     BOOLEAN
);
--
-- ========================================================================
--
-- FUNCTION:    isGIReverse2ME
--
-- DESCRIPTION: checks, it goods issue reverse has to be send to mat event
--
-- PARAMETER:
-- @param       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec   material record
-- @param       pi_EK IN  gloDefPrj.typEreigniskontextPrj event context
-- @param       pi_EventId IN  gloDef.typEventId       event id
-- @param       pi_Action IN  VARCHAR2                    action
--
-- @return      BOOLEAN if goods issue reverse has to be sent TRUE, else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-12 created
--
--=========================================================================
FUNCTION isGIReverse2ME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
 ,pi_Action     IN  VARCHAR2  DEFAULT NULL
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- FUNCTION:    isGR2ME
--
-- DESCRIPTION: check, it goods receipt has to be send to mat event
--
-- PARAMETER:
-- @oaram       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec     material record
-- @param       pi_EK  IN  gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId         event id
-- @param       pi_Action IN  VARCHAR2  DEFAULT NULL        action
--
-- @return      BOOLEAN if goods recipt has to be sent TRUE; else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-12 created
--
--==========================================================================
FUNCTION isGR2ME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
 ,pi_Action     IN  VARCHAR2  DEFAULT NULL
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:   bookGR2ME
--
-- DESCRIPTION: book goods receipt to mat event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          GM created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-29 created
--
--==========================================================================
PROCEDURE bookGR2ME(
  pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK        IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC         OUT     ERP_CONTROL%ROWTYPE
 ,po_created    OUT     BOOLEAN
);
--
-- =========================================================================
--
-- FUNCTION:    isGR2WIPME
--
-- DESCRIPTION: checks, it goods receipt WIP has to be send to mat event
--
-- PARAMETER:
-- @oaram       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec     material record
-- @param       pi_EK  IN  gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId         event id
-- @param       pi_Action IN  VARCHAR2  DEFAULT NULL        action
--
-- @return      BOOLEAN if goods receipt WIP has to be sent TRUE; else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-12 created
--
--==========================================================================
FUNCTION isGR2WIPME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
 ,pi_Action     IN  VARCHAR2  DEFAULT NULL
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:   bookGRWIP2ME
--
-- DESCRIPTION: book goods receipt WIP to mat event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          GM created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-29 created
--
--==========================================================================
PROCEDURE bookGRWIP2ME(
  pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK        IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC         OUT     ERP_CONTROL%ROWTYPE
 ,po_created    OUT     BOOLEAN
);
--
-- =========================================================================
--
-- FUNCTION:    isGRByPr2ME
--
-- DESCRIPTION: check, it goods receipt by product has to be send to mat event
--
-- PARAMETER:
-- @oaram       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec     material record
-- @param       pi_EK  IN  gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId         event id
-- @param       pi_Action IN  VARCHAR2  DEFAULT NULL        action
--
-- @return      BOOLEAN if goods recipt by product has to be sent TRUE; else FALSE
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-12 created
--
--==========================================================================
FUNCTION isGRByPr2ME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
 ,pi_Action     IN  VARCHAR2  DEFAULT NULL
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- FUNCTION:    isGRScrap2ME
--
-- DESCRIPTION: check, it goods receipt to be send to mat event
--
-- EXCEPTIONS:  none
--
-- PARAMETER:
-- @oaram       pi_MatPrjRec IN  gloDefPrj.typMatPrjRec     material record
-- @param       pi_EK  IN  gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId         event id
--
-- @return      BOOLEAN if goods recipt by product has to be sent TRUE; else FALSE
--
-- HISTORY:     bg 2011-05-05 created
--
--==========================================================================
FUNCTION isGRScrap2ME(
  pi_MatPrjRec  IN  gloDefPrj.typMatPrjRec
 ,pi_EK         IN  gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN  gloDef.typEventId
) RETURN BOOLEAN;
--
-- =========================================================================
--
-- PROCEDURE:   bookGRScrap2ME
--
-- DESCRIPTION: book goods receipt scrap to mat event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          GM created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-29 created
--
--==========================================================================
PROCEDURE bookGRScrap2ME(
  pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK        IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC         OUT     ERP_CONTROL%ROWTYPE
 ,po_created    OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:    bookGRReverse2ME
--
-- DESCRIPTION:  book goods receipt return to mat event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          GM created
--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-04-29 created
--
--==========================================================================
PROCEDURE bookGRReverse2ME(
  pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK        IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN      gloDef.typEventId
 ,pi_ContId     IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC         OUT     ERP_CONTROL%ROWTYPE
 ,po_created    OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:   bookBatch2Batch2ME
--
-- DESCRIPTION: book goods movement batch to batch for material event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec     material record
-- @param       pio_EK IN OUT gloDefPrj.typEreigniskontextPrj   event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ERPMatMasterIdOld IN MAT.ERPMATERIALNR%TYPE  old material master
-- @param       pi_ERPBatchIdOld IN MAT.ERPCHARGENR%TYPE        old ERP batch
-- @param       pi_Quantity IN ERP_GMDATA.QUANTITY%TYPE         partial quantity
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          goods movement created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-11 created
--
--==========================================================================
PROCEDURE bookBatch2Batch2ME(
   pio_MatPrjRec        IN  OUT gloDefPrj.typMatPrjRec
  ,pio_EK               IN  OUT gloDefPrj.typEreigniskontextPrj
  ,pi_EventId           IN      gloDef.typEventId
  ,pi_ERPMatMasterIdOld IN      MAT.ERPMATERIALNR%TYPE DEFAULT NULL
  ,pi_ERPBatchIdOld     IN      MAT.ERPCHARGENR%TYPE   DEFAULT NULL
  ,pi_Quantity          IN      ERP_GMDATA.QUANTITY%TYPE DEFAULT NULL
  ,pi_ContId            IN      ERP_CONTROL.CONTAINERID%TYPE
  ,po_EC                OUT     ERP_CONTROL%ROWTYPE
  ,po_created           OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:   bookMat2Mat2ME
--
-- DESCRIPTION: books goods movement material to material for material event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec     material to scrap
-- @param       pio_EK IN OUT gloDefPrj.typEreigniskontextPrj   event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ERPMatMasterIdOld IN MAT.ERPMATERIALNR%TYPE  old material master
-- @param       pi_Quantity IN ERP_GMDATA.QUANTITY%TYPE         partial quantity
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          goods movement created
--
-- EXCEPTIONS:  none
--
-- HISTORY:    bg 2011-05-11 created
--
--==========================================================================
PROCEDURE bookMat2Mat2ME(
   pio_MatPrjRec        IN  OUT gloDefPrj.typMatPrjRec
  ,pio_EK               IN  OUT gloDefPrj.typEreigniskontextPrj
  ,pi_EventId           IN      gloDef.typEventId
  ,pi_ERPMatMasterIdOld IN      MAT.ERPMATERIALNR%TYPE DEFAULT NULL
  ,pi_Quantity          IN      ERP_GMDATA.QUANTITY%TYPE DEFAULT NULL
  ,pi_ContId            IN      ERP_CONTROL.CONTAINERID%TYPE
  ,po_EC                OUT     ERP_CONTROL%ROWTYPE
  ,po_created           OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:    bookStLoc2StLoc2ME
--
-- DESCRIPTION:  books goods movement ERP stock location to ERP stock location
--               for a material event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec     material to scrap
-- @param       pio_EK IN OUT gloDefPrj.typEreigniskontextPrj   event context
-- @param       pi_EventId IN gloDef.typEventId              event id
-- @param       pi_ERPPlantOld IN MAT.ERPWERK%TYPE              old ERP plant
-- @param       pi_ERPStockLocationOld IN MAT.ERPLAGERORT%TYPE  old ERP stock location
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          goods movement created
--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-05-11 created
--
--==========================================================================
PROCEDURE bookStLoc2StLoc2ME(
  pio_MatPrjRec           IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK                  IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId              IN      gloDef.typEventId
 ,pi_ERPPlantOld          IN      MAT.ERPWERK%TYPE      DEFAULT NULL
 ,pi_ERPStockLocationOld  IN      MAT.ERPLAGERORT%TYPE  DEFAULT NULL
 ,pi_ContId               IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC                   OUT     ERP_CONTROL%ROWTYPE
 ,po_created              OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:   bookStockDiff2ME
--
-- DESCRIPTION: books goods movement ERP stock difference for a material event
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN  OUT gloDefPrj.typMatPrjRec    material record
-- @param       pio_EK IN  OUT gloDefPrj.typEreigniskontextPrj  event context
-- @param       pi_EventId IN  gloDef.typEventId             event id
-- @param       pi_QuantityDiff IN MAT.GEW%TYPE                 weight difference
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE       container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                   last control record
-- @param       po_Created OUT BOOLEAN                          goods movement created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-11 created
--
--==========================================================================
PROCEDURE bookStockDiff2ME(
  pio_MatPrjRec   IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK          IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId      IN      gloDef.typEventId
 ,pi_QuantityDiff IN      MAT.GEW%TYPE  DEFAULT NULL
 ,pi_ContId               IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC           OUT     ERP_CONTROL%ROWTYPE
 ,po_created      OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:   bookBlockBatch2ME
--
-- DESCRIPTION: books goods movement document for blocking and unblocking
--
-- PARAMETER:
-- @aparam      pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec   material record
-- @aparam      pio_EK IN OUT gloDefPrj.typEreigniskontextPrj event context
-- @aparam      pi_EventId IN gloDef.typEventId            event id
-- @aparam      pi_StockTypeOld IN MAT.BESTANDSART%TYPE       old stock type
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE     container ID
-- @aparam      po_EC OUT ERP_CONTROL%ROWTYPE                 last control record
-- @aparam      po_Created OUT BOOLEAN                        goods movement created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-11 created
--
--==========================================================================
PROCEDURE bookBlockBatch2ME(
  pio_MatPrjRec   IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK          IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId      IN      gloDef.typEventId
 ,pi_StockTypeOld IN      MAT.BESTANDSART%TYPE  DEFAULT NULL
 ,pi_ContId       IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC           OUT     ERP_CONTROL%ROWTYPE
 ,po_created      OUT     BOOLEAN
);
--
-- =========================================================================
--
-- PROCEDURE:   bookRestrStock2ME
--
-- DESCRIPTION: books goods movement document to change to restricted or
--              unrestricted stock
--
-- PARAMETER:
-- @param       pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec   material record
-- @param       pio_EK IN OUT gloDefPrj.typEreigniskontextPrj event context
-- @param       pi_EventId IN gloDef.typEventId            event id
-- @param       pi_OrderIdOld IN MAT.AU_NRIST%TYPE            old sales order
-- @param       pi_OrderItemIdOld IN MAT.UPOS_NRIST%TYPE      old sales order item
-- @param       pi_ContId IN ERP_CONTROL.CONTAINERID%TYPE     container ID
-- @param       po_EC OUT ERP_CONTROL%ROWTYPE                 last control record
-- @param       po_Created OUT BOOLEAN                        goods movement created
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-11 created
--
--==========================================================================
PROCEDURE bookRestrStock2ME(
  pio_MatPrjRec     IN  OUT gloDefPrj.typMatPrjRec
 ,pio_EK            IN  OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId        IN      gloDef.typEventId
 ,pi_OrderIdOld     IN      MAT.AU_NRIST%TYPE DEFAULT NULL
 ,pi_OrderItemIdOld IN      MAT.UPOS_NRIST%TYPE DEFAULT NULL
 ,pi_ContId         IN      ERP_CONTROL.CONTAINERID%TYPE
 ,po_EC             OUT     ERP_CONTROL%ROWTYPE
 ,po_created        OUT     BOOLEAN
);
--
-- =========================================================================
--
-- FUNCTION:    getERPUnit
--
-- DESCRIPTION: gets the ERP unit for a Goods Movement
--
-- EXCEPTIONS:  none
--
-- PARAMETER:
-- @oaram       pi_ControlId  IN  ERP_GMDATA.CONTROLID%TYPE control ID
-- @param       pi_GM_Id      IN  ERP_GMDATA.GMITEMID%TYPE  GM ID
--
-- @return      ERP Data Unit
--
-- HISTORY:     bg 2011-08-02 created
--
--==========================================================================
FUNCTION getERPUnit(
  pi_ControlId  IN  ERP_GMDATA.CONTROLID%TYPE
 ,pi_GM_Id      IN  ERP_GMDATA.GMITEMID%TYPE
) RETURN DD_VLUNIT.DATAUNIT%TYPE;
--

-- =========================================================================
--
-- FUNCTION:    getME_ID2ERPCharge
--
-- DESCRIPTION: returns ME_ID found to ERPChargeNr, ERPWERK, ERPMATERIALNR.
--              tripen input parameter guranties the unique identification
--              returns NULL if  no data found
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     usr 2012-11-28 created
--
-- @param pi_ERPChargeNr   ERP batch number
-- @param pi_ERPWerk       ERP plant
-- @param pi_ERPMaterialNr ERP material master
-- @return  Mat.ME_ID      NULL on no data found
--
-- @throws none
--
-- =========================================================================
FUNCTION getME_ID2ERPCharge (
  pi_ERPChargeNr     IN   MAT.ERPCHARGENR%TYPE
 ,pi_ERPWerk         IN   MAT.ERPWERK%TYPE
 ,pi_ERPMaterialNr   IN   MAT.ERPMATERIALNR%TYPE
)
 RETURN Mat.ME_ID%TYPE;

-- =========================================================================
END kmpERPMatPrj;



/

