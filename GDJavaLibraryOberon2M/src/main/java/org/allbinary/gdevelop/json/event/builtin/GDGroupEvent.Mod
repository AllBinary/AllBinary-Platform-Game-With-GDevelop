(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDGroupEvent extends GDEvent*)
TYPE
  GDGroupEvent* = POINTER TO GDGroupEventDesc;
  GDGroupEventDesc* = RECORD (GDEventDesc)
    f90name*: Object;
    f90source*: Object;
    f90creationTime*: INTEGER;
    f90colorR*: INTEGER;
    f90colorG*: INTEGER;
    f90colorB*: INTEGER;
    f90parametersExpressionList*: Object;
    f90eventList*: Object;
  END;
VAR
  GDGroupEvent9090sinit: BOOLEAN;
PROCEDURE GDGroupEvent9090clinit*();
BEGIN
    IF GDGroupEvent9090sinit THEN RETURN END;
    GDGroupEvent9090sinit := TRUE;
    GDEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGroupEvent9090clinit;
PROCEDURE GDGroupEvent9090initFields*(this: GDGroupEvent);
BEGIN
    this.f90parametersExpressionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGroupEvent9090initFields;
PROCEDURE GDGroupEvent9090init9029090pTO*(this: GDGroupEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90eventFactory: Object;
    l90expressionJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
    l90eventJSONArray: Object;
BEGIN
        GDEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDGroupEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90eventFactory := GDEventFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90source := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90SOURCE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90creationTime := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90CREATION90TIME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90colorR := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90COLOR90R9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90colorG := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90COLOR90G9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90colorB := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90COLOR90B9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90expressionJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90PARAMETERS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90expressionJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90parametersExpressionList, GDExpression9090new9019090hT(jm90getString9019090hI9090cJSONArray(l90expressionJSONArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90eventJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90EVENTS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90eventJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90eventJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90eventList, jm90create9019090hO9090cGDEventFactory(l90eventFactory, l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDGroupEvent9090init9029090pTO;
PROCEDURE GDGroupEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDGroupEvent;
BEGIN
    GDGroupEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGroupEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGroupEvent9090new9029090pTO;

