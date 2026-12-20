CREATE OR REPLACE PACKAGE gloTlgConsumer AS
-- ===========================================================================
--
-- Copyright (C) 2008 PSI BT
--
-- PACKAGE:      gloTlgConsumer
--
-- DESCRIPTION:
-- Logic for the generic ARB process - processing of telegrams from a
-- TELCOM queue table (TC-Q).
--
-- Processing happens in a transaction loop (run()).
--
-- The transaction splits into three transaction steps:
-- 1. GET/HANDLE: Fetching of the next telegram from the queue,
--     calling the handler procedure for the telegram.
-- 2. HANDLE_ERR: Calling an optional handler procedure if processing
--     fails.
-- 3. FINISH: Logging of the telegram attributes processing time and
--     error message.
--
-- The handler procedures is detected based upon en entry in the table
-- glo_tlgDisp and called using dynamic SQL. The handler procedure
-- is expected to have the following signature:
--
-- HANDLER(pi_tlgType in varchar2, pi_data in varchar2, pi_dtCreated in date)
--
-- You may specify a global handler for preprocessing of all telegrams (insert
-- a '*' for TELEGRAMMTYP into GLO_TLGDISP). This handler will be called
-- before the actual handler in the same transaction. The global handler
-- is expected to have the following signature:
--
-- HANDLER(pi_tlgType in varchar2, pi_data in varchar2, pi_dtCreated in date,
--           po_continue out int)
--
-- The out parameter po_contine controls the processing (boolean parameter
-- are not supported in dynamic SQL):
--   po_continue <> 0 - The actual handler will be called;
--   po_continue == 0 - Pocessing is finished.
--
-- The error handler is expected to have the following signature:
--
-- HANDLER(pi_sqlCode in number, pi_errMesg in varchar2, pi_tlgType in
--  varchar2, pi_data in varchar2, pi_dtCreated in date)
--
-- The handler procedure may store with setTlgInfo() the most important
-- telegram informations in a package variable. These informations will
-- be logged even if the processing of the telegram fails.
--
-- If processing fails the procedure aborts the loop throwing an exception.
-- The calling process evaluates the error code and causes if necessary
-- another attemp of the transaction. If the processing finally fails the
-- process has to call the FINISH-Transaction for the last telegram.
--
-- In the FINISH-Transaction the telegram as well as the telegram attributes
-- are logged in a log queue.
--
-- The procedure run() will return to the process after a timeout or at the
-- latest after a adjustable time. That way the process has a chance to
-- process the IPC message.
--
-- Processing of telegrams > 32 KB
-- -------------------------------
--
-- In the telegram queue CLOB is used to store the data. The data could not
-- transferred directly as VARCHAR2 to the handler. The handler has to fetch
-- the LOB locator with gloTlg.getClobData and must read the LOB data
-- with tc_stream.readFromCLOB into a stream (tc_stream.stream_t - realizes
-- an array of VARCHAR2). When generating the TAM package you have to
-- choose tc_csvBuf2 as encodingPacking. It is then possible to apply the
-- generated operation load to a stream.
-- Attention: Accessing arrays is different from usual in case of long
-- telegrams (see documentation).
--
-- GloEnv Configuration
-- --------------------
--
--   gloEnv-Konfiguration
--   --------------------
--
-- Various gloEnv parameter are used. See the corresponding definitions
-- of constants and comments below.
--
-- HISTORY:     hb  2008-05-26 some changes concerning java-base-processes
--
-- last update $Author: xpeng $ $Date: 2013-11-29 18:54:53 +0800 (周五, 29 十一月 2013) $
--
-- ===========================================================================

-- Name der Telegramm-TCQ.

ENV_QUEUE    constant glo_env.name%type := 'tlgConsumer.queue';
ENV_SUBQUEUE constant glo_env.name%type := 'tlgConsumer.subqueue';
ENV_DEQ_USE_MIN_MSGID constant glo_env.name%type   := 'tlgConsumer.deqUseMinMsgId';
ENV_DEQ_USE_INDEX_HINTS constant glo_env.name%type := 'tlgConsumer.deqUseIndexHints';

