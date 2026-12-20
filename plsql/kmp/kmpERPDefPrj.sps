CREATE OR REPLACE PACKAGE kmpERPDefPrj AS
-- =========================================================================
--
-- Copyright (C) 2009 PSI BT
--
-- PACKAGE:     kmpERPDefPrj
--
-- DESCRIPTION: constants and table types used for handling the interface
--
-- USAGE EXAMPLE:
--
-- HISTORY:     wf 2008-03-16 adjusted for SIBB
--
-- last update $Author: LCMiao $ $Date:: 2013-11-27 21:34:25 +0800 #$ $Revision: 1235 $
--
-- =========================================================================

-- =========================================================================
-- global constants  overview
-- =========================================================================
--  -- please check!
-- O  Info to constant definitions from core
--
-- 1  organizing messages
--    1_1 Queue names  used in SAP interfaces
--    1_2 process definitions with SAP
--    1_3 telegram data general handling
--    1_4 Error Handling  SAP Answers (Acknowledge)
--    1_5 change indicator for downloaded messages and handle types
--
-- 2  Material handling
--    2_1 block handling - reasons and defects used with blocking
--    2_2 constants for stock management (ERPStocktype)
--    2_3 constants for ERPMATERIALTYPE
--    2_4 constants for ERPMATERIALGROUP
--
-- 3  production order
--    3_1 KSTATUS
--    3_2 production order types (Auftragsarten)
--    3_3 production order operation specials (STEUS)
--
-- 4  goods movements
--    4_1 GM_codes
--    4_2 movement types for download
--    4_3 movement indicator
--    4_4 reasons for movement
--    4_5 validation types
--    4_6 special cases  (cost center)
--
-- 5  inspection
--    5_1 types of inspection for inspection plan
--    5_2 types of inspection for inspection lot
--    5_3 upload SATZART inspection lot
--    5_4 Workcenters for inspection lot
--    5_5 special ERPCodes for usage decision
--    5_6 defect codes
--    5_7 defect values (severity of a defect)
--
-- 6  sales and delivery
--
-- 7  others
--    7_1 constants for units
--
-- 99 type lists used with SAP integration

-- *************************************************************************
--  O Info to constant definitions from core   -- please check!
-- *************************************************************************
-- gloPrj.PROC_PREFIX           -- process prefix adjusted to project rules
--                              -- used with IPC and  Tlg handling
--
-- gloPrj.SYSTEM_SAP            -- with SAP integartion
-- gloPrj.SYSTEM_ERP            -- used with standard calls and alarms
-- gloDefPES.SUBSYSTEM_SAP      -- used with event context
--
-- Project constants and default values - usually not change for SAP
-- gloDefPES.WithERP_SIBBInterface   BOOLEAN := TRUE;  -- Default
-- gloDefPES.ERPpostToClosedPO  BOOLEAN := FALSE; -- Default

-- Inspection
-- -------------
-- gloDefPESPrj.INSPECxxx       -- all constants regarding inspection plan/lot
-- gloDefPESPrj.USAGE_xxx      -- constants for inspection plan usage

-- event reasons
-- -------------
-- entEreignisPESPrj.GRUNDPRJ_SAP_CHANGED    -- changes made by SAP
-- entEreignisPESPrj.GRUNDPRJ_SAP_INTERFACE  -- changes done by SAP interface, e.g blockings
-- entEreignisPESPrj.GRUNDPRJ_SAP_UD         -- UD downloaded by SAP


-- entMatFehlerPES.VERURSACHER_SAP;    -- causer to set an defect entry


-- global constants
-- ----------------

-- *************************************************************************
-- 1  organizing messages
-- *************************************************************************

-- =========================================================================
-- 1_1 Queue names  used in SAP interfaces
-- =========================================================================
QU_SAP_RECEIVE          CONSTANT VARCHAR2(15) := 'TCQ_SAP_R';
QU_SAP_MD_RECEIVE       CONSTANT VARCHAR2(15) := 'TCQ_SAP_MD_R';
QU_SAP_SEND             CONSTANT VARCHAR2(15) := 'TCQ_SAP_S';
QU_SAP_ANSWER           CONSTANT VARCHAR2(15) := 'TCQ_SAP_A';

-- =========================================================================
-- 1_2 process definitions with SAP
-- =========================================================================
-- to keep SAP integration definitions together  processes are defined in
-- this package for standard use

-- to be adjusted to the system  used - and if needed
--PROC_ARB_TLG_SAP        CONSTANT GLO_PROC.ProcName%TYPE := 'TLG_SAP_ARB';
--PROC_ARB_MD_TLG_SAP     CONSTANT GLO_PROC.ProcName%TYPE := 'TLG_SAP_ARB_MD'; -- master data
--PROC_GEN_TLG_SAP        CONSTANT GLO_PROC.ProcName%TYPE :=  gloIPCSAPPrj.PROC_GEN_TLG_SAP;
--PROC_ANW_TLG_SAP        CONSTANT GLO_PROC.ProcName%TYPE := 'TLG_SAP_ANW';

