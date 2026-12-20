CREATE OR REPLACE PACKAGE kmpPLTCMGenPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpPLTCMGenPrj
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   callSendHeaderTlg
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendHeaderTlg(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendLabResMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendLabResMES2PLTCM(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendHeaChkMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendHeaChkMES2PLTCM

;

-- ===========================================================================
-- PROCEDURE:   callSendAckLENMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckLENMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckRmCMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckRmCMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckChaMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckChaMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckDisMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckDisMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckIISMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckIISMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckPDOMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckPDOMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState
)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckDTMMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckDTMMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckConMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckConMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckARPMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckARPMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckRoCMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckRoCMES2PLTCM(
  pi_SeqNo     IN VARCHAR2,
  pi_AckState  IN gloTlgL2Prj.typTlgAckState)
;

-- ===========================================================================
-- PROCEDURE:   callSendRolDatMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE SendRolDatMES2PLTCM(
  pi_Tlg IN OUT TlgMESxPLTCM.TRolDatMES2PLTCM
)
;

-- ===========================================================================
-- PROCEDURE:   callSendRLSPDIMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Process data
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendRLSPDIMES2PLTCM(
  pi_Coil_Id IN VARCHAR2,
  pi_Line    IN ANLAGE.ANLAGE%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendRLSSeqMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von line sequence
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendRLSSeqMES2PLTCM(
  pi_Line  IN ANLAGE.ANLAGE%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendReqSTIMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von Request stock image
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendReqSTIMES2PLTCM(
  pi_Field  IN FELD.FELDBEZ%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendAckPDIMES2PLTCM
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE callSendAckPDIMES2PLTCM(
   pi_Coil_Id IN VARCHAR2,
   pi_Line    IN ANLAGE.ANLAGE%TYPE)

;

-- ===========================================================================
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Sendeauftrag abhaengig vom Code weiterleiten
--
-- HISTORY:     Generated on Fri Oct 18 14:29:49 CST 2013
--
-- ===========================================================================
PROCEDURE dispatch(
  pi_Ide IN INTEGER,
  pi_Code IN gloIPC.typMesgCode,
  pi_Data IN gloIPC.typMesgBuf,
  pi_Sender IN gloIPC.typIPCName,
  pi_Prio IN INTEGER,
  pi_DTCreated IN DATE
)
;

END;

/
