CREATE OR REPLACE PACKAGE dlgIngotManPESPrj AS
-- ===========================================================================
-- Copyright (C) 2013 PSI Metals
--
-- PACKAGE:      dlgIngotManPESPrj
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
-- last update $Author: jfan $ $Date: 2013-12-09 14:54:59 +0800 (周一, 09 十二月 2013) $ $Revision: 1352 $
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
-- ===========================================================================
--
-- PROCEDURE:    changeIngotsPos
--
-- Description:  transfer ingots to the given location.
--
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE changeIngotsPos(
 pi_ME_IDs           IN   TypTMeId,
 pi_Location         IN   TyprLagerort,
 pi_LVU              IN   Lager.LVU%TYPE,
 pi_EventContext     IN   TyprEreigniskontextPrj,
 pi_EventAttributes  IN   TyptEreignisattribute
 );

-- ===========================================================================
--
-- PROCEDURE:    changeIngotPos
--
-- Description:  transfer one ingot to the given location.
--
--
-- EXCEPTION:
--
-- ===========================================================================
PROCEDURE changeIngotPos(
 pi_ME_ID            IN   MAT.ME_ID%TYPE,
 pi_Location         IN   TyprLagerort,
 pi_LVU              IN   Lager.LVU%TYPE,
 pi_EventContext     IN   TyprEreigniskontextPrj,
 pi_EventAttributes  IN   TyptEreignisattribute
 );

-- ===========================================================================
--
-- PROCEDURE:    bookOutIngot
--
-- Description:  books a ingot out
--
--               Bucht das Material aus.
--
-- EXCEPTION:    not yet defined
--
--
-- ===========================================================================
PROCEDURE bookOutIngot(
 pi_ME_ID             IN   MAT.ME_ID%TYPE,
 pi_EventContext      IN   TyprEreigniskontextPrj,
 pi_EventAttributes   IN   TyptEreignisattribute
 );

-- ===========================================================================
--
-- PROCEDURE:    cancelIngotReceipt
--
-- Description:  cancels the event 'receipt' for the ME_ID
--
-- History:      mr 19.02.2008 creation
--
-- ===========================================================================
PROCEDURE cancelIngotReceipt(
 pi_ME_ID                     IN  Mat.ME_ID%TYPE,  -- necessary: Identification of material to cancel receipt
 pi_EK                        IN  TyprEreigniskontextPrj := NULL,
 pi_Ereignisattribute         IN  TyptEreignisattribute := NULL
);

-- ===========================================================================
END dlgIngotManPESPrj;
/


