(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDInitialInstance extends Object*)
TYPE
  GDInitialInstance* = POINTER TO GDInitialInstanceDesc;
  GDInitialInstanceDesc* = RECORD (ObjectDesc)
    f90numberPropertiesMap*: Object;
    f90stringPropertiesMap*: Object;
    f90name*: Object;
    f90x*: LONGREAL;
    f90y*: LONGREAL;
    f90angle*: LONGREAL;
    f90zOrder*: INTEGER;
    f90layer*: Object;
    f90personalizedSize*: BOOLEAN;
    f90width*: LONGREAL;
    f90height*: LONGREAL;
    f90initialVariableList*: Object;
    f90persistentUuid*: Object;
  END;
VAR
  GDInitialInstance9090sinit: BOOLEAN;
PROCEDURE GDInitialInstance9090clinit*();
BEGIN
    IF GDInitialInstance9090sinit THEN RETURN END;
    GDInitialInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDInitialInstance9090clinit;
PROCEDURE GDInitialInstance9090initFields*(this: GDInitialInstance);
BEGIN
    this.f90numberPropertiesMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringPropertiesMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90initialVariableList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDInitialInstance9090initFields;
PROCEDURE GDInitialInstance9090init9019090pO*(this: GDInitialInstance; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90numberPropertiesJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90name: Object;
    l90valueAsDouble: Object;
    l90index: INTEGER;
    l90stringPropertiesJSONArray: Object;
    l90value: Object;
    l90variableJSONArray: Object;
  PROCEDURE ^ jif90N6993998(): LONGREAL;
  PROCEDURE ^ jif90N699516(): LONGREAL;
  PROCEDURE ^ jif90N699630(): Object;
  PROCEDURE jif90N6993998(): LONGREAL;
  BEGIN
    IF (this.f90personalizedSize OR jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90WIDTH9090cGDProjectStrings(l90gdProjectStrings))) THEN RETURN jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90WIDTH9090cGDProjectStrings(l90gdProjectStrings)) ELSE RETURN 0 END;
  END jif90N6993998;
  PROCEDURE jif90N699516(): LONGREAL;
  BEGIN
    IF (this.f90personalizedSize OR jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90HEIGHT9090cGDProjectStrings(l90gdProjectStrings))) THEN RETURN jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90HEIGHT9090cGDProjectStrings(l90gdProjectStrings)) ELSE RETURN 0 END;
  END jif90N699516;
  PROCEDURE jif90N699630(): Object;
  BEGIN
    IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90PERSISTED90UUID9090cGDProjectStrings(l90gdProjectStrings)) THEN RETURN jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90PERSISTED90UUID9090cGDProjectStrings(l90gdProjectStrings)) ELSE RETURN jr90str("") END;
  END jif90N699630;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDInitialInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90x := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90X9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90y := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90Y9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90angle := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90ANGLE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90zOrder := jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90Z90ORDER9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90personalizedSize := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90CUSTOM90SIZE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90layer := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90LAYER9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := jif90N6993998();
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jif90N699516();
        IF jr90exc # NIL THEN RETURN END;
        this.f90persistentUuid := jif90N699630();
        IF jr90exc # NIL THEN RETURN END;
        l90numberPropertiesJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90NUMBER90PROPERTIES9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90numberPropertiesJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90numberPropertiesJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90name := jm90getString9019090hT9090cJSONObject(l90nextJSONObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90valueAsDouble := Double9090s90valueOf9019090hD(jm90getDouble9019090hT9090cJSONObject(l90nextJSONObject, jgetf90VALUE9090cGDProjectStrings(l90gdProjectStrings)));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTO9090cABHashMap(this.f90numberPropertiesMap, l90name, l90valueAsDouble);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90stringPropertiesJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90STRING90PROPERTIES9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90stringPropertiesJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90stringPropertiesJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90name := jm90getString9019090hT9090cJSONObject(l90nextJSONObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90value := jm90getString9019090hT9090cJSONObject(l90nextJSONObject, jgetf90VALUE9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTT9090cABHashMap(this.f90stringPropertiesMap, l90name, l90value);
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90variableJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90INITIAL90VARIABLE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90variableJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90initialVariableList, GDVariable9090new9019090hO(jm90getJSONObject9019090hI9090cJSONArray(l90variableJSONArray, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDInitialInstance9090init9019090pO;
PROCEDURE GDInitialInstance9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDInitialInstance;
BEGIN
    GDInitialInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDInitialInstance9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDInitialInstance9090new9019090pO;

