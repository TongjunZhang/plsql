CREATE OR REPLACE PACKAGE entPOLDefPrj AS

-- ===========================================================================
--              Copyright (C) 2007 PSI BT
--
-- PACKAGE:     entPOLDefPrj
--
-- DESCRIPTION: Project specific Type and constant definiitions for POL component
--
-- HISTORY:     cw 2008-11-28  first implementation
--              moer 2009-03-24 change F_STATUS values (2digits)
--              moer 2010-02-02 remove global constant F_STATUS_DEFERRED (=E?)
--
-- ===========================================================================

-- global constants
-- ----------------

-- possible F_STATUS values (APS-Standard): e.g. SV/FA_F_STATUS, also useful for FAG)
-- the next F_STATUS values are used for FAU.F_STATUS and FAG.F_STATUS in the same way
F_STATUS_UNSCHEDULED        CONSTANT FAU.F_STATUS%TYPE := 'UR'; -- unscheduled
F_STATUS_UNSCHEDULEDMAT     CONSTANT FAU.F_STATUS%TYPE := 'UA'; -- unscheduled, material allocated
F_STATUS_APPROVED           CONSTANT FAU.F_STATUS%TYPE := 'BR'; -- scheduled, approved
F_STATUS_MATALLOCATED       CONSTANT FAU.F_STATUS%TYPE := 'BA'; -- Material allocated
F_STATUS_REL4SEQUENCING     CONSTANT FAU.F_STATUS%TYPE := 'BL'; -- Released for sequencing
F_STATUS_SEQUENCED          CONSTANT FAU.F_STATUS%TYPE := 'BS'; -- Sequenced
F_STATUS_PRODUCTION         CONSTANT FAU.F_STATUS%TYPE := 'BP'; -- Production
F_STATUS_TECHNCLOSED        CONSTANT FAU.F_STATUS%TYPE := 'ET'; -- Technical Closed

-- F_STATUS used for SMP
F_STATUS_SMP_UNSCHEDULED    CONSTANT FAU.F_STATUS%TYPE := 'UI'; -- unscheduled
F_STATUS_SMP_SEQUENCED      CONSTANT FAU.F_STATUS%TYPE := 'BI'; -- Sequenced
F_STATUS_SMP_PRODUCTION     CONSTANT FAU.F_STATUS%TYPE := 'BW'; -- Production
F_STATUS_SMP_TECHNCLOSED    CONSTANT FAU.F_STATUS%TYPE := 'EC'; -- Technical Closed
F_STATUS_SMP_UNDONE         CONSTANT FAU.F_STATUS%TYPE := 'EU'; -- Undone

-- the next F_STATUS values are used for FAU.F_STATUS only
F_STATUS_PARTLYCLOSED       CONSTANT FAU.F_STATUS%TYPE := 'BC'; -- Partly closed
F_STATUS_CLOSED             CONSTANT FAU.F_STATUS%TYPE := 'EA'; -- Closed
-- F_STATUS_DEFERRED           CONSTANT FAU.F_STATUS%TYPE := 'E?'; -- Demand will not be considerd by APS despite sys_kz='A'

-- the following status values are used by kmpPOVerify for checking the allowance
-- of structural changes. Each constant contains the list of the status which are
-- allowed for the corresponding operation, seperated by ","
--
ALLOWEDF_STATUS4DELETEFAU   CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED      ||','||
                                                      F_STATUS_TECHNCLOSED      ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4INSERTFAG   CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
/* should be avoided if possible */                   F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
/* should be avoided if possible */                   F_STATUS_MATALLOCATED  ||','||
/* should be avoided if possible */                   F_STATUS_REL4SEQUENCING||','||
/* should be avoided if possible */                   F_STATUS_SEQUENCED        ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4MOVEFAG     CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
/* should be avoided if possible */                   F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
/* should be avoided if possible */                   F_STATUS_MATALLOCATED  ||','||
/* should be avoided if possible */                   F_STATUS_REL4SEQUENCING||','||
/* should be avoided if possible */                   F_STATUS_SEQUENCED        ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4DELETEFAG   CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
                                                      F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
                                                      F_STATUS_MATALLOCATED  ||','||
/* should be avoided if possible */                   F_STATUS_REL4SEQUENCING||','||
/* should be avoided if possible */                   F_STATUS_SEQUENCED        ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4INSERTFAGVP CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
                                                      F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
                                                      F_STATUS_MATALLOCATED  ||','||
                                                      F_STATUS_REL4SEQUENCING||','||
                                                      F_STATUS_SEQUENCED     ||','||
                                                      F_STATUS_PRODUCTION       ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4DELETEFAGVP CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
                                                      F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
                                                      F_STATUS_MATALLOCATED  ||','||
                                                      F_STATUS_REL4SEQUENCING||','||
                                                      F_STATUS_SEQUENCED        ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4INSERTFAGR  CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
                                                      F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
                                                      F_STATUS_MATALLOCATED  ||','||
                                                      F_STATUS_REL4SEQUENCING||','||
                                                      F_STATUS_SEQUENCED     ||','||
                                                      F_STATUS_PRODUCTION       ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

ALLOWEDF_STATUS4DELETEFAGR  CONSTANT VARCHAR2(100) := F_STATUS_UNSCHEDULED   ||','||
                                                      F_STATUS_UNSCHEDULEDMAT||','||
                                                      F_STATUS_APPROVED      ||','||
                                                      F_STATUS_MATALLOCATED  ||','||
                                                      F_STATUS_REL4SEQUENCING||','||
                                                      F_STATUS_SEQUENCED     ||','||
                                                      F_STATUS_PRODUCTION       ||','||
                                                      F_STATUS_SMP_UNSCHEDULED  ||','||
                                                      F_STATUS_SMP_SEQUENCED    ||','||
                                                      F_STATUS_SMP_PRODUCTION   ||','||
                                                      F_STATUS_SMP_TECHNCLOSED  ||','||
                                                      F_STATUS_SMP_UNDONE;

