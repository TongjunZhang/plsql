CREATE OR REPLACE PACKAGE gloPrj AS
-- ===========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- PACKAGE:     gloPrj
--
-- DESCRIPTION: General constants types variables and services for the project.
--
-- HISTORY:     us  2008-09-25 change J->Y
--              hb  2009-11-03 adaptions to use current base4ora delivery
--              mma 2012-07-10 PES/WTM versions merged into one GLOBAL version
--
-- last update $Author: LCMiao $ $Date:: 2013-12-06 10:17:52 +0800 #$
--
-- ===========================================================================


-- General constants
-- -----------------

-- Constants defining project's components used
-- --------------------------------------------
SYSTEM_GLO              CONSTANT GLO_MSG.SYSTEM%TYPE := 'GLO';
-- PRJ is default when not otherwise defined
SYSTEM_PRJ              CONSTANT GLO_MSG.SYSTEM%TYPE := 'PRJ';
SYSTEM_PES              CONSTANT GLO_MSG.SYSTEM%TYPE := 'PES';
SYSTEM_SAP              CONSTANT GLO_MSG.SYSTEM%TYPE := 'SAP';
SYSTEM_ERP              CONSTANT GLO_MSG.SYSTEM%TYPE := 'ERP';
SYSTEM_YARD             CONSTANT GLO_MSG.SYSTEM%TYPE := 'YARD';
SYSTEM_DYN              CONSTANT GLO_MSG.SYSTEM%TYPE := 'DYN';
SYSTEM_WTM              CONSTANT GLO_MSG.SYSTEM%TYPE := 'WTM';
SYSTEM_CTS              CONSTANT GLO_MSG.SYSTEM%TYPE := 'CTS';

-- Constants for Initiators (who/what has triggered the call or function)
-- ----------------------------------------------------------------------
-- Note: merged from gloPrj-version from WTM (for context information)
SUBTYPE typInitiator IS VARCHAR2(30 CHAR);
INITIATOR_ADMIN         CONSTANT typInitiator := 'ADMIN';
INITIATOR_DIALOG        CONSTANT typInitiator := 'DIALOG';
INITIATOR_PES           CONSTANT typInitiator := 'PES';
INITIATOR_CTS           CONSTANT typInitiator := 'CTS';
INITIATOR_MDE           CONSTANT typInitiator := 'MDE';
INITIATOR_ERP           CONSTANT typInitiator := 'ERP';
INITIATOR_WTM           CONSTANT typInitiator := 'WTM';

-- Constants and types used for project's processes
-- ------------------------------------------------

SUBTYPE typProcName IS GLO_PROC.ProcName%TYPE;

-- <<< PRJ-CUSTOMIZE >>> process prefix: e.g. 'CHTPZ' for process CHTPZ_WTM_ARB
--PROC_PREFIX         CONSTANT typProcName := 'PSI';
PROC_PREFIX         CONSTANT typProcName := 'VAMA';

-- !!!!! ATTENTION !!!!!
-- TODO: Temporary this merged version includes still PES/WTM specific prefixes
--       in constant definitions (for compatibility with current environment).
--       But in future, the common prefix (PSI) should be used instead!
--       => This ensures that we will have no duplicate process names when all
--          modules are running in same project!
--       => However, component specific constants should move into component-
--          specific packages! (e.g. gloDefXXXPrj) but ALL using common prefix!
--       Example:
--        PROC_PES_CallSIV    CONSTANT typProcName := PROC_PREFIX||'_CALLSIV';
--
--       But for this, the standard process configuration needs to be adjusted,
--       therefore this step is postponed until standard configuration(s)
--       has been adjusted!

-- ========== Processnames (PES standard)

PROC_PES_CallSIV    CONSTANT typProcName := 'PES_CALLSIV';

-- ========== Processnames (WTM standard)

-- @deprecated (for downward compatibility, use component-specific packages!)

-- Transport execution general (coil, pallets, anything not fitting other TRA_EXEC)
PROC_TRA_EXEC       CONSTANT typProcName := 'WTM_TRA_EXEC';
PROC_TRA_AGENT      CONSTANT typProcName := 'WTM_TRA_AGENT';

