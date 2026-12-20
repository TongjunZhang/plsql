CREATE OR REPLACE PACKAGE VAMAMES.kmpSAP2ODGen
AS
-- ===========================================================================
-- PACKAGE:     kmpSAP2ODGen
--
-- DESCRIPTION: TAM (Telegram Access Model) Library
--
-- HISTORY:     Generated on Mon Jun 04 17:13:05 CEST 2012
--
-- ===========================================================================

-- ===========================================================================
-- PROCEDURE:   dispatch
--
-- DESCRIPTION: Sendeauftrag abhaengig vom Code weiterleiten
--
-- HISTORY:     Generated on Mon Jun 04 17:13:05 CEST 2012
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
