(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event.builtin*)

(*jclass GDWhileEvent extends GDStandardEvent*)
TYPE
  GDWhileEvent* = POINTER TO GDWhileEventDesc;
  GDWhileEventDesc* = RECORD (GDStandardEventDesc)
    f90whileConditionInstructionList*: Object;
    f90infiniteLoopWarning*: BOOLEAN;
    f90justCreatedByTheUser*: BOOLEAN;
  END;
VAR
  GDWhileEvent9090sinit: BOOLEAN;
PROCEDURE GDWhileEvent9090clinit*();
BEGIN
    IF GDWhileEvent9090sinit THEN RETURN END;
    GDWhileEvent9090sinit := TRUE;
    GDStandardEvent9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDWhileEvent9090clinit;
PROCEDURE GDWhileEvent9090initFields*(this: GDWhileEvent);
BEGIN
    this.f90whileConditionInstructionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDWhileEvent9090initFields;
PROCEDURE GDWhileEvent9090init9029090pTO*(this: GDWhileEvent; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90whileConditionJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
BEGIN
        GDStandardEvent9090init9029090hTO(this, l90type, l90jsonObject);
        IF jr90exc # NIL THEN RETURN END;
        GDWhileEvent9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90justCreatedByTheUser := FALSE;
        this.f90infiniteLoopWarning := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90INFINITE90LOOP90WARNING9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90whileConditionJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90WHILE90CONDITIONS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90whileConditionJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90whileConditionJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90whileConditionInstructionList, GDInstruction9090new9019090hO(l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDWhileEvent9090init9029090pTO;
PROCEDURE GDWhileEvent9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDWhileEvent;
BEGIN
    GDWhileEvent9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWhileEvent9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWhileEvent9090new9029090pTO;