-- WTM-Interface to CTS
PROC_CTS_GEN        CONSTANT typProcName := 'WTM_CTS_GEN';
PROC_CTS_ARB        CONSTANT typProcName := 'WTM_CTS_ARB';
--PROC_CTS_S          CONSTANT typProcName := 'WTM_CTS_S';
--PROC_CTS_R          CONSTANT typProcName := 'WTM_CTS_R';

-- WTM-Interface to PES
PROC_PES_GEN        CONSTANT typProcName := 'WTM_PES_GEN';
PROC_PES_ARB        CONSTANT typProcName := 'WTM_PES_ARB';
--PROC_PES_S          CONSTANT typProcName := 'WTM_PES_S';
--PROC_PES_E          CONSTANT typProcName := 'WTM_PES_R';

-- Other processes
PROC_CYCLIC         CONSTANT typProcName := 'WTM_CYCLIC';
PROC_MDE            CONSTANT typProcName := 'WTM_MDE';

-- ========== Processnames (project-specific)

--PROC_XXX            CONSTANT typProcName := PROC_PREFIX||'_XXX';
--lchang 2013-10-22 added
VAMA_PLTCM_GEN      CONSTANT typProcName := 'VAMA_PLTCM_GEN';
VAMA_PLTCM_ARB      CONSTANT typProcName := 'VAMA_PLTCM_ARB';

--lchang 2013-10-22 added
VAMA_RSMS_GEN       CONSTANT typProcName := 'VAMA_RSMS_GEN';
VAMA_RSMS_ARB       CONSTANT typProcName := 'VAMA_RSMS_ARB';

VAMA_CAL_GEN        CONSTANT typProcName := 'VAMA_CAL_GEN';
VAMA_CAL_ARB        CONSTANT typProcName := 'VAMA_CAL_ARB';

VAMA_CGL_GEN        CONSTANT typProcName := 'VAMA_CGL_GEN';
VAMA_CGL_ARB        CONSTANT typProcName := 'VAMA_CGL_ARB';

--Li Jiasong 2013-11-26 add
VAMA_PCKGL_GEN      CONSTANT typProcName := 'VAMA_PCKGL_GEN';
VAMA_PCKGL_ARB      CONSTANT typProcName := 'VAMA_PCKGL_ARB';

VAMA_RCL_GEN        CONSTANT typProcName := 'VAMA_RCL_GEN';
VAMA_RCL_ARB        CONSTANT typProcName := 'VAMA_RCL_ARB';

--xp 2013-12-02 add
VAMA_OD_GEN         CONSTANT typProcName := 'VAMA_OD_GEN';
VAMA_OD_ARB         CONSTANT typProcName := 'VAMA_OD_ARB';

-- Type definition for handling isNewTransaction()
SUBTYPE typTransactionId IS VARCHAR2(255);


-- ===========================================================================
--
-- PROCEDURE:   initClient
--
-- DESCRIPTION: Initialisation of the dialog application.
--
-- Setting the process- and username. Initializes logging, message system
--
-- ===========================================================================
-- @deprecated (use gloAppPrj.initApp only!)
PROCEDURE initClient(
  pi_ProcName           IN      VARCHAR2,
  pi_UserName           IN      VARCHAR2 := NULL);

-- ===========================================================================
--
-- FUNCTION:    isNewTransaction
--
-- DESCRIPTION: Verifies, if a new transaction is running
--
--              This methode uses the function
--              dbms_transaction.local_transaction_id()
--
--              pio_TransId2PrevCall must contain the transaction-id of
--              the previous call of this methode (the current transaction-id
--              will be returned). The caller must store the returned
--              transaction-id for the next call (e.g. package-global).
--
--              Note!!!
--              For each different Context this methode is used, the caller
--              must store the transaction-id separately (otherwise the caller
--              A gets TRUE and after that caller B gets FALSE, although when
--              it is in the context of B a new transaction).
--
--              Attention!!!
--              If no transaction is running, a new one will be initiated!
--
-- EXCEPTIONS:  none
--
-- HISTORY:     mma 2003-02-11 created
--
-- ===========================================================================
-- @deprecated (use new base4ora method gloSession.isNewTransaction instead)
FUNCTION isNewTransaction (
  pio_TransId2PrevCall    IN OUT    typTransactionId)
 RETURN BOOLEAN;

-- ===========================================================================
END gloPrj;
/
