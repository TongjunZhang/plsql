CREATE OR REPLACE PACKAGE entEreignisPESprj AS
-- ===========================================================================
--
-- Copyright (C) 2011 PSI Metals
--
-- PACKAGE:     entEreignisPrj
--
-- DESCRIPTION: project specific access routines to material event log
--
-- USAGE EXAMPLE:
--
-- HISTORY:     -
--              hb 2011-02-21 getPrevProductionEnd, getProductionDuration added
--
-- last update $Author: jli $ $Date: 2013-12-02 13:29:36 +0800 (周一, 02 十二月 2013) $ $Revision: 1269 $
--
-- ===========================================================================

  -- globale Konstanten
  -- ------------------

  -- constants defining event-reasons-value-list  (VLEreignisGrundPrj)
  -- Konstanten fuer VLEreignisGrundPrj
  GRUNDPRJ_RECEIPT            CONSTANT MatEreignis.GRUNDPrj%TYPE := 'MatVereinnahmung';
  GRUNDPRJ_PRODUKTION         CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Produktion';
  GRUNDPRJ_TEILABSETZEN       CONSTANT MatEreignis.GRUNDPrj%TYPE := 'TeilAbsetzen';
  GRUNDPRJ_TOTALDISPLACE      CONSTANT MatEreignis.GRUNDPrj%TYPE := 'TotalDisplace';
  GRUNDPRJ_MATSCHROTT         CONSTANT MatEreignis.GRUNDPrj%TYPE := 'VerschrottungMat';
  GRUNDPRJ_EINSATZ            CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Einsatz';
  GRUNDPRJ_TEILUNG            CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Teilung';
  GRUNDPRJ_BOOK_OUT           CONSTANT MatEreignis.GRUNDPrj%TYPE := 'MatAusbuchen';
  GRUNDPRJ_TYPCHANGE          CONSTANT MatEreignis.GRUNDPrj%TYPE := 'TypWandel';
  -- correction by dialog
  GRUNDPRJ_CORRECTMAT         CONSTANT MatEreignis.GRUNDPrj%TYPE := 'MaterialCorrection';
  GRUNDPRJ_CORRECTWEIGHT      CONSTANT MatEreignis.GRUNDPrj%TYPE := 'WeightCorrection';
  -- Needed to find material events corresponding to regrading.
  GRUNDPRJ_Grading            CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Grading';
  GRUNDPRJ_MATFEHLER          CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Materialfehler';
  GRUNDPRJ_SCHICHTMELDUNG     CONSTANT MatEreignis.GRUNDPrj%TYPE := 'BDESchicht';
  GRUNDPRJ_SAP_INTERFACE      CONSTANT MatEreignis.GRUNDPrj%TYPE := 'SAPinterface';
  GRUNDPRJ_SAP_CHANGE         CONSTANT MatEreignis.GRUNDPrj%TYPE := 'SAPchange';
  GRUNDPRJ_SAP_UD             CONSTANT MatEreignis.GRUNDPrj%TYPE := 'UDfromSAP';
  GRUNDPRJ_REWORK             CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Nacharbeit';
  GRUNDPRJ_CONDRELEASE        CONSTANT MatEreignis.GRUNDPrj%TYPE := 'CondRelease';
  -- clu 2013-11-22 add grundprj for mat announce and receive batch char
  GRUNDPRJ_RcvBatchChar       CONSTANT MatEreignis.GRUNDPrj%TYPE := 'RcvBatchChar';     --receive batch char from SAP
  GRUNDPRJ_MatAnnou           CONSTANT MatEreignis.GRUNDPrj%TYPE := 'MatAnnou';   -- material announcement
  --jli 2013-12-02 add grundprj for derogation
  GRUNDPRJ_DEROGATION         CONSTANT MatEreignis.GRUNDPrj%TYPE := 'Derogation';
  -- constants defining attributes-value-list  (VLEreignisGrundPrj)
  -- Konstanten f?r VLEreignisAttribut
  -- veraltet seit 2008
  ATTR_ANZRISSE               CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'AnzahlRisse';

  -- valid since 2008 for standard PES-Dialog Interface (see name of DDAttributes)
  -- complete or splitting ?
  ATTR_FLAGCOMPLETE           CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'FLAGCOMPLETE';
  -- Ist Mat Schrott ? Is Mat scrap ?
  ATTR_FLAGSCRAP              CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'FLAGSCRAP';
  -- naechste Mat autom. einsetzen ? Next material charge automatic ?
  ATTR_FLAGNEXTCHARGE         CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'FLAGNEXTCHARGE';
  -- Rest vom Material absetzen ? rest of material displace ?
  ATTR_FLAGRESTDISPLACE       CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'FLAGRESTDISPLACE';
  -- Anzahl Kopfschrott ? count of head cut ?
  ATTR_HEADCUTCOUNT           CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'HEADCUTCOUNT';
  -- Anzahl Fu��chrott ? count of tail cut ?
  ATTR_TAILCUTCOUNT           CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'TAILCUTCOUNT';
  -- length of tail cut ?
  ATTR_TAILLENGTH             CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'TAILLENGTH';
  -- Slitting (create narrow cuts) ?
  ATTR_FLAGSLIT               CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'FLAGSLIT';
  -- trimming (width reduction on both sides of a coil)
  ATTR_FLAGTRIM               CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'FLAGTRIM';
  -- Winding sense on entry side, on exit side
  ATTR_WINDINGSENSEENTRY      CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'WINDINGSENSEENTRY';
  ATTR_WINDINGSENSEEXIT       CONSTANT EreignisMerkmal.MERKMALSNAME%TYPE := 'WINDINGSENSEEXIT';


  -- constants for project specific message system
  -- refer also to gloDefPES
  --
  -- Konstanten fuer projektspezifische Subsysteme (meldende Systeme)
  -- siehe auch gloDefPES

  -- constants for events activators (in this case sata acquisition dialogues)
  -- old: please not use!
  Ausloeser_DlgQualiDat       CONSTANT VARCHAR2(50) :='Qualitaetsdaten';
  -- new:
  ACTIVATOR_SHIFT_D           CONSTANT VARCHAR2(50) :='SHIFT';     -- start, end, event journals
  ACTIVATOR_LINETIME_D        CONSTANT VARCHAR2(50) :='LINETIME';  --Disturbes, Downtime etc
  -- for use by Order Scheduling:
  ACTIVATOR_ORDERMGT_D        CONSTANT VARCHAR2(50) :='ORDERMANAGEMENT';
  ACTIVATOR_PROGRAMMGT_D      CONSTANT VARCHAR2(50) :='PROGRAMMANAGEMENT';

