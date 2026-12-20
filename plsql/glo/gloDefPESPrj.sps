CREATE OR REPLACE PACKAGE gloDefPESPrj AS
-- ===========================================================================
-- Copyright (C) 2004 PSI-BT
--
-- PACKAGE:      gloDefPESPrj
--
-- DESCRIPTION:
--
-- BESCHREIBUNG: globale Konstanten- und Typdefinitionen zu PES Projekten
--
-- USAGE EXAMPLE:
--
-- HISTORY:     mh
--               30.01.2008 hau New TAP, TAUP and
--                              MAT_ST, FAU_ST, FAG_ST, FAGVP_ST, FAGR_ST
--               11.02.2008 hau New constants INSPECTIONPLAN
--               gs  04.04.08 outsourced gloDefPESPrj->gloDefPrj
--               mr  12.08.08 new types to handle matgenealogy
--               spo 10.06.09 added constants for MATFEHLER.FEHLERAUSPRAEGUNG
--                            (were in entMatFehlerPES)
--               VBerenzon 2011-04-27 new constant for usage the inspection plan
--                                    together with test definitions
--
-- last update $Author: Lchang $ $Date:: 2013-12-03 17:36:54 +0800 #$ $Revision: 1294 $
--
-- ===========================================================================

-- Globale Konstanten
-- -----------------

-- constants for Inspection Plan / Lot
INSPECTIONPLAN_REFTYPE       CONSTANT INSPECTIONPLAN.REFTYPE%TYPE := 'FAU';
INSPECTIONPLAN_REFTYPE_STD   CONSTANT INSPECTIONPLAN.REFTYPE%TYPE := 'STD';
INSPECTIONPLAN_REFTYPE_TEST  CONSTANT INSPECTIONPLAN.REFTYPE%TYPE := 'TEST';

USAGE_RAW_MATERIAL           CONSTANT INSPECTIONLOT.USAGE%TYPE := 'RAW_MATERIAL';
USAGE_FINISHED_GOODS         CONSTANT INSPECTIONLOT.USAGE%TYPE := 'FINISHED_GOODS';
USAGE_TEST                   CONSTANT INSPECTIONLOT.USAGE%TYPE := 'TEST';

INSPECLOTSTAT_COMPLETE      CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'complete';
INSPECLOTSTAT_COMPLETE_ERP  CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'complete ERP changed';
INSPECLOTSTAT_INWORK        CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'in work';
INSPECLOTSTAT_INWORK_ERP    CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'in work ERP changed';
INSPECLOTSTAT_PLANNED       CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'planned';
INSPECLOTSTAT_PLANNED_ERP   CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'planned by ERP';
INSPECLOTSTAT_NEW           CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'new';
INSPECLOTSTAT_SENT2ERP      CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'sent to ERP';
INSPECLOTSTAT_ERPOK         CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'ERP OK';
INSPECLOTSTAT_ERPNOTOK      CONSTANT INSPECTIONLOT.INSPECLOTSTATUS%TYPE := 'ERP NOT OK';

INSPECCHTYPE_QUANT_S   CONSTANT INSPECTIONLOTCH.InspectionCHType%TYPE := 'QUANTITATIVE_SINGLE';
INSPECCHTYPE_QUALI_S   CONSTANT INSPECTIONLOTCH.InspectionCHType%TYPE := 'QUALITATIVE_SINGLE';
INSPECCHTYPE_QUANT_M   CONSTANT INSPECTIONLOTCH.InspectionCHType%TYPE := 'QUANTITATIVE_MULTI';
INSPECCHTYPE_QUALI_M   CONSTANT INSPECTIONLOTCH.InspectionCHType%TYPE := 'QUALITATIVE_MULTI';

CHACTERISTIC_NUMBER    CONSTANT INSPECTIONPLANCH.CHARACTERISTICTYPE%TYPE := 'N';
CHACTERISTIC_CHAR      CONSTANT INSPECTIONPLANCH.CHARACTERISTICTYPE%TYPE := 'C';

FEHLER_AUSPRAEGUNG_LIGHT    CONSTANT  matfehler.auspraegung%TYPE := 'L';
FEHLER_AUSPRAEGUNG_MEDIUM   CONSTANT  matfehler.auspraegung%TYPE := 'M';
FEHLER_AUSPRAEGUNG_BAD      CONSTANT  matfehler.auspraegung%TYPE := 'S';

