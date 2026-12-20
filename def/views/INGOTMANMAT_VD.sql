CREATE OR REPLACE FORCE VIEW INGOTMANMAT_VD
(
  ME_ID, TYP, BEZEICHNUNG, P_STATUS, FA_NR, AG_ID, DTEINGESETZT,
  PLAN_DURATION, EREIGNISIDLAST, KZGESPERRT, SPERRGRUND, ERPWERK,
  ERPMATERIALNR, ERPCHARGENR, ERPLAGERORT, ERPLAGE, BEREICH, FA_NRIST,
  AU_NRIST, UPOS_NRIST, KUNDENNRIST, KUNDENTEXTIST, PGBEZEICHNUNGIST,
  PGZBEZEICHNUNGIST, BEMERKUNG, BESTANDSART, ANZ_STUECKE, BREITE, DICKE,
  LAENGE, GEW, GEWBRUTTO, DIAGONALE, INNENDM, FORMAT, DICHTE, LETZTE_BEARB,
  MATART, KZVERPACKT, VERPACKUNGSSCHLUESSEL, FLAGNOTRANSPORT, KZVERBUND,
  ME_IDVERBUND, POSINVERBUND, KZRUECKLIEFERUNG, BEWERTUNGTECHNISCH,
  MATGENEALOGYID, PRODUCTIONSTATE, PRODUCTCLASS, ORT_PHYS, BEREIT_AB,
  E_ANZ_SOLL, E_GEW_SOLL, E_ANZ_BIL_SOLL, E_GEW_BIL_SOLL, E_ANZ_BIL_IST,
  E_GEW_BIL_IST, EGEWSTUECKMIN, EGEWSTUECKMAX, SP_STATUS, CMPL_STATUS, DYN_KZ,
  LIEFERANTID, LIEFERANTMATERIALNR, FOLGEANLAGE, KZVERSANDHALLE, KZGEOELT,
  KZSPALTBAND, KZEMPFINDLICH, ACHSEKZ, DTERFASST, DTERZEUGT, DATENHERKUNFT,
  STOCKOWNER, HEATNO, MGNODEID, SCOPE, SYS_KZ, VERSION, PESNEXTDESTINATION,
  WTMNEXTDESTINATION, EREIGNISIDLASTPRODUCTION, BATCHID, TMPREWORKPOID,
  ERSTELLER, ERSTELLDATUM, AENDERER, AENDDATUM, ARCHIVDATUM, UPDATEZAEHLER,
  SYSTEM, LENGTHGROSS, HEIGHTGROSS, WIDTHGROSS, LENGTHMIN, LENGTHMAX,
  LENGTHDEFAULT, WEIGHTDEFAULT, THICKNESSDEFAULT, AU_NRPLAN, UPOS_NRPLAN,
  FELDBEZ, REIHEBEZ, PLATZBEZ, LAGENR, LVU, LVO, PIL, GRADE, LOCATIONID
)
AS
SELECT
-- =========================================================================
--
-- Copyright (C) 2011 PSI Metals GmbH
--
-- VIEW:        INGOTMANMAT_VD
--
-- DESCRIPTION: Materials for material overview.
--
--
-- HISTORY:     mk  created
--
-- last update $Author: jfan $ $Date:: 2013-12-09 18:15:42 +0800 #$ $Revision: 1358 $
--
-- =========================================================================
    M."ME_ID",M."TYP",M."BEZEICHNUNG",M."P_STATUS",M."FA_NR",M."AG_ID",M."DTEINGESETZT",M."PLAN_DURATION",M."EREIGNISIDLAST",M."KZGESPERRT",M."SPERRGRUND",M."ERPWERK",M."ERPMATERIALNR",M."ERPCHARGENR",M."ERPLAGERORT",M."ERPLAGE",M."BEREICH",M."FA_NRIST",M."AU_NRIST",M."UPOS_NRIST",M."KUNDENNRIST",M."KUNDENTEXTIST",M."PGBEZEICHNUNGIST",M."PGZBEZEICHNUNGIST",M."BEMERKUNG",M."BESTANDSART",M."ANZ_STUECKE",M."BREITE",M."DICKE",M."LAENGE",M."GEW",M."GEWBRUTTO",M."DIAGONALE",M."INNENDM",M."FORMAT",M."DICHTE",M."LETZTE_BEARB",M."MATART",M."KZVERPACKT",M."VERPACKUNGSSCHLUESSEL",M."FLAGNOTRANSPORT",M."KZVERBUND",M."ME_IDVERBUND",M."POSINVERBUND",M."KZRUECKLIEFERUNG",M."BEWERTUNGTECHNISCH",M."MATGENEALOGYID",M."PRODUCTIONSTATE",M."PRODUCTCLASS",M."ORT_PHYS",M."BEREIT_AB",M."E_ANZ_SOLL",M."E_GEW_SOLL",M."E_ANZ_BIL_SOLL",M."E_GEW_BIL_SOLL",M."E_ANZ_BIL_IST",M."E_GEW_BIL_IST",M."EGEWSTUECKMIN",M."EGEWSTUECKMAX",M."SP_STATUS",M."CMPL_STATUS",M."DYN_KZ",M."LIEFERANTID",M."LIEFERANTMATERIALNR",M."FOLGEANLAGE",M."KZVERSANDHALLE",M."KZGEOELT",M."KZSPALTBAND",M."KZEMPFINDLICH",M."ACHSEKZ",M."DTERFASST",M."DTERZEUGT",M."DATENHERKUNFT",M."STOCKOWNER",M."HEATNO",M."MGNODEID",M."SCOPE",M."SYS_KZ",M."VERSION",M."PESNEXTDESTINATION",M."WTMNEXTDESTINATION",M."EREIGNISIDLASTPRODUCTION",M."BATCHID",M."TMPREWORKPOID",M."ERSTELLER",M."ERSTELLDATUM",M."AENDERER",M."AENDDATUM",M."ARCHIVDATUM",M."UPDATEZAEHLER",M."SYSTEM",M."LENGTHGROSS",M."HEIGHTGROSS",M."WIDTHGROSS",M."LENGTHMIN",M."LENGTHMAX",M."LENGTHDEFAULT",M."WEIGHTDEFAULT",M."THICKNESSDEFAULT",M."AU_NRPLAN",M."UPOS_NRPLAN",
    L.FELDBEZ,
    L.REIHEBEZ,
    L.PLATZBEZ,
    L.LAGENR,
    L.LVU,
    L.LVO,
    L.PIL,
    M.GRADE,
    dlgCommons.getLocationKey(L.FELDBEZ, L.REIHEBEZ, L.PLATZBEZ, L.LAGENR) LOCATIONID
  FROM MAT M, LAGER L
  WHERE NVL(M.ME_ID,M.ME_IDVERBUND) = L.ME_ID (+)
  AND M.TYP = 'AX'