-- =========================================================================
-- PROCEDURE:   getMaxMatEreignDTEndeProd
--
-- BESCHREIBUNG: R?ckgabe DTEnde des letzten MATEreignisses einer
--               Produktionsmeldung
--
-- DESCRIPTION: returns end of event time of the material event associated
--              with specific production event.
--
-- =========================================================================
FUNCTION getMaxMatEreignDTEndeProd(
  pi_ME_ID     IN  Mat.ME_ID%TYPE
) RETURN DATE;

-- =========================================================================
--
-- FUNCTION:     getMaxId2GrundPRJ
--
-- BESCHREIBUNG: ermittelt die Id zum letzten GrundPRJ des Materials
--               an der Anlage
--
-- DESCRIPTION: determines the ID of the lastprocessing reason (GrundPRJ)
--              associated to a material on the respective line.
--
-- PARAMETER:    pi_Anlage darf auch NULL sein, dann anlagenunabhaengige Suche
--
--               pi_Anlage can be NULL. In this case the search is continued
--               independent of the production line
--
-- HISTORIE:     mme 29.04.2004 Ersterstellung
--
-- =========================================================================
FUNCTION getMaxId2GrundPRJ (
  pi_ME_ID    IN  MAT.ME_ID%TYPE,
  pi_GrundPRJ IN  MATEREIGNIS.GRUNDPRJ%TYPE,
  pi_Anlage   IN  Anlage.Anlage%TYPE
)
RETURN MATEREIGNIS.EREIGNISID%TYPE;

