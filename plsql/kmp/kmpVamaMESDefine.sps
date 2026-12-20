CREATE OR REPLACE PACKAGE kmpVamaMESDefine AS
-- ===========================================================================
-- PACKAGE:     kmpVamaMESDefine
--
-- DESCRIPTION:
--     This package contains the basic static parameter definition.
--     Becareful:
--       1)There is no body for this package;
--       2)There is no data structure definition in this package;
--
-- HISTORY:
--     xp 2013-12-23 created
--
-- ===========================================================================

PRJECT_NAME constant varchar2(32) := 'VamaMES';


SYS_KZ_A constant varchar2(1) := 'A';
SYS_KZ_D constant varchar2(1) := 'D';

FLAG_Y constant varchar2(1) := 'Y';
FLAG_N constant varchar2(1) := 'N';

FLAG_J constant varchar2(1) := 'J';


--MATTYP_BeamBlank            constant varchar2(2) := 'BB';
--MATTYP_Plate                constant varchar2(2) := 'BL';
--MATTYP_Slab                 constant varchar2(2) := 'BR';
--MATTYP_ColdStrip            constant varchar2(2) := 'KB';
--MATTYP_Billet               constant varchar2(2) := 'KN';
--MATTYP_Package              constant varchar2(2) := 'PK';
--MATTYP_Coil                 constant varchar2(2) := 'RG';
--MATTYP_Tube                 constant varchar2(2) := 'RO';
--MATTYP_Smelt                constant varchar2(2) := 'S';
--MATTYP_Bundle               constant varchar2(2) := 'TS';
--MATTYP_Bloom                constant varchar2(2) := 'VB';
--MATTYP_SemifinishedMaterial constant varchar2(2) := 'VM';
--MATTYP_RolledMaterial       constant varchar2(2) := 'W';
--MATTYP_HotStrip             constant varchar2(2) := 'WB';
--
--MATP_STATUS_Announced              constant varchar2(2) := 'AV';
--MATP_STATUS_Planned                constant varchar2(2) := 'PL';
--MATP_STATUS_Productive             constant varchar2(2) := 'PR';
--MATP_STATUS_Consumed               constant varchar2(2) := 'VE';
--MATP_STATUS_Abandon                constant varchar2(2) := 'AU';
--MATP_STATUS_InPackCombination      constant varchar2(2) := 'IN';
--

AUFTRAGSART_PLANPO FAU.AUFTRAGSART%TYPE := 'PL';
AUFTRAGSART_MATPO  FAU.AUFTRAGSART%TYPE := 'M';

AGTYP_RTS                   FAG.AGTYP%TYPE := 'RTS';
--AGTYP_DS                    constant varchar2(8) := 'DS';
--AGTYP_BOF                   constant varchar2(8) := 'BOF';
--AGTYP_SMD                   constant varchar2(8) := 'SMD';


DEFAULT_VERSION             constant integer(4)  := 1;
DEFAULT_SCOPE               constant varchar2(8) := '1/';

--ANLAGE_HMP151               constant varchar2(8) := 'HMP151';
--ANLAGE_HMP152               constant varchar2(8) := 'HMP152';
--ANLAGE_HMP211               constant varchar2(8) := 'HMP211';
--ANLAGE_HMP212               constant varchar2(8) := 'HMP212';
--ANLAGE_DS211                constant varchar2(8) := 'DS211';
--ANLAGE_DS212                constant varchar2(8) := 'DS212';
--ANLAGE_DS213                constant varchar2(8) := 'DS213';
--ANLAGE_DS151                constant varchar2(8) := 'DS151';
--ANLAGE_DS152                constant varchar2(8) := 'DS152';
--ANLAGE_BOF211               constant varchar2(8) := 'BOF211';
--ANLAGE_BOF212               constant varchar2(8) := 'BOF212';
--ANLAGE_BOF213               constant varchar2(8) := 'BOF213';
--ANLAGE_BOF151               constant varchar2(8) := 'BOF151';
--ANLAGE_BOF152               constant varchar2(8) := 'BOF152';
--ANLAGE_LF151                constant varchar2(8) := 'LF151';
--ANLAGE_LF211                constant varchar2(8) := 'LF211';
--ANLAGE_RH211                constant varchar2(8) := 'RH211';
--ANLAGE_RH212                constant varchar2(8) := 'RH212';
--ANLAGE_RH151                constant varchar2(8) := 'RH151';
--ANLAGE_RH152                constant varchar2(8) := 'RH152';
--ANLAGE_AS211                constant varchar2(8) := 'AS211';


--F_STATUS_NewPO               constant varchar2(2) := 'UR';
--F_STATUS_Allocated           constant varchar2(2) := 'BA';
--F_STATUS_Sequenced           constant varchar2(2) := 'BS';
--F_STATUS_Productive          constant varchar2(2) := 'BR';
--F_STATUS_ALLOClosed          constant varchar2(2) := 'EA';
--F_STATUS_Closed              constant varchar2(2) := 'ET';
--
--ProductRate_HSM              constant number := 1.00;  --Modified by Robin @ 20120628
--ProductRate_SPM              constant number := 1.00;
--ProductRate_CL_EDGE_TRIM     constant number := 0.94;
--ProductRate_CL_NO_EDGE_TRIM  constant number := 0.96;

