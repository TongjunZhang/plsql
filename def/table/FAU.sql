CREATE TABLE FAU
(
  FA_NR VARCHAR2 (20) NOT NULL,
  AUFTRAGSART VARCHAR2 (10),
  BEREICH VARCHAR2 (5),
  KUNDENNR VARCHAR2 (10),
  KUNDENTEXT VARCHAR2 (30),
  BEMERKUNG VARCHAR2 (80),
  PES_STATUS VARCHAR2 (2),
  FA_TYP VARCHAR2 (2),
  F_STATUS VARCHAR2 (2),
  AU_NR VARCHAR2 (80),
  UPOS_NR VARCHAR2 (8),
  TAPVERSION NUMBER (10,0),
  EGEW_SOLL NUMBER (12,4),
  AGEW_SOLL NUMBER (12,4),
  EGEW_IST NUMBER (12,4),
  AGEW_IST NUMBER (12,4),
  ERPEGEW_SOLL NUMBER (12,4),
  ERPAGEW_SOLL NUMBER (12,4),
  ERPMATERIALNR VARCHAR2 (40),
  ERPFA_NR VARCHAR2 (40),
  ERPWERK VARCHAR2 (10),
  ERPINSPECTIONPLAN VARCHAR2 (100),
  DTERPEMPFANGEN DATE,
  STDINSPECTIONPLAN VARCHAR2 (100),
  TERMIN_BEGINN_SOLL DATE,
  TERMIN_FL_SOLL DATE,
  AGGREGATION VARCHAR2 (1),
  INAGGREGATION VARCHAR2 (1),
  PRIO VARCHAR2 (2),
  FAU_ST_ID VARCHAR2 (30),
  FAU_ST_VERSION NUMBER (4,0),
  DYN_KZ VARCHAR2 (1),
  AKTION_ID NUMBER (10,0),
  AGGR_TYP VARCHAR2 (2),
  SCOPE VARCHAR2 (40) DEFAULT '1/',
  SYS_KZ VARCHAR2 (1) DEFAULT 'A',
  VERSION NUMBER (4,0) DEFAULT -1,
  ODPOIDEXTERNAL VARCHAR2 (20),
  ODTHREADNO NUMBER (20,0),
  ODPONO NUMBER (20,0),
  ODDUEDATEMIN DATE,
  ODDUEDATEMAX DATE,
  INNOPCSTGT NUMBER (4,0),
  INNOPCSACT NUMBER (4,0),
  OUTNOPCSTGT NUMBER (4,0),
  OUTNOPCSACT NUMBER (4,0),
  ORDERINGUNIT VARCHAR2 (4),
  ODERSTELLER VARCHAR2 (10),
  ACTUALSUPPLIEDPCS NUMBER (4,0),
  ACTNOPCS NUMBER (4,0),
  SHIPDESTCODE VARCHAR2 (10),
  SHIPDEST VARCHAR2 (40),
  DTSHIPMIN DATE,
  DTSHIPMAX DATE,
  PRODUCTID VARCHAR2 (32),
  SHIPCARRIERCODE VARCHAR2 (36),
  ERSTELLER VARCHAR2 (32),
  ERSTELLDATUM DATE,
  AENDERER VARCHAR2 (32),
  AENDDATUM DATE,
  ARCHIVDATUM DATE,
  UPDATEZAEHLER NUMBER (8,0),
  SYSTEM VARCHAR2 (30),
  INLENGTHTGT NUMBER (16,4),
  INLENGTHACT NUMBER (16,4),
  OUTLENGTHTGT NUMBER (16,4),
  OUTLENGTHACT NUMBER (16,4),
  FLAGISBLOCKED VARCHAR2 (1) DEFAULT 'N' NOT NULL,
  REWORKLOTID VARCHAR2 (20),
  QSTANDARD VARCHAR2 (50),
  QGRADE VARCHAR2 (50),
  PRODUCTTYPE VARCHAR2 (10),
  WELDINGNUMBER NUMBER (10,0),
  PRODUCTFAMILY VARCHAR2 (60),
  DELIVERY_DATE DATE,
  FORECAST_DATE DATE,
  YIELDFACTOR NUMBER (4,3),
  PR_REF_FA_NR VARCHAR2 (20),
  ORDER_WEIGHT_TOL NUMBER (12,4),
  ODSOID VARCHAR2 (10),
  ODSOINO NUMBER (4,0)
)
PCTFREE 10
INITRANS 1
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
NOCACHE
NOPARALLEL
LOGGING
/