-- Name der Log-TCQ.  Ist dieser Name nicht gesetzt, wird nicht in
-- eine weitere Queue geloggt.

ENV_LOG_QUEUE constant glo_env.name%type := 'tlgConsumer.logQueue';

-- Sollen Attribute und ErrorInfo in das Original-Tlg geloggt werden
-- (J/Y oder N)?  Default: N

ENV_LOG_TO_SOURCE constant glo_env.name%type := 'tlgConsumer.logToSource';

-- Timeout (s) beim Warten auf das Telegramm.

ENV_TIMEOUT constant glo_env.name%type := 'tlgConsumer.timeout';

-- Nach dieser Zeit (s) wird die Prozedur run() zum Aufrufer
-- zurueckkehren.

ENV_WORK_TIME constant glo_env.name%type := 'tlgConsumer.workTime';

-- default Werte
DEF_TIMEOUT   constant int := 5; -- Sek.
DEF_WORK_TIME constant int := 20; -- Sek.

-- save the last exception stack trace
lastSQLCode        NUMBER;
lastSQLErrMsg      VARCHAR2(4000);
lastExceptionStack VARCHAR2(4000);


-- ===========================================================================
--
-- PROCEDURE:  run
--
-- DESCRIPTION: Processing of the telegrams in a transaction loop.
-- Run() returns with error if the processing has failed. The telegram is still
-- in the queue and should be droped using eatTlg().
--
-- ===========================================================================
procedure run;


-- ===========================================================================
--
-- FUNCTION:  getTlg
--
-- DESCRIPTION: Fetches the next telegram from the queue.
-- As a default the text in attr1..3 and errorinfo will not returned in po_tlg.
-- This default can be changed by parameter pi_saveattrtext or by overriding
--    gloTlgConsumer.getFlagSaveTlgAttr.
-- Returns TRUE if a new telegram has arived and FALSE if the timeout (gloEvn)
-- is elapsed.
--
-- ===========================================================================
function getTlg(po_tlg out nocopy gloTlg.typTlgRec,
                pi_saveattrtext in boolean := NULL) return boolean;


-- ===========================================================================
--
-- PROCEDURE:  handleTlg
--
-- DESCRIPTION: Processes a telegram.
--
-- ===========================================================================
procedure handleTlg(pi_Tlg in gloTlg.TypTlgRec);


-- ===========================================================================
--
-- PROCEDURE:  handleError
--
-- DESCRIPTION: Calls an user defined error handler for the telegram.
-- After that the telegram and all set attributes are logged. This procedure
-- should be started by the process in a separate transaction after the run()
-- has reported an error.
--
-- ===========================================================================
procedure handleError(pi_sqlCode in number, pi_errMesg in varchar2);


-- ===========================================================================
--
-- PROCEDURE:  eatTlg
--
-- DESCRIPTION: Removes the telegram from the queue without processing.
-- The saved attributes of the telegram are logged.
--
-- This procedure should be called by the process after handleError() has
-- returned with an error.
--
-- You may transfer a text (e.g. error message) also which will be logged along
-- with the telegram.
--
-- ===========================================================================
procedure eatTlg(pi_text in varchar2 := null);


-- ===========================================================================
--
-- PROCEDURE:  finishTlg
--
-- DESCRIPTION: Loggs the telegram and the stored attributes of the telegram.
--
-- You may transfer a text (e.g. error message) also which will be logged along
-- with the telegram.
--
-- ===========================================================================
procedure finishTlg(pi_tlg in gloTlg.TypTlgRec, pi_text in varchar2 := null);


-- ===========================================================================
--
-- PROCEDURE:  openQueue
--
-- DESCRIPTION: Opens the telegram queue and the log queue.
-- The names of the queues are taken from the environment.
--
-- ===========================================================================
procedure openQueue;


-- ===========================================================================
--
-- PROCEDURE:  closeQueue
--
-- DESCRIPTION: Closes the open queue.
--
-- ===========================================================================
procedure closeQueue;

end;
/
