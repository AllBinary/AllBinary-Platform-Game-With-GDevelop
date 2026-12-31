(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDIde extends Object*)
TYPE
  GDIde* = POINTER TO GDIdeDesc;
  GDIdeDesc* = RECORD (ObjectDesc)
    f90major*: INTEGER;
    f90minor*: INTEGER;
    f90build*: INTEGER;
    f90revision*: INTEGER;
    f90author*: Object;
    f90packageName*: Object;
    f90orientation*: Object;
    f90folderProject*: BOOLEAN;
    f90latestCompilationDirectory*: Object;
    f90platformSpecificAssets*: Object;
    f90loadingScreen*: Object;
    f90extensionProperties*: Object;
    f90currentPlatformName*: Object;
    f90platforms*: Object;
    f90objectsGroups*: Object;
    f90externalEvents*: Object;
    f90eventsFunctionsExtensions*: Object;
  END;
VAR
  GDIde9090sinit: BOOLEAN;
PROCEDURE GDIde9090clinit*();
BEGIN
    IF GDIde9090sinit THEN RETURN END;
    GDIde9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDIde9090clinit;
PROCEDURE GDIde9090initFields*(this: GDIde);
BEGIN
    this.f90author := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90packageName := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90orientation := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90latestCompilationDirectory := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90platformSpecificAssets := JSONObject9090sget90NULL90JSONOBJECT();
    IF jr90exc # NIL THEN RETURN END;
    this.f90loadingScreen := JSONObject9090sget90NULL90JSONOBJECT();
    IF jr90exc # NIL THEN RETURN END;
    this.f90extensionProperties := JSONArray9090sget90NULL90JSONARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90currentPlatformName := jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    this.f90platforms := JSONArray9090sget90NULL90JSONARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90objectsGroups := JSONArray9090sget90NULL90JSONARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90externalEvents := JSONArray9090sget90NULL90JSONARRAY();
    IF jr90exc # NIL THEN RETURN END;
    this.f90eventsFunctionsExtensions := JSONArray9090sget90NULL90JSONARRAY();
    IF jr90exc # NIL THEN RETURN END;
END GDIde9090initFields;
PROCEDURE GDIde9090init9009090p*(this: GDIde);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDIde9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDIde9090init9009090p;
PROCEDURE GDIde9090new9009090p*(): Object;
  VAR this: GDIde;
BEGIN
    GDIde9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDIde9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDIde9090new9009090p;
(*jparams GDIde__m_load_1__pO_rV JSONObject*)
PROCEDURE (VAR this: GDIdeDesc) m90load9019090pO90rV*(l90gameAsConfiguration: Object);
  VAR
    l90gdProjectStrings: Object;
    l90versionJSONObject: Object;
    l90propertiesJSONObject: Object;
  PROCEDURE jif90N699553(): Object;
  BEGIN
    IF jm90has9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90EXTENSION90PROPERTIES9090cGDProjectStrings(l90gdProjectStrings)) THEN RETURN jm90getJSONArray9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90EXTENSION90PROPERTIES9090cGDProjectStrings(l90gdProjectStrings)) ELSE RETURN JSONArray9090sget90NULL90JSONARRAY() END;
  END jif90N699553;
BEGIN
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90versionJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90gameAsConfiguration, jgetf90GD90VERSION9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90major := jm90getInt9019090hT9090cJSONObject(l90versionJSONObject, jgetf90MAJOR9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90minor := jm90getInt9019090hT9090cJSONObject(l90versionJSONObject, jgetf90MINOR9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90build := jm90getInt9019090hT9090cJSONObject(l90versionJSONObject, jgetf90BUILD9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90revision := jm90getInt9019090hT9090cJSONObject(l90versionJSONObject, jgetf90REVISION9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90propertiesJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90gameAsConfiguration, jgetf90PROPERTIES9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90author := jm90getString9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90AUTHOR9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90packageName := jm90getString9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90PACKAGE90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90orientation := jm90getString9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90ORIENTATION9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90folderProject := jm90getBoolean9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90FOLDER90PROJECT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90latestCompilationDirectory := jm90getString9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90LATEST90COMPILATION90DIRECTORY9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90platformSpecificAssets := jm90getJSONObject9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90PLATFORM90SPECIFIC90ASSETS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90loadingScreen := jm90getJSONObject9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90LOADING90SCREEN9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90extensionProperties := jif90N699553();
        IF jr90exc # NIL THEN RETURN END;
        this.f90currentPlatformName := jm90getString9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90CURRENT90PLATFORM9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90platforms := jm90getJSONArray9019090hT9090cJSONObject(l90propertiesJSONObject, jgetf90PLATFORMS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90objectsGroups := jm90getJSONArray9019090hT9090cJSONObject(l90gameAsConfiguration, jgetf90OBJECT90GROUPS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90externalEvents := jm90getJSONArray9019090hT9090cJSONObject(l90gameAsConfiguration, jgetf90EXTERNAL90EVENTS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90eventsFunctionsExtensions := jm90getJSONArray9019090hT9090cJSONObject(l90gameAsConfiguration, jgetf90EVENTS90FUNCTIONS90EXTENSIONS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END m90load9019090pO90rV;

