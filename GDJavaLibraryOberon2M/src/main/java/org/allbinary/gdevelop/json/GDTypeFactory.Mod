(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDTypeFactory extends Object*)
TYPE
  GDTypeFactory* = POINTER TO GDTypeFactoryDesc;
  GDTypeFactoryDesc* = RECORD (ObjectDesc)
    f90STRING*: Object;
    f90NUMBER*: Object;
    f90BOOLEAN*: Object;
    f90STRUCTURE*: Object;
    f90ARRAY*: Object;
  END;
VAR
  GDTypeFactory9090sinit: BOOLEAN;
  GDTypeFactory9090sv90instance*: Object;
PROCEDURE GDTypeFactory9090sget90instance*(): Object; BEGIN GDTypeFactory9090clinit(); RETURN GDTypeFactory9090sv90instance END GDTypeFactory9090sget90instance;
PROCEDURE GDTypeFactory9090sset90instance*(v: Object): Object; BEGIN GDTypeFactory9090clinit(); GDTypeFactory9090sv90instance := v; RETURN v END GDTypeFactory9090sset90instance;
PROCEDURE GDTypeFactory9090clinit*();
BEGIN
    IF GDTypeFactory9090sinit THEN RETURN END;
    GDTypeFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDTypeFactory9090sv90instance := GDTypeFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDTypeFactory9090clinit;
PROCEDURE GDTypeFactory9090initFields*(this: GDTypeFactory);
BEGIN
    this.f90STRING := jr90str("String");
    IF jr90exc # NIL THEN RETURN END;
    this.f90NUMBER := jr90str("Number");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOOLEAN := jr90str("Boolean");
    IF jr90exc # NIL THEN RETURN END;
    this.f90STRUCTURE := jr90str("Structure");
    IF jr90exc # NIL THEN RETURN END;
    this.f90ARRAY := jr90str("Array");
    IF jr90exc # NIL THEN RETURN END;
END GDTypeFactory9090initFields;
PROCEDURE GDTypeFactory9090init9009090p*(this: GDTypeFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTypeFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDTypeFactory9090init9009090p;
PROCEDURE GDTypeFactory9090new9009090p*(): Object;
  VAR this: GDTypeFactory;
BEGIN
    GDTypeFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTypeFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTypeFactory9090new9009090p;
PROCEDURE GDTypeFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDTypeFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDTypeFactory9090sget90instance();
    RETURN NIL;
END GDTypeFactory9090s90getInstance9009090p;
(*jparams GDTypeFactory__m_get_1__pT_rT String*)
PROCEDURE (VAR this: GDTypeFactoryDesc) m90get9019090pT90rT*(l90type: Object): Object;
BEGIN
        IF (jm90compareTo9019090hT9090cString(this.f90STRING, l90type) = 0) THEN
            RETURN this.f90STRING;
        ELSIF (jm90compareTo9019090hT9090cString(this.f90NUMBER, l90type) = 0) THEN
            RETURN this.f90NUMBER;
        ELSIF (jm90compareTo9019090hT9090cString(this.f90BOOLEAN, l90type) = 0) THEN
            RETURN this.f90BOOLEAN;
        ELSIF (jm90compareTo9019090hT9090cString(this.f90STRUCTURE, l90type) = 0) THEN
            RETURN this.f90STRUCTURE;
        ELSIF (jm90compareTo9019090hT9090cString(this.f90ARRAY, l90type) = 0) THEN
            RETURN this.f90ARRAY;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    RETURN NIL;
END m90get9019090pT90rT;
(*jparams GDTypeFactory__m_isPrimitive_1__pT_rZ String*)
PROCEDURE (VAR this: GDTypeFactoryDesc) m90isPrimitive9019090pT90rZ*(l90type: Object): BOOLEAN;
BEGIN
        IF (this.f90STRING = l90type) THEN
            RETURN TRUE;
        ELSIF (this.f90NUMBER = l90type) THEN
            RETURN TRUE;
        ELSIF (this.f90BOOLEAN = l90type) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isPrimitive9019090pT90rZ;

