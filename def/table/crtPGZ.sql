CREATE TABLE PGZ
(
  PG_ID VARCHAR2 (20) NOT NULL,
  LFD_ZEILE NUMBER (4,0) NOT NULL,
  LFD_ZEILE_SUB NUMBER (4,0) NOT NULL,
  P_STATUS VARCHAR2 (2),
  PGZTYP VARCHAR2 (20),
  FA_NR VARCHAR2 (20),
  AG_ID NUMBER (4,0),
  ME_ID VARCHAR2 (20),
  ANLAGE VARCHAR2 (10),
  ANLAGE_SUB VARCHAR2 (10),
  PGZBEZEICHNUNG VARCHAR2 (10),
  POS NUMBER (5,0),
  GEWICHT NUMBER (12,4),
  ME_P_STATUS VARCHAR2 (2),
  ME_TYP VARCHAR2 (2),
  WERKSGUETE VARCHAR2 (10),
  SEQUENZ_NR NUMBER (8,0),
  CHARGEN_NR NUMBER (8,0),
  COIL_BLOCK_ID VARCHAR2 (20),
  BEMERKUNG VARCHAR2 (128),
  LAUFZEIT NUMBER (10,0),
  ME_ID_HIST VARCHAR2 (1000),
  VD_GEWICHTSOLL NUMBER (12,4),
  VD_TMBEZ VARCHAR2 (20),
  VD_TMTYP VARCHAR2 (12),
  DTVERLADUNG DATE,
  PG_IDREF VARCHAR2 (20),
  LFD_ZEILEREF NUMBER (4,0),
  LFD_ZEILE_SUBREF NUMBER (4,0),
  SCOPE VARCHAR2 (40) DEFAULT '1/',
  SYS_KZ VARCHAR2 (1) DEFAULT 'A',
  VERSION NUMBER (4,0) DEFAULT -1,
  ERSTELLER VARCHAR2 (32),
  ERSTELLDATUM DATE,
  AENDERER VARCHAR2 (32),
  AENDDATUM DATE,
  ARCHIVDATUM DATE,
  UPDATEZAEHLER NUMBER (8,0),
  SYSTEM VARCHAR2 (30),
  SETUPTIME NUMBER (10,0),
  COFFIN_NAME VARCHAR2 (100),
  ZONE_INDEX NUMBER (10,0)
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

COMMENT ON TABLE PGZ IS
'APS/PES/WTM: program row of the program (material rows an order rows)
## APS/PES/WTM: Programmzeile zum Programm (Material- und Auftragszeilen)'
/

COMMENT ON COLUMN PGZ.AENDDATUM IS
'date of last change, generally administrated by trigger'
/

COMMENT ON COLUMN PGZ.AENDERER IS
'username reponsible for change, generally administrated by trigger'
/

COMMENT ON COLUMN PGZ.AG_ID IS
'unique identification of the production step within the production order, no semantics concerning the sequence or the kind of the processing step'
/

COMMENT ON COLUMN PGZ.ANLAGE IS
'physical line (aggregate) of a line type (group of aggregates), e.g. SGA1 in correlation to aggregate group SGA. Using APS this entry has to correlate with SGA.'
/

COMMENT ON COLUMN PGZ.ANLAGE_SUB IS
'ALS: hierarchy key; at parallel production, e.g. several threads within a program
## ALS: Hierarchieschluessel; bei paralleler Fertigung, z. B. mehrere Straenge innerhalb eines Programms'
/

COMMENT ON COLUMN PGZ.ARCHIVDATUM IS
'given time for archival storage'
/

COMMENT ON COLUMN PGZ.BEMERKUNG IS
'note/free text'
/

COMMENT ON COLUMN PGZ.CHARGEN_NR IS
'ALS: no. of the charge (!= PGZ-Ident - in special modules: only continuous casting (PGZ = melt))
## ALS: Nr der Charge  (!= PGZ-Ident  - bei Spezialmodulen: nur Strangguss  (PGZ = Schmelze))'
/

COMMENT ON COLUMN PGZ.COFFIN_NAME IS
'Coffin name for LScheduler.'
/

COMMENT ON COLUMN PGZ.COIL_BLOCK_ID IS
'ALS: ID of the coil block formatted mm/nn:pp, i.e. mm-th coil of nn coils, which are used for the creation of  pp coils. (=n PGZs = amount of input material of the cross-cutting combination (n x m) - in special modules: modules coil set-up, cross-cutting combination) ## ALS: ID des Coilblocks im Format mm/nn:pp, d.h. mm-tes Coil von nn Coils, die zur Bildung von pp Coils verwendet werden. (=n PGZs =Menge der Einlaufmaterialien der Schnittkombination (n x m) - bei Spezialmodulen: Module Coilaufbau, Schnittkombination)'
/

COMMENT ON COLUMN PGZ.DTVERLADUNG IS
'PES: loading date'
/

COMMENT ON COLUMN PGZ.ERSTELLDATUM IS
'creation date of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN PGZ.ERSTELLER IS
'originator of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN PGZ.FA_NR IS
'unique identification of the production order'
/

COMMENT ON COLUMN PGZ.GEWICHT IS
'planned weight in kilograms
## Eingeplantes Gewicht in kg'
/

COMMENT ON COLUMN PGZ.LAUFZEIT IS
'otal duration for the program/programline
##Laufzeit f¿r das ganze Programm bzw. die Programmzeilee'
/

COMMENT ON COLUMN PGZ.LFD_ZEILE IS
'category of the program in step 1 (order reference)'
/

COMMENT ON COLUMN PGZ.LFD_ZEILEREF IS
'Reference to the program row this program row belongs to - row level.'
/

COMMENT ON COLUMN PGZ.LFD_ZEILE_SUB IS
'category of the program in step 2 (material row). For order rows this field is 0.'
/

COMMENT ON COLUMN PGZ.LFD_ZEILE_SUBREF IS
'Reference to the program row this program row belongs to - row sub level.'
/

COMMENT ON COLUMN PGZ.ME_ID IS
'ALS,PES,WTM: unique, if applicable, artificial material identification'
/

COMMENT ON COLUMN PGZ.ME_ID_HIST IS
'PES/APS: List of ME_IDs that were plannend in a program row beneath this production order step, before the creation of the actual material. Only the relevant mother-ME_ID for each creation. Separator is a ; .
##PES/APS: Liste von ME_IDs, unter der die aktuell eingeplante Materialeinheit bisher in dieser Arbeitsgangzeile eingeplant war. Nur die relevanten Mutter-ME_Id je Entstehung wird vermerkt. Trennzeichen ist das ; .'
/

COMMENT ON COLUMN PGZ.ME_P_STATUS IS
'ALS status of the input piece (PA/PR)
## ALS:Status des Einsatzstueckes (PA/PR)'
/

COMMENT ON COLUMN PGZ.ME_TYP IS
'ALS: Materialtyp des Einsatzstueckes: zB Schmelze, BRamme, RinG, dient u.a. zur Unterscheidung der Stueckgeometrie'
/

COMMENT ON COLUMN PGZ.PGZBEZEICHNUNG IS
'appellation of the program row (local ident or project-specific nomination)
## Bezeichnung der Programmzeile (lokaler Ident oder projektspezifische Namensgebung)'
/

COMMENT ON COLUMN PGZ.PGZTYP IS
'PES-internal differentiation between order row (A) and material row (M)
## PES-interne Unterschiedung zwischen (A)uftragszeile und (M)aterialzeile'
/

COMMENT ON COLUMN PGZ.PG_ID IS
'identification of the program head of the line program
## Identifikation des Programmkopfs zum Anlagenprogramm'
/

COMMENT ON COLUMN PGZ.PG_IDREF IS
'Reference to the program this program belongs to (e.g connecting load program to shipping program).'
/

COMMENT ON COLUMN PGZ.P_STATUS IS
'status of program or program row
## Programm bzw Programmzeilenstatus'
/

COMMENT ON COLUMN PGZ.SCOPE IS
'APS: logical scope of application for segmentation of the data volume
## APS: Logischer Gueltigkeitsbereich zur Aufteilung des Datenvolumens'
/

COMMENT ON COLUMN PGZ.SEQUENZ_NR IS
'ALS: no. of the sequence (!= PG-number - in special modules: only continuous casting (PGZ = melt))
## ALS: Nr der Sequenz (!= PG-Nummer - bei Spezialmodulen: nur Strangguss (PGZ = Schmelze))'
/

COMMENT ON COLUMN PGZ.SETUPTIME IS
'Required setup time for individual material (if material row) or production order (if order row) ## erforderliche Ruestzeit f¿r Materialzeile oder Auftragszeile'
/

COMMENT ON COLUMN PGZ.SYSTEM IS
'Name of system or application section (e.g. GLO, PES, WTM, GUI, SAP, ...).'
/

COMMENT ON COLUMN PGZ.SYS_KZ IS
'APS: dataset status (deleted, activ etc.) (APS/ALS: ¿value-changing  from SV to ¿SYS_KZ for SV-entries is not allowed!)'
/

COMMENT ON COLUMN PGZ.UPDATEZAEHLER IS
'update-counter for optimistic locking
## Updatezaehler fuer Optimistic Locking'
/

COMMENT ON COLUMN PGZ.VD_GEWICHTSOLL IS
'weight in kilograms
## Gewicht in kg'
/

COMMENT ON COLUMN PGZ.VD_TMBEZ IS
'WTM: description of the means of transport
## WTM: Bezeichnung desTransportmittels'
/

COMMENT ON COLUMN PGZ.VD_TMTYP IS
'WTM: type of the means of transport
## WTM: Typ des Transportmittels'
/

COMMENT ON COLUMN PGZ.VERSION IS
'APS:intelligent version counter with respect to APS/ALS'
/

COMMENT ON COLUMN PGZ.WERKSGUETE IS
'ALS: steel brand (in special modules: only continuous casting (PGZ = melt)
## ALS: Stahlmarke (bei Spezialmodulen:  nur Strangguss (PGZ = Schmelze))'
/

COMMENT ON COLUMN PGZ.ZONE_INDEX IS
'Program zone index for LScheduler.'
/

CREATE INDEX PGZ_ANLAGE_IDX
ON PGZ
(
  ANLAGE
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

CREATE INDEX PGZ_FANR_AGID_IDX
ON PGZ
(
  FA_NR ,
  AG_ID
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

CREATE INDEX PGZ_FANR_IDX
ON PGZ
(
  FA_NR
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

CREATE INDEX PGZ_MEID_IDX
ON PGZ
(
  ME_ID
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

CREATE INDEX PGZ_PGID_IDX
ON PGZ
(
  PG_ID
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

CREATE INDEX PGZ_PGZBEZ_IDX
ON PGZ
(
  PGZBEZEICHNUNG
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

CREATE INDEX PGZ_POS_IDX
ON PGZ
(
  POS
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

CREATE INDEX PGZ_PSTATUS_IDX
ON PGZ
(
  P_STATUS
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

CREATE INDEX XIF389PGZ
ON PGZ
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

CREATE INDEX XIF390PGZ
ON PGZ
(
  PG_IDREF ,
  LFD_ZEILEREF ,
  LFD_ZEILE_SUBREF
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

ALTER TABLE PGZ ADD
(
  CONSTRAINT PK_PGZ
  PRIMARY KEY
  (
    PG_ID,
    LFD_ZEILE,
    LFD_ZEILE_SUB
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

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_FAG_PGZ
  FOREIGN KEY
  (
    FA_NR,
    AG_ID
  )
  REFERENCES FAG
  (
    FA_NR,
    AG_ID
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_FAU_PGZ
  FOREIGN KEY
  (
    FA_NR
  )
  REFERENCES FAU
  (
    FA_NR
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_MAT_PGZ
  FOREIGN KEY
  (
    ME_ID
  )
  REFERENCES MAT
  (
    ME_ID
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_PGZ2ANLAGE
  FOREIGN KEY
  (
    ANLAGE
  )
  REFERENCES ANLAGE
  (
    ANLAGE
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  DISABLE NOVALIDATE
)
/

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_PGZ2PGZ
  FOREIGN KEY
  (
    PG_IDREF,
    LFD_ZEILEREF,
    LFD_ZEILE_SUBREF
  )
  REFERENCES PGZ
  (
    PG_ID,
    LFD_ZEILE,
    LFD_ZEILE_SUB
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_PGZ2VLPGZSTATUS
  FOREIGN KEY
  (
    P_STATUS
  )
  REFERENCES VLPGZP_STATUS
  (
    P_STATUS
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_PGZ_SYSTEM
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

ALTER TABLE PGZ ADD
(
  CONSTRAINT FK_PG_PGZ
  FOREIGN KEY
  (
    PG_ID
  )
  REFERENCES PG
  (
    PG_ID
  )
  NOT DEFERRABLE INITIALLY IMMEDIATE
  ENABLE
)
/

CREATE OR REPLACE TRIGGER PGZ_STAMP
BEFORE  INSERT OR UPDATE ON PGZ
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

