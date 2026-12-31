(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDLayout extends Object*)
TYPE
  GDLayout* = POINTER TO GDLayoutDesc;
  GDLayoutDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90name*: Object;
    f90basicColor*: Object;
    f90title*: Object;
    f90standardSortMethod*: BOOLEAN;
    f90stopSoundsOnStartup*: BOOLEAN;
    f90disableInputWhenNotFocused*: BOOLEAN;
    f90objectList*: Object;
    f90initialInstanceList*: Object;
    f90layerList*: Object;
    f90variableList*: Object;
    f90behaviorContentList*: Object;
    f90eventList*: Object;
  END;
VAR
  GDLayout9090sinit: BOOLEAN;
PROCEDURE GDLayout9090clinit*();
BEGIN
    IF GDLayout9090sinit THEN RETURN END;
    GDLayout9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDLayout9090clinit;
PROCEDURE GDLayout9090initFields*(this: GDLayout);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90initialInstanceList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90layerList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90variableList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90behaviorContentList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLayout9090initFields;
PROCEDURE GDLayout9090init9019090pO*(this: GDLayout; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90objectFactory: Object;
    l90objectJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
    l90initialInstancesJSONArray: Object;
    l90variableJSONArray: Object;
    l90layersJSONArray: Object;
    l90behaviorsJSONArray: Object;
    l90eventFactory: Object;
    l90eventJSONArray: Object;
    l90event: Object;
    l90commonStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLayout9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90basicColor := jm90createInstanceARGB9059090hIIIIT9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h(), jgetf90ALPHA9090cBasicColorUtil(BasicColorUtil9090s90getInstance9009090h()), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90R9090cGDProjectStrings(l90gdProjectStrings)), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90G90V9090cGDProjectStrings(l90gdProjectStrings)), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90B9090cGDProjectStrings(l90gdProjectStrings)), this.f90name);
        IF jr90exc # NIL THEN RETURN END;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90TITLE9090cGDProjectStrings(l90gdProjectStrings)) THEN
            this.f90title := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TITLE9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90title := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90standardSortMethod := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90STANDARD90SORT90METHOD9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90stopSoundsOnStartup := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90STOP90SOUNDS90ON90STARTUP9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90disableInputWhenNotFocused := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90DISABLE90INPUT90WHEN90NOT90FOCUSED9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90objectFactory := GDObjectFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90objectJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90OBJECTS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90objectJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90objectJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90objectList, jm90create9019090hO9090cGDObjectFactory(l90objectFactory, l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90initialInstancesJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90INSTANCES9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90initialInstancesJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90initialInstancesJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90initialInstanceList, GDInitialInstance9090new9019090hO(l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90variableJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90VARIABLES9090cGDProjectStrings(l90gdProjectStrings));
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
        l90layersJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90LAYERS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90layersJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90layersJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90layerList, GDLayer9090new9019090hO(l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90behaviorsJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90BEHAVIORS90SHARED90DATA9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90behaviorsJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90behaviorsJSONArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90behaviorContentList, GDBehavior9090new9019090hO(l90nextJSONObject));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90eventFactory := GDEventFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90eventJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90EVENTS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90eventJSONArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90event := jm90create9019090hO9090cGDEventFactory(l90eventFactory, jm90getJSONObject9019090hI9090cJSONArray(l90eventJSONArray, l90index));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90event # GDEvent9090sget90NULL90GDEVENT()) THEN
                jm90add9019090hO9090cBasicArrayList(this.f90eventList, l90event);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                l90commonStrings := CommonStrings9090s90getInstance9009090h();
                IF jr90exc # NIL THEN RETURN END;
                jm90put9049090hTOTO9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(l90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings), Exception9090new9009090h());
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDLayout9090init9019090pO;
PROCEDURE GDLayout9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDLayout;
BEGIN
    GDLayout9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLayout9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLayout9090new9019090pO;

