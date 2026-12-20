CREATE OR REPLACE PACKAGE dlgGAMatQMPESprj AS
-- ===========================================================================
-- Copyright (C) 2013 PSI Metals
--
-- PACKAGE:      dlgGAMatQMPESprj
--
-- DESCRIPTION:
--
-- BESCHREIBUNG: Diese Package ist zustig
--
-- Remark:       Package responsible for generic actions of Quality
--
-- USAGE EXAMPLE:
--
-- HISTORY:     mpoh 7.8.2013 CREATED
--
-- last update $Author: jli $ $Date: 2013-11-29 18:48:43 +0800 (周五, 29 十一月 2013) $ $Revision: 1254 $
--
-- ===========================================================================
--
-- Globale Konstanten
-- ------------------
--
-- Globale Typen
-- -------------
--
-- Globale Variablen
-- -----------------
--

-- =========================================================================
--
-- PROCEDURE:     checkPcQmScrap
--
-- DESCRIPTION:   Generic action handler type CheckAndReadBeforeMapping
--                for action id PC.QMSCRAP
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       mpoh  2013-07-26 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkPcQmScrap (
  pi_DlgContext IN TypRDlgContext4Metals
);

-- =========================================================================
--
-- PROCEDURE:     handlePcQmScrap
--
-- DESCRIPTION:   Generic action handler type Perform
--                for action id PC.QMSCRAP
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       spo  2013-07-26 Created
--
-- pi_DlgContext      dialog context -> see comment to TypRDlgContext4Metals
-- pio_DlgResult      dialog result  -> see comment to TypTDlgResult4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handlePcQmScrap (
  pi_DlgContext  IN     TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);

-- =========================================================================
--
-- PROCEDURE:     checkPcQmDispo
--
-- DESCRIPTION:   Generic action handler type CheckAndReadBeforeMapping
--                for action id PC.QMDISPO
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       mpoh  2013-07-26 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkPcQmDispo (
  pi_DlgContext IN TypRDlgContext4Metals
);

-- =========================================================================
--
-- PROCEDURE:     checkPcQmDerogation
--
-- DESCRIPTION:   Generic action handler type CheckAndReadBeforeMapping
--                for action id PC.QMDerogation
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       jli  2013-11-29 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkPcQmDerogation (
  pi_DlgContext IN TypRDlgContext4Metals
);

-- =========================================================================
--
-- PROCEDURE:     handlePcQmDispo
--
-- DESCRIPTION:   Generic action handler type Perform
--                for action id PC.QMDISPO
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       spo  2013-07-26 Created
--
-- pi_DlgContext      dialog context -> see comment to TypRDlgContext4Metals
-- pio_DlgResult      dialog result  -> see comment to TypTDlgResult4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handlePcQmDispo (
  pi_DlgContext  IN     TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);

-- =========================================================================
--
-- PROCEDURE:     handlePcQmDerogation
--
-- DESCRIPTION:   Generic action handler type Perform
--                for action id PC.QMDISPO
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       jli  2013-11-29 Created
--
-- pi_DlgContext      dialog context -> see comment to TypRDlgContext4Metals
-- pio_DlgResult      dialog result  -> see comment to TypTDlgResult4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handlePcQmDerogation (
  pi_DlgContext  IN     TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);

-- =========================================================================
--
-- PROCEDURE:     checkPcQmRegrade
--
-- DESCRIPTION:   Generic action handler type CheckAndReadBeforeMapping
--                for action id QMGRADING
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       spo  2013-07-04 Created
--
-- @param pi_DlgContext        dialog context -> see comment to TypRDlgContext4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE checkPcQmRegrade (
  pi_DlgContext IN TypRDlgContext4Metals
);

-- =========================================================================
--
-- PROCEDURE:     handlePcQmRegrade
--
-- DESCRIPTION:   Generic action handler type Perform
--                for action id QMGRADING
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       spo  2013-07-04 Created
--
-- pi_DlgContext      dialog context -> see comment to TypRDlgContext4Metals
-- pio_DlgResult      dialog result  -> see comment to TypTDlgResult4Metals
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
PROCEDURE handlePcQmRegrade (
  pi_DlgContext  IN     TypRDlgContext4Metals,
  pio_DlgResult  IN OUT TypTDlgResult4Metals
);

-- =========================================================================
--
-- PROCEDURE:     allowed4Scrap
--
-- DESCRIPTION:   checks if a material with ME_ID is allowed for scrapping
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       mpoh  31.7.2013
--
-- pi_MeId        ME_ID of the material to check
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
FUNCTION allowed4Scrap(
  pi_MeId   IN MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:     allowed4Dispo
--
-- DESCRIPTION:   checks if a material with ME_ID is allowed for disposition
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       mpoh  31.7.2013
--
-- pi_MeId        ME_ID of the material to check
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
FUNCTION allowed4Dispo(
  pi_MeId   IN MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:     allowed4Derogation
--
-- DESCRIPTION:   checks if a material with ME_ID is allowed for Derogation
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       jli 2013-11-29
--
-- pi_MeId        ME_ID of the material to check
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
FUNCTION allowed4Derogation(
  pi_MeId   IN MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- =========================================================================
--
-- PROCEDURE:     allowed4Regrade
--
-- DESCRIPTION:   checks if a material with ME_ID is allowed for regrading
--
-- PRECONDITION:
--
-- SEE:
--
-- HISTORY:       mpoh  31.7.2013
--
-- pi_MeId        ME_ID of the material to check
--
-- @throws none
-- @throws gloErr4<SYSTEM>.<ExceptionName>
--          <edit description for exception here>
--
-- =========================================================================
FUNCTION allowed4Regrade(
  pi_MeId   IN MAT.ME_ID%TYPE
)
RETURN VARCHAR2;

-- ===========================================================================
END dlgGAMatQMPESprj;
/


