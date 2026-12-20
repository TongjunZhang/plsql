CREATE OR REPLACE PACKAGE kmpFinishedGoodsPESPrj AS
-- ===========================================================================
--              Copyright (C) 2008 PSI BT
--
-- PACKAGE:     kmpFinishedGoodsPESPrj
--
-- DESCRIPTION:
--
-- HISTORY:     CWandrei 09.09.2013 first implementation
--
-- last update $Author: LCMiao $ $Date: 2013-12-02 17:05:21 +0800 (周一, 02 十二月 2013) $ $Revision: 1275 $
--
-- ===========================================================================

-- Global constants
-- ------------------

-- Global types
-- -------------

-- Global variables
-- -----------------

-- =========================================================================
--
-- PROCEDURE:   deallocate
--
-- DESCRIPTION: This procedure "deallocates" a finished material from the corresponding
--              SOI. That means that the material is deallocated from the PR-PO (if it
--              is still there at the FUD step) and the demand of the PR-PO is increased
--              by reducing AGew_Ist/OutNoPcsAct/OutLengthAct.
--
--              Exceptions are raised when
--                - material is not finished good
--                - material is allocated to PR-PO but not to an FUD (QM) step
--
-- PRECONDITION:
--
-- SEE:
--
-- @param pi_ME_ID   ME_ID of the material which should be deallocated
-- @param pio_EK     Eventcontext
--
-- @throws gloErr4GLO.RaiseOperationNotApplicable
--
-- =========================================================================
PROCEDURE deallocate (
  pi_ME_ID  IN      Mat.ME_ID%TYPE
 ,pio_EK    IN OUT  gloDefPrj.typEreigniskontextPrj
 );

-- =========================================================================
--
-- PROCEDURE:   reallocate
--
-- DESCRIPTION: This procedure "reallocates" a finished material from the corresponding
--              SOI to another SOI. That means that the material is first deallocated
--              from the PR-PO (if it is still there at the FUD step) and the demand of
--              the PR-PO is increased by reducing AGew_Ist/OutNoPcsAct/OutLengthAct.
--
--              After that the material is allocated to the PR-PO of the new SOI at the
--              FUD (QM) step.
--
--              Exceptions are raised when
--                - material is not finished good
--                - material is allocated to PR-PO but not to an FUD (QM) step
--                - material is blocked
--                - no active PR-PO found for the new SOI
--                - no FUD (QM) step found in the PR-PO for the new SOI
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:     cw 2013-09-09 created
--
-- @param pi_ME_ID    ME_ID of the material which should be deallocated
-- @param pi_AU_Nr    AU_NR of the SOI where the material should be allocated to
-- @param pi_Upos_Nr  UPos_Nr of the SOI where the material should be allocated to
-- @param pio_EK      Eventcontext
--
-- @throws gloErr4GLO.RaiseOperationNotApplicable
--
-- =========================================================================
PROCEDURE reallocate (
  pi_ME_ID    IN      Mat.ME_ID%TYPE
 ,pi_AU_Nr    IN      FAU.AU_Nr%TYPE
 ,pi_Upos_Nr  IN      FAU.Upos_Nr%TYPE
 ,pio_EK      IN OUT  gloDefPrj.typEreigniskontextPrj
 );

-- ===========================================================================
END kmpFinishedGoodsPESPrj;