COMMENT ON TABLE FAU IS
'APS/PES. Production order
## APS/PES: Fertigungsauftrag'
/

COMMENT ON COLUMN FAU.ACTNOPCS IS
'Actual number of pieces'
/

COMMENT ON COLUMN FAU.ACTUALSUPPLIEDPCS IS
'Actual number of supplied pieces'
/

COMMENT ON COLUMN FAU.AENDDATUM IS
'date of last change, generally administrated by trigger'
/

COMMENT ON COLUMN FAU.AENDERER IS
'username reponsible for change, generally administrated by trigger'
/

COMMENT ON COLUMN FAU.AGEW_IST IS
'production quantity in kg already put out at the last production step of the PO
## Ausbringewicht Ist: Am letzten FAG des FAU bereits ausgebrachte Menge in kg'
/

COMMENT ON COLUMN FAU.AGEW_SOLL IS
'production quantity in kg to be put out at the last production step of the PO
## Ausbringewicht Soll: Am letzten FAG des FAU auszubringende Menge in kg'
/

COMMENT ON COLUMN FAU.AGGREGATION IS
'X means: PO is aggregator, i.e. it aggregates other POs (combines them), else = NULL
## X bedeutet:  FAU ist Aggregator, d.h. aggregiert andere FAUs (fasst sie zusammen).
sonst = NULL'
/

COMMENT ON COLUMN FAU.AGGR_TYP IS
'APS: currently not active / please do not allocate! Currently in use (by old projects) keyword "VORAB-Auftrag", used in an alternative dialogue for detailed information (used  by few projects) and misused as PO-generation-failure-code for TKN.
## APS: z.Zt. nicht aktiv / bitte nicht belegen!  - Zur Zeit noch in Nutzung (durch Altprojekte) Stichwort "VORAB-Auftrag", in einem alternativem Detailauskunftsdialog (von wenigen Projekten genutzt) und als FA-Generierungs-Fehlercode f£¿r TKN missbraucht.'
/

COMMENT ON COLUMN FAU.AKTION_ID IS
'APS: value is not 0 in case order is aggregator (reference to the production order allocations modified by the aggregation)
## APS: Wert ungleich 0, wenn Auftrag Aggregator ist (Referenz zu den FAUZen, die durch Aggregation modifiziert wurden)'
/

COMMENT ON COLUMN FAU.ARCHIVDATUM IS
'given time for archival storage'
/

COMMENT ON COLUMN FAU.AUFTRAGSART IS
'PES: Project specific classification of different kinds of orders: eg setting up order, trial order, customer return'
/

COMMENT ON COLUMN FAU.AU_NR IS
'internal OrderId(artificial Key) (Reference to TAP/TAUP)
## identifikation des Kundenauftrags'
/

COMMENT ON COLUMN FAU.BEMERKUNG IS
'note/free text'
/

COMMENT ON COLUMN FAU.BEREICH IS
'(logical) area: e.g. steelwork, rolling mill, wire mill'
/

COMMENT ON COLUMN FAU.DELIVERY_DATE IS
'PRJ:FAU f_status change from UR to BR set the FAG RTS TERMIN_BIS to this column'
/

COMMENT ON COLUMN FAU.DTERPEMPFANGEN IS
'date of the last data transfer of the superposed ERP-system'
/

COMMENT ON COLUMN FAU.DTSHIPMAX IS
'SHP: Latest shipping date.'
/

COMMENT ON COLUMN FAU.DTSHIPMIN IS
'SHP: Earliest shipping date.'
/

COMMENT ON COLUMN FAU.DYN_KZ IS
'APS/ALS: mode of the dynamic stock adjustage [values in DYN_LAG , SV - no change of the contents is allowed'
/

COMMENT ON COLUMN FAU.EGEW_IST IS
'current production quantity in kg related to the first production step of the PO, is updated at allocation and deallocation of material
## Einsatzgewicht Ist bezogen auf den ersten FAG des FAU in kg, wird bei Anbinden u. Abbinden von Material aktualisiert'
/

COMMENT ON COLUMN FAU.EGEW_SOLL IS
'targeted input weight: production quantity in kg at the 1st production step of the PO
## Einsatzgewicht Soll: Am 1.FAG des FAU einzusetzende Menge in kg'
/

COMMENT ON COLUMN FAU.ERPAGEW_SOLL IS
'ERP production quantity in kg to be put out at the last production step of the PO
## ERP Ausbringewicht Soll: Am letzten FAG des FAU auszubringende Menge in kg'
/

