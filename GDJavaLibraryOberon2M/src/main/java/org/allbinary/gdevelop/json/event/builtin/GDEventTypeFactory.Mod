(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDEventTypeFactory extends Object*)
TYPE
  GDEventTypeFactory* = POINTER TO GDEventTypeFactoryDesc;
  GDEventTypeFactoryDesc* = RECORD (ObjectDesc)
    f90COMMENT*: Object;
    f90FOR90EACH*: Object;
    f90FOR90EACH90CHILD*: Object;
    f90GROUP*: Object;
    f90LINK*: Object;
    f90REPEAT*: Object;
    f90STANDARD*: Object;
    f90WHILE*: Object;
  END;
VAR
  GDEventTypeFactory9090sinit: BOOLEAN;
  GDEventTypeFactory9090sv90instance*: Object;
PROCEDURE GDEventTypeFactory9090sget90instance*(): Object; BEGIN GDEventTypeFactory9090clinit(); RETURN GDEventTypeFactory9090sv90instance END GDEventTypeFactory9090sget90instance;
PROCEDURE GDEventTypeFactory9090sset90instance*(v: Object): Object; BEGIN GDEventTypeFactory9090clinit(); GDEventTypeFactory9090sv90instance := v; RETURN v END GDEventTypeFactory9090sset90instance;
PROCEDURE GDEventTypeFactory9090clinit*();
BEGIN
    IF GDEventTypeFactory9090sinit THEN RETURN END;
    GDEventTypeFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDEventTypeFactory9090sv90instance := GDEventTypeFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDEventTypeFactory9090clinit;
PROCEDURE GDEventTypeFactory9090initFields*(this: GDEventTypeFactory);
BEGIN
    this.f90COMMENT := jr90str("BuiltinCommonInstructions::Comment");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FOR90EACH := jr90str("BuiltinCommonInstructions::ForEach");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FOR90EACH90CHILD := jr90str("BuiltinCommonInstructions::ForEachChild");
    IF jr90exc # NIL THEN RETURN END;
    this.f90GROUP := jr90str("BuiltinCommonInstructions::Group");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LINK := jr90str("BuiltinCommonInstructions::Link");
    IF jr90exc # NIL THEN RETURN END;
    this.f90REPEAT := jr90str("BuiltinCommonInstructions::Repeat");
    IF jr90exc # NIL THEN RETURN END;
    this.f90STANDARD := jr90str("BuiltinCommonInstructions::Standard");
    IF jr90exc # NIL THEN RETURN END;
    this.f90WHILE := jr90str("BuiltinCommonInstructions::While");
    IF jr90exc # NIL THEN RETURN END;
END GDEventTypeFactory9090initFields;
PROCEDURE GDEventTypeFactory9090init9009090p*(this: GDEventTypeFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEventTypeFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDEventTypeFactory9090init9009090p;
PROCEDURE GDEventTypeFactory9090new9009090p*(): Object;
  VAR this: GDEventTypeFactory;
BEGIN
    GDEventTypeFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEventTypeFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEventTypeFactory9090new9009090p;
PROCEDURE GDEventTypeFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDEventTypeFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDEventTypeFactory9090sget90instance();
    RETURN NIL;
END GDEventTypeFactory9090s90getInstance9009090p;
(*jparams GDEventTypeFactory__m_get_1__pT_rT String*)
PROCEDURE (VAR this: GDEventTypeFactoryDesc) m90get9019090pT90rT*(l90type: Object): Object;
BEGIN
        IF (jm90compareTo9019090hT9090cString(l90type, this.f90COMMENT) = 0) THEN
            RETURN this.f90COMMENT;
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90FOR90EACH) = 0) THEN
            RETURN this.f90FOR90EACH;
        ELSIF (jm90equals9019090hT9090cString(this.f90FOR90EACH90CHILD, l90type) OR jm90equals9019090hT9090cString(jr90str("BuiltinCommonInstructions::ForEachChildVariable"), l90type)) THEN
            RETURN this.f90FOR90EACH90CHILD;
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90GROUP) = 0) THEN
            RETURN this.f90GROUP;
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90LINK) = 0) THEN
            RETURN this.f90LINK;
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90REPEAT) = 0) THEN
            RETURN this.f90REPEAT;
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90STANDARD) = 0) THEN
            RETURN this.f90STANDARD;
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90WHILE) = 0) THEN
            RETURN this.f90WHILE;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    RETURN NIL;
END m90get9019090pT90rT;

