(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDVariableNameUtil extends Object*)
TYPE
  GDVariableNameUtil* = POINTER TO GDVariableNameUtilDesc;
  GDVariableNameUtilDesc* = RECORD (ObjectDesc)
    f90NOT90FOUND*: Object;
  END;
VAR
  GDVariableNameUtil9090sinit: BOOLEAN;
  GDVariableNameUtil9090sv90instance*: Object;
PROCEDURE GDVariableNameUtil9090sget90instance*(): Object; BEGIN GDVariableNameUtil9090clinit(); RETURN GDVariableNameUtil9090sv90instance END GDVariableNameUtil9090sget90instance;
PROCEDURE GDVariableNameUtil9090sset90instance*(v: Object): Object; BEGIN GDVariableNameUtil9090clinit(); GDVariableNameUtil9090sv90instance := v; RETURN v END GDVariableNameUtil9090sset90instance;
PROCEDURE GDVariableNameUtil9090clinit*();
BEGIN
    IF GDVariableNameUtil9090sinit THEN RETURN END;
    GDVariableNameUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDVariableNameUtil9090sv90instance := GDVariableNameUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDVariableNameUtil9090clinit;
PROCEDURE GDVariableNameUtil9090initFields*(this: GDVariableNameUtil);
BEGIN
    this.f90NOT90FOUND := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GDVariableNameUtil9090initFields;
PROCEDURE GDVariableNameUtil9090s90getInstance9009090p*(): Object;
BEGIN
    GDVariableNameUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDVariableNameUtil9090sget90instance();
    RETURN NIL;
END GDVariableNameUtil9090s90getInstance9009090p;
PROCEDURE GDVariableNameUtil9090init9009090p*(this: GDVariableNameUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDVariableNameUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDVariableNameUtil9090init9009090p;
PROCEDURE GDVariableNameUtil9090new9009090p*(): Object;
  VAR this: GDVariableNameUtil;
BEGIN
    GDVariableNameUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDVariableNameUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDVariableNameUtil9090new9009090p;
(*jparams GDVariableNameUtil__m_convert_2__pIO_rI _,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90convert9029090pIO90rI*(l90old: INTEGER; l90value: Object): INTEGER;
  PROCEDURE jif90N66334(): INTEGER;
  BEGIN
    IF jisa90Number(l90value) THEN RETURN jm90intValue9009090h9090cNumber((jcast90Number(l90value))) ELSE RETURN l90old END;
  END jif90N66334;
BEGIN
        RETURN jif90N66334();
    RETURN 0;
END m90convert9029090pIO90rI;
(*jparams GDVariableNameUtil__m_convert_2__pJO_rJ _,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90convert9029090pJO90rJ*(l90old90j1: LONGINT; l90value: Object): LONGINT;
  PROCEDURE jif90N66475(): LONGINT;
  BEGIN
    IF jisa90Number(l90value) THEN RETURN jm90longValue9009090h9090cNumber((jcast90Number(l90value))) ELSE RETURN l90old90j1 END;
  END jif90N66475;
BEGIN
        RETURN jif90N66475();
    RETURN 0;
END m90convert9029090pJO90rJ;
(*jparams GDVariableNameUtil__m_convert_2__pFO_rF _,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90convert9029090pFO90rF*(l90old90j2: REAL; l90value: Object): REAL;
  PROCEDURE jif90N66616(): REAL;
  BEGIN
    IF jisa90Number(l90value) THEN RETURN jm90floatValue9009090h9090cNumber((jcast90Number(l90value))) ELSE RETURN l90old90j2 END;
  END jif90N66616;
BEGIN
        RETURN jif90N66616();
    RETURN 0.0E0;
END m90convert9029090pFO90rF;
(*jparams GDVariableNameUtil__m_convert_2__pDO_rD _,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90convert9029090pDO90rD*(l90old90j3: LONGREAL; l90value: Object): LONGREAL;
  PROCEDURE jif90N66757(): LONGREAL;
  BEGIN
    IF jisa90Number(l90value) THEN RETURN jm90doubleValue9009090h9090cNumber((jcast90Number(l90value))) ELSE RETURN l90old90j3 END;
  END jif90N66757;
BEGIN
        RETURN jif90N66757();
    RETURN 0.0D0;
END m90convert9029090pDO90rD;
(*jparams GDVariableNameUtil__m_convert_2__pZO_rZ _,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90convert9029090pZO90rZ*(l90old90j4: BOOLEAN; l90value: Object): BOOLEAN;
  PROCEDURE jif90N668998(): BOOLEAN;
  BEGIN
    IF jisa90Boolean(l90value) THEN RETURN jm90booleanValue9009090h9090cBoolean((jcast90Boolean(l90value))) ELSE RETURN l90old90j4 END;
  END jif90N668998;
BEGIN
        RETURN jif90N668998();
    RETURN FALSE;
END m90convert9029090pZO90rZ;
(*jparams GDVariableNameUtil__m_arrayValue_2__pOO_rO T,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90arrayValue9029090pOO90rO*(l90current: Object; l90value: Object): Object;
BEGIN
        IF ((l90value # NIL) & (jr90classOf(l90current) = jr90classOf(l90value))) THEN
            RETURN l90value;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90current;
    RETURN NIL;
END m90arrayValue9029090pOO90rO;
(*jparams GDVariableNameUtil__m_convert_2__pTO_rT String,Object*)
PROCEDURE (VAR this: GDVariableNameUtilDesc) m90convert9029090pTO90rT*(l90old90j5: Object; l90value: Object): Object;
BEGIN
        RETURN jm90toString9009090h9090cObject(l90value);
    RETURN NIL;
END m90convert9029090pTO90rT;

