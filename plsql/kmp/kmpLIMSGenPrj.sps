CREATE OR REPLACE PACKAGE kmpLIMSGenPrj
AS
-- ===========================================================================
-- PACKAGE:     kmpMESxLIMSGen
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   callSendInsChar2LIMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE callSendInsChar2LIMS(
  pi_SampleID IN SAMP_MAT.SAMP_IDENT%TYPE,
  pi_RelID    IN NUMBER
)
;

-- ===========================================================================
-- PROCEDURE:   callSendReqResults2LIMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE callSendReqResults2LIMS(
  pi_SampleID IN SAMP_MAT.SAMP_IDENT%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendSampleTaken2LIMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE callSendSampleTaken2LIMS(
  pi_SampleID IN SAMP_MAT.SAMP_IDENT%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendSampleMedium2LIMS
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE callSendSampleMedium2LIMS(
  pi_SampleID IN SAMP_MAT.SAMP_IDENT%TYPE
)
;

-- ===========================================================================
-- PROCEDURE:   callSendHeaderTlg
--
-- DESCRIPTION: Asynchr. Beauftragung zum Erstellen von
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
--
-- ===========================================================================
PROCEDURE callSendHeaderTlg(
  pi_Dummy IN INTEGER
)
;

-- ===========================================================================
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Sendeauftrag abhaengig vom Code weiterleiten
--
-- HISTORY:     Generated on Tue Dec 03 10:25:21 CST 2013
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
show errors
