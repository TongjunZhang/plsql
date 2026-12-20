CREATE OR REPLACE PACKAGE kmpERPcallCheckPrj AS
-- =========================================================================
--               Copyright (C) 2008 PSI BT
--
-- PACKAGE:      kmpERPcallCheckPrj
--
-- DESCRIPTION:  PSImetals PES call interface used with ERP systems
--
-- USAGE EXAMPLE:
--
-- HISTORY:     hwolf 2010-12-14
--              wf 2009-02-16  typSAPControlId defined
--              bg 2011-04-26  change PO confirmation to core
--              wf 2013-01-14  COM-ERPSIBB-291 EventId with reference to gloDef
--
--    Procedures supported:
--
--    v 4.08
--
--    sendForCancelBE
--    sendForMatBookOut
--    sendForMatChangeStorLoc
--    sendForMatCharging
--    sendForMatConnect
--    sendForMatCreate
--    sendForMatDecomposePack
--    sendForMatDischarging
--    sendForMatDisconnect
--    sendForMatGrading
--    sendForMatInspecResult
--    sendForMatIntentCharge
--    sendForMatIsScrap
--    sendForMatLoading
--    sendForMatPacked
--    sendForMatReceipt
--    sendForMatReturned
--    sendForMatTreatment
--    sendForMatUnpacked
--    sendForMatWeightChange
--    sendForPOAccept
--    sendForPOConfirm
--    sendForPOStateChange
--    sendForPOTechClose
--
--    v 5.01
--
--    sendForPOCreate
--    sendForProductionJournal
--    sendForMatChange
--    sendForScrap
--    sendForReleasePOBuffToConf
--    sendForReleasePOStepBuffToConf
--
-- last update $Author: LCMiao $ $Date:: 2013-11-26 19:38:39 +0800 #$ $Revision: 1224 $
--
-- =========================================================================
--
-- global constants
-- ------------------
--
-- global types
-- -------------
-- to make
SUBTYPE typSAPControlId IS NUMBER;

