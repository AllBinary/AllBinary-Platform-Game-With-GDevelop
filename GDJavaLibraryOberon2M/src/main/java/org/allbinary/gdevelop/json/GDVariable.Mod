(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDVariable extends Object*)
TYPE
  GDVariable* = POINTER TO GDVariableDesc;
  GDVariableDesc* = RECORD (ObjectDesc)
    f90type*: Object;
    f90string*: Object;
    f90value*: LONGREAL;
    f90boolValue*: BOOLEAN;
    f90childVariableMap*: Object;
    f90childVariableList*: Object;
  END;
VAR
  GDVariable9090sinit: BOOLEAN;
PROCEDURE GDVariable9090clinit*();
BEGIN
    IF GDVariable9090sinit THEN RETURN END;
    GDVariable9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDVariable9090clinit;
PROCEDURE GDVariable9090initFields*(this: GDVariable);
BEGIN
    this.f90childVariableMap := ABHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90childVariableList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDVariable9090initFields;
PROCEDURE GDVariable9090init9019090pO*(this: GDVariable; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90typeFactory: Object;
    l90string: Object;
    l90value: LONGREAL;
    l90boolValue: BOOLEAN;
    l90variableJSONArray: Object;
    l90size: INTEGER;
    l90childJSONObject: Object;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDVariable9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90typeFactory := GDTypeFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90type := jm90get9019090hT9090cGDTypeFactory(l90typeFactory, jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TYPE9090cGDProjectStrings(l90gdProjectStrings)));
        IF jr90exc # NIL THEN RETURN END;
        
        
        
        IF jm90isPrimitive9019090hT9090cGDTypeFactory(l90typeFactory, this.f90type) THEN
            IF (this.f90type = jgetf90STRING9090cGDTypeFactory(l90typeFactory)) THEN
                l90string := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90VALUE9090cGDProjectStrings(l90gdProjectStrings));
                IF jr90exc # NIL THEN RETURN END;
                l90value := 0.0D0;
                l90boolValue := FALSE;
            ELSIF (this.f90type = jgetf90NUMBER9090cGDTypeFactory(l90typeFactory)) THEN
                l90string := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
                IF jr90exc # NIL THEN RETURN END;
                l90value := jm90getDouble9019090hT9090cJSONObject(l90jsonObject, jgetf90VALUE9090cGDProjectStrings(l90gdProjectStrings));
                IF jr90exc # NIL THEN RETURN END;
                l90boolValue := FALSE;
            ELSIF (this.f90type = jgetf90BOOLEAN9090cGDTypeFactory(l90typeFactory)) THEN
                l90string := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
                IF jr90exc # NIL THEN RETURN END;
                l90value := 0.0D0;
                l90boolValue := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90VALUE9090cGDProjectStrings(l90gdProjectStrings));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90string := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
                IF jr90exc # NIL THEN RETURN END;
                l90value := 0.0D0;
                l90boolValue := FALSE;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90string := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90value := 0.0D0;
            l90boolValue := FALSE;
            IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90CHILDREN9090cGDProjectStrings(l90gdProjectStrings)) THEN
                l90variableJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90CHILDREN9090cGDProjectStrings(l90gdProjectStrings));
                IF jr90exc # NIL THEN RETURN END;
                l90size := jm90length9009090h9090cJSONArray(l90variableJSONArray);
                IF jr90exc # NIL THEN RETURN END;
                
                l90index := 0;
                WHILE (l90index < l90size) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90childJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90variableJSONArray, l90index);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (this.f90type = jgetf90STRUCTURE9090cGDTypeFactory(l90typeFactory)) THEN
                        jm90put9029090hTO9090cABHashMap(this.f90childVariableMap, jm90getString9019090hT9090cJSONObject(l90childJSONObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings)), GDVariable9090new9019090hO(l90childJSONObject));
                        IF jr90exc # NIL THEN RETURN END;
                    ELSIF (this.f90type = jgetf90ARRAY9090cGDTypeFactory(l90typeFactory)) THEN
                        jm90add9019090hO9090cBasicArrayList(this.f90childVariableList, GDVariable9090new9019090hO(l90childJSONObject));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90index := l90index + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90string := l90string;
        this.f90value := l90value;
        this.f90boolValue := l90boolValue;
END GDVariable9090init9019090pO;
PROCEDURE GDVariable9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDVariable;
BEGIN
    GDVariable9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDVariable9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDVariable9090new9019090pO;