-- constant for the control of enhancement of production order
PO_ENHANCEMENT_DEFAULT        CONSTANT NUMBER := 1;
PO_ENHANCEMENT_ORDERDRESSING  CONSTANT NUMBER := 2;
PO_ENHANCEMENT_POL            CONSTANT NUMBER := 3;

-- TODO for projects:
-- Set GLO_PARAMETER 'TestPlanningBase' to TESTPLANNINGBASE_QMINSTR
-- to keep to the old sample planning base on QM Instructions, or
-- to TESTPLANNINGBASE_TESTREQ to use the new test planning based
-- on Test Requirements
TESTPLANNINGBASE_QMINSTR   CONSTANT VARCHAR2(10) := 'QMINSTR';
TESTPLANNINGBASE_TESTREQ   CONSTANT VARCHAR2(10) := 'TESTREQ';

-- typical origins of QM data
QMDATA_ORIGIN_LOCAL          CONSTANT VARCHAR2(10) := 'LOCAL';   -- created locally within PES
QMDATA_ORIGIN_SAP            CONSTANT VARCHAR2(10) := 'SAP';     -- created by SAP
QMDATA_ORIGIN_OD             CONSTANT VARCHAR2(10) := 'OD';      -- created by Order Dressing

AUFTRAGSART_PR               CONSTANT FAU.AUFTRAGSART%TYPE := 'PR';

-- Globale Variablen
-- ----------------


-- Globale Typen
-- ----------------


------------ MATFEHLER ----------
-- CW/MME/PK, 14.11.2006 decision:
-- for MatFehler/MatFehlerHist there are no project- or line-specific structs !
TYPE typMatFehlerPrjRec IS RECORD (
    vMatFehler          MATFEHLER%ROWTYPE
);
TYPE typMatFehlerHistPrjRec IS RECORD (
    vMatFehlerHist      MATFEHLERHIST%ROWTYPE
);

TYPE typMatFehlerPrjElements IS TABLE OF VARCHAR2(32);

MATFEHLERPRJELEMENTS CONSTANT typMatFehlerPrjElements :=
  typMatFehlerPrjElements ('MATFEHLER');

MATFEHLERHISTPRJELEMENTS CONSTANT typMatFehlerPrjElements :=
  typMatFehlerPrjElements ('MATFEHLERHIST');


--- Tests and Samples ---------
TYPE TestInstructionID_L  IS TABLE OF
      TestInstruction.TestInstructionID%TYPE
      INDEX BY BINARY_INTEGER;
TYPE TestInstructionRec_L IS TABLE OF
      TestInstruction%ROWTYPE
      INDEX BY BINARY_INTEGER;
TYPE QMInstrRec_L IS TABLE OF
      QMINSTR%ROWTYPE
      INDEX BY BINARY_INTEGER;
TYPE SAMP_MATRec_L IS TABLE OF
      SAMP_MAT%ROWTYPE
      INDEX BY BINARY_INTEGER;

TYPE INSPECTIONLOT_L     IS TABLE OF INSPECTIONLOT%ROWTYPE   INDEX BY BINARY_INTEGER;
TYPE INSPECTIONLOTCH_L   IS TABLE OF INSPECTIONLOTCH%ROWTYPE INDEX BY BINARY_INTEGER;


---------- TAP, TAUP ----------

TYPE typTapPrjRec  IS RECORD (
    vTap          TAP%ROWTYPE
    -- add here project- or line-specific structs
);

TYPE typTaupPrjRec IS RECORD (
    vTaup         TAUP%ROWTYPE
    -- add here project- or line-specific structs
);

TYPE typTapPrjRec_L   IS TABLE OF typTapPrjRec
                        INDEX BY BINARY_INTEGER;
TYPE typTaupPrjRec_L  IS TABLE OF typTaupPrjRec
                        INDEX BY BINARY_INTEGER;

TYPE typTapPrjElements  IS TABLE OF VARCHAR2(32);
TYPE typTaupPrjElements IS TABLE OF VARCHAR2(32);

TAPPRJELEMENTS CONSTANT typTapPrjElements :=
  typTapPrjElements ('TAP');
TAUPPRJELEMENTS CONSTANT typTaupPrjElements :=
  typTaupPrjElements ('TAUP');


---------- MAT_ST, FAU_ST, FAG_ST, FAGVP_ST, FAGR_ST ----------

