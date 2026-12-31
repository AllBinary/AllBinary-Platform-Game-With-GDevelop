(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.event*)

(*jclass GDInstruction extends Object*)
TYPE
  GDInstruction* = POINTER TO GDInstructionDesc;
  GDInstructionDesc* = RECORD (ObjectDesc)
    f90typeValue*: Object;
    f90parametersExpressionList*: Object;
  END;
VAR
  GDInstruction9090sinit: BOOLEAN;
PROCEDURE GDInstruction9090clinit*();
BEGIN
    IF GDInstruction9090sinit THEN RETURN END;
    GDInstruction9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090clinit;
PROCEDURE GDInstruction9090initFields*(this: GDInstruction);
BEGIN
    this.f90parametersExpressionList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInstruction9090initFields;
PROCEDURE GDInstruction9090init9019090pO*(this: GDInstruction; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90typeJSONObject: Object;
    l90expressionJSONArray: Object;
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInstruction9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90typeJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90TYPE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90typeValue := jm90getString9019090hT9090cJSONObject(l90typeJSONObject, jgetf90VALUE9090cGDProjectStrings(l90gdProjectStrings));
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
END GDInstruction9090init9019090pO;
PROCEDURE GDInstruction9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDInstruction;
BEGIN
    GDInstruction9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInstruction9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInstruction9090new9019090pO;

