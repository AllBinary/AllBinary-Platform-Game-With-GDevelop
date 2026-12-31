(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDCommentEvent extends GDEvent*)
TYPE
  GDCommentEvent* = POINTER TO GDCommentEventDesc;
  GDCommentEventDesc* = RECORD (GDEventDesc)
    f90r*: INTEGER;
    f90g*: INTEGER;
    f90b*: INTEGER;
    f90textR*: INTEGER;
    f90textG*: INTEGER;
    f90textB*: INTEGER;
    f90comment1*: Object;
    f90comment2*: Object;
  END;
VAR
  GDCommentEvent9090sinit: BOOLEAN;
PROCEDURE GDCommentEvent9090clinit*();
BEGIN
    IF GDCommentEvent9090sinit THEN RETURN END;
    GDCommentEvent9090sinit := TRUE;
    GDEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCommentEvent9090clinit;
PROCEDURE GDCommentEvent9090initFields*(this: GDCommentEvent);
BEGIN
END GDCommentEvent9090initFields;
PROCEDURE GDCommentEvent9090init9029090pTO*(this: GDCommentEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90colorJSONObject: Object;
BEGIN
        GDEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDCommentEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90colorJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90COLOR9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90r := jm90getInt9019090hT9090cJSONObject(l90colorJSONObject, jgetf90R9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90g := jm90getInt9019090hT9090cJSONObject(l90colorJSONObject, jgetf90G9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90b := jm90getInt9019090hT9090cJSONObject(l90colorJSONObject, jgetf90B9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90textR := jm90getInt9019090hT9090cJSONObject(l90colorJSONObject, jgetf90TEXT90R9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90textG := jm90getInt9019090hT9090cJSONObject(l90colorJSONObject, jgetf90TEXT90G9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90textB := jm90getInt9019090hT9090cJSONObject(l90colorJSONObject, jgetf90TEXT90B9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90comment1 := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90COMMENT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90COMMENT29090cGDProjectStrings(l90gdProjectStrings)) THEN
            this.f90comment2 := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90COMMENT29090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90comment2 := jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDCommentEvent9090init9029090pTO;
PROCEDURE GDCommentEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDCommentEvent;
BEGIN
    GDCommentEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCommentEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCommentEvent9090new9029090pTO;