TYPE typMat_StPrjRec IS RECORD (
    vMat_St          MAT_ST%ROWTYPE
    -- add here project- or line-specific structs
);
TYPE typFau_StPrjRec IS RECORD (
    vFau_St          FAU_ST%ROWTYPE
    -- add here project- or line-specific structs
);
TYPE typFag_StPrjRec IS RECORD (
    vFag_St          FAG_ST%ROWTYPE
    -- add here project- or line-specific structs
);
TYPE typFagVp_StPrjRec IS RECORD (
    vFagVp_St          FAGVP_ST%ROWTYPE
    -- add here project- or line-specific structs
);
TYPE typFagR_StPrjRec IS RECORD (
    vFagR_St          FAGR_ST%ROWTYPE
    -- add here project- or line-specific structs
);

--
TYPE typMat_StPrjRec_L   IS TABLE OF typMat_StPrjRec
                           INDEX BY BINARY_INTEGER;
TYPE typFau_StPrjRec_L   IS TABLE OF typFau_StPrjRec
                           INDEX BY BINARY_INTEGER;
TYPE typFag_StPrjRec_L   IS TABLE OF typFag_StPrjRec
                           INDEX BY BINARY_INTEGER;
TYPE typFagVp_StPrjRec_L IS TABLE OF typFagVp_StPrjRec
                           INDEX BY BINARY_INTEGER;
TYPE typFagR_StPrjRec_L  IS TABLE OF typFagR_StPrjRec
                           INDEX BY BINARY_INTEGER;

TYPE typMat_StPrjElements IS TABLE OF VARCHAR2(32);
TYPE typFau_StPrjElements IS TABLE OF VARCHAR2(32);
TYPE typFag_StPrjElements IS TABLE OF VARCHAR2(32);
TYPE typFagVp_StPrjElements IS TABLE OF VARCHAR2(32);
TYPE typFagR_StPrjElements IS TABLE OF VARCHAR2(32);

MAT_STPRJELEMENTS CONSTANT typMat_StPrjElements :=
  typMat_StPrjElements ('MAT_ST');
FAU_STPRJELEMENTS CONSTANT typFau_StPrjElements :=
  typFau_StPrjElements ('FAU_ST');
FAG_STPRJELEMENTS CONSTANT typFag_StPrjElements :=
  typFag_StPrjElements ('FAG_ST');
FAGVP_STPRJELEMENTS CONSTANT typFagVp_StPrjElements :=
  typFagVp_StPrjElements ('FAGVP_ST');
FAGR_STPRJELEMENTS CONSTANT typFagR_StPrjElements :=
  typFagR_StPrjElements ('FAGR_ST');


---------- ANLAGENZEIT ----------
TYPE typAnlagenzeitPrjRec IS RECORD (
    vAz          ANLAGENZEIT%ROWTYPE
    -- add here project- or line-specific structs
);

TYPE typBereich_L IS TABLE OF anlage.bereich%TYPE
                           INDEX BY BINARY_INTEGER;

TYPE typFAU_ST_Key  IS RECORD (
   vFAU_ST_ID        FAU_ST.FAU_ST_ID%TYPE
  ,vFAU_ST_VERSION   FAU_ST.FAU_ST_VERSION%TYPE
 );

TYPE typFAU_ST_Key_L IS TABLE OF typFAU_ST_Key
                          INDEX BY BINARY_INTEGER;

DefProductVersion      CONSTANT NUMBER      := 1;
DefProductSubNr        CONSTANT NUMBER      := 0;
DefRoutingVersion      CONSTANT NUMBER      := 1;
DefTaupVersion         CONSTANT NUMBER      := 1;

-- Subsystem FAU Generation
SUBSYSTEM_FAGEN           CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'FAGEN';
-- Subsystem Defect Detection Service (MessWertServer)
SUBSYSTEM_MWS             CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'MWS';

-- ===========================================================================
--
-- FUNCTION:     getCHACTERISTIC_NUMBER
--
-- BESCHREIBUNG: liefert die Konstante CHACTERISTIC_NUMBER
--
-- Description:  returns constant CHACTERISTIC_NUMBER
--
-- HISTORIE:     us 23.09.2008 creation
--
-- ===========================================================================
FUNCTION getCHACTERISTIC_NUMBER
  return varchar2;

-- ===========================================================================
--
-- FUNCTION:     getCHACTERISTIC_CHAR
--
-- BESCHREIBUNG: liefert die Konstante CHACTERISTIC_CHAR
--
-- Description:  returns constant CHACTERISTIC_CHAR
--
-- HISTORIE:     us 23.09.2008 creation
--
-- ===========================================================================
FUNCTION getCHACTERISTIC_CHAR
  return varchar2;

END;


/