/

COMMENT ON TABLE INGOTMANMAT_VD IS
'APS/WTM/PES: material -/- WTM/PES: material -storage allocation. Which storage object can be find at which place? ## APS/WTM/PES: Material -/- WTM/PES: Zuordnung Material zu Lager: WELCHES Lagerobjekt liegt WO'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ACHSEKZ IS
'MAT: WTM: direction of the material peace/package: W= horizontal S=orthographic, OPT:optional attribute for solution'
/

COMMENT ON COLUMN INGOTMANMAT_VD.AENDDATUM IS
'MAT: date of last change, generally administrated by trigger'
/

COMMENT ON COLUMN INGOTMANMAT_VD.AENDERER IS
'MAT: username reponsible for change, generally administrated by trigger'
/

COMMENT ON COLUMN INGOTMANMAT_VD.AG_ID IS
'MAT: unique identification of the production step within the production order, no semantics concerning the sequence or the kind of the processing step'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ANZ_STUECKE IS
'MAT: pieces of material,  during piece tracking always 1'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ARCHIVDATUM IS
'MAT: given time for archival storage'
/

COMMENT ON COLUMN INGOTMANMAT_VD.AU_NRIST IS
'MAT: identification of the last customer order, is also kept in disconnected state ## Identifikation des letzten Kundenauftrags, verbleibt auch im abgebundenen Zustand'
/