-- global variables
-- -----------------
--
vgLeereEreignisAttr_L  gloDef.typEreignisAttr_L;
--
-- =========================================================================
--
-- PROCEDURE:    setERPStorage2Mat
--
-- DESCRIPTION:  determines the ERP storage definition for MAT that has to be
--               set after finish processing for events to pi_KE_ID
--
--               (procedure is called in each  kmpPES procedure after
--                <performXXX> has been done and before material is read again)
--
--               new values are set by direct update to MAT (recommended)
--               to write an change event for Mat can be done by project.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE setERPStorage2Mat(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec,
  pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj,
  pi_EventId         IN     gloDef.typEventId
)
;
-- =========================================================================
--
-- PROCEDURE:    sendForMatReceipt
--
-- DESCRIPTION:  Procedure?checks?on material receipt whether a message to
--               the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETERS:   pi_LocalNoChanged?is TRUE?if local no has been changed -
--                                 default is FALSE.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-04  created
--
--==========================================================================
PROCEDURE sendForMatReceipt(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
 ,pi_LocalNoChange IN  BOOLEAN := FALSE
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatReturned
--
-- DESCRIPTION:  Procedure?checks?on material receipt for return delivery
--               whether a message to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-04  created
--
--==========================================================================
PROCEDURE sendForMatReturned(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatConnect
--
-- DESCRIPTION:  Procedure?checks?on connect of material to PO if a message
--               to the ERP system has to be sent or not.
--
--               No message to ERP will be sent on:
--               -  connect material to internal rework order
--               -  to any value in FAU.AuftragsArt that is NOT related
--                  to a value?in column VLAuftragsArt.ERPAUFTRAGSART
--
--               PO switch identification is checked and identified by
--               getting last connected PO to mat from MATHIST.
--               For different POs existing in Mat.FA_NR and MatHist.FA_NrIst
--               to max(MatHistId) a switch is detected.
--               Both PO need to have a value in FAU.AuftragsArt that is
--               related to a value?in column VLAuftragsArt.ERPAUFTRAGSART
--
--               NOTE: PO switch identification is a default identification
--                     and need to be adjusted to project requirements
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-05  created
--
--==========================================================================
PROCEDURE sendForMatConnect(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatDisconnect
--
-- DESCRIPTION:  Procedure?checks? on disconnect of material if a message
--               to the ERP system has to be sent or not.
--
--               No message to ERP will be sent if it is disconnect material
--
--               - from  final production step, because this disconnect is
--                 the normal case of material handling for finished material
--
--               - from internal rework order
--
--               - from an FAU with any value in FAU.AuftragsArt that is
--                 NOT related to a value?in column VLAuftragsArt.ERPAUFTRAGSART
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-11  created
--
--==========================================================================
PROCEDURE sendForMatDisconnect(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatIntentCharge
--
-- DESCRIPTION:  Procedure?checks?on charging intention and on
--               cancel of charging intention for material if a  message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE sendForMatIntentCharge(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatCharging
--
-- DESCRIPTION:  Procedure?checks? on charging of material  to a line
--               if a message to the ERP system has to be sent or not.
--
--               No message to ERP will be sent if it is charging material
--
--               - from internal rework order
--
--               - from an FAU with any value in FAU.AuftragsArt that is
--                 NOT related to a value?in column VLAuftragsArt.ERPAUFTRAGSART
--
--  NOTE:        Usually send for Mat charging is done on first  AG
--               First productionstep to FAU means PSImetals PO
--               depending on ERP PO structure there might be one
--               PO to each step - so first line is not necessarily the
--               only place to send a message to ERP
--
--               SAP Integration will take care of this automatically,
--               to other ERP systems project must handle first step.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-12  created
--
--==========================================================================
PROCEDURE sendForMatCharging(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatDischarging
--
-- DESCRIPTION:  Procedure?checks?on discharge of material if a message
--               to the ERP system has to be sent or not.
--
--               discharge reasons are given with the event context are
--               necessary to find out what to send to ERP system.
--
--               No message to ERP will be sent if it is discharged material
--
--               - from internal rework order
--
--               - from an FAU with any value in FAU.AuftragsArt that is
--                 NOT related to a value?in column VLAuftragsArt.ERPAUFTRAGSART
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-11  created
--
--==========================================================================
PROCEDURE sendForMatDischarging(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatCreate
--
-- DESCRIPTION:  Procedure?checks?on material creation if a message
--               to the ERP system has to be sent or not.
--
--               Material creation relevant to ERP systems is done
--               by building a new batch number for the ERP system.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETERS:   pi_EK   can be NULL if not available
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-12  created
--
--==========================================================================
PROCEDURE sendForMatCreate(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatTreatment
--
-- DESCRIPTION:  Procedure?checks?on treatment for material if a message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE sendForMatTreatment(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;
-- =========================================================================
--
-- PROCEDURE:    sendForMatIsScrap
--
-- DESCRIPTION:  Procedure?checks?on scrapping for material if a message
--               to the ERP system has to be sent or not.
--
--               Scrapped material relevant to ERP systems is done usually
--               by sending a message on by-product to PO and also
--               yield for scrapped material has to be confirmed to PO
--               and uploaded to ERP system.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETER:    pi_ERPMaterialNrOld  is the Mat.ERPMaterialNr  the material
--                                    has been set to before scrapping
--                                    if NULL it must be determined
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-12  created
--
--==========================================================================
PROCEDURE sendForMatIsScrap(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
 ,pi_ERPMaterialNrOld IN MAT.ERPMATERIALNR%TYPE  := NULL
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatWeightChange
--
-- DESCRIPTION:  Procedure?checks?on change of geometry for material if a message
--               message to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE sendForMatWeightChange(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;
-- =========================================================================
--
-- PROCEDURE:    sendForCancelBE
--
-- DESCRIPTION:  Procedure?checks?on canceled operational event if a message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--               Check if there are relevant line or material events cancelled
--               that have to be reported to ERP
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-03-14  created
--
--==========================================================================
PROCEDURE sendForCancelBE(
  pi_SubsystemID    IN    KlammerEreignis.SubsystemID%TYPE
 ,pi_Subsystem      IN    KlammerEreignis.Subsystem%TYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForPOStateChange
--
-- DESCRIPTION:  Procedure? checks? on PO State change activities?
--               if a message to the ERP system has to be sent or not.
--               State change  to PO is production step related to find
--               the corresponding ERP PO.
--
--               Relation of FAU.F_STATUS to ERP Status is defined in
--               table VLF_STATUS also order of state changes
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- NOTE:?        project specific rules for state change
--               should be?described here as well !
--
--
-- PARAMETER:    event context might be null if no data are available
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf   2008-03-31  created
--               moer 2010-01-25  change pi_EK -> pio_EK
--                                add pi_EAttr_L
--
--==========================================================================
PROCEDURE sendForPOStateChange(
  pi_FA_Nr        IN      FAG.FA_NR%TYPE
 ,pi_AG_ID        IN      FAG.AG_ID%TYPE
 ,pi_F_StatusOld  IN      FAU.F_Status%TYPE
 ,pi_F_StatusNew  IN      FAU.F_Status%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
 ,pi_EAttr_L      IN      gloDef.typEreignisAttr_L := vgLeereEreignisAttr_L
);

-- =========================================================================
--
-- PROCEDURE:    sendForPOTechClose
--
-- DESCRIPTION:  Procedure? checks? on PO State change for technical closure
--               of PO if a message to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf   2008-05-27  created
--               moer 2010-01-25  add pi_EAttr_L
--
--==========================================================================
PROCEDURE sendForPOTechClose(
  pi_FA_Nr        IN      FAG.FA_NR%TYPE
 ,pi_AG_ID        IN      FAG.AG_ID%TYPE
 ,pi_F_StatusOld  IN      FAU.F_Status%TYPE
 ,pi_F_StatusNew  IN      FAU.F_Status%TYPE
 ,pio_EK          IN OUT  gloDefPrj.typEreigniskontextPrj
 ,pi_EAttr_L      IN      gloDef.typEreignisAttr_L := vgLeereEreignisAttr_L
);
PROCEDURE sendForPOTechClose(
  pi_FA_Nr    IN FAG.FA_NR%TYPE
 ,pio_EK      IN OUT  gloDefPrj.typEreigniskontextPrj
 ,pi_Reset    IN BOOLEAN
)
;
-- =========================================================================
--
-- PROCEDURE:    sendForPOAccept
--
-- DESCRIPTION:  send PO is accepted by planner
--               PO has passed due date check of planning in APS/ALS
--               APS/ALS feeds back accepted POs only
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-08  created
--
--==========================================================================
PROCEDURE sendForPOAccept(
  pi_FA_NR   IN FAU.FA_Nr%TYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForPoConfirm
--
-- DESCRIPTION:  TODO sending for confirmation to PO and Mat
--               parameters distinction
--
--
--               in work !!!!!!!!!!!!!!!!
--               open points with PES
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-08  created
--
--==========================================================================
PROCEDURE sendForPoConfirm(
  pi_ME_ID          IN MAT.ME_ID%TYPE
 ,pi_FA_NrPrevious  IN FAG.FA_NR%TYPE := NULL
 ,pi_AG_IDPrevious  IN FAG.AG_ID%TYPE := NULL
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatLoading
--
-- DESCRIPTION:  Procedure?checks?on material loaded to loading program
--               if a message to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-27  created
--
--==========================================================================
PROCEDURE sendForMatLoading(
  pi_PG_ID IN PG.PG_ID%TYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForPickConfirm
--
-- DESCRIPTION:  Procedure?checks?on material loaded to loading program
--               if a message to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
--
-- EXCEPTIONS:   none
--
-- HISTORY:      clu 2013-11-26  created
--
--==========================================================================
PROCEDURE sendForPickConfirm(
  pi_DORDERNO       IN PGZ.DONUM%TYPE,
  pi_DORDERITEMNO   IN PGZ.DOITEM%TYPE,
  pi_PICKSTATUS     IN VARCHAR2,
  pio_EK            IN OUT gloDefPrj.typEreigniskontextPrj
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatInspecResult
--
-- DESCRIPTION:  Procedure?checks?on material if a message for inspection
--               results to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETERS:   pi_InspecUsage is set if there is more than one  set of
--               inspection data to be send
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-27  created
--
--==========================================================================
PROCEDURE sendForMatInspecResult(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
 ,pi_InspecUsage IN INSPECTIONLOT.USAGE%TYPE  := NULL
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatGrading
--
-- DESCRIPTION:  Procedure?checks?on material graded if a message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETER:    pi_ERPMaterialNrOld  is the Mat.ERPMaterialNr the material
--                                    has been set to before grading
--

-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-27  created
--
--==========================================================================
PROCEDURE sendForMatGrading(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
 ,pi_ERPMaterialNrOld IN MAT.ERPMATERIALNR%TYPE
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatChangeStorLoc
--
-- DESCRIPTION:  Procedure?checks?on material graded if a message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETER:    pi_ERPWerkOld/pi_ERPLagerOrtOld  is plant/storage location
--               the material has been in to before change
--               (default is NULL)
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-05-27  created
--
--==========================================================================
PROCEDURE sendForMatChangeStorLoc(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
 ,pi_ERPWerkOld      IN MAT.ERPWerk%TYPE     := NULL
 ,pi_ERPLagerOrtOld  IN MAT.ERPLagerOrt%TYPE := NULL
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatBookOut
--
-- DESCRIPTION:  Procedure?checks?on book out from PES for material if a
--               message to the ERP system has to be sent or not.
--
--               To ERP-System package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE sendForMatBookOut(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;
-- =========================================================================
--
-- PROCEDURE:    sendForMatPacked
--
-- DESCRIPTION:  Procedure?checks?on packing for material if a message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE sendForMatPacked(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatUnpacked
--
-- DESCRIPTION:  Procedure?checks?on unpacking for material if a message
--               to the ERP system has to be sent or not.
--
--               IF project constant gloDefPes.WithERP_SIBBInterface
--               for SAP integration is true, the corresponding call
--               to kmpSAPCallCheck is done.
--
--               To other ERP-Systems package has to be adjusted.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      wf 2008-07-06  created
--
--==========================================================================
PROCEDURE sendForMatUnpacked(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatDecomposePack
--
-- DESCRIPTION:  Procedure?checks?on decomposing of a packing combination
--               if a message
--               to the ERP system has to be sent or not.
--
-- EXCEPTIONS:   none
--
-- HISTORY:      mme 2009-07-22  created
--
--==========================================================================
PROCEDURE sendForMatDecomposePack(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForMatConsumption
--
-- DESCRIPTION:  Procedure?checks?on material consumption
--               scrap, production... if a message
--               to the ERP system has to be sent or not.
--
--               To other ERP-Systems package has to be adjusted.
--
-- PARAMETERS:
-- @param  pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec          material record
-- @param  pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj event context
-- @param  pi_EventId    IN     gloDef.typEventId            material event id
--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-06-10  created
--
--==========================================================================
PROCEDURE sendForMatConsumption(
  pio_MatPrjRec IN OUT NOCOPY gloDefPrj.typMatPrjRec
 ,pio_EK        IN OUT NOCOPY gloDefPrj.typEreigniskontextPrj
 ,pi_EventId    IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:   sendForPoCreate
--
-- DESCRIPTION: Procedure?to request the creation of a production order in SAP
--
-- PARAMETER
-- @param       pi_FA_NR IN FAU.FA_NR%TYPE                internal PO ID
-- @param       pi_EK IN gloDefPrj.typEreigniskontextPrj  event context
-- @param       po_ERPFA_NR OUT FAU.ERPFA_NR%TYPE         created ERP order number
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-26 created
--
--==========================================================================
PROCEDURE sendForPOCreate(
  pi_FA_NR    IN      FAU.FA_NR%TYPE
 ,pio_EK      IN OUT  gloDefPrj.typEreigniskontextPrj
 ,po_ERPFA_NR OUT     FAU.ERPFA_NR%TYPE
)
;

-- =========================================================================
--
-- PROCEDURE:   sendForProductionJournal
--
-- DESCRIPTION: call after insert, update or delete production journal
--              action is insert, update, delete
--              in case of delete, the old PJ record has to be handed over
-- PARAMETER
-- @param       pi_PJ IN PRODUCTIONJOURNAL%ROWTYPE         PJ record
-- @param       pi_EK IN gloDefPrj.typEreigniskontextPrj   event context
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-04-28 created
--
--==========================================================================
PROCEDURE sendForProductionJournal(
  pi_PJ IN PRODUCTIONJOURNAL%ROWTYPE
 ,pi_EK IN gloDefPrj.typEreigniskontextPrj
)
;

-- =========================================================================
--
-- PROCEDURE:   sendForMatChange
--
-- DESCRIPTION: Procedure?checks?on material change if a message
--              to the ERP system has to be sent or not.
--
-- PARAMETERS:
-- @param       pio_MatPrjRec IN OUT gloDefPrj.typMatPrjRec            material record
-- @param       pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj   event context
-- @param       pi_EventId    IN     gloDef.typEventId              event id
--
-- EXCEPTIONS:   none
--
-- HISTORY:      bg 2011-04-30  created
--
--==========================================================================
PROCEDURE sendForMatChange(
  pio_MatPrjRec      IN OUT gloDefPrj.typMatPrjRec
 ,pio_EK             IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_EventId         IN     gloDef.typEventId
)
;

-- =========================================================================
--
-- PROCEDURE:   sendForPOChange
--
-- DESCRIPTION: Procedure?triggers the system to send all changes to
--              the PO's in the PO list
--
-- PARAMETERS:
-- @param       pio_tFAUPrj  IN OUT gloDefPrj.typFAUPrjRec_L          list of POs
-- @param       pio_EK       IN OUT gloDefPrj.typEreigniskontextPrj   event context
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-01  created
--
--==========================================================================
PROCEDURE sendForPOChange(
  pio_tFAUPrj   IN OUT gloDefPrj.typFAUPrjRec_L
 ,pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj
)
;

-- =========================================================================
--
-- PROCEDURE:    sendForReleasePOBuffToConf
--
-- DESCRIPTION:  Procedure?triggers the system to send all buffered
--               time tickes and goods movements to list of PO's
--               normally called by screen, internally called before
--               technical closing
--
-- PARAMETERS:
-- @param       pio_tFAUPrj IN OUT gloDefPrj.typFAUPrjRec_L          list of POs
-- @param       pio_EK      IN OUT gloDefPrj.typEreigniskontextPrj   event context
-- @param       pi_ContId    IN     ERP_CONTROL.CONTAINERID%TYPE      container ID
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-01  created
--
--==========================================================================
PROCEDURE sendForReleasePOBuffToConf(
  pio_tFAUPrj   IN OUT gloDefPrj.typFAUPrjRec_L
 ,pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_ContId     IN     ERP_CONTROL.CONTAINERID%TYPE   DEFAULT NULL
)
;

-- =========================================================================
--
-- PROCEDURE:   sendForReleasePOStepBuffToConf
--
-- DESCRIPTION: Procedure?triggers the system to send all buffered
--              time tickes to list of PO Steps, called PO confirmation
--              or by screen
--
-- PARAMETERS:
-- @param       pio_tFAGPrj  IN OUT gloDefPrj.typFAGPrjRec_L          list of PO Steps
-- @param       pio_EK       IN OUT gloDefPrj.typEreigniskontextPrj   event context
-- @param       pi_ContId    IN     ERP_CONTROL.CONTAINERID%TYPE      container ID
--
-- EXCEPTIONS:  none
--
-- HISTORY:     bg 2011-05-01  created
--
--==========================================================================
PROCEDURE sendForReleasePOStepBuffToConf(
  pio_tFAGPrj   IN OUT gloDefPrj.typFAGPrjRec_L
 ,pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj
 ,pi_ContId     IN     ERP_CONTROL.CONTAINERID%TYPE   DEFAULT NULL
)
;

-- =========================================================================
END kmpERPcallCheckPrj;


/

