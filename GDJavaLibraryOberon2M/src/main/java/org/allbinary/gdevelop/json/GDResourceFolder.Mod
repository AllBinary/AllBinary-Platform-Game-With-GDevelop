(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDResourceFolder extends Object*)
TYPE
  GDResourceFolder* = POINTER TO GDResourceFolderDesc;
  GDResourceFolderDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90name*: Object;
    f90resourceList*: Object;
  END;
VAR
  GDResourceFolder9090sinit: BOOLEAN;
  GDResourceFolder9090sv90RESOURCES*: Object;
PROCEDURE GDResourceFolder9090sget90RESOURCES*(): Object; BEGIN GDResourceFolder9090clinit(); RETURN GDResourceFolder9090sv90RESOURCES END GDResourceFolder9090sget90RESOURCES;
PROCEDURE GDResourceFolder9090sset90RESOURCES*(v: Object): Object; BEGIN GDResourceFolder9090clinit(); GDResourceFolder9090sv90RESOURCES := v; RETURN v END GDResourceFolder9090sset90RESOURCES;
PROCEDURE GDResourceFolder9090clinit*();
BEGIN
    IF GDResourceFolder9090sinit THEN RETURN END;
    GDResourceFolder9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDResourceFolder9090sv90RESOURCES := jr90str("Resources: ");
    IF jr90exc # NIL THEN RETURN END;
END GDResourceFolder9090clinit;
PROCEDURE GDResourceFolder9090initFields*(this: GDResourceFolder);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resourceList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDResourceFolder9090initFields;
PROCEDURE GDResourceFolder9090init9019090pO*(this: GDResourceFolder; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90jsonArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
    l90commonStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDResourceFolder9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90jsonArray := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90RESOURCES9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90length9009090h9090cJSONArray(l90jsonArray);
        IF jr90exc # NIL THEN RETURN END;
        
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90nextJSONObject := jm90getJSONObject9019090hI9090cJSONArray(l90jsonArray, l90index);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hT9090cBasicArrayList(this.f90resourceList, jm90getString9019090hT9090cJSONObject(l90nextJSONObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90commonStrings := CommonStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(GDResourceFolder9090sget90RESOURCES(), jr90strI(jm90size9009090h9090cBasicArrayList(this.f90resourceList))), this, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDResourceFolder9090init9019090pO;
PROCEDURE GDResourceFolder9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDResourceFolder;
BEGIN
    GDResourceFolder9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDResourceFolder9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDResourceFolder9090new9019090pO;

