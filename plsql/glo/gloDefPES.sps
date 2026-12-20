CREATE OR REPLACE PACKAGE gloDefPES AS
-- ===========================================================================
-- Copyright (C) 2004 PSI-BT
--
-- PACKAGE:      gloDefPES
--
-- DESCRIPTION:  global constants- und type definitions for PES
--
-- USAGE EXAMPLE:
--
-- HISTORY:     cw
--
-- last update $Author: jfan $ $Date:: 2013-12-09 15:53:14 +0800 #$ $Revision: 1353 $
--
-- ===========================================================================
--
-- Global Constants
-- -----------------
--
  KETYP_BEARBEITUNG       CONSTANT Klammerereignis.KETyp%TYPE := 'Bearbeitung'; -- processing
  KETYP_ENTSTEHUNG        CONSTANT Klammerereignis.KETyp%TYPE := 'Entstehung';  -- occurence
  KETYP_AENDERUNG         CONSTANT Klammerereignis.KETyp%TYPE := 'Aenderung';   -- change
  KETYP_LAGERUNG          CONSTANT Klammerereignis.KETyp%TYPE := 'Lagerung';    -- storage
  KETYP_TEILUNG           CONSTANT Klammerereignis.KETyp%TYPE := 'Teilung';     -- splitting
  KETYP_ZUSAMMENFUEHRUNG  CONSTANT Klammerereignis.KETyp%TYPE := 'Zusammenfuehrung'; -- combination
  KETYP_SCHROTT           CONSTANT Klammerereignis.KETyp%TYPE := 'Schrott';          -- scrap
  KETYP_EINSATZ           CONSTANT Klammerereignis.KETyp%TYPE := 'Einsatz';          -- charging
  KETYP_ABSATZ            CONSTANT Klammerereignis.KETyp%TYPE := 'Absatz';           -- discharging/displace
  KETYP_ANBINDEN          CONSTANT Klammerereignis.KETyp%TYPE := 'Anbinden';         -- allocate
  KETYP_ABBINDEN          CONSTANT Klammerereignis.KETyp%TYPE := 'Abbinden';         -- deallocate
  KETYP_WA                CONSTANT Klammerereignis.KETyp%TYPE := 'WA';               -- goods issue
  KETYP_WE                CONSTANT Klammerereignis.KETyp%TYPE := 'WE';               -- goods receipt
  KETYP_ANFUEGUNG         CONSTANT Klammerereignis.KETyp%TYPE := 'Anfuegung';        -- joining
  KETYP_AVISIERUNG        CONSTANT Klammerereignis.KETyp%TYPE := 'Avisierung';       -- material announcement
  KETYP_FEHLERERFASSUNG   CONSTANT Klammerereignis.KETyp%TYPE := 'Fehlererfassung';  -- register_defect
  KETYP_FEHLERBEARBEITUNG CONSTANT Klammerereignis.KETyp%TYPE := 'Fehlerbearbeitung'; -- defect_processing
  KETYP_FEHLERERLEDIGUNG  CONSTANT Klammerereignis.KETyp%TYPE := 'Fehlererledigung';  -- defect_resolved
  KETYP_FEHLERLOESCHUNG   CONSTANT Klammerereignis.KETyp%TYPE := 'Fehlerloeschung';   -- defect_settlement
  KETYP_VERBUNDENTSTEHUNG CONSTANT Klammerereignis.KETyp%TYPE := 'Verbundentstehung'; -- comb_mat_occurence
  KETYP_VERBUNDAUFLOESUNG CONSTANT Klammerereignis.KETyp%TYPE := 'Verbundaufloesung'; -- comb_dissolution
  KETYP_BUNDLEMODIFICATION CONSTANT Klammerereignis.KETyp%TYPE := 'BundleModification'; -- comb_changing
  KETYP_QMEREIGNIS        CONSTANT Klammerereignis.KETyp%TYPE := 'QMEreignis';        -- QM event

  AKTIONSKZ_NEW           CONSTANT MatEreignis.AktionsKZ%TYPE := 'N';
  AKTIONSKZ_CANCELED      CONSTANT MatEreignis.AktionsKZ%TYPE := 'S';

  METYP_BEARBEITUNG       CONSTANT MatEreignis.METyp%TYPE := 'Bearbeitung';  -- processing
  METYP_ENTSTEHUNG        CONSTANT MatEreignis.METyp%TYPE := 'Entstehung';   -- occurence/create
  METYP_VERBRAUCH         CONSTANT MatEreignis.METyp%TYPE := 'Verbrauch';    -- consumed
  METYP_AENDERUNG         CONSTANT MatEreignis.METyp%TYPE := 'Aenderung';    -- change
  METYP_LAGERUNG          CONSTANT MatEreignis.METyp%TYPE := 'Lagerung';     -- storage
  METYP_ABSATZ            CONSTANT MatEreignis.METyp%TYPE := 'Absatz';       -- discharging/displace
  METYP_EINSATZ           CONSTANT MatEreignis.METyp%TYPE := 'Einsatz';      -- charging
  METYP_ANBINDEN          CONSTANT MatEreignis.METyp%TYPE := 'Anbinden';     -- allocate
  METYP_ABBINDEN          CONSTANT MatEreignis.METyp%TYPE := 'Abbinden';     -- deallocate
  METYP_WA                CONSTANT MatEreignis.METyp%TYPE := 'WA';           -- goods issue
  METYP_WE                CONSTANT MatEreignis.METyp%TYPE := 'WE';           -- goods receipt
  METYP_ANFUEGUNG         CONSTANT MatEreignis.METyp%TYPE := 'Anfuegung';    -- join
  METYP_AVISIERUNG        CONSTANT MatEreignis.METyp%TYPE := 'Avisierung';   -- goods announcement
  METYP_FEHLERERFASSUNG   CONSTANT MatEreignis.METyp%TYPE := 'Fehlererfassung';  -- register defect
  METYP_FEHLERBEARBEITUNG CONSTANT MatEreignis.METyp%TYPE := 'Fehlerbearbeitung'; -- defect handling
  METYP_FEHLERERLEDIGUNG  CONSTANT MatEreignis.METyp%TYPE := 'Fehlererledigung';  -- defect removed
  METYP_FEHLERLOESCHUNG   CONSTANT MatEreignis.METyp%TYPE := 'Fehlerloeschung';   -- defect discharged
  METYP_VERBUNDENTSTEHUNG CONSTANT MatEreignis.METyp%TYPE := 'Verbundentstehung'; -- combination occurrence
  METYP_VERBUNDAUFLOESUNG CONSTANT MatEreignis.METyp%TYPE := 'Verbundaufloesung'; -- combination dissolution
  METYP_VERBUNDEINSATZ    CONSTANT MatEreignis.METyp%TYPE := 'Verbundeinsatz';    -- combined charging
  METYP_BUNDLEMODIFICATION      CONSTANT MatEreignis.METyp%TYPE := 'BundleMod';  -- combination change
  METYP_MATINBUNDLEMODIFICATION CONSTANT MatEreignis.METyp%TYPE := 'MatInBundleMod'; -- combination change
  METYP_REAKTIVIERUNG     CONSTANT MatEreignis.METyp%TYPE := 'Reaktivierung';     -- reactivation
  METYP_QMEREIGNIS        CONSTANT MatEreignis.METyp%TYPE := 'QMEreignis';        -- QM event

  KZVERBRAUCH_E       CONSTANT MATEREIGNIS.KZVERBRAUCH%TYPE := 'Einsatz';   -- charging/Einsatz
  KZVERBRAUCH_Z       CONSTANT MATEREIGNIS.KZVERBRAUCH%TYPE := 'Zusammen';  -- joining/zusammenfgen
  KZVERBRAUCH_VS      CONSTANT MATEREIGNIS.KZVERBRAUCH%TYPE := 'Schrott_V'; -- scrap during production/Produktionsschrott
  KZVERBRAUCH_K       CONSTANT MATEREIGNIS.KZVERBRAUCH%TYPE := 'Schrott_K'; -- scrap during correction/Korrekturschrott
  KZVERBRAUCH_R       CONSTANT MATEREIGNIS.KZVERBRAUCH%TYPE := 'Schrott_R'; -- scrap whole mat/Restschrott
  KZVERBRAUCH_STOCK   CONSTANT MATEREIGNIS.KZVERBRAUCH%TYPE := 'Stock';     -- consumption of SMC material

  USETAB_AUFTRAGSEREIGNIS CONSTANT VARCHAR2(32) := 'AUFTRAGSEREIGNIS';       -- production event
  USETAB_KLAMMEREREIGNIS  CONSTANT VARCHAR2(32) := 'KLAMMEREREIGNIS';        -- bundle event
  USETAB_PROGRAMMEREIGNIS CONSTANT VARCHAR2(32) := 'PROGRAMMEREIGNIS';       -- schedule event
  USETAB_MATMERKMAL       CONSTANT VARCHAR2(32) := 'MATMERKMAL';             -- material properties(attributename/value)
  USETAB_EREIGNISMERKMAL  CONSTANT VARCHAR2(32) := 'EREIGNISMERKMAL';        -- event properties(attributename/value)

