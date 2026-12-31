(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDNodeUtil extends Object*)
TYPE
  GDNodeUtil* = POINTER TO GDNodeUtilDesc;
  GDNodeUtilDesc* = RECORD (ObjectDesc)
    f90NULL90GDNODE*: Object;
    f90gdNodesList*: Object;
  END;
VAR
  GDNodeUtil9090sinit: BOOLEAN;
  GDNodeUtil9090sv90instance*: Object;
PROCEDURE GDNodeUtil9090sget90instance*(): Object; BEGIN GDNodeUtil9090clinit(); RETURN GDNodeUtil9090sv90instance END GDNodeUtil9090sget90instance;
PROCEDURE GDNodeUtil9090sset90instance*(v: Object): Object; BEGIN GDNodeUtil9090clinit(); GDNodeUtil9090sv90instance := v; RETURN v END GDNodeUtil9090sset90instance;
PROCEDURE GDNodeUtil9090clinit*();
BEGIN
    IF GDNodeUtil9090sinit THEN RETURN END;
    GDNodeUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDNodeUtil9090sv90instance := GDNodeUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDNodeUtil9090clinit;
PROCEDURE GDNodeUtil9090initFields*(this: GDNodeUtil);
BEGIN
    this.f90NULL90GDNODE := GDNode9090new9019090hI(Integer9090sget90MIN90VALUE());
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodesList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDNodeUtil9090initFields;
PROCEDURE GDNodeUtil9090init9009090p*(this: GDNodeUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDNodeUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDNodeUtil9090init9009090p;
PROCEDURE GDNodeUtil9090new9009090p*(): Object;
  VAR this: GDNodeUtil;
BEGIN
    GDNodeUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDNodeUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDNodeUtil9090new9009090p;
PROCEDURE GDNodeUtil9090s90getInstance9009090p*(): Object;
BEGIN
    GDNodeUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDNodeUtil9090sget90instance();
    RETURN NIL;
END GDNodeUtil9090s90getInstance9009090p;
PROCEDURE (VAR this: GDNodeUtilDesc) m90getOrCreateInstance9019090pI90rO*(l90index: INTEGER): Object;
BEGIN
        WHILE (l90index > (jm90size9009090h9090cBasicArrayList(this.f90gdNodesList) - 1)) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90add9019090hO9090cBasicArrayList(this.f90gdNodesList, GDNodes9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GDNodes(jm90get9019090hI9090cBasicArrayList(this.f90gdNodesList, l90index));
    RETURN NIL;
END m90getOrCreateInstance9019090pI90rO;

