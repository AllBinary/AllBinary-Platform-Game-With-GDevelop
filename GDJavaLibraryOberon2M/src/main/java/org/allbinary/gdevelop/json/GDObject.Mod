(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDObject extends Object*)
TYPE
  GDObject* = POINTER TO GDObjectDesc;
  GDObjectDesc* = RECORD (ObjectDesc)
    f90jsonObject*: Object;
    f90type*: Object;
    f90name*: Object;
    f90tags*: Object;
    f90variableList*: Object;
    f90effectsList*: Object;
    f90behaviorContentList*: Object;
  END;
VAR
  GDObject9090sinit: BOOLEAN;
PROCEDURE GDObject9090clinit*();
BEGIN
    IF GDObject9090sinit THEN RETURN END;
    GDObject9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDObject9090clinit;
PROCEDURE GDObject9090initFields*(this: GDObject);
BEGIN
    this.f90variableList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90effectsList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90behaviorContentList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDObject9090initFields;
PROCEDURE GDObject9090init9029090pTO*(this: GDObject; l90type: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90variableJSONArray: Object;
    l90size: INTEGER;
    l90index: INTEGER;
    l90effectsJSONArray: Object;
    l90behaviorsJSONArray: Object;
  PROCEDURE ^ jif90N6996299(): Object;
  PROCEDURE ^ jif90N70220(): Object;
  PROCEDURE jif90N6996299(): Object;
  BEGIN
    IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90VARIABLES9090cGDProjectStrings(l90gdProjectStrings)) THEN RETURN jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90VARIABLES9090cGDProjectStrings(l90gdProjectStrings)) ELSE RETURN JSONArray9090new9009090h() END;
  END jif90N6996299;
  PROCEDURE jif90N70220(): Object;
  BEGIN
    IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90BEHAVIORS9090cGDProjectStrings(l90gdProjectStrings)) THEN RETURN jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90BEHAVIORS9090cGDProjectStrings(l90gdProjectStrings)) ELSE RETURN JSONArray9090new9009090h() END;
  END jif90N70220;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObject9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90jsonObject := l90jsonObject;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90type := l90type;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90TAGS9090cGDProjectStrings(l90gdProjectStrings)) THEN
            this.f90tags := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TAGS9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90tags := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90variableJSONArray := jif90N6996299();
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90variableJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90variableList, GDVariable9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90variableJSONArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90EFFECTS9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90effectsJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90EFFECTS9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90size := jm90length9009090h9090cJSONArray(l90effectsJSONArray);
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(this.f90effectsList, GDEffect9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90effectsJSONArray, l90index)));
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90behaviorsJSONArray := jif90N70220();
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90behaviorsJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90behaviorContentList, GDBehavior9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90behaviorsJSONArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDObject9090init9029090pTO;
PROCEDURE GDObject9090new9029090pTO*(l90type: Object; l90jsonObject: Object): Object;
  VAR this: GDObject;
BEGIN
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObject9090init9029090pTO(this, l90type, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObject9090new9029090pTO;