COMMENT ON COLUMN INGOTMANMAT_VD.AU_NRPLAN IS
'MAT: Material is planned for sales/customer order.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BATCHID IS
'MAT: Identifiaktion of the batch the material belongs to'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BEMERKUNG IS
'MAT: note/free text'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BEREICH IS
'MAT: (logical) area: e.g. steelwork, rolling mill, wire mill'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BEREIT_AB IS
'MAT: APS: accessible from .. time-value) ## APS: Verfuegbar zum Zugriff ab ...'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BESTANDSART IS
'MAT: WTM/PES: type of material stock(e.g. blocked stock, scrap'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BEWERTUNGTECHNISCH IS
'MAT: quality specification (e.q. 1A, 2B, SC...)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BEZEICHNUNG IS
'MAT: ALS/PES/WTM: appellation of the material, can be composed redundantly from single terms'
/

COMMENT ON COLUMN INGOTMANMAT_VD.BREITE IS
'MAT: geometry in millimeters (width) ## Geometrie in mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.CMPL_STATUS IS
'MAT: APS:  free-for-completion-status  [ complement of values from SV to ?"MAT_CMPL_STATUS" - in the SV-entries permitted at the second character! Value range for 1st character is not to be changed ] ## APS: Zur-Komplettierung-freigegeben-Status  [ Werte aus SV zu  "MAT_CMPL_STATUS" -  Ergungen der SV-Eintraege  im 2.Zeichen erlaubt!  Wertebereich fr 1.Zeichen nicht aendern ]'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DIAGONALE IS
'MAT: diagonal or external diameter (geometry in millimeters) ## Diagonale oder Aussendurchmesser (Geometrie in mm)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DICHTE IS
'MAT: density in g/cm3 (specific weight) ## Dichte in g/cm3 (spezifisches Gewicht)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DICKE IS
'MAT: geometry in millimeters (thickness) ## Geometrie in mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DTEINGESETZT IS
'MAT: date/time of the last usage in an aggregate(difference between in front of  or inside the aggregate) ## Datum des letzten Einsatzes in eine Anlage (Unterscheidung VOR/IN der Anlage)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DTERFASST IS
'MAT: deprecated! (WTM: last acquisition of the material at this storage place (e.g. at stock transfer, inventory) ## WTM: Letzte Erfassung des Materials an diesem Lagerort (z.B. bei Umlagerung, Inventur))'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DTERZEUGT IS
'MAT: PES-S/WTM: date and time of the material"s creation in the line ## PES-S/WTM: Datum und Zeit der Erzeugung des Materials in der Anlage'
/

COMMENT ON COLUMN INGOTMANMAT_VD.DYN_KZ IS
'MAT: APS/ALS: mode of the dynamic stock adjustage [values in DYN_LAG , SV - no change of the contents is allowed ## APS/ALS: Modus Dynamischer Lagerabgleich [ Werte aus SV zu  "DYN_LAG" -  Inhaltliche Aenderung SV-Eintraege nicht erlaubt! ]'
/

COMMENT ON COLUMN INGOTMANMAT_VD.EGEWSTUECKMAX IS
'MAT: maximum weight per unit of the input material ## Maximal-St?ckgewicht Einsatzmaterial'
/

COMMENT ON COLUMN INGOTMANMAT_VD.EGEWSTUECKMIN IS
'MAT: minimum weight per unit of the input material ## Minimal-St?ckgewicht Einsatzmaterial'
/

COMMENT ON COLUMN INGOTMANMAT_VD.EREIGNISIDLAST IS
'MAT: unique Id of the last material event ## Eindeutige Id des letzten Materialereignisses'
/

