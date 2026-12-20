CREATE OR REPLACE PACKAGE kmpPLTCMArbPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpPLTCMArbPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   processTlgReqPDIPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqPDIPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqSeqPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqSeqPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgHeaderTlg
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgHeaderTlg(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgProRepPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgProRepPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgReqRolPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgReqRolPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgLinEntPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgLinEntPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgChargePLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgChargePLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDelRepPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDelRepPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgDisplacPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgDisplacPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgShiConPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgShiConPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgARPConPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgARPConPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgRolChaPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRolChaPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgRemCoiPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgRemCoiPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgStoImgPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgStoImgPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgIIInspPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgIIInspPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   processTlgHeaChkPLTCM2MES
--
-- DESCRIPTION:
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE processTlgHeaChkPLTCM2MES(
  pi_TlgType IN gloTlg.typTlgType,
  pi_TlgData IN gloTlg.typTlgData,
  pi_Date IN DATE
)
;

-- ===========================================================================
-- PROCEDURE:   ErrorHandler
--
-- DESCRIPTION: Allgemeiner Fehlerhandler
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE ErrorHandler(
  pi_SQLCode IN INTEGER,
  pi_ErrMesg IN VARCHAR2,
  pi_TlgType IN gloTlg.typTlgType,
  pi_Data IN gloTlg.typTlgData,
  pi_DTCreated IN DATE
)
;

END;
/