-- =========================================================================
-- 1_3 telegram da general handling
-- =========================================================================
FORMAT_TIMESTAMP        CONSTANT VARCHAR2(22) := 'YYYY-MM-DD HH24:MI:SS';
FORMAT_DTSEND           CONSTANT VARCHAR2(22) := 'YYYY-MM-DD HH24:MI:SS';
FORMAT_DATE             CONSTANT VARCHAR2(22) := 'YYYY-MM-DD';
FORMAT_TIME             CONSTANT VARCHAR2(22) := 'HH24:MI:SS';

-- Sender / receiver
TLG_PARTNER_OD          CONSTANT VARCHAR2(15) := 'OD';
TLG_PARTNER_SAP         CONSTANT VARCHAR2(15) := 'SAP';
TLG_PARTNER_PES         CONSTANT VARCHAR2(15) := 'PES';


SAP_KZ_YES              CONSTANT VARCHAR2(1) := 'X';

-- container handling
--RELEASE_CONTAINER       CONSTANT see  kmpERPControl.sps
CONTAINER_HANDLING_ON   CONSTANT  BOOLEAN := FALSE;

-- =========================================================================
-- 1_4 Error Handling  SAP Answers (Acknowledge)
-- =========================================================================
-- SAP codes to evaluate answers
SAP_CODE_ABORT           CONSTANT VARCHAR2(1) := 'A';
SAP_CODE_ERROR           CONSTANT VARCHAR2(1) := 'E';
SAP_CODE_SUCCESS         CONSTANT VARCHAR2(1) := 'S';
SAP_CODE_REPEAT          CONSTANT VARCHAR2(1) := 'R';
SAP_CODE_INFO            CONSTANT VARCHAR2(1) := 'I';
SAP_CODE_WARN            CONSTANT VARCHAR2(1) := 'W';
SAP_CODE_ACK             CONSTANT VARCHAR2(3) := 'ACK';

-- =========================================================================
-- 1_5 change indicator for downloaded messages and handle types
-- =========================================================================
-- These change indicators are used by Order Dressing also by SAPDEMO configuration
-- If a project needs other changes indicators please do not change the
-- existing ones  but put additional  change indicator constants here
-- evaluation  of the  additional change indicators need to be added to
-- kmpERPControlPrj.getHandleType (add a case for the new ones)
CHG_INDICATOR_UPD        CONSTANT VARCHAR2(1)  := 'U';
CHG_INDICATOR_INS        CONSTANT VARCHAR2(1)  := 'I';
CHG_INDICATOR_DEL        CONSTANT VARCHAR2(1)  := 'D';
DEL_INDICATOR_YES        CONSTANT VARCHAR2(1)  := 'X';

HANDLETYPE_NEW           CONSTANT VARCHAR(10)   := 'NEW';
HANDLETYPE_UPDATE        CONSTANT VARCHAR(10)   := 'UPDATE';
HANDLETYPE_DELETE        CONSTANT VARCHAR(10)   := 'DELETE';


-- *************************************************************************
-- 2 Material handling
-- *************************************************************************


-- =========================================================================
-- 2_1 block material handling - reasons and defect codes used with blocking
-- =========================================================================
-- blocking information e.g. Mat.Sperrgrund or EK.Bemerkung
SAP_BLOCK_WAITING_ANSWER    CONSTANT MAT.Sperrgrund%TYPE := 'waiting for SAP answer';
SAP_BLOCK_WAITING_UD        CONSTANT MAT.Sperrgrund%TYPE := 'waiting for SAP UD';


-- defect codes to block material for inspection (max. lenth =10)
FEHLERTYP_QM_RAW_MAT        CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM R001';
FEHLERTYP_QM_UD_RAW_SCRAP   CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM R002';
FEHLERTYP_QM_UD_RAW_NOK     CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM R000';

FEHLERTYP_QM_FINISHED_MAT   CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM F001';
FEHLERTYP_QM_UD_FIN_SCRAP   CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM F002';
FEHLERTYP_QM_UD_FIN_NOK     CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM F000';
FEHLERTYP_QM_UD_FIN_OK      CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAPQM F999';

-- SAP general block with goods movement
FEHLERTYP_SAP_BLOCKED       CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAP block';
FEHLERTYP_WAIT4SAPANSWER    CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'waitSAPanw';
FEHLERTYP_P2P_WAIT4SAP      CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'P2PwaitSAP';
FEHLERTYP_SAP_ERROR         CONSTANT   VLFEHLERTYP.FEHLERTYP%TYPE := 'SAP error';

