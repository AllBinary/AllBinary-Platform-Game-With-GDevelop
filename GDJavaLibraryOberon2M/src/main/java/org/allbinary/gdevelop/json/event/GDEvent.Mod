(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event*)

(*jclass GDEvent extends Object*)
TYPE
  GDEvent* = POINTER TO GDEventDesc;
  GDEventDesc* = RECORD (ObjectDesc)
    f90type*: Object;
  END;
VAR
  GDEvent9090sinit: BOOLEAN;
  GDEvent9090sv90NULL90GDEVENT*: Object;
PROCEDURE GDEvent9090sget90NULL90GDEVENT*(): Object; BEGIN GDEvent9090clinit(); RETURN GDEvent9090sv90NULL90GDEVENT END GDEvent9090sget90NULL90GDEVENT;
PROCEDURE GDEvent9090sset90NULL90GDEVENT*(v: Object): Object; BEGIN GDEvent9090clinit(); GDEvent9090sv90NULL90GDEVENT := v; RETURN v END GDEvent9090sset90NULL90GDEVENT;
PROCEDURE GDEvent9090clinit*();
BEGIN
    IF GDEvent9090sinit THEN RETURN END;
    GDEvent9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDEvent9090sv90NULL90GDEVENT := GDEvent9090new9029090hTU(jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), JSONObject9090sget90NULL90JSONOBJECT());
    IF jr90exc # NIL THEN RETURN END;
END GDEvent9090clinit;
PROCEDURE GDEvent9090initFields*(this: GDEvent);
BEGIN
END GDEvent9090initFields;
PROCEDURE GDEvent9090init9029090pTO*(this: GDEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEvent9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90type := l90type;
END GDEvent9090init9029090pTO;
PROCEDURE GDEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDEvent;
BEGIN
    GDEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEvent9090new9029090pTO;