--  AETYP_ see package entPOLDef (is part of POL component)

--  PETYP_ see package gloDefPgPES

  -- old, please not use!
  --SUBSYSTEM_BDE           CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'PDA';      -- data acquisition, depricated!!!

  -- predefined subsystems (sender subsystems)
  SUBSYSTEM_PDA           CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'PDA';      -- production data acquisition
  SUBSYSTEM_DIALOG        CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'DIALOG';
  SUBSYSTEM_SIV           CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'SIV';
  SUBSYSTEM_APS           CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'APS';
  SUBSYSTEM_SAP           CONSTANT MatEreignis.SUBSYSTEM%TYPE := 'SAP';

  -- predefined Subtypes
  -- Anlagenzeit  (line events)
  SUBTYP_SCHICHTMELDUNG     CONSTANT ANLAGENZEIT.SUBTYP%TYPE := 'Schichtmeldung'; -- shift event
  SUBTYP_STOERMELDUNG       CONSTANT ANLAGENZEIT.SUBTYP%TYPE := 'Stoerung';       -- disturbance

  -- Materialereignisse  (Materila events)
  SUBTYP_EINSATZABSICHT     CONSTANT MatEreignis.SUBTYP%TYPE := 'Einsatzabsicht'; -- charging intention
  SUBTYP_BANDRISS           CONSTANT MatEreignis.SUBTYP%TYPE := 'Bandriss';       -- band crack
  SUBTYP_EINSATZ            CONSTANT MatEreignis.SUBTYP%TYPE := 'Einsatz';        -- charging
  SUBTYP_UNDOEINSATZABSICHT CONSTANT MatEreignis.SUBTYP%TYPE := 'UndoEinsatzabsicht'; -- cancel charging intention
  SUBTYP_ABSETZEN           CONSTANT MatEreignis.SUBTYP%TYPE := 'Absetzen';  -- discharge
  SUBTYP_ABTAFELN           CONSTANT MatEreignis.SUBTYP%TYPE := 'Abtafeln';  -- shearing
  SUBTYP_SCHOPFEN           CONSTANT MatEreignis.SUBTYP%TYPE := 'Schopfen';  -- shear_off
  SUBTYP_ANLAGEAusgebracht  CONSTANT MatEreignis.SUBTYP%TYPE := 'AnlageAusgebracht'; -- line_yield
  SUBTYP_PRODUKTION         CONSTANT MatEreignis.SUBTYP%TYPE := 'Produktion';        -- production
  SUBTYP_TEILUNG            CONSTANT MatEreignis.SUBTYP%TYPE := 'Teilung';   -- splitting
  SUBTYP_ANFUEGUNG          CONSTANT MatEreignis.SUBTYP%TYPE := 'Anfuegung'; -- joining
  SUBTYP_AENDERUNG_GEW      CONSTANT MatEreignis.SUBTYP%TYPE := 'Gewichtskorrektur'; -- weight correction
  SUBTYP_AENDERUNG_DIALOG   CONSTANT MatEreignis.SUBTYP%TYPE := 'AllgemeineKorrektur'; -- general correction
  SUBTYP_VERPACKEN          CONSTANT MatEreignis.SUBTYP%TYPE := 'Verpacken'; -- pack
  SUBTYP_ENTPACKEN          CONSTANT MatEreignis.SUBTYP%TYPE := 'Entpacken';  -- unpack
  SUBTYP_MATSCHROTT         CONSTANT MatEreignis.SUBTYP%TYPE := 'VerschrottungMat'; -- mat_scrapping
  SUBTYP_LAGERUNG           CONSTANT MatEreignis.SUBTYP%TYPE := 'Lagerung';         -- storage
  SUBTYP_MATFEHLER          CONSTANT MatEreignis.SUBTYP%TYPE := 'Materialfehler';   -- mat_defect
  SUBTYP_MATSPERRUNG        CONSTANT MatEreignis.SUBTYP%TYPE := 'Sperrung';         -- blocked
  SUBTYP_MATENTSPERRUNG     CONSTANT MatEreignis.SUBTYP%TYPE := 'Entsperrung';      -- deblocked
  SUBTYP_VERBUNDENTSTEHUNG  CONSTANT MatEreignis.SUBTYP%TYPE := 'Verbundentstehung'; -- comb_mat_occurance
  SUBTYP_VERBUNDAUFLOESUNG  CONSTANT MatEreignis.SUBTYP%TYPE := 'Verbundaufloesung'; -- comb_dissolution
  SUBTYP_VERBUNDEXTRACTION  CONSTANT MatEreignis.SUBTYP%TYPE := 'VerbundExtraction'; -- extract from bundel
  SUBTYP_VERBUNDADDITION    CONSTANT MatEreignis.SUBTYP%TYPE := 'VerbundAddition';   -- add to bundle
  SUBTYP_BUNDLEMODIFICATION  CONSTANT MatEreignis.METyp%TYPE := 'BundleModification';  -- combination change
  SUBTYP_PROBEENTNEHMEN     CONSTANT MatEreignis.SUBTYP%TYPE := 'ProbeEntnehmen';    -- sampling
  SUBTYP_ABBINDEN_APS       CONSTANT MatEreignis.SUBTYP%TYPE := 'AbbindenAPS';       -- deallocate_in_APS
  SUBTYP_ANBINDEN_APS       CONSTANT MatEreignis.SUBTYP%TYPE := 'AnbindenAPS';       -- allocate_in_APS
  SUBTYP_RECEIPT            CONSTANT MatEreignis.SUBTYP%TYPE := 'Receipt';           -- Vereinnahmung##mat_receipt
  SUBTYP_ABBINDENFEHLER     CONSTANT MatEreignis.SUBTYP%TYPE := 'AbbindenFehlerBearb'; -- defect_discharge
  SUBTYP_AVISIERUNG         CONSTANT MatEreignis.SUBTYP%TYPE := 'Avisierung';          -- Ankuendigung##announcement
  SUBTYP_ANBINDENCREREWORK  CONSTANT MatEreignis.SUBTYP%TYPE := 'AnbindenCreateRework'; -- allocate_rework_creation
  SUBTYP_ABBINDENCANREWORK  CONSTANT MatEreignis.SUBTYP%TYPE := 'AbbindenCancelRework'; -- deallocate_rework_cancel
  SUBTYP_ANBINDENCONDREL    CONSTANT MatEreignis.SUBTYP%TYPE := 'AnbindenCondRelease';  -- allocate_conditional_release
  SUBTYP_ABBINDENCANCONDREL CONSTANT MatEreignis.SUBTYP%TYPE := 'AbbindenCancelConRel'; -- deallocate_conditional_release_cance
  SUBTYP_QMINSPECTION       CONSTANT MatEreignis.SUBTYP%TYPE := 'Inspection';           -- QM event inspection
  SUBTYP_QMDECISION         CONSTANT MatEreignis.SUBTYP%TYPE := 'Decision';             -- QM usage decision
  SUBTYP_QMASSESSMENT       CONSTANT MatEreignis.SUBTYP%TYPE := 'Assessment';           -- QM assessment
  SUBTYP_QMDOWNGRADE        CONSTANT MatEreignis.SUBTYP%TYPE := 'Downgrade' ;           -- QM decision: downgrade
  SUBTYP_VERLADEDISPOSITION CONSTANT MatEreignis.SUBTYP%TYPE := 'VerladeDisposition';   -- loading disposition
  SUBTYP_VERLADUNG          CONSTANT MatEreignis.SUBTYP%TYPE := 'Verladung';            -- loading
  SUBTYP_EMERGENCYRECEIPT   CONSTANT MatEreignis.SUBTYP%TYPE := 'EmergencyReceipt';

  SUBTYP_CUSTOMERRETURN     CONSTANT MatEreignis.SUBTYP%TYPE := 'CustomerReturn';
  SUBTYP_BOOKWEIGHT         CONSTANT MatEreignis.SUBTYP%TYPE := 'BookWeight';      -- weight correction via bookWeighing

  -- AUftragsereignisse (production order events)
  SUBTYP_NACHARBEIT         CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'Nacharbeit'; -- rework
  SUBTYP_SAPV               CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'SAPV';       -- routing variant
  -- SAPV = Stueckbezogene ArbeitsPlanVariante
  -- SAPV = routing variant related
  SUBTYP_FAUMOD             CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'FAUAenderung'; -- order change
  SUBTYP_FAGMOD             CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'FAGAenderung'; -- routing change
  SUBTYP_FAGVPMOD           CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'FAGVPAenderung'; -- alt. routing change

  -- TAC
  INTERVALKIND_ABS      CONSTANT PIZPA.INTERVALKIND%TYPE := 'ABS'; -- no transformation used min := min_value used max := max_value
  INTERVALKIND_TOL      CONSTANT PIZPA.INTERVALKIND%TYPE := 'TOL'; -- used min :=  aim_value min_value used max :=  aim_value + max_value
  INTERVALKIND_PCT      CONSTANT PIZPA.INTERVALKIND%TYPE := 'PCT'; -- used min :=  aim_value * (1 min_value/100) used max :=  aim_value * (1 + max_value/100)

  -- SMC integration
  STOCKACTION_ISSUE     CONSTANT VARCHAR2(20) := 'StockIssue';
  STOCKACTION_RECEIPT   CONSTANT VARCHAR2(20) := 'StockReceipt';

  -- PES-WTM-interface
  -- OFF - interface is out of action
  -- TLG - asynchonous via telegrams
  -- SYN - synchronous via procedure-calls
  -- Value must be configured via GLO_PARAMETER 'PesWtmInterface'
  PES_WTM_INTERFACE_OFF   CONSTANT VARCHAR2(3) := 'OFF';
  PES_WTM_INTERFACE_TLG   CONSTANT VARCHAR2(3) := 'TLG';
  PES_WTM_INTERFACE_SYN   CONSTANT VARCHAR2(3) := 'SYN';

  -- POStep categories
  CategoryName_PackPOStepType       CONSTANT GLO_Category.CategoryName%TYPE := 'PackPOStepType';
  CategoryName_SlitPOStepType       CONSTANT GLO_Category.CategoryName%TYPE := 'SlitPOStepType';
  CategoryName_SplitPOStepType      CONSTANT GLO_Category.CategoryName%TYPE := 'SplitPOStepType';
  CategoryName_TrimPOStepType       CONSTANT GLO_Category.CategoryName%TYPE := 'TrimPOStepType';
  CategoryName_BAFPOStepType        CONSTANT GLO_Category.CategoryName%TYPE := 'BAFPOStepType';
  CategoryName_NoBkInPOStepType     CONSTANT GLO_Category.CategoryName%TYPE := 'NoBulkMergeInLinePOStepType';
  CategoryName_NoBkBhPOStepType     CONSTANT GLO_Category.CategoryName%TYPE := 'NoBulkMergeBhLinePOStepType';
  CategoryName_N2MPOStepType4Bk     CONSTANT GLO_Category.CategoryName%TYPE := 'N2MPOStepType4Bulk';
  CategoryName_StretchPOStepType    CONSTANT GLO_Category.CategoryName%TYPE := 'StretchPOStepType';
  CategoryName_NoLotIhPoStepType    CONSTANT GLO_Category.CategoryName%TYPE := 'NoLotIdInheritancePoStepType';
  CategoryName_WeldSeamDfct4Line    CONSTANT GLO_Category.CategoryName%TYPE := 'WeldSeamDefect4Line';
  CategoryName_SandwchPOStepType    CONSTANT GLO_Category.CategoryName%TYPE := 'SandwichPOStepType';

  --
  -- Prject specific constants/variables
  -- ----------------------------------------
  --
  -- The following entries are employed to control project specific operational
  -- behaviour. They are uniquely set for each new project and the settings should
  -- not be altered while the system is running. Alteration of the settings is carried
  -- out in a project specific file (gloDefBDE.spb) via the init routine.
  -- Attention: Alteration of any initialisation values in (gloDefBDE.spb), should
  -- immediately be followed by the corresponding recompile of (gloDefBDE.sps)

  -- Project constants for controling of system behaviour when allocating
  -- material (MAT) to production order/step (FAU/FAG)
  -- FALSE: Do not send Goods Issue message to SAP when MAT is allocated
  -- without processing activity.
  -- TRUE : send Goods Issue message to SAP even when MAT is allocated
  -- without processing activity.
  --
  -- Die folgenden Eintraege dienen zur Steuerung des projektspezifischen
  -- Ablaufverhaltens
  -- Sie koennen einmalig fuer das Projekt festgelegt werden, sollten
  -- aber nicht zur Laufzeit geaendert werden
  -- Aenderungen der Werte erfolgen in einer projektspezifischen Datei
  -- gloDefBDE.spb in der Routine init.
  -- Achtung: Bei einer Aenderung der Initialisierung im
  -- spb muss unbedingt auch die sps-Datei einmal kompiliert werden

  -- Project constants to define how production yield factor during charging
  -- and discharging process is computed for FAU/FAG.
  -- FALSE: Yield computation does NOT involve all production steps in a FAU
  -- TRUE : Yield computation involves all production steps in a FAU
  --
  -- Projektkonstante zur Steuerung, ob der Ausbringensfaktor der Arbeitsgaenge
  --   beim An- und Abbinden an FAU/FAG beruecksichtigt werden soll.
  -- FALSE: Ausbringensfaktors wird NICHT ueber die Arbeitsgaenge hinweg ermittelt
  -- TRUE : Ausbringensfaktors wird IMMER ueber die Arbeitsgaenge hinweg ermittelt
  MitAusbrFaktorbeiANBINDEN BOOLEAN := TRUE;

  -- Project constants for determining standard production steps yield factor
  --  during material charging and discharging process .
  -- 1.0 means no yield loss for the production step.
  --
  -- Projektkonstante fuer den Standard-Ausbringensfaktor der Arbeitsgaenge
  --   beim An- und Abbinden an FAU/FAG.
  -- 1.0 bedeutet kein Ausbringendverlust am Arbeitsgang
  STDAusbrFaktorFAGVP     NUMBER := 1.0;

  -- Project constants to determine if CHARACTERISTICS are historicised or not
  -- FALSE: CHARACTERISTICS are NOT involved when saveMat2MatHist
  -- or restoreMatFromMatHist are invoked
  -- TRUE : CHARACTERISTICS are involved when saveMat2MatHist or
  -- restoreMatFromMatHist are invoked.
  --
  -- Projektkonstante zur Steuerung der Historisierung von MATMERKMAL
  -- FALSE: MATMERKMAL wird NICHT bei saveMat2MatHist und restoreMatFromMatHist behandelt
  -- TRUE : MATMERKMAL wird IMMER bei saveMat2MatHist und restoreMatFromMatHist behandelt
  HistMatMerkmal BOOLEAN := TRUE;

  -- project constant for the standard PES-ERP_SIBB-Interface
  -- TRUE : the interface is enabled  DEFAULT !
  -- FALSE: the interface is disabled
  WithERP_SIBBInterface BOOLEAN := TRUE;  -- Default

  -- project constant for the handling on posting data
  -- to a closed PO in standard ERP-interface
  -- default is false because ist standard interface is SAP
  -- and SAP does not want to get postings on closed POs
  -- TRUE : posting on closed PO is enabled
  -- FALSE: posting on closed PO is disabled
  ERPpostToClosedPO  BOOLEAN := FALSE;

  -- project constant to control handling of material in bundles
  -- TRUE: Only the bundle material contains the link to one (common) postep,
  --       material inside bundle is not allocated,
  --       usually used for Shipping
  -- FALSE: materials inside the bundle are allocated to (different) po steps,
  --       usually used for all other cases
  FlagDeallocateBundleInput BOOLEAN := TRUE;

  -- project constant to switch off new material genealogy completely
  FlagUseNewMatGenealogy BOOLEAN := TRUE;