-- =========================================================================
-- 2_2 constants for stock  management
-- =========================================================================
-- Stocktype
STOCKTYPE_QUALI_X            CONSTANT VARCHAR2(1) := 'X';
STOCKTYPE_QUALI_2            CONSTANT VARCHAR2(1) := '2';
STOCKTYPE_BLOCK_S            CONSTANT VARCHAR2(1) := 'S';
STOCKTYPE_BLOCK_3            CONSTANT VARCHAR2(1) := '3';
STOCKTYPE_FREE               CONSTANT VARCHAR2(1) := ' ';
STOCKTYPE_FREE_F             CONSTANT VARCHAR2(1) := 'F';

-- Special Stock types
SPECIAL_STOCKTYPE_MTO        CONSTANT VARCHAR2(1) := 'E';

-- =========================================================================
-- 2_3 constants for  ERPMATERIALTYPE
-- =========================================================================
ERPMATTYP_RAW_MAT             CONSTANT VARCHAR2(4) := 'A001';
ERPMATTYP_FUEL                CONSTANT VARCHAR2(4) := 'A002';
ERPMATTYP_ASSITANT_MAT        CONSTANT VARCHAR2(4) := 'A003';
ERPMATTYP_EQUIPMENT           CONSTANT VARCHAR2(4) := 'B001';
ERPMATTYP_SPARE_PART          CONSTANT VARCHAR2(4) := 'B002';
ERPMATTYP_FINISHED_GOODS      CONSTANT VARCHAR2(4) := 'FERT';
ERPMATTYP_SEMI_PRODUCT        CONSTANT VARCHAR2(4) := 'HALB';
ERPMATTYP_CONFIG_MAT          CONSTANT VARCHAR2(4) := 'KMAT';
ERPMATTYP_VIRTUAL_MAT         CONSTANT VARCHAR2(4) := 'LEER';
ERPMATTYP_PIPE_MAT            CONSTANT VARCHAR2(4) := 'PIPE';
ERPMATTYP_PRODUCT_GROUP       CONSTANT VARCHAR2(4) := 'PROD';
ERPMATTYP_EXT_SUPPLY_MAT      CONSTANT VARCHAR2(4) := 'UNBW';

-- =========================================================================
-- 2_4 constants for  ERPMATERIALGROUP   ERPMATGRP_
-- =========================================================================
-- constants defined for substr(ERPMATERIALGROUP,1,4)
ERPMATGRP_STAINLESS           CONSTANT VARCHAR2(4) := 'XXXX';
ERPMATGRP_ALLOY_SCRAP         CONSTANT VARCHAR2(4) := 'XXXX';


-- *************************************************************************
-- 3  production order
-- *************************************************************************

-- =========================================================================
-- 3_1 KSTATUS  from SAP  used for  production order
-- =========================================================================
-- 'CRE'  means PO is created by SAP. SAP may change the production order.
-- 'ACPT' means due date check passed OK sap may release PO, change is allowed.
-- 'ALOC' means material has been allocated to PO,SAP makes a reservation for
--        material to PO change is allowed.
-- 'PLAN' means scheduled but not in sequence. SAP blocks PO to any change.
--        (expierience: SAP has some problems to make it work)
--        Note: ALOC and PLAN do not have a fixed order
-- 'SEQ'  means sequenced. SAP must not change the production order.
-- 'PROD' means scheduled. SAP must not change the production order.
-- 'TECO' means close .The production order changed to close .
--        This is the technical close of the production order in PES.
-- 'DEL'  means SAP downloaded a delete for PO

PO_KSTATUS_CRE      CONSTANT VARCHAR2(10) := 'CRE';   -- SAP may change
PO_KSTATUS_ACPT     CONSTANT VARCHAR2(10) := 'ACPT';  -- SAP may change
PO_KSTATUS_ALOC     CONSTANT VARCHAR2(10) := 'ALOC';  -- SAP must not change
PO_KSTATUS_PLAN     CONSTANT VARCHAR2(10) := 'PLAN';  -- SAP must not change
PO_KSTATUS_SEQ      CONSTANT VARCHAR2(10) := 'SEQ';   -- SAP must not change
PO_KSTATUS_PROD     CONSTANT VARCHAR2(10) := 'PROD';  -- SAP must not change
PO_KSTATUS_TECO     CONSTANT VARCHAR2(10) := 'TECO';  -- SAP closes PO
PO_KSTATUS_DEL      CONSTANT VARCHAR2(10) := 'DEL ';  -- SAP deletes  PO

-- we never open a a closed PO in PES as normal feature
--PO_KSTATUS_OPEN      CONSTANT VARCHAR2(10) := 'OPEN';  -- SAP may change


