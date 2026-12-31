(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDEventFactory extends Object*)
TYPE
  GDEventFactory* = POINTER TO GDEventFactoryDesc;
  GDEventFactoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDEventFactory9090sinit: BOOLEAN;
  GDEventFactory9090sv90instance*: Object;
PROCEDURE GDEventFactory9090sget90instance*(): Object; BEGIN GDEventFactory9090clinit(); RETURN GDEventFactory9090sv90instance END GDEventFactory9090sget90instance;
PROCEDURE GDEventFactory9090sset90instance*(v: Object): Object; BEGIN GDEventFactory9090clinit(); GDEventFactory9090sv90instance := v; RETURN v END GDEventFactory9090sset90instance;
PROCEDURE GDEventFactory9090clinit*();
BEGIN
    IF GDEventFactory9090sinit THEN RETURN END;
    GDEventFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDEventFactory9090sv90instance := GDEventFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDEventFactory9090clinit;
PROCEDURE GDEventFactory9090initFields*(this: GDEventFactory);
BEGIN
END GDEventFactory9090initFields;
PROCEDURE GDEventFactory9090init9009090p*(this: GDEventFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEventFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDEventFactory9090init9009090p;
PROCEDURE GDEventFactory9090new9009090p*(): Object;
  VAR this: GDEventFactory;
BEGIN
    GDEventFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEventFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEventFactory9090new9009090p;
PROCEDURE GDEventFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDEventFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDEventFactory9090sget90instance();
    RETURN NIL;
END GDEventFactory9090s90getInstance9009090p;
(*jparams GDEventFactory__m_create_1__pO_rO JSONObject*)
PROCEDURE (VAR this: GDEventFactoryDesc) m90create9019090pO90rO*(l90jsonObject: Object): Object;
  VAR
    l90gdProjectStrings: Object;
    l90eventTypeFactory: Object;
    l90type: Object;
BEGIN
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90eventTypeFactory := GDEventTypeFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90type := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TYPE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90equals9019090hT9090cString(jr90str("BuiltinCommonInstructions::JsCode"), l90type) THEN
            RETURN GDEvent9090new9029090hTO(l90type, l90jsonObject);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90type := jm90get9019090hT9090cGDEventTypeFactory(l90eventTypeFactory, l90type);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90type = jgetf90COMMENT9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDCommentEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90FOR90EACH9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDForEachEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90FOR90EACH90CHILD9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDForEachChildVariableEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90GROUP9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDGroupEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90LINK9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDLinkEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90REPEAT9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDRepeatEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90STANDARD9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDStandardEvent9090new9029090hTO(l90type, l90jsonObject);
        ELSIF (l90type = jgetf90WHILE9090cGDEventTypeFactory(l90eventTypeFactory)) THEN
            RETURN GDWhileEvent9090new9029090hTO(l90type, l90jsonObject);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDEvent9090sget90NULL90GDEVENT();
    RETURN NIL;
END m90create9019090pO90rO;

