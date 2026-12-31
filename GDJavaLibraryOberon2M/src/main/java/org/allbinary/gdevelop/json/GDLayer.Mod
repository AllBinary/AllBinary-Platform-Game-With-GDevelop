(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDLayer extends Object*)
TYPE
  GDLayer* = POINTER TO GDLayerDesc;
  GDLayerDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90isVisible*: BOOLEAN;
    f90isLightingLayer*: BOOLEAN;
    f90followBaseLayerCamera*: BOOLEAN;
    f90ambientLightBasicColor*: Object;
    f90cameraList*: Object;
    f90effectsList*: Object;
  END;
VAR
  GDLayer9090sinit: BOOLEAN;
PROCEDURE GDLayer9090clinit*();
BEGIN
    IF GDLayer9090sinit THEN RETURN END;
    GDLayer9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDLayer9090clinit;
PROCEDURE GDLayer9090initFields*(this: GDLayer);
BEGIN
    this.f90cameraList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90effectsList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLayer9090initFields;
PROCEDURE GDLayer9090init9019090pO*(this: GDLayer; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90name: Object;
    l90isVisible: BOOLEAN;
    l90isLightingLayer: BOOLEAN;
    l90followBaseLayerCamera: BOOLEAN;
    l90ambientLightBasicColor: Object;
    l90camerasJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLayer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90name := Integer9090s90toHexString9019090hI(GDLayer9090u90hashCode9009090h(this));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := l90name;
        
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90VISIBILITY9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90isVisible := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90VISIBILITY9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90isVisible := FALSE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90isVisible := l90isVisible;
        
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90IS90LIGHTING90LAYER9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90isLightingLayer := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90IS90LIGHTING90LAYER9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90isLightingLayer := FALSE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90isLightingLayer := l90isLightingLayer;
        
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90FOLLOW90BASE90LAYER90CAMERA9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90followBaseLayerCamera := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90FOLLOW90BASE90LAYER90CAMERA9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90followBaseLayerCamera := FALSE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90followBaseLayerCamera := l90followBaseLayerCamera;
        
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90AMBIENT90LIGHT90COLOR90R9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90ambientLightBasicColor := jm90createInstanceARGB9059090hIIIIT9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h(), jgetf90ALPHA9090cBasicColorUtil(BasicColorUtil9090s90getInstance9009090h()), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90AMBIENT90LIGHT90COLOR90R9090cGDProjectStrings(l90gdProjectStrings)), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90AMBIENT90LIGHT90COLOR90G9090cGDProjectStrings(l90gdProjectStrings)), jm90getInt9019090hT9090cJSONObject(l90jsonObject, jgetf90AMBIENT90LIGHT90COLOR90B9090cGDProjectStrings(l90gdProjectStrings)), this.f90name);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            l90ambientLightBasicColor := jgetf90BLACK9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90ambientLightBasicColor := l90ambientLightBasicColor;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90CAMERAS9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90camerasJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90CAMERAS9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90size := jm90length9009090h9090cJSONArray(l90camerasJSONArray);
            IF jr90exc # NIL THEN RETURN END;
            
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90camerasJSONArray, l90index);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(this.f90cameraList, GDLayer9090new9019090hO(l90nextJSONObject));
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDLayer9090init9019090pO;
PROCEDURE GDLayer9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDLayer;
BEGIN
    GDLayer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLayer9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLayer9090new9019090pO;