-- =========================================================================
-- 3_2 production order types
-- =========================================================================
-- examples -- handling:
-- if not used keep the defintion empty (to avois compile errors)
--
SAPAUFART_STDPO        CONSTANT VARCHAR2(4)  := 'PP01';   -- standard production order
SAPAUFART_STDPOCC      CONSTANT VARCHAR2(4)  := 'PP10';   --  "  cross company or plant
SAPAUFART_NONPLANPO    CONSTANT VARCHAR2(4)  := 'PF01';   -- non plan production order
SAPAUFART_NONPLANPOCC  CONSTANT VARCHAR2(4)  := 'PF10';   --  "  cross company or plant
SAPAUFART_NEWPO        CONSTANT VARCHAR2(4)  := 'PX01';   -- new product production order
SAPAUFART_NEWPOCC      CONSTANT VARCHAR2(4)  := 'PX10';   --  "  cross company or plant
SAPAUFART_REQL3        CONSTANT VARCHAR2(4)  := 'PZ01';   -- product production requested by L3 (e.g.test coils  L2)
SAPAUFART_REWORK       CONSTANT VARCHAR2(4)  := 'FG01';   -- rework production order
SAPAUFART_REWORKCC     CONSTANT VARCHAR2(4)  := 'FG10';   --  "  cross company or plant
SAPAUFART_TESTPO       CONSTANT VARCHAR2(4)  := 'PT01';   -- PO for material in testing


-- =========================================================================
--    3_3 production order operation specials (STEUS)
-- =========================================================================
OPERATION_OPTIONAL     CONSTANT VARCHAR2(4)  := 'PP50';

-- operation start number to identify sap inernal operations in PO
-- used in SAP to handle unplanned rework
-- all Operation numbers from SAP greater or Eaqual OPERATION_STARTNO_OPT
-- are skipped by storing the telegram to database
OPERATION_STARTNO_OPT  CONSTANT NUMBER   := 900;


-- =========================================================================
-- 3_3 Debit/Credit indicator  (SHKZG)
-- =========================================================================
SAP_SHKZG_S         CONSTANT VARCHAR2(1) := 'S';   -- debit  (Soll)
SAP_SHKZG_H         CONSTANT VARCHAR2(1) := 'H';   -- credit (Haben)

-- =========================================================================
-- 3_4 ERPSubOperationNo for processing FAG:
-- =========================================================================
SUBOP_FOR_FAG       CONSTANT ERP_FAGCONFIRM.ERPSubOperationNo%TYPE := '0000';


-- *************************************************************************
-- 4  goods movements
-- *************************************************************************

-- =========================================================================
-- 4_1 constants for SAP GM_CODEs (used for UPLOAD)
--     as used in DDSAPACTION.GMCode to action
-- =========================================================================
-- Goods receipt for purchase order (automatic create Purchase order by GM )
-- e.g. to buy raw material
GMCODE_01_GRPU        CONSTANT VARCHAR(2) := '01';

-- Goods receipt for production order e.g. for produced material
GMCODE_02_GRPROD      CONSTANT VARCHAR(2) := '02';

-- Goods issue e.g. consumed material on charging
GMCODE_03_GI          CONSTANT VARCHAR(2) := '03';

-- Transfer postings e.g. stock 2 stock
GMCODE_04_TRANFER     CONSTANT VARCHAR(2) := '04';

-- not or seldom used GM Codes

-- other goods receipt
GMCODE_05_GR_OTHER    CONSTANT VARCHAR(2) := '05';

-- Reversal of goods movements
GMCODE_06_GM_REVERSE  CONSTANT VARCHAR(2) := '06';

-- Subsequent adjustment to a subcontract order
GMCODE_07_GM_SUBC     CONSTANT VARCHAR(2) := '07';


-- =========================================================================
-- 4_2 movement types code (downLoad)
-- =========================================================================
-- Goods receipt for purchase order  and reverse
GMMOVETYPE_101        CONSTANT VARCHAR2(3) := '101';
GMMOVETYPE_102        CONSTANT VARCHAR2(3) := '102';

-- Goods issue for production order and reverse
GMMOVETYPE_261        CONSTANT VARCHAR2(3) := '261';
GMMOVETYPE_262        CONSTANT VARCHAR2(3) := '262';

-- One step Goods movement between plants
-- and cancel material annoncement (reverse 301)
GMMOVETYPE_301        CONSTANT VARCHAR2(3) := '301';
GMMOVETYPE_302        CONSTANT VARCHAR2(3) := '302';

-- Two step Goods movement between plants.
-- First step to transfer stock (storage loc to storage loc) Announcement
GMMOVETYPE_303        CONSTANT VARCHAR2(3) := '303';

-- Two step Goods movement between plants. Second step to free stock
-- (storage location to storage location) movement completed
GMMOVETYPE_305        CONSTANT VARCHAR2(3) := '305';

-- One step goods movement material to material  and reverse
GMMOVETYPE_309        CONSTANT VARCHAR2(3) := '309';
GMMOVETYPE_310        CONSTANT VARCHAR2(3) := '310';