COMMENT ON COLUMN INGOTMANMAT_VD.EREIGNISIDLASTPRODUCTION IS
'MAT: PES: Unique Id of the last material event of type production (Bearbeitung) ## Eindeutige Id des letzten Produktionsereignisses'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERPCHARGENR IS
'MAT: unique identification of the material while communicating with the superposed ERP system (batch)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERPLAGE IS
'MAT: second level of the storage place, managed by ERP (position on the truck, in the cradle etc.), most of the time only relevant in case MAT is advised or booked up'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERPLAGERORT IS
'MAT: storage place, managed by ERP, most of the time only relevant in case MAT is advised or booked up'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERPMATERIALNR IS
'MAT: material number (sort, grade, quality, steel brand) of the superposed ERP-system for classifying material or additives'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERPWERK IS
'MAT: assigned plant in the superposed ERP-system'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERSTELLDATUM IS
'MAT: creation date of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ERSTELLER IS
'MAT: originator of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN INGOTMANMAT_VD.E_ANZ_BIL_IST IS
'MAT: APS: currently not needed! ## APS: Aktuell nicht benoetigt!'
/

COMMENT ON COLUMN INGOTMANMAT_VD.E_ANZ_BIL_SOLL IS
'MAT: APS: currently not needed! ## APS: Aktuell nicht benoetigt!'
/

COMMENT ON COLUMN INGOTMANMAT_VD.E_ANZ_SOLL IS
'MAT: APS: =0 if p_status = PR, else (p_status = PL): target number of originally scheduled input pieces (this value does not change) ## APS: = 0, wenn p_status = PR, sonst (p_status = PL): Ursprungs-Planstueck-Soll-Einsatz-Anzahl (dieser Wert veraendert sich nicht)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.E_GEW_BIL_IST IS
'MAT: APS: =0 if p_status = PR, else (p_status = PL): at creation = 0, later to be incremented by connection (single value is not interpretable!) ## APS: = 0, wenn p_status = PR, sonst (p_status = PL): bei Erstellung = 0, spaeter durch Anbindung zu incrementieren.  (Einzelwert ist nicht interpretierbar!)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.E_GEW_BIL_SOLL IS
'MAT: APS: =0 if p_status = PR, else (p_status = PL): at creation = 0, target weight of originally scheduled input pieces, later to be incremented by connection (single value is not interpretable!) ## APS: = 0, wenn p_status =PR, sonst (p_status = PL): bei Erstellung = Ursprungs-Planstueck-Soll-Einsatz-Gewicht, spaeter durch Abbindung zu incrementieren.  (Einzelwert ist nicht interpretierbar!)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.E_GEW_SOLL IS
'MAT: APS: =0 if p_status = PR, else (p_status = PL): target weight of originally scheduled input pieces (this value does not change) ## APS: = 0, wenn p_status = PR, sonst (p_status = PL): Ursprungs-Planstueck-Soll-Einsatz-Gewicht  (dieser Wert veraendert sich nicht)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.FA_NR IS
'MAT: unique identification of the production order'
/

COMMENT ON COLUMN INGOTMANMAT_VD.FA_NRIST IS
'MAT: unique identification of the last PO, is also kept in disconnected state ## Eindeutige Identifikation des letzten Fertigungsauftrags, verbleibt auch im abgebundenen Zustand'
/

COMMENT ON COLUMN INGOTMANMAT_VD.FELDBEZ IS
'LAGER: unique name of the storage field ## Eindeutiger Name des Lagerfeldes'
/

COMMENT ON COLUMN INGOTMANMAT_VD.FLAGNOTRANSPORT IS
'MAT: PES/WTM: Flag that indicates whether WTM may transport the material (N) or not (Y)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.FOLGEANLAGE IS
'MAT: WTM: concrete line (aggregate) of a type of line (aggregate group), e.g. SGA1 for SGA. The usage of APS must be congruent to entries in SVA. ## WTM: Konkrete Anlage (Aggregat) einer Anlagenart (Aggregategruppe), also z.B. SGA1 zur Anlage SGA. Bei Benutzung des APS muss dies mit den Eintraegen in SVA korrelieren.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.FORMAT IS
'MAT: format of material - square, round etc. ## Materialformat, viereckig, rund etc'
/

