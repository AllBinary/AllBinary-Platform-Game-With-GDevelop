(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDStandardEvent extends GDEvent*)
TYPE
  GDStandardEvent* = POINTER TO GDStandardEventDesc;
  GDStandardEventDesc* = RECORD (GDEventDesc)
    f90conditionList*: Object;
    f90actionList*: Object;
    f90eventList*: Object;
  END;
VAR
  GDStandardEvent9090sinit: BOOLEAN;
PROCEDURE GDStandardEvent9090clinit*();
BEGIN
    IF GDStandardEvent9090sinit THEN RETURN END;
    GDStandardEvent9090sinit := TRUE;
    GDEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDStandardEvent9090clinit;
PROCEDURE GDStandardEvent9090initFields*(this: GDStandardEvent);
BEGIN
    this.f90conditionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90actionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDStandardEvent9090initFields;
PROCEDURE GDStandardEvent9090init9029090pTO*(this: GDStandardEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90eventFactory: Object;
    l90conditionJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
    l90actionJSONArray: Object;
    l90eventJSONArray: Object;
BEGIN
        GDEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDStandardEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90eventFactory := GDEventFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90conditionJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90CONDITIIONS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90conditionJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90conditionJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90conditionList, GDInstruction9090new9019090hO(l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90actionJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90ACTIONS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90actionJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90actionJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90actionList, GDInstruction9090new9019090hO(l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90EVENTS9090cGDProjectStrings(l90gdProjectStrings)) THEN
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
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDStandardEvent9090init9029090pTO;
PROCEDURE GDStandardEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDStandardEvent;
BEGIN
    GDStandardEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDStandardEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDStandardEvent9090new9029090pTO;

