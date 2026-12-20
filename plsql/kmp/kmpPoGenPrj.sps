CREATE OR REPLACE PACKAGE kmpPoGenPrj AS
-- ===========================================================================
-- Copyright (C) 2013 PSI Metals
--
-- PACKAGE:      kmpPoGenPrj
--
-- DESCRIPTION:  creates a production orders (FAU) or multiple prod. orders for multiple
--               production areas from a customer order position (TAP/TAUP)
--
-- HISTORY:      VVereschahin 22.04.2008 erstellt
--
-- ===========================================================================

-- global constants
-- ----------------

  SUBSYSTEM_FAGEN constant varchar2(10) := 'FAGEN';

-- global types
-- -----------

-- global variables
-- ----------------

-- ===========================================================================
--
-- PROCEDURE:    createPOFromFAU_ST
--
-- DESCRIPTION   Only to be used for non rework production orders.
--               Builds the production order head out the FAU_ST.
--               Afterwards createPOFromFAU is called to create the PO structure
--
-- HISTORIE:     UWE 27.11.2012 created
--
-- ===========================================================================
PROCEDURE createPOFromFAU_ST (
  pi_FAU_ST_ID      IN     FAU_ST.FAU_ST_ID%TYPE
 ,pi_FAU_ST_VERSION IN     FAU_ST.FAU_ST_VERSION%TYPE
 ,pi_AGEW_SOLL      IN     FAU.AGEW_SOLL%TYPE
 ,pi_OUTNOPCSTGT    IN     FAU.OUTNOPCSTGT%TYPE
 ,pi_TERMIN_FL_SOLL IN     FAU.TERMIN_FL_SOLL%TYPE
 ,pi_AU_NR          IN     FAU.AU_NR%TYPE := NULL
 ,pi_TAPVERSION     IN     FAU.TAPVERSION%TYPE := NULL
 ,pi_UPOS_NR        IN     FAU.UPOS_NR%TYPE := NULL
 ,pio_EK            IN OUT gloDefPrj.typEreigniskontextPrj);

-- ===========================================================================
--
-- PROCEDURE:    createFAU_STfromPO_ST
--
-- DESCRIPTION:
--
-- HISTORIE:     lx  01.10.2013 created
--
-- ===========================================================================
PROCEDURE createFAU_STfromPO (
  pi_FA_NR  IN FAU.FA_NR%TYPE);

---- ===========================================================================
----
---- PROCEDURE:    copyDemandItemCharsToPPARs
----
---- DESCRIPTION:
----
---- HISTORIE:     lx  04.11.2013 created
----
---- ===========================================================================
--PROCEDURE copyDemandItemCharsToPPARs (
--  pi_FAU  IN FAU%ROWTYPE,
--  pi_EK   IN gloDefPrj.typEreigniskontextPrj);
--
-- ===========================================================================
--
-- PROCEDURE:    copyDemandItemCharsToPPARs
--
-- DESCRIPTION:
--
-- HISTORIE:     lx  08.12.2013 created
--
-- ===========================================================================
PROCEDURE createMPofromPlanedPo (
  pi_PLFA_NR  IN FAU.FA_NR%TYPE,
  pi_ME_ID    IN MAT.ME_ID%TYPE,
  pio_EK      IN OUT gloDefPrj.typEreigniskontextPrj);

---- ===========================================================================
END kmpPoGenPrj;
/