-- ===========================================================================
--
-- PROCEDURE:    getMerkmalswertBoolOrSetDef
--
-- BESCHREIBUNG: gibt den Merkmalswert zu einem Merkmal aus der uebergebenen
--               Liste im Ausgabeparameter 'po_result' zurueck.
--               Wird das Merkmal nicht gefunden, wird es mit dem angegebenen
--               Defaultwert 'pi_Default' am Ende in die Liste eingetragen und
--               der Defaultwert zurueckgegeben.
--
-- HISTORIE:     us 26.06.2008 Ersterstellung
--               gs 30.06.08   umbenannt und in Kern ?berf?hrt (vorher kmpBDEPESPrj)
--
-- ===========================================================================
PROCEDURE getMerkmalswertBoolOrSetDef(
  pio_Attr_L       IN OUT   gloDef.typEreignisAttr_L,
  pi_Merkmalsname  IN       VARCHAR2,
  pi_Default       IN       VARCHAR2,
  po_result        OUT      BOOLEAN
);

-- ===========================================================================
--
-- PROCEDURE:   getMat2MatEvent
--
-- DESCRIPTION: Gets material in its state directly after event was processed
--
--              If no following event exists or event was not cancelled
--              then MAT itself is read
--              If a following event or a cancellation has since then changed
--              MAT, then MATHIST (from MATEREIGNIS.MATHISTIDNACHHER) is read
--              and copied to the MAT structure.
--              MATEREIGNIS is also returned
--
--              Attention: Handle MAT and MATEREIGNIS structure as read only,
--                i.e. do not change and write it back into the database
--
-- EXCEPTIONS:  RowNotExist - if matevent or corresponding mat does mot exist
--
-- HISTORY:     mme 2009-02-20 first implementation
--
-- ===========================================================================
PROCEDURE getMat2MatEvent (
  pi_EreignisId   IN    MATEREIGNIS.EREIGNISID%TYPE,
  po_MAT          OUT   MAT%ROWTYPE,
  po_MATEREIGNIS  OUT   MATEREIGNIS%ROWTYPE);

-- =========================================================================
--
-- FUNCTION:     getMaxId2METYP
--
-- DESCRIPTION: determines the ID of the last processed event of METYP
--              associated to a material on the respective line.
--
-- PARAMETER:    pi_Anlage can be NULL. In this case the search is continued
--               independent of the production line
--
-- HISTORIE:     mme 31.03.2009 creation
--
-- =========================================================================
FUNCTION getMaxId2METYP (
  pi_ME_ID    IN  MAT.ME_ID%TYPE,
  pi_METYP    IN  MATEREIGNIS.METYP%TYPE,
  pi_Anlage   IN  Anlage.Anlage%TYPE
)
RETURN MATEREIGNIS.EREIGNISID%TYPE;

-- =============================================================================
--
-- PROCEDURE:   copyPE2EKPrj
--
-- DESCRIPTION: Copies intersection data between structures of types
--              (from) PROGRAMMEREIGNIS%ROWTYPE  and
--              (to) gloDefPrj.typEreigniskontextPrj.
--
-- EXCEPTIONS:  none
--
-- HISTORY:     moer 2009-08-06 created
--              moer 2009-11-06 Reintegration from TKESUGO (entStructMapsPrj)
--
-- =============================================================================
PROCEDURE copyPE2EKPrj (pi_PE     IN     PROGRAMMEREIGNIS%ROWTYPE,
                        po_EKprj  OUT    gloDefPrj.typEreigniskontextPrj);