DEFAULT_TAUP_VERSION         constant number := 1;
DEFAULT_PLAN_KZ              constant varchar2(1) := '1';
--
--ActionCode_update            constant varchar2(1) := 'U';
--ActionCode_delete            constant varchar2(1) := 'D';
--
--PROCESS_STATE_unexecuted     constant varchar2(1) := 'N';
--PROCESS_STATE_succeeded      constant varchar2(1) := 'S';
--PROCESS_STATE_failed         constant varchar2(1) := 'F';
--
--FA_TYP_ProductionOrder       constant varchar2(2) := 'PR';
--
--PGstate_Planned              constant varchar2(1) := '0';
--PGstate_Stored               constant varchar2(1) := '1';
--PGstate_Blocked              constant varchar2(1) := '2';
--PGstate_Released             constant varchar2(1) := '3';
--PGstate_Processing           constant varchar2(1) := '4';
--PGstate_Finished             constant varchar2(1) := '5';
--PGstate_Interrupted          constant varchar2(1) := '6';
--PGstate_Canceled             constant varchar2(1) := '7';
--PGstate_Requested            constant varchar2(1) := '8';
--PGstate_Activated            constant varchar2(1) := '9';
--PGstate_Reshuffle            constant varchar2(2) := '10';
--
--PGZstate_Processing          constant varchar2(1) := 'A';
--PGZstate_Finished            constant varchar2(1) := 'E';
--PGZstate_Interrupted         constant varchar2(1) := 'U';
--PGZstate_Canceled            constant varchar2(1) := 'X';
--PGZstate_Requested           constant varchar2(1) := 'V';
--PGZstate_Planned             constant varchar2(1) := 'P';
--PGZstate_Stored              constant varchar2(1) := 'G';
--
--UPOS_NR_SUB_default          constant varchar2(1) := '0';
--
--ROUTINGNAME_AS               constant varchar2(8) := 'AS';
--ROUTINGNAME_LF               constant varchar2(8) := 'LF';
--ROUTINGNAME_LFRH             constant varchar2(8) := 'LFRH';
--ROUTINGNAME_RH               constant varchar2(8) := 'RH';
--ROUTINGNAME_CAS              constant varchar2(8) := 'CAS';
--
--Fetch1580Materials           constant varchar2(8) := '15Mat';
--Fetch1580Orders              constant varchar2(8) := '15Po';
--Fetch1580Sequences           constant varchar2(8) := '15Seq';
--Fetch2160Materials           constant varchar2(8) := '21Mat';
--Fetch2160Orders              constant varchar2(8) := '21Po';
--Fetch2160Sequences           constant varchar2(8) := '21Seq';
--FetchingStart                constant varchar2(8) := 'FetStart';
--
--DEFAULT_PG_ART_1             constant varchar2(1) := '1';
--DEFAULT_PG_ART_0             constant varchar2(1) := '0';
--
--POtelegram_Context_Update    constant varchar2(8) := 'UPDATE';
--POtelegram_Context_Create    constant varchar2(8) := 'CREATE';
--
--MATtelegram_Context_Update   constant varchar2(8) := 'UPDATE';
--MATtelegram_Context_Create   constant varchar2(8) := 'CREATE';
--
--SOItelegram_Context_close    constant varchar2(8) := 'CLOSE';
--
--AMS_AGTYP_Cast               constant varchar2(8) := 'STP';
--AMS_AGTYP_HotRolling         constant varchar2(8) := 'HSM';
--
--AMS_VALUE_TYPE_ASSINFO       constant varchar2(1) := 'A';
--AMS_VALUE_TYPE_SLABINFO      constant varchar2(1) := 'S';
--
--Assign_Activate              constant varchar2(16) := 'Activate';
--Assign_Deactivate            constant varchar2(16) := 'Deactivate';
--
--DEFAULT_COFFIN_NAME          constant varchar2(8) := 'basic';
--
--DHS_SCM151                   constant varchar2(8) := '31';
--DHS_SCM152                   constant varchar2(8) := '32';
--
--DHS_SCM211                   constant varchar2(8) := '33';
--DHS_SCM212                   constant varchar2(8) := '34';
--
--Heat_status_start            constant varchar2(1) := 'S';
--Heat_status_end              constant varchar2(1) := 'E';
--Heat_status_cancel           constant varchar2(1) := 'C';
--
--DEFAULT_PG_TYP               constant varchar2(2) := 'PR';
--
--DEFAULT_SLAB_LAUFZEIT        constant integer(10)  := 180;  --3 min
--DEFAULT_HEAT_LAUFZEIT        constant integer(10)  := 2100; --35 min
--
--SUBSYSTEM_MES1580            constant varchar2(16) := 'MES1580';
--SUBSYSTEM_MES2160            constant varchar2(16) := 'MES2160';
--
--SUBTYP_MESPoAllocate         CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'AnbindenMES';
--SUBTYP_MESPoDeallocate       CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'AbbindenMES';
--
--SUBTYP_APSPoAllocate         CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'AnbindenAPS';
--SUBTYP_APSPoDeallocate       CONSTANT AuftragsEreignis.SUBTYP%TYPE := 'AbbindenAPS';
--
--MES1580_PG_DHCP              constant varchar2(8) := 'DL';
--
--SLAB_SCRAPED                 constant varchar2(1) := 'S';

END kmpVamaMESDefine;
/