-- order types
FA_TYP_PRODUKTIONSAUFTRAG   CONSTANT FAU.FA_TYP%TYPE := 'PR';
FA_TYP_ANFRAGE              CONSTANT FAU.FA_TYP%TYPE := 'AF';
FA_TYP_RESERVIERUNG         CONSTANT FAU.FA_TYP%TYPE := 'RV';
FA_TYP_PRODFAU_LAGER        CONSTANT FAU.FA_TYP%TYPE := 'PL';
FA_TYP_NACHARBEIT_PRODFAU   CONSTANT FAU.FA_TYP%TYPE := 'NP';
FA_TYP_NACHARBEIT_LAGER     CONSTANT FAU.FA_TYP%TYPE := 'NL';
FA_TYP_CONDITIONAL_RELEASE  CONSTANT FAU.FA_TYP%TYPE := 'CR';
FA_TYP_LOADING              CONSTANT FAU.FA_TYP%TYPE := 'LD';
FA_TYP_PLANAUFTRAG          CONSTANT FAU.FA_TYP%TYPE := 'PP';
FA_TYP_HEAT                 CONSTANT FAU.FA_TYP%TYPE := 'HT';

-- these constants are used for the final FAG (e.g. 'Ready for Delivery', 'Quality Control')
AGTYP_FINAL                 CONSTANT FAG.AGTYP%TYPE    := '9950';
AG_ID_FINAL                 CONSTANT FAG.AG_ID%TYPE    := '990';
ANLAGE_FINAL                CONSTANT FAGVP.ANLAGE%TYPE := 'QC';
-- constants for allowing structure change with FINAL
ERPRUECKMELDENR_FINAL       CONSTANT FAG.ERPRUECKMELDENR%TYPE := 'FINAL';
ERPVORGANGSNR_FINAL         CONSTANT FAG.ERPVORGANGSNR%TYPE   := 'FINAL';

-- this constant controls if all compared attributes are logged in the table
-- POChangeLog (=TRUE) or if only changed values are logged (=FALSE)
POCHANGELOG_ALL             CONSTANT BOOLEAN := FALSE;

-- in the table POLSTATEFIND these actions are used to determine the new f_status
-- via procedures
ACTION_MATALLOCATE          CONSTANT POLSTATEFIND.ACTION%TYPE := 'MatAllocate';
ACTION_MATDEALLOCATE        CONSTANT POLSTATEFIND.ACTION%TYPE := 'MatDeAllocate';
ACTION_FAGSEQUENCED         CONSTANT POLSTATEFIND.ACTION%TYPE := 'FAGSequenced';
ACTION_FAGUNSEQUENCED       CONSTANT POLSTATEFIND.ACTION%TYPE := 'FAGUnSequenced';
ACTION_REOPENPO             CONSTANT POLSTATEFIND.ACTION%TYPE := 'ReopenPO';

AUFTRAGSART_MTO             CONSTANT FAU.AUFTRAGSART%TYPE  := 'P';    -- make to order (normal order)
-- Project constants to determine, if production order weight balance during charging
--  and discharging process is to be saved in MAT for the scheduled material.
-- FALSE: Do not save the weight balance in the MAT for the scheduled material
-- TRUE : Save the weight balance in the MAT for the scheduled material
--
-- Projektkonstante zur Steuerung, ob die Gewichtsbilanz zum Fertigungsauftrag
-- beim An- und Abbinden im Planmaterial in MAT gepflegt werden soll.
-- FALSE: Gewichtsbilanz zum Fertigungsauftrag NICHT im Planmaterial in MAT pflegen
-- TRUE : Gewichtsbilanz zum Fertigungsauftrag im Planmaterial in MAT pflegen
FAUBilanzInPlanMAT BOOLEAN := FALSE;

-- Project constants to determine, if production order weight balance during charging
-- and discharging process is to be saved in production order (FAU) itself.
-- FALSE: Do not save the weight balance in the FAU itself
-- TRUE : Save the weight balance in the FAU itself
--
-- Projektkonstante zur Steuerung, ob die Gewichtsbilanz zum Fertigungsauftrag
-- beim An- und Abbinden im FAU selbst gepflegt werden soll.
-- FALSE: Gewichtsbilanz zum Fertigungsauftrag NICHT im FAU selbst pflegen
-- TRUE : Gewichtsbilanz zum Fertigungsauftrag im FAU selbst pflegen
FAUBilanzInFAU BOOLEAN := TRUE;

-- For problem analysis it will be very useful to log to the complete POChains
-- before and after transforming and also before and after verifying. But in
-- normal situation it produces lots of unneded logging information.
--
-- With the following parameters you can control the logging behaviour.
-- If the parameter is set to FALSE, the logging at the corresponding place
-- is suppressed.
LOGPOCHAIN_BEFORETRANSFORM BOOLEAN := TRUE;
LOGPOCHAIN_AFTERTRANSFORM  BOOLEAN := TRUE;
LOGPOCHAIN_BEFOREVERIFY    BOOLEAN := TRUE;
LOGPOCHAIN_AFTERVERIFY     BOOLEAN := TRUE;

-- predefined subsystems (sender subsystems)
POL_FEHLER_TYP             CONSTANT VARCHAR2(10) := 'POLBlock';

-- global types
-- ------------

-- global variables
-- -----------------

-- ===========================================================================
END entPOLDefPrj;



/