-- One step Goods movement in plant:
-- (storage location to storage location, batch to batch)
GMMOVETYPE_311        CONSTANT VARCHAR2(3) := '311';

-- Two step Goods movement in plant.
-- First step to transfer stock: storage locaction to storage location
GMMOVETYPE_313        CONSTANT VARCHAR2(3) := '313';

-- Two step Goods movement in plant.
-- Second step to free stock: storage location to storage location
GMMOVETYPE_315        CONSTANT VARCHAR2(3) := '315';

-- GM downloaded for new material produced: quality stock to free stock
-- and reverse
GMMOVETYPE_321        CONSTANT VARCHAR2(3) := '321';
GMMOVETYPE_322        CONSTANT VARCHAR2(3) := '322';

 -- Transfer from blocked to free stock in plant  and reverse
GMMOVETYPE_343        CONSTANT VARCHAR2(3) := '343';
GMMOVETYPE_344        CONSTANT VARCHAR2(3) := '344';

-- Transfer from Quality stock in plant to blocked stock and reverse
GMMOVETYPE_349        CONSTANT VARCHAR2(3) := '349';
GMMOVETYPE_350        CONSTANT VARCHAR2(3) := '350';


-- Transfer sales order stock to own stock (411E) and reverse
GMMOVETYPE_411        CONSTANT VARCHAR2(3) := '411';
GMMOVETYPE_412        CONSTANT VARCHAR2(3) := '412';

-- Transfer to sales order storage location
GMMOVETYPE_413        CONSTANT VARCHAR2(3) := '413';

-- Transfer from blocked to blocked stock in plant and reverse
GMMOVETYPE_325        CONSTANT VARCHAR2(3) := '325';
GMMOVETYPE_326        CONSTANT VARCHAR2(3) := '326';

 -- Transfer from own stock to subcontractor
GMMOVETYPE_541        CONSTANT VARCHAR2(3) := '541';
-- Transfer to own stock back from subcontractor
GMMOVETYPE_543        CONSTANT VARCHAR2(3) := '543';

-- Transfer to blocked stock for scrap  and reverse
GMMOVETYPE_555        CONSTANT VARCHAR2(3) := '555';
GMMOVETYPE_556        CONSTANT VARCHAR2(3) := '556';

-- Transfer for delivery (shipping)  and reverse
GMMOVETYPE_601        CONSTANT VARCHAR2(3) := '601';
GMMOVETYPE_602        CONSTANT VARCHAR2(3) := '602';

-- Transfer return from customer (shipping returns)  and reverse
GMMOVETYPE_651        CONSTANT VARCHAR2(3) := '651';
GMMOVETYPE_652        CONSTANT VARCHAR2(3) := '652';



-- =========================================================================
-- 4_3 movement indicator (MVT_IND)
-- =========================================================================
--      Goods movement w/o reference
-- B - Goods movement for purchase order
-- F - Goods movement for production order
-- L - Goods movement for delivery note
-- K - Goods movement for kanban requirement (WM - internal only)
-- O - Subsequent adjustment of "material-provided" consumption
-- W - Subsequent adjustment of proportion/product unit material

GMMVTIND_NOREF        CONSTANT VARCHAR2(1) := NULL;
GMMVTIND_BUY          CONSTANT VARCHAR2(1) := 'B';
GMMVTIND_CREATE       CONSTANT VARCHAR2(1) := 'F';
GMMVTIND_DELIVERY     CONSTANT VARCHAR2(1) := 'L';

-- =========================================================================
-- 4_4 reasons for movement (QMOVE_REAS)
-- =========================================================================
GMMOVEREAS_SCRAP      CONSTANT VARCHAR2(4) := '0001'; -- movement reason for
                                                      -- by product scrap
-- =========================================================================
-- 4_5 validation types (VAL_TYPE)
-- =========================================================================
VALTYPE_SCRAP         CONSTANT VARCHAR2(10) := '';  -- not used

-- 4_6 special cases   (cost center)
-- =========================================================================
COSTCENTER_DEFAULT    CONSTANT VARCHAR(10) := 'XXX';
-- cost center to upload goods issue for scrap coils from PES
COSTCENTER_SCRAP      CONSTANT VARCHAR(10) := 'XXX';  -- for own production
COSTCENTER_SCRAP_CC   CONSTANT VARCHAR(10) := 'XXX';  -- for subcntracting production


-- *************************************************************************
-- 5  inspection
-- *************************************************************************
-- =========================================================================
-- 5_1 types of inspection for inspection plan
-- =========================================================================
IPLAN_FOR_RAW_MATERIAL        CONSTANT VARCHAR2(2) := 'Z1';
IPLAN_FOR_FINISHED_GOODS      CONSTANT VARCHAR2(2) := '5';