COMMENT ON COLUMN INGOTMANMAT_VD.GEW IS
'MAT: net weight in kilograms ## Nettogewicht in kg'
/

COMMENT ON COLUMN INGOTMANMAT_VD.GEWBRUTTO IS
'MAT: gross weight of a packed material in kilograms ## Bruttogewicht eines verpackten Materials in kg'
/

COMMENT ON COLUMN INGOTMANMAT_VD.HEATNO IS
'MAT: PESsolid: heat number/heat name ## Schmelznummer/Schmelzenbezeichnung'
/

COMMENT ON COLUMN INGOTMANMAT_VD.HEIGHTGROSS IS
'MAT: Gross height/thickness mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.INNENDM IS
'MAT: Innendurchmesser (Geometrie in mm)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KUNDENNRIST IS
'MAT: last customer number (consumer), is also kept in disconnected state ## Letzte Kundennummer (Verbraucher), verbleibt auch im abgebundenen Zustand'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KUNDENTEXTIST IS
'MAT: appellation of the customer, is also kept in disconnected state ## Bezeichnung des Kunden, verbleibt auch im abgebundenen Zustand'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZEMPFINDLICH IS
'MAT: WTM: label for delicate material, must not be deposited on the outer seating  (Y/N)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZGEOELT IS
'MAT: WTM: oiled (Y/N): optional attribute for target finding'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZGESPERRT IS
'MAT: PES/WTM:lock indicator for (dependant on project whether this is only tagged with yes/no or further itemized in MATFEHLER ## PES/WTM: Sperrkennzeichen (projektabhaengig, ob nur ja/nein gefuehrt wird oder in MATFEHLER genauer aufgeschluesselt)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZRUECKLIEFERUNG IS
'MAT: PES: mark for redelivery of a material (Y or N)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZSPALTBAND IS
'MAT: WTM: slit strip (Y or N) OPT: optional attribute for target finding'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZVERBUND IS
'MAT: PES: Is the piece of material a (separable) compound of several material pieces?'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZVERPACKT IS
'MAT: WTM/PES: material is packed (Y or N)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.KZVERSANDHALLE IS
'MAT: WTM: material must be transported to the delivery hall (Y/N)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LAENGE IS
'MAT: geometry in millimeters (length) ## Geometrie in mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LAGENR IS
'LAGER: WTM: layer of a piece of material within a location, counted from the bottom. If not existent, then 0. ## WTM: Lage eines Materialstuecks innerhalb des Platzes, gezaehlt von unten. Falls nicht vorhanden, dann 0.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LENGTHDEFAULT IS
'MAT: Default average length of one material within a bulk mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LENGTHGROSS IS
'MAT: Gross length kg'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LENGTHMAX IS
'MAT: Maximum length of a material within a bulk mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LENGTHMIN IS
'MAT: Minimum length of a material within a bulk mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LETZTE_BEARB IS
'MAT: point in time of the last editing by the production ## Zeitpunkt der letzten Bearbeitung durch die Fertigung'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LIEFERANTID IS
'MAT: WTM: supplier STD: standard attribute for target finding ## WTM: Lieferant STD: Standardattribut f?r Zielfindung'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LIEFERANTMATERIALNR IS
'MAT: WTM: material number of the supplier ## WTM: MaterialNr des Lieferanten'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LVO IS
'LAGER: layer of a piece, e.g. in the pile or cradle, counted from the top (position from top)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.LVU IS
'LAGER: layer of a piece in the pile, counted from the bottom (position from bottom) ## Lage eines Stueckes im Stapel, gezaehlt von unten (Lage von unten).'
/

COMMENT ON COLUMN INGOTMANMAT_VD.MATART IS
'MAT: WTM/PES: kind of material/product group ## WTM/PES: Materialart/Produktgruppe'
/

