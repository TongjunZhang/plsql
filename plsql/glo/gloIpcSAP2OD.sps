CREATE OR REPLACE PACKAGE gloIpcSAP2OD AS
-- ===========================================================================
--
-- Copyright (C) 2012 PSI Metals
--
-- PACKAGE:     gloIpcSAP2OD
--
-- DESCRIPTION: Project specific constants and services for the inter process
--              communication between SAP interface and Order Dressing
--
-- ===========================================================================

-- common constants and types
-- -------------------------------
PROC_GEN_TLG_SAP2OD       CONSTANT GLO_PROC.ProcName%TYPE := 'VAMA_SAP2OD_GEN';
IPC_DEFAULT_PRIO          CONSTANT INTEGER := 5;
FUNCTION_CODE_SALESORDER  CONSTANT gloTlg.typTlgType  :=  'SalesOrder';
FUNCTION_CODE_CUTPLAN     CONSTANT gloTlg.typTlgType  :=  'CutPlan';

SUBTYPE typMesgCode IS gloIpc.typMesgCode;
SUBTYPE typIpcName  IS gloIpc.typIpcName;

-- ----------------------------------------------------
-- ----- constansts, types for PROC_GEN_TLG_SAP2OD
-- ----------------------------------------------------
TYPE typMesgBuf_GEN_TLG_SAP2OD IS RECORD (
   Command      VARCHAR(61)
  ,Transaction  PPC_END_TELEGRAM.TRANSAKTION_NO%TYPE
  ,FunctionCode gloTlg.typTlgType
);

IPC_MESGCODE_GEN_TLG CONSTANT typMesgCode := 'GEN_TLG_SAP2OD';

-- ===========================================================================
--
-- PROCEDURE:    sendMesg_GEN_TLG_SAP2OD
--
-- DESCRIPTION:  Sends a message to a process AMP_SAP2OD_GEN
--
-- HISTORY:      BGi 2012-07-14 created
--
-- ===========================================================================
PROCEDURE sendMesg_GEN_TLG_SAP2OD (
  pi_MesgBuf  IN  typMesgBuf_GEN_TLG_SAP2OD,
  pi_Prio     IN  INTEGER DEFAULT IPC_DEFAULT_PRIO
);

-- ===========================================================================
--
-- PROCEDURE:    konvMesgBuf_GEN_TLG_SAP2OD
--
-- DESCRIPTION:  Converts the message buffer (Prozess TCL_GEN)
--
-- Extracts the elements of the message buffer and stores them in the
-- appropriate structure.
--
-- HISTORY:      BGi 2012-07-14 created
--
-- ===========================================================================
PROCEDURE konvMesgBuf_GEN_TLG_SAP2OD (
  pi_MesgBuf  IN   gloIpc.typMesgBuf,
  po_MesgBuf  OUT  typMesgBuf_GEN_TLG_SAP2OD
);

-- ===========================================================================
END gloIpcSAP2OD;
/