COMMENT ON COLUMN FAU.ERPEGEW_SOLL IS
'ERP targeted input weight: production quantity in kg at the 1st production step of the PO
## ERP Einsatzgewicht Soll: Am 1.FAG des FAU einzusetzende Menge in kg'
/

COMMENT ON COLUMN FAU.ERPFA_NR IS
'original production order number from the superposed ERP system (filled only if 1:1 Relation to ERP porduction order)
## Original-Fertigungsauftragsnummer vom ueberlagerten ERP-System (nur bei 1:1-Beziehung zu ERP-FA gef£¿llt)'
/

COMMENT ON COLUMN FAU.ERPINSPECTIONPLAN IS
'REFKEY of inspection plan received from ERP'
/

COMMENT ON COLUMN FAU.ERPMATERIALNR IS
'material number (sort, grade, quality, steel brand) of the superposed ERP-system for classifying material or additives'
/

COMMENT ON COLUMN FAU.ERPWERK IS
'assigned plant in the superposed ERP-system'
/

COMMENT ON COLUMN FAU.ERSTELLDATUM IS
'creation date of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN FAU.ERSTELLER IS
'originator of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN FAU.FAU_ST_ID IS
'reference to the master-dataset (order template)
## Referenz auf den Stamm-Datensatz (Auftrags-Konserve)'
/

COMMENT ON COLUMN FAU.FAU_ST_VERSION IS
'reference to the master-dataset (order template)
## Referenz auf den Stamm-Datensatz (Auftrags-Konserve)'
/

COMMENT ON COLUMN FAU.FA_NR IS
'unique identification of the production order'
/

COMMENT ON COLUMN FAU.FA_TYP IS
'APS/PES: allowed types of the production order. The values must correspond with the values in SV for APS.
## APS/PES: Erlaubte Werte des FauTyps. Die Werte m£¿ssen mit den entsprechenden Werten in SV f£¿r APS abgestimmt werden.j'
/

COMMENT ON COLUMN FAU.FLAGISBLOCKED IS
'Flag: Sales order is blocked or not (Y/N) (calculated value based on the existing order issues and their blocking state)'
/

COMMENT ON COLUMN FAU.FORECAST_DATE IS
'PRJ: after recive fag_parm store the rts date to this column'
/

COMMENT ON COLUMN FAU.F_STATUS IS
'schedule referred status of the order or production step'
/

COMMENT ON COLUMN FAU.INAGGREGATION IS
'X means: PO is involved in an aggregation, i.e. it is aggregated by another PO, else = NULL
## X bedeutet:  FAU ist an einer Aggregation beteiligt, d.h. wird von einem anderen FAU aggregiert, sonst = NULL'
/

COMMENT ON COLUMN FAU.INLENGTHACT IS
'Total length (mm) which was allocated at the first PO Step'
/

COMMENT ON COLUMN FAU.INLENGTHTGT IS
'Total required length (mm)'
/

COMMENT ON COLUMN FAU.INNOPCSACT IS
'Total charged no of input pieces (would be EANZ_IST in old glossary)'
/

COMMENT ON COLUMN FAU.INNOPCSTGT IS
'Total required no of input pieces (would be EANZ_SOLL in old glossary)'
/

COMMENT ON COLUMN FAU.KUNDENNR IS
'customer or consumer number
## Kunden- oder Verbrauchernummer'
/

COMMENT ON COLUMN FAU.KUNDENTEXT IS
'appellation of the customer
## Bezeichnung des Kunden'
/

COMMENT ON COLUMN FAU.ODDUEDATEMAX IS
'OD: Latest possible production date (OD-DueDateMax'
/

COMMENT ON COLUMN FAU.ODDUEDATEMIN IS
'OD: Earliest possible production date (OD-DueDateMin)'
/

COMMENT ON COLUMN FAU.ODERSTELLER IS
'OD: Production scheduler or planner (OD-Auftragserfasser)'
/

COMMENT ON COLUMN FAU.ODPOIDEXTERNAL IS
'OD: External POId in Order Dressing
'
/

COMMENT ON COLUMN FAU.ODPONO IS
'OD: internal OD identification of the PO, surrogate key
'
/

COMMENT ON COLUMN FAU.ODSOID IS
'Prj: Sales Order Id in Order Dressing ## Sales Order Id in Order Dressing'
/

