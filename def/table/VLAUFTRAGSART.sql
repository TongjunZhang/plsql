CREATE TABLE VLAUFTRAGSART
(
  AUFTRAGSART VARCHAR2 (10) NOT NULL,
  ERPAUFTRAGSART VARCHAR2 (10),
  ERSTELLER VARCHAR2 (32),
  ERSTELLDATUM DATE,
  AENDERER VARCHAR2 (32),
  AENDDATUM DATE,
  ARCHIVDATUM DATE,
  UPDATEZAEHLER NUMBER (8,0),
  SYSTEM VARCHAR2 (30)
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

COMMENT ON TABLE VLAUFTRAGSART IS
'PES: type classification of orders: process order, set-up orders
## PES: Dient zur Unterscheidung zwischen verschiedenen Arten von Auftr¿n: Proze¿uftrag, R¿stauftrag etc'
/

COMMENT ON COLUMN VLAUFTRAGSART.AENDDATUM IS
'date of last change, generally administrated by trigger'
/

COMMENT ON COLUMN VLAUFTRAGSART.AENDERER IS
'username reponsible for change, generally administrated by trigger'
/

COMMENT ON COLUMN VLAUFTRAGSART.ARCHIVDATUM IS
'given time for archival storage'
/

COMMENT ON COLUMN VLAUFTRAGSART.AUFTRAGSART IS
'description of different kinds of orders: e.g. production order, setting up order, test order,  returns'
/

COMMENT ON COLUMN VLAUFTRAGSART.ERPAUFTRAGSART IS
'order type as it is transferred from ERP in the interface'
/

COMMENT ON COLUMN VLAUFTRAGSART.ERSTELLDATUM IS
'creation date of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN VLAUFTRAGSART.ERSTELLER IS
'originator of the data record, generally administrated by trigger'
/

COMMENT ON COLUMN VLAUFTRAGSART.SYSTEM IS
'Name of system or application section (e.g. GLO, PES, WTM, GUI, SAP, ...).'
/

COMMENT ON COLUMN VLAUFTRAGSART.UPDATEZAEHLER IS
'update-counter for optimistic locking
## Updatezaehler fuer Optimistic Locking'
/

CREATE INDEX XIF1VLAUFTRAGSART
ON VLAUFTRAGSART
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

ALTER TABLE VLAUFTRAGSART ADD
(
  CONSTRAINT XPKVLAUFTRAGSART
  PRIMARY KEY
  (
    AUFTRAGSART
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

ALTER TABLE VLAUFTRAGSART ADD
(
  CONSTRAINT FK_VLAUFTRAGSART2GLOSYSTEM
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

CREATE OR REPLACE TRIGGER VLAUFTRAGSART_STAMP
BEFORE  INSERT OR UPDATE ON VLAUFTRAGSART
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

