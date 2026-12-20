CREATE OR REPLACE PACKAGE entAnlagePESPrj AS
-- ===========================================================================
--
-- PACKAGE:      entAnlagePESPrj
--
-- BESCHREIBUNG: project specific utilities to line(table Anlage) and
--
-- HISTORIE:     gs 05.08.09 creation
--
-- last update $Author: Lchang $ $Date:: 2013-11-20 16:26:40 +0800 #$ $Revision: 1121 $
--
-- ===========================================================================

-- Global Constants
-- ----------------
-- ===========================================================================
--
-- FUNCTION:     cscope
--
-- BESCHREIBUNG: Bildet den zur Anlage passenden Scope entsprechend
--               den zugehoerigen Eintraegen in SVA
--
-- DESCRIPTION: Creates a fitting operating scope of a production line
--              according to the entries in the SVA.
--
-- HISTORIE:     Slw  04.06.03 Ersterstellung
--               mme  27.06.06 Verschoben aus jetzt geloeschtem kmpToolsPESprj
--                             Moved to kmpUtilsPES from the delete kmpToolsPESprj
--               gs   05.08.09 issue 736: Verschoben aus kmpUtilsPES
--                             Moved here from the delete kmpUtilsPES
--
-- ===========================================================================
FUNCTION cscope
  (pi_Anlage Anlage.Anlage%TYPE)
RETURN VARCHAR2;



-- ===========================================================================
--
-- FUNCTION:     GetMESAnlage2L2
--
-- BESCHREIBUNG:
--
-- DESCRIPTION:
--
-- HISTORIE:
--
--
-- ===========================================================================
FUNCTION GetMESAnlage2L2(pi_AnlageL2 ANLAGEMAPPING2L2.ANLAGEL2%TYPE)
RETURN ANLAGEMAPPING2L2.ANLAGEMES%TYPE;
-- ===========================================================================
--
-- FUNCTION:     GetL2Anlage2MES
--
-- BESCHREIBUNG:
--
-- DESCRIPTION:
--
-- HISTORIE:
--
--
-- ===========================================================================
FUNCTION GetL2Anlage2MES(pi_AnlageMES ANLAGEMAPPING2L2.ANLAGEMES%TYPE)
RETURN ANLAGEMAPPING2L2.ANLAGEL2%TYPE;
--
-- ===========================================================================

END entAnlagePESPrj;


/