COMMENT ON COLUMN FAU.ODSOINO IS
'Prj: Sales Order Item number in Order Dressing ## Sales Order Item number in Order Dressing'
/

COMMENT ON COLUMN FAU.ODTHREADNO IS
'OD: ThreadId, is used in Order Dressing at cPOs to substructure the PO, surrogate key'
/

COMMENT ON COLUMN FAU.ORDERINGUNIT IS
'Unit which was ordered by the customer (e.g. kg, lb, pcs).'
/

COMMENT ON COLUMN FAU.ORDER_WEIGHT_TOL IS
'Prj:Order target weight tolerance.'
/

COMMENT ON COLUMN FAU.OUTLENGTHACT IS
'Total produced length (mm)'
/

COMMENT ON COLUMN FAU.OUTLENGTHTGT IS
'Total required output length (mm) to be produced'
/

COMMENT ON COLUMN FAU.OUTNOPCSACT IS
'Total produced no of output pieces (would be AANZ_IST in old glossary)'
/

COMMENT ON COLUMN FAU.OUTNOPCSTGT IS
'Total required/ordered no of output pieces (would be AANZ_SOLL in old glossary)'
/

COMMENT ON COLUMN FAU.PES_STATUS IS
'manufacturing status of the order- or production-step regarding PES
## Fertigungsstatus des Auftrags- bzw Arbeitsgangs bzgl PES'
/

COMMENT ON COLUMN FAU.PRIO IS
'APS: parameter for priority-controlled scheduling [values: "0", £¿]
## APS: Parameter f£¿r prioritaetengesteuerte Terminierung [Werte: "0", ...]'
/

COMMENT ON COLUMN FAU.PRODUCTID IS
'product id for the type of matreial ordered by the customer'
/

COMMENT ON COLUMN FAU.PRODUCTTYPE IS
'product type'
/

COMMENT ON COLUMN FAU.PR_REF_FA_NR IS
'PRJ :purchase order referenced production order number'
/

COMMENT ON COLUMN FAU.QGRADE IS
'Target grade within Q-Standard (e.g. X70)'
/

COMMENT ON COLUMN FAU.QSTANDARD IS
'Target standard (norm) for produced material (e.g. API-5L, ASTM-516, ...)'
/

COMMENT ON COLUMN FAU.REWORKLOTID IS
'LotId of the lot for which the lot rework got created'
/

COMMENT ON COLUMN FAU.SCOPE IS
'APS: logical scope of application for segmentation of the data volume
## APS: Logischer Gueltigkeitsbereich zur Aufteilung des Datenvolumens'
/

COMMENT ON COLUMN FAU.SHIPCARRIERCODE IS
'SHP: Carrier code.'
/

COMMENT ON COLUMN FAU.SHIPDEST IS
'SHP: Destination this order will be shipped to (address).'
/

COMMENT ON COLUMN FAU.SHIPDESTCODE IS
'SHP: Code of the destination this order will be shipped to.'
/

COMMENT ON COLUMN FAU.STDINSPECTIONPLAN IS
'REFKEY of inspection plan determined by PES'
/

COMMENT ON COLUMN FAU.SYSTEM IS
'Name of system or application section (e.g. GLO, PES, WTM, GUI, SAP, ...).'
/

COMMENT ON COLUMN FAU.SYS_KZ IS
'APS: dataset status (deleted, activ etc.) (APS/ALS: £¿value-changing  from SV to £¿SYS_KZ for SV-entries is not allowed!)'
/

COMMENT ON COLUMN FAU.TAPVERSION IS
'version of AU_NR'
/

COMMENT ON COLUMN FAU.TERMIN_BEGINN_SOLL IS
'targeted start date
## Sollbeginntermin'
/

COMMENT ON COLUMN FAU.TERMIN_FL_SOLL IS
'targeted end date (for the provision on the manufacturing store) (deadline)
## Ende-Solltermin (fuer die Bereitstellung im Fertiglager) (Zielterminvorgabe)'
/

COMMENT ON COLUMN FAU.UPDATEZAEHLER IS
'update-counter for optimistic locking
## Updatezaehler fuer Optimistic Locking'
/

COMMENT ON COLUMN FAU.UPOS_NR IS
'sub-item of a customer order'
/

COMMENT ON COLUMN FAU.VERSION IS
'APS:intelligent version counter with respect to APS/ALS'
/

COMMENT ON COLUMN FAU.WELDINGNUMBER IS
'welding numbers'
/

