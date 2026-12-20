CREATE OR REPLACE PACKAGE gloTlgPRJ AS
-- ===========================================================================
--
-- Copyright (C) 2007 PSI BT
--
-- PACKAGE:     gloTlgPRJ
--
-- DESCRIPTION: Constants and services for the telegram communication.
--
-- ATTENTION: Consider to split the packages corresponding to interfaces. This
-- results in less dependencies and maintenance becomes easier.
--
-- Use e.g. a package gloTlgXXX for an interface XXX.
--
-- HISTORY:     mma 11.03.99 Ersterstellung
--              hb  2009-03-19 constant STD_DATEMASK deleted
--
-- last update $Author: Lchang $ $Date: 2013-11-26 10:55:20 +0800 (周二, 26 十一月 2013) $ $Version: $
--
-- ===========================================================================

-- global constants
-- ----------------

NOP                     CONSTANT NUMBER := 1;   -- no operation

-- global types
-- ------------

vMsgType VARCHAR2(30 CHAR);
SUBTYPE typMsgType IS vMsgType%TYPE;

SUBTYPE typSender       IS gloTlg.typSender;
SUBTYPE typQueueName    IS USER_TABLES.TABLE_NAME%TYPE;
SUBTYPE typSequenceName IS USER_SEQUENCES.SEQUENCE_NAME%TYPE;

-- Queue for messages with errors from different system
RCVQUEUE_ERROR       CONSTANT gloTlgPrj.typQueueName := 'TCQ_ERROR_R';


-- Constants for additional use in ErrorInfo of TCQ
KZ_INFO      CONSTANT VARCHAR2(9)   :=  'INFO: ';
KZ_WARNING   CONSTANT VARCHAR2(9)   :=  'WARNING: ';
KZ_ERROR     CONSTANT VARCHAR2(9)   :=  'ERROR: ';


-- Konstanten fuer Schnittstelle FLS
-- ---------------------------------

CALLBY_CAL_L2              CONSTANT typSender     := 'CALL2';
CALLBY_CGL_L2              CONSTANT typSender     := 'CGLL2';
CALLBY_MES                 CONSTANT typSender     := 'MES';

--SNDQUEUE_PES            CONSTANT typQueueName  := 'TCQ_PES_S';
--SNDLOGQUEUE_PES         CONSTANT typQueueName  := 'TCQ_PES_SLOG';

-- Konstanten fuer Schnittstelle KR
-- --------------------------------
--SENDER_KR               CONSTANT typSender     := 'WTM';
--SNDQUEUE_KR             CONSTANT typQueueName  := 'TCQ_KR_S';
--SNDLOGQUEUE_KR          CONSTANT typQueueName  := 'TCQ_KR_SLOG';


-- global variables
-- ----------------

-- ===========================================================================
END gloTlgPRJ;
/