-- =========================================================================
-- 5_2 types of inspection for inspection lot
-- =========================================================================
ILOT_FOR_RAW_MATERIAL         CONSTANT VARCHAR2(2) := '02';
ILOT_FOR_FINISHED_GOODS       CONSTANT VARCHAR2(2) := '04';

-- =========================================================================
-- 5_3 upload SATZART inspection lot
-- =========================================================================
-- SATZART 'Q91' Record defect at inspection operation level
-- SATZART 'Q92' Record defect at inspection characteristic level
ILOT_UPLOAD_SATZART_DEFECT    CONSTANT VARCHAR2(3) := 'Q91';

ILOT_UPLOAD_SATZART_QUANT_M   CONSTANT VARCHAR2(3) := 'Q51'; --quantitative multiple
ILOT_UPLOAD_SATZART_QUALI_M   CONSTANT VARCHAR2(3) := 'Q52'; --qualitative  multiple
ILOT_UPLOAD_SATZART_QUANT_S   CONSTANT VARCHAR2(3) := 'Q71'; --quantitative single
ILOT_UPLOAD_SATZART_QUALI_S   CONSTANT VARCHAR2(3) := 'Q72'; --qualitative  single

-- SAP will   Inspection Lot Item
SAP_WILL_CLOSE                CONSTANT VARCHAR(1) := 'E';
-- =========================================================================
-- 5_4 Workcenters for inspection lot
-- =========================================================================
-- Workcenter for upload inspection lot data for
-- cross company production (_CC) or own production (_OWN)
ILOTWC_RAW_MATERIAL_OWN       CONSTANT VARCHAR2(4) := 'Q519';
ILOTWC_RAW_MATERIAL_CC        CONSTANT VARCHAR2(4) := 'Q701';
ILOTWC_FINISHED_GOODS_OWN     CONSTANT VARCHAR2(4) := 'Q521';
ILOTWC_FINISHED_GOODS_CC      CONSTANT VARCHAR2(4) := 'Q703';

-- =========================================================================
-- 5_5 special UD codes for usage decision
-- =========================================================================
UDCODE_RAW_MAT_SCRAP          CONSTANT VARCHAR2(4) := '3013';
UDCODE_FIN_MAT_SCRAP          CONSTANT VARCHAR2(4) := '3004';

-- =========================================================================
-- 5_6 defect codes for inspection
-- =========================================================================
-- defect codes for inspection see 2_1 block material handling

-- =========================================================================
-- 5_7 defect values (severity of a defect)
-- =========================================================================
DEFECTVAL_FATAL               CONSTANT VARCHAR2(4)  := '1';
DEFECTVAL_SERIOUS             CONSTANT VARCHAR2(4)  := '2';
DEFECTVAL_NORMAL              CONSTANT VARCHAR2(4)  := '3';
DEFECTVAL_SLIGTH              CONSTANT VARCHAR2(4)  := '4';
DEFECTVAL_TINY                CONSTANT VARCHAR2(4)  := '5';

-- *************************************************************************
-- 6  sales and delivery
-- *************************************************************************
SDLFART_2ORDER                CONSTANT VARCHAR2(4)  := 'YL01';
SDLFART_2STOCK                CONSTANT VARCHAR2(4)  := 'YL02';
SDLFART_2ORDERRET             CONSTANT VARCHAR2(4)  := 'YL11';
SDLFART_2STOCKRET             CONSTANT VARCHAR2(4)  := 'YL12';
SDLFART_2DNOTIFICATION        CONSTANT VARCHAR2(4)  := 'YL20';

SDLFART_CONS_SUPPLY           CONSTANT VARCHAR2(4)  := 'YL04';
SDLFART_CONS_SELL             CONSTANT VARCHAR2(4)  := 'YL06';
SDLFART_FREEBIE               CONSTANT VARCHAR2(4)  := 'YL08';
SDLFART_BOTH_SIDE             CONSTANT VARCHAR2(4)  := 'YL09';
SDLFART_BALANCE               CONSTANT VARCHAR2(4)  := 'YL13';
SDLFART_AV_RETURN             CONSTANT VARCHAR2(4)  := 'YL21';
SDLFART_BALANCE_SUBCON        CONSTANT VARCHAR2(4)  := 'YL15';
SDLFART_OUTSIDE               CONSTANT VARCHAR2(4)  := 'YL14';



-- *************************************************************************
-- 7  others
-- *************************************************************************

-- SAP_DefaultBereich            CONSTANT VARCHAR2(4) := gloPlantPrj.BEREICH;

-- MATNR_BRACKET                 CONSTANT DORDERITEMMAT.ERPCHARGENR%TYPE := 'P000001';

-- =========================================================================
-- 7_1 constants for units
-- =========================================================================
-- deprecated: -- use gloDefUnitConvPrj  - constant values
--
SAP_UNIT_KG                   CONSTANT  VARCHAR2(3) := 'KG';
SAP_UNIT_TON                  CONSTANT  VARCHAR2(3) := 'TON';
PES_UNIT_WEIGHT               CONSTANT  VARCHAR2(3) := 'kg';
PES_UNIT_TON                  CONSTANT  VARCHAR2(3) := 't';