COMMENT ON COLUMN FAU.YIELDFACTOR IS
'prj: Yield factor of the PO, accumulated from FAGVP.AUSBRINGEN'
/

CREATE INDEX FAU_AUFTRAGSART_FIDX
ON FAU
(
  AUFTRAGSART
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

CREATE INDEX FAU_BEREICH_FIDX
ON FAU
(
  BEREICH
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

CREATE INDEX FAU_CUSTOMER_FIDX
ON FAU
(
  AU_NR ,
  TAPVERSION ,
  UPOS_NR
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

CREATE INDEX FAU_FATYP_FIDX
ON FAU
(
  FA_TYP
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

CREATE INDEX FAU_FSTATUS_FIDX
ON FAU
(
  F_STATUS
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

CREATE INDEX FAU_PESSTATUS_FIDX
ON FAU
(
  PES_STATUS
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

CREATE INDEX XIF449FAU
ON FAU
(
  SYSTEM
)
PCTFREE 10
INITRANS 2
MAXTRANS 255
TABLESPACE USERS
STORAGE
(
  INITIAL 64 K
  NEXT 1 M
  MINEXTENTS 1
  MAXEXTENTS UNLIMITED
  -- PCTINCREASE 0
  BUFFER_POOL DEFAULT
)
LOGGING
/

ALTER TABLE FAU ADD
(
  CONSTRAINT PK_FAU
  PRIMARY KEY
  (
    FA_NR
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  USING INDEX
  PCTFREE 10
  INITRANS 2
  MAXTRANS 255
  TABLESPACE USERS
  STORAGE
  (
    INITIAL 64 K
    NEXT 1 M
    MINEXTENTS 1
    MAXEXTENTS UNLIMITED
    -- PCTINCREASE 0
    BUFFER_POOL DEFAULT
  )
  LOGGING
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_FAU2BEREICH
  FOREIGN KEY
  (
    BEREICH
  )
  REFERENCES VLBEREICH
  (
    BEREICH
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_FAU2GLOSYSTEM
  FOREIGN KEY
  (
    SYSTEM
  )
  REFERENCES GLO_SYSTEM
  (
    SYSTEM
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_FAU2VLFAUART
  FOREIGN KEY
  (
    AUFTRAGSART
  )
  REFERENCES VLAUFTRAGSART
  (
    AUFTRAGSART
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_FAU2VLFA_TYP
  FOREIGN KEY
  (
    FA_TYP
  )
  REFERENCES VLFA_TYP
  (
    FA_TYP
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_FAU2VLFSTATUS
  FOREIGN KEY
  (
    F_STATUS
  )
  REFERENCES VLF_STATUS
  (
    F_STATUS
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_FAU2VLPESSTATUS
  FOREIGN KEY
  (
    PES_STATUS
  )
  REFERENCES VLPES_STATUS
  (
    PES_STATUS
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FK_TAUP_FAU
  FOREIGN KEY
  (
    AU_NR,
    TAPVERSION,
    UPOS_NR
  )
  REFERENCES TAUP
  (
    AU_NR,
    TAPVERSION,
    UPOS_NR
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE FAU ADD
(
  CONSTRAINT FAU_FLAGISBLOCKED_CHK
  CHECK
  (
    FLAGISBLOCKED IN ('N', 'Y')
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

CREATE OR REPLACE TRIGGER FAU_STAMP
BEFORE  INSERT OR UPDATE ON FAU
FOR EACH ROW
BEGIN
  -- Archiver updating only the archiving-timesptamp, nothing else!
  IF gloEnv.ProcName = 'ARCHIVER' THEN RETURN; END IF;
  IF INSERTING THEN
    :new.ERSTELLDATUM := SYSDATE;
    :new.ERSTELLER := gloEnv.getUserId;
    :new.AENDDATUM := :new.ERSTELLDATUM;
    :new.AENDERER := gloEnv.getUserId;
    :new.UPDATEZAEHLER := 0;
  ELSE
    :new.ERSTELLDATUM := :old.ERSTELLDATUM;
    :new.AENDDATUM := SYSDATE;
    :new.ERSTELLER := :old.ERSTELLER;
    :new.AENDERER := gloEnv.getUserId;
    :new.ARCHIVDATUM := :old.ARCHIVDATUM;
    IF :old.UPDATEZAEHLER < 99999999 THEN
      :new.UPDATEZAEHLER := NVL(:old.UPDATEZAEHLER,0) + 1;
    ELSE
      :new.UPDATEZAEHLER := 1;
    END IF;
  END IF;
END;
/