COMMENT ON COLUMN INGOTMANMAT_VD.MATGENEALOGYID IS
'MAT: PES: Artificial id from sequence, reference to part of the primary key of table MATGenealogy, i.e. list of material which is contained (as ancestor) in one specific material.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ME_ID IS
'MAT: ALS,PES,WTM: unique, if applicable, artificial material identification'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ME_IDVERBUND IS
'MAT: only for parts of the compound: reference to the actual compound ## Nur fuer Teile eines Verbundes: Verweis auf den eigentlichen Verbund'
/

COMMENT ON COLUMN INGOTMANMAT_VD.MGNODEID IS
'MAT: Pointer to current node entry in materials genealogy (table MG_Node)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.ORT_PHYS IS
'MAT: APS:current physical location (determination UEZ current?location to usage location, if maintained [REP=74]) ## APS: akt. physikalischer Aufenthaltsort (Ermittlung UEZ  Aufenthaltsort zu Einsatzort, falls gepflegt [REP=74])'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PESNEXTDESTINATION IS
'MAT: WTM: Next logistical destination provided by PES.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PGBEZEICHNUNGIST IS
'MAT: appellation of the last program (local identifier or naming which is specific to the application) through witch the material has run. ## Bezeichnung des letzten Programms (lokaler Ident oder projektspezifische Namensgebung), durch das das Material gelaufen ist'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PGZBEZEICHNUNGIST IS
'MAT: appellation of the last program (local identifier or naming which is specific to the application) through witch the material has run. ## Bezeichnung der letzten Programmzeile (lokaler Ident oder projektspezifische Namensgebung), durch die das Material gelaufen ist'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PIL IS
'LAGER: WTM: position within the layer (left, right, center) ## WTM: Position innerhalb der Lage (Links, Mitte, Rechts)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PLAN_DURATION IS
'MAT: APS: target working duration of the MAT in the current production step (at the line set by FAG.PRIO (FAGVP) with 100 percent degree of utilisation). Is set from outside and regarded in APS only if PROC_START (=Mat.DTEingesetzt) set. ## APS: Soll-Bearbeitungsdauer des MAT am aktuellen AG (an der durch FAG.PRIO gesetzten Anlage (FAGVP) bei 100 Prozent Nutzgrad). Wird von aussen gesetzt und im APS nur bei gesetztem PROC_START (=Mat.DTEingesetzt) beruecksichtigt.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PLATZBEZ IS
'LAGER: yard of a piece in a row of a field'
/

COMMENT ON COLUMN INGOTMANMAT_VD.POSINVERBUND IS
'MAT: Only for parts of the compound: position inside the actual compound'
/

COMMENT ON COLUMN INGOTMANMAT_VD.PRODUCTCLASS IS
'MAT: classification for material to the productions process, e.g. raw material =RM, semi-finished matrial= SF, finished material=FM ## Klassifizierung des Materials im Produktionsablauf, z.B. Rohmaterial = RM, Halbzeug=SF, Fertigmaterial=FM '
/

COMMENT ON COLUMN INGOTMANMAT_VD.PRODUCTIONSTATE IS
'MAT: semikolon separated list of values describing  treatments of material as used in the project. E.g. cold roll, edge trim, oil, annealing'
/

COMMENT ON COLUMN INGOTMANMAT_VD.P_STATUS IS
'MAT: ALS/PES/WTM: material status, e.g. plan-piece(PL)/production-piece(PR)/consumed(VE)/booked out(WE) ## ALS/PES/WTM: Materialstatus, zB PLanstueck/PRoduktionsstueck/VErbraucht/WEggebucht'
/

COMMENT ON COLUMN INGOTMANMAT_VD.REIHEBEZ IS
'LAGER: row in a storage field. In special fields at least one default row is existent ## Reihe in einem Lagerfeld. Bei Sonderfeldern ist mindestens eine Default-Reihe vorhanden'
/

COMMENT ON COLUMN INGOTMANMAT_VD.SCOPE IS
'MAT: APS: logical scope of application for segmentation of the data volume ## APS: Logischer Gueltigkeitsbereich zur Aufteilung des Datenvolumens'
/