-- global types
-- ------------

-- *************************************************************************
-- -------------------------------------------------------------------------
-- 99 type lists  used with [system] integration
-- -------------------------------------------------------------------------
-- *************************************************************************
-- -------------------------------------------------------------------------
-- typ used with response handling
-- SUBTYPE definition is required for using the structure in DDSAP_CFGDEF/CFG
-- -------------------------------------------------------------------------
  SUBTYPE typTabERPResponse IS kmpERPResponsePrj.typTabERPResponse;

-- -------------------------------------------------------------------------
-- types used with Order dressing PO and cut plan handling
-- -------------------------------------------------------------------------
  TYPE    typTabERP_FAUZ_V             IS TABLE OF ERP_FAUZ_V%ROWTYPE INDEX BY BINARY_INTEGER;
  -- moer    2012-04-18 OD: CutPlan will not be supported in the first step
  -- TYPE    typTabCutPlan                IS TABLE OF tlgODxPOLPrj.TCutPlan INDEX BY BINARY_INTEGER;


-- -------------------------------------------------------------------------
-- types used with configuration for buildung loading programs and loads with
-- PSImetals component SHIP
-- -------------------------------------------------------------------------
-- When the ERP system creates the shipping plan which is taken over via ERP SIBB
-- we have to make a clear configuration with DDSAP_CFG by qualified subtypes:

  -- load Program is using the PG_Typ'SP' by standard  SHIP module
  -- material row is required having PGZTYP ='M'
  SUBTYPE typTabPG_SP                   IS tabPG.typTabRow;   -- Shipping program
  SUBTYPE typTabPGZ_SP_M                IS tabPGZ.typTabRow;  -- shipping material

  -- load is using PG_Typ 'SL' by standard SHIP module
  -- order row is required having PGZTYP ='A'
  -- material row is required having PGZTYP ='M'
  SUBTYPE typTabPG_SL                   IS tabPG.typTabRow;
  SUBTYPE typTabPGZ_SL_M                IS tabPGZ.typTabRow;
  SUBTYPE typTabPGZ_SL_A                IS tabPGZ.typTabRow;


-- *************************************************************************
-- *************************************************************************
--  Do not use these sub types because they will be deleted by later versions
--  use tab<table>.typTabRow instead
--  see COM-ERPSIBB-239
-- *************************************************************************
-- *************************************************************************


-- for material and batch related tables
    TYPE    typrMATPAR                   IS RECORD (
      ERPMATERIALNR   MAT.ERPMATERIALNR%TYPE
     ,ERPWERK         MAT.ERPWERK%TYPE
     ,ERPCHARGENR     MAT.ERPCHARGENR%TYPE
     ,PARAMETER       PPAR.PARAMETER%TYPE
     ,SVALUETAR       PPAR.SVALUETAR%TYPE
     ,SVALUEDESC      PPAR.SVALUETAR%TYPE
     ,VALUETAR        PPAR.VALUETAR%TYPE
     ,VALUERANGEFROM  PPAR.VALUETAR%TYPE
     ,VALUERANGETO    PPAR.VALUETAR%TYPE
     ,UNIT            VARCHAR(3)
    );
    TYPE typTabMATPAR                    IS TABLE OF typrMATPAR INDEX BY BINARY_INTEGER;

    TYPE    typrMATDEFECT                   IS RECORD (
      ERPMATERIALNR   MAT.ERPMATERIALNR%TYPE
     ,ERPWERK         MAT.ERPWERK%TYPE
     ,ERPCHARGENR     MAT.ERPCHARGENR%TYPE
     ,FEHLERTYP       MATFEHLER.FEHLERTYP%TYPE
     ,AUSPRAEGUNG     MATFEHLER.AUSPRAEGUNG%TYPE
     ,XPOSVON     MATFEHLER.AUSPRAEGUNG%TYPE
     ,XPOSBIS     MATFEHLER.AUSPRAEGUNG%TYPE
     ,YPOSVON     MATFEHLER.AUSPRAEGUNG%TYPE
     ,YPOSBIS     MATFEHLER.AUSPRAEGUNG%TYPE
    );
    TYPE typTabMATDEFECT                    IS TABLE OF typrMATDEFECT INDEX BY BINARY_INTEGER;