-- Global Types
-- ------------
--
  TYPE typLagerort IS RECORD (
    FeldBez      Lager.FeldBez%TYPE,
    ReiheBez     Lager.ReiheBez%TYPE,
    PlatzBez     Lager.PlatzBez%TYPE,
    LageNr       Lager.LageNr%TYPE,
    LVU          Lager.LVU%TYPE,
    LVO          Lager.LVO%TYPE,
    PIL          Lager.PIL%TYPE,
    KoorX        Lager.KOORX%TYPE,
    KoorY        Lager.KOORY%TYPE,
    KoorZ        Lager.KOORZ%TYPE
  );

  TYPE typGeometrie IS RECORD (
    Breite          MatEreignis.Breite%TYPE,
    Dicke           MatEreignis.Dicke%TYPE,
    Laenge          MatEreignis.Laenge%TYPE,
    Diagonale       MatEreignis.Diagonale%TYPE,
    Gew             MatEreignis.Gew%TYPE,
    Anz_Stuecke     MatEreignis.Anz_Stuecke%TYPE,
    OffsetBreite    MatEreignis.Breite%TYPE,
    OffsetLaenge    MatEreignis.Laenge%TYPE,
    RES_ID          MatEreignis.res_id%TYPE, -- kind of scrap
    ME_ID           MATEREIGNIS.ME_ID%TYPE,  -- input material of which scrap came from
                                             -- for SMC material if Me_Id is filled then Batch is not used
                                             -- and will be overwritten by batch of specified Mat
    StockActionType VARCHAR2(20),            -- type of the action to do with scrap mat (NULL/StockIssue/StockReceipt)
    BatchId         BATCH.BATCHID%TYPE       -- id of the batch (for Stock treatment)
  );

  TYPE typMatGeometrie IS RECORD (
    Breite       Mat.Breite%TYPE,
    Dicke        Mat.Dicke%TYPE,
    Laenge       Mat.Laenge%TYPE,
    Gew          Mat.Gew%TYPE,
    Dichte       Mat.Dichte%TYPE,
    Diagonale    Mat.Diagonale%TYPE,
    InnenDM      Mat.InnenDM%TYPE,
    Anz_Stuecke  Mat.Anz_Stuecke%TYPE,
    Typ          Mat.Typ%TYPE,
    MatArt       Mat.MatArt%TYPE
  );

  TYPE typMatAttr IS RECORD (
    TabName     VARCHAR2(32),
    AttName     VARCHAR2(32),
    AttWert     VARCHAR2(256),
    EreignisID  MatEreignis.EreignisID%TYPE
  );

  -- PBT-PSIMETALSPES-1929 use SUBTYPE from tab package for rowtype tables

  SUBTYPE typAZ_L         IS tabAnlagenzeit.typTabRow;

  TYPE typME_ID_L         IS TABLE OF Mat.ME_ID%TYPE INDEX BY BINARY_INTEGER;

  SUBTYPE typME_L         IS tabMatEreignis.typTabRow;
  SUBTYPE typMat_L        IS tabMat.typTabRow;

  TYPE typMatAttr_L       IS TABLE OF typMatAttr INDEX BY BINARY_INTEGER;

  SUBTYPE typMatFehler_L  IS tabMatFehler.typTabRow;
  SUBTYPE typSlitPieces_L IS tabSlitPieces.typTabRow;

  SUBTYPE typFag_L        IS tabFag.typTabRow;
  SUBTYPE typFagVp_L      IS tabFagVp.typTabRow;

  SUBTYPE typPg_L         IS tabPg.typTabRow;
  SUBTYPE typPgz_L        IS tabPgz.typTabRow;
  SUBTYPE typPgza_L       IS tabPgza.typTabRow;

  TYPE typGeom_L          IS TABLE OF typGeometrie INDEX BY BINARY_INTEGER;

  TYPE typMatGeometrie_L  IS TABLE OF typMatGeometrie INDEX BY BINARY_INTEGER;

  -- PBT-PSIMETALSPES-1929 use SUBTYPE to gloDef
  -- TYPE typEventId   IS RECORD (
  --   EreignisId         MATEREIGNIS.EREIGNISID%TYPE,
  --   EreignisIdReferenz MATEREIGNIS.EreignisIdReferenz%TYPE);
  SUBTYPE typEventId      IS gloDef.typEventId;


  TYPE TSCRAP_TYPE_L      IS TABLE OF VARCHAR2(20) INDEX BY BINARY_INTEGER;

  SUBTYPE typPJ_L         IS tabProductionJournal.typTabRow;

  TYPE typLocation_L      IS TABLE OF typLagerort INDEX BY BINARY_INTEGER;

-- Global Variables
-- ----------------

END gloDefPES;


/