COMMENT ON COLUMN INGOTMANMAT_VD.SPERRGRUND IS
'MAT: WTM: reason for locking ## WTM: Grund des Sperrens'
/

COMMENT ON COLUMN INGOTMANMAT_VD.SP_STATUS IS
'MAT: APS: blocking status [ complement of values from SV to ?"MAT_SP_STATUS" - in the SV-entries permitted at the second character! Value range for 1st character is not to be changed ] ## APS: Sperrstatus  [ Werte aus SV zu  "MAT_SP_STATUS" -  Ergaenzungen der SV-Eintraege  im 2.Zeichen erlaubt!  Wertebereich f?r 1.Zeichen nicht aendern ]'
/

COMMENT ON COLUMN INGOTMANMAT_VD.STOCKOWNER IS
'MAT: defines if a material belongs to the superposed ERP system or to PSImetals PES, or is known in both systems. values: ERP, PES, ERP_PES'
/

COMMENT ON COLUMN INGOTMANMAT_VD.SYSTEM IS
'MAT: Name of system or application section (e.g. GLO, PES, WTM, GUI, SAP, ...).'
/

COMMENT ON COLUMN INGOTMANMAT_VD.SYS_KZ IS
'MAT: APS: dataset status (deleted, activ etc.) (APS/ALS: ?value-changing  from SV to ?SYS_KZ for SV-entries is not allowed!)'
/

COMMENT ON COLUMN INGOTMANMAT_VD.THICKNESSDEFAULT IS
'MAT: Default average thickness of one material within a bulk mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.TMPREWORKPOID IS
'MAT: ID of intermediate rework order'
/

COMMENT ON COLUMN INGOTMANMAT_VD.TYP IS
'MAT: ALS/PES/WTM: type of the material: e.g. S(melt), BR(slab), RG(ring), WB(hot strip), KB (cold strip).It is used  in order do discern piece dimension.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.UPDATEZAEHLER IS
'MAT: update-counter for optimistic locking ## Updatezaehler fuer Optimistic Locking'
/

COMMENT ON COLUMN INGOTMANMAT_VD.UPOS_NRIST IS
'MAT: identification of the last customer order sub position, is also kept in disconnected state ## Identifiaktion der letzten Kundenauftragsunterposition, verbleibt auch im abgebundenen Zustand'
/

COMMENT ON COLUMN INGOTMANMAT_VD.UPOS_NRPLAN IS
'MAT: Material is planned for sales/customer order item.'
/

COMMENT ON COLUMN INGOTMANMAT_VD.VERPACKUNGSSCHLUESSEL IS
'MAT: WTM/PES: package-key'
/

COMMENT ON COLUMN INGOTMANMAT_VD.VERSION IS
'MAT: APS:intelligent version counter with respect to APS/ALS'
/

COMMENT ON COLUMN INGOTMANMAT_VD.WEIGHTDEFAULT IS
'MAT: Default average weight of one material within a bulk kg'
/

COMMENT ON COLUMN INGOTMANMAT_VD.WIDTHGROSS IS
'MAT: Gross width mm'
/

COMMENT ON COLUMN INGOTMANMAT_VD.WTMNEXTDESTINATION IS
'MAT: WTM: Next logistical destination provided by WTM (via destination finding matrix configuration: result is a zone/field name, which is saved as a material attribute here).'

/

--
-- !! Attention !!
-- Existing DD entries in tables DD_ATTR/DD_ATTRTEXT/DDGUI_ATTR for above
-- view will be overwritten by execution kmpDDToolsPrj.postViewCreation
-- (previous call: gloToolsPRJ.GenViewComm_postViewIntoDD_2DB).
-- If there are necessary special DD-configuration for the view needed, please
-- append single UPDATEs in this script after the generation call
--
BEGIN

  kmpDDToolsPrj.postViewCreation
  (
    PI_VIEWNAME     => 'INGOTMANMAT_VD',
    PI_TABNAMELIST  => 'MAT, LAGER',
    PI_DDSYSTEM     => 'PES-S-GUI',
    pi_PKList       => 'ME_ID'
  );

END;

/