--  SUBTYPE typTabMAT_ST                 IS tabMAT_ST.typTabRow;
--  SUBTYPE typTabMat_StAnalysis         IS tabMAT_STANALYSIS.typTabRow;
--  SUBTYPE typTabMAT                    IS tabMAT.typTabRow;
--  SUBTYPE typTabMatmerkmal             IS tabMATMERKMAL.typTabRow;
--  SUBTYPE typTabMatFehler              IS tabMATFEHLER.typTabRow;
--  SUBTYPE typTabMatEreignis            IS tabMATEREIGNIS.typTabRow;
--  SUBTYPE typTabBatch                  IS tabBATCH.typTabRow;
--  SUBTYPE typTabBatchAnalysis          IS tabBATCHANALYSIS.typTabRow;
  -- for production order

    TYPE typTabSAP_BOM_DETAIL_VD         IS TABLE OF SAP_BOM_DETAIL_VD%ROWTYPE INDEX BY BINARY_INTEGER;
--  SUBTYPE typTabFAU                    IS tabFAU.typTabRow;
--  SUBTYPE typTabERP_Comp               IS tabERP_COMP.typTabRow;
--  SUBTYPE typTabFAGR                   IS tabFAGR.typTabRow;
--  SUBTYPE typTabFAG                    IS tabFAG.typTabRow;
--  SUBTYPE typTabFAGVP                  IS tabFAGVP.typTabRow;
--  SUBTYPE typTabERP_FAGConfirm         IS tabERP_FAGCONFIRM.typTabRow;
--  SUBTYPE typTabFAUMERKMAL             IS tabFAUMERKMAL.typTabRow;
--  SUBTYPE typTabFAGMERKMAL             IS tabFAGMERKMAL.typTabRow;
--  SUBTYPE typTabFAGVPMERKMAL           IS tabFAGVPMERKMAL.typTabRow;
--  SUBTYPE typTabERP_POCHAIN            IS tabERP_POCHAIN.typTabRow;
--  SUBTYPE typTabPPAR                   IS tabPPAR.typTabRow;
--  SUBTYPE typTabFAUAnalysis            IS tabFAUANALYSIS.typTabRow;
--  SUBTYPE typTabFAUZ                   IS tabFAUZ.typTabRow;


--  --customer
--  added by clu 2013-11-12
    TYPE    typTabTAPSOI                 IS TABLE OF TAP%ROWTYPE INDEX BY BINARY_INTEGER;
    SUBTYPE typTabTAUP                   IS tabTAUP.typTabRow; -- use TAUP for schedule lines
    TYPE    typrTAPPAR                   IS RECORD (
      AU_NR           TAUP.AU_NR%TYPE
     ,UPOS_NR         TAUP.UPOS_NR%TYPE
     ,PARAMETER       PPAR.PARAMETER%TYPE
     ,SVALUETAR       PPAR.SVALUETAR%TYPE
     ,SVALUEDESC      PPAR.SVALUETAR%TYPE
     ,VALUETAR        PPAR.VALUETAR%TYPE
     ,VALUERANGEFROM  PPAR.VALUETAR%TYPE
     ,VALUERANGETO    PPAR.VALUETAR%TYPE
     ,UNIT            VARCHAR(3)
     ,CHARRANGE       VARCHAR(2)
     ,ZSPECIAL        NUMBER(1,0)
    );
    TYPE typTabTAPPAR                    IS TABLE OF typrTAPPAR INDEX BY BINARY_INTEGER;
--  SUBTYPE typTabTAP                    IS tabTAP.typTabRow;
--  SUBTYPE typTabTAUP                   IS tabTAUP.typTabRow;
--  SUBTYPE typTabERP_Customer           IS tabERP_CUSTOMER.typTabRow;
--
    TYPE    typTabSAP_LOADINSTR_VD   IS TABLE OF SAP_LOADINSTR_VD%ROWTYPE INDEX BY BINARY_INTEGER;
    TYPE    typTabDORDER             IS TABLE OF SAP_LOADINSTR_VD%ROWTYPE INDEX BY BINARY_INTEGER;
    TYPE    typTabDORDERITEM         IS TABLE OF SAP_LOADINSTR_VD%ROWTYPE INDEX BY BINARY_INTEGER;

--  --for quality management
--  SUBTYPE typTabInspectionPlan         IS tabINSPECTIONPLAN.typTabRow;
--  SUBTYPE typTabInspectionPlanCH       IS tabINSPECTIONPLANCH.typTabRow;
--  SUBTYPE typTabInspectionLotCH        IS tabINSPECTIONLOTCH.typTabRow;
--  SUBTYPE typTabQMCode                 IS tabQMCODE.typTabRow;

  -- goods movements
--  SUBTYPE typTabERP_GMDATA             IS tabERP_GMDATA.typTabRow;
--  SUBTYPE typTabERP_CONTROL            IS tabERP_CONTROL.typTabRow;

    -- return structure
    SUBTYPE typTabBAPISAPRETURN          IS tabSAPT_BAPI_ORDER_RETURN.typTabRow; -- implizit also BAPIRET2                                                             -- amount or pieces                                                              -- amount or pieces

-- global variables
-- ----------------
--  not to be used

-- =========================================================================
END kmpERPDefPrj;



/