-- ===========================================================================
--
-- PROCEDURE:    convertEK2PE
--
-- BESCHREIBUNG: Convert event context (EK) to program event (PE)
--
-- HISTORIE:     jc 15.09.2009 Ersterstellung
--
-- ===========================================================================
PROCEDURE convertEK2PE(
  pi_EK  IN  gloDefPrj.typEreigniskontextPrj,
  po_PE  OUT PROGRAMMEREIGNIS%ROWTYPE
);
-- ===========================================================================
--
-- PROCEDURE:   copyME2EKPrj
--
-- DESCRIPTION: copies Materialevent to Ereigniskontext
--
-- EXCEPTIONS:  none
--
-- HISTORY:     mme  2009-05-04 first implementation
--              moer 2009-11-06 Reintegration from TKESUGO (entStructMapsPrj)
--
-- ===========================================================================
PROCEDURE copyME2EKPrj (
  pi_ME         IN     MATEREIGNIS%ROWTYPE,
  pio_EK        IN OUT gloDefPrj.typEreigniskontextPrj);

--
-- =============================================================================
--
-- PROCEDURE:   copyAE2EKPrj
--
-- DESCRIPTION: Copies intersection data between structures of types
--              (from) AUFTRAGSEREIGNIS and
--              (to) gloDefPrj.typEreigniskontextPrj.
--
-- EXCEPTIONS:  none
--
-- HISTORY:     mme 2009-05-08 created
--              moer 2009-11-06 Reintegration from TKESUGO (entStructMapsPrj)
--
-- =============================================================================
PROCEDURE copyAE2EKPrj (pi_AE    IN  AUFTRAGSEREIGNIS%ROWTYPE,
                        po_EKprj OUT gloDefPrj.typEreigniskontextPrj);

-- =========================================================================
--
-- FUNCTION:    getPrevProductionEnd
--
-- DESCRIPTION: finds the previous production end before the given (end!) date
--              and not belonging to the same operational event.
--
-- HISTORY:     mme 2010-06-16 created
--
-- @throws none
--
-- =========================================================================
FUNCTION getPrevProductionEnd (
  pi_Anlage       IN      Anlage.Anlage%TYPE,
  pi_Date         IN      MatEreignis.DTEnde%TYPE,
  pi_Subsystem    IN      MATEREIGNIS.SUBSYSTEM%TYPE,
  pi_SubsystemId  IN      MATEREIGNIS.SUBSYSTEMID%TYPE)
RETURN DATE;

-- =========================================================================
--
-- FUNCTION:    getProductionDuration
--
-- DESCRIPTION: calculates project specific production duration in seconds:
--              ESUGO: duration from last production end to this
--                     production end minus downtimes
--
--              If shift boundaries are to be respected set a pi_DTShiftBegin
--               else leave it empty
--
-- HISTORY:     mme 2010-06-16 created
--
-- @throws none
--
-- =========================================================================
FUNCTION getProductionDuration (
  pi_Anlage              IN  Anlage.Anlage%TYPE,
  pi_DTBeginn            IN  MatEreignis.DTBeginn%TYPE,
  pi_DTEnde              IN  MatEreignis.DTEnde%TYPE,
  pi_DTPrevProductionEnd IN  MatEreignis.DTEnde%TYPE,
  pi_DTShiftBegin        IN  MatEreignis.DTEnde%TYPE
  )
RETURN MATEREIGNIS.DAUER%TYPE;

-- =========================================================================
--
-- FUNCTION:    toString
--
-- DESCRIPTION: returns a string for logging.
--
-- HISTORY:     mme 2011-10-25 created
--
-- @throws none
--
-- =========================================================================
FUNCTION toString (
  pi_ME         IN      MATEREIGNIS%ROWTYPE)
RETURN VARCHAR2;

-- =========================================================================
END entEreignisPESprj;



/

