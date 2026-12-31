(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDLinkEvent extends GDEvent*)
TYPE
  GDLinkEvent* = POINTER TO GDLinkEventDesc;
  GDLinkEventDesc* = RECORD (GDEventDesc)
    f90logUtil*: Object;
    f90target*: Object;
    f90includeConfig*: INTEGER;
    f90eventsGroupName*: Object;
    f90includeStart*: INTEGER;
    f90includeEnd*: INTEGER;
    f90linkWasInvalid*: BOOLEAN;
  END;
VAR
  GDLinkEvent9090sinit: BOOLEAN;
PROCEDURE GDLinkEvent9090clinit*();
BEGIN
    IF GDLinkEvent9090sinit THEN RETURN END;
    GDLinkEvent9090sinit := TRUE;
    GDEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDLinkEvent9090clinit;
PROCEDURE GDLinkEvent9090initFields*(this: GDLinkEvent);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLinkEvent9090initFields;
PROCEDURE GDLinkEvent9090init9029090pTO*(this: GDLinkEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90includeConfigFactory: Object;
    l90includeJSONObject: Object;
    l90commonStrings: Object;
BEGIN
        GDEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDLinkEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90includeConfigFactory := GDIncludeConfigFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90includeJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90INCLUDE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90includeConfig := jm90getInt9019090hT9090cJSONObject(l90includeJSONObject, jgetf90INCLUDE90CONFIG9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90target := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TARGET9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90includeConfig = jgetf90INCLUDE90ALL9090cGDIncludeConfigFactory(l90includeConfigFactory)) THEN
            this.f90eventsGroupName := jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (this.f90includeConfig = jgetf90INCLUDE90EVENTS90GROUP9090cGDIncludeConfigFactory(l90includeConfigFactory)) THEN
            this.f90eventsGroupName := jm90getString9019090hT9090cJSONObject(l90includeJSONObject, jgetf90EVENTS90GROUP9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90eventsGroupName := jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90commonStrings := CommonStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            jm90put9049090hTOTO9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings), Exception9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90includeStart := 0;
        this.f90includeEnd := 0;
        this.f90linkWasInvalid := FALSE;
END GDLinkEvent9090init9029090pTO;
PROCEDURE GDLinkEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDLinkEvent;
BEGIN
    GDLinkEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLinkEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLinkEvent9090new9029090pTO;

