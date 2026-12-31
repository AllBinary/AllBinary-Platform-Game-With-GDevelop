(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDResourcesManager extends Object*)
TYPE
  GDResourcesManager* = POINTER TO GDResourcesManagerDesc;
  GDResourcesManagerDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90RESOURCES*: Object;
    f90resourceList*: Object;
  END;
VAR
  GDResourcesManager9090sinit: BOOLEAN;
  GDResourcesManager9090sv90NULL90GDRESOURCEMANAGER*: Object;
PROCEDURE GDResourcesManager9090sget90NULL90GDRESOURCEMANAGER*(): Object; BEGIN GDResourcesManager9090clinit(); RETURN GDResourcesManager9090sv90NULL90GDRESOURCEMANAGER END GDResourcesManager9090sget90NULL90GDRESOURCEMANAGER;
PROCEDURE GDResourcesManager9090sset90NULL90GDRESOURCEMANAGER*(v: Object): Object; BEGIN GDResourcesManager9090clinit(); GDResourcesManager9090sv90NULL90GDRESOURCEMANAGER := v; RETURN v END GDResourcesManager9090sset90NULL90GDRESOURCEMANAGER;
PROCEDURE GDResourcesManager9090clinit*();
BEGIN
    IF GDResourcesManager9090sinit THEN RETURN END;
    GDResourcesManager9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDResourcesManager9090sv90NULL90GDRESOURCEMANAGER := GDResourcesManager9090new9019090hU(JSONObject9090sget90NULL90JSONOBJECT());
    IF jr90exc # NIL THEN RETURN END;
END GDResourcesManager9090clinit;
PROCEDURE GDResourcesManager9090initFields*(this: GDResourcesManager);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90RESOURCES := jr90str("GDResources: ");
    IF jr90exc # NIL THEN RETURN END;
    this.f90resourceList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDResourcesManager9090initFields;
PROCEDURE GDResourcesManager9090init9019090pO*(this: GDResourcesManager; l90jsonObject: Object);
  VAR
    l90commonStrings: Object;
    l90gdProjectStrings: Object;
    l90resourceFactory: Object;
    l90conditionJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDResourcesManager9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        IF (l90jsonObject = JSONObject9090sget90NULL90JSONOBJECT()) THEN
        ELSE
            l90commonStrings := CommonStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90resourceFactory := GDResourceFactory9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90conditionJSONArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90RESOURCES9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90size := jm90length9009090h9090cJSONArray(l90conditionJSONArray);
            IF jr90exc # NIL THEN RETURN END;
            
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90conditionJSONArray, l90index);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(this.f90resourceList, jm90create9019090hO9090cGDResourceFactory(l90resourceFactory, l90nextJSONObject));
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90RESOURCES, jr90strI(jm90size9009090h9090cBasicArrayList(this.f90resourceList))), this, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDResourcesManager9090init9019090pO;
PROCEDURE GDResourcesManager9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDResourcesManager;
BEGIN
    GDResourcesManager9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDResourcesManager9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDResourcesManager9090new9019090pO;

