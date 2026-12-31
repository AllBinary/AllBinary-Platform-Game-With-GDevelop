(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDExternalLayout extends Object*)
TYPE
  GDExternalLayout* = POINTER TO GDExternalLayoutDesc;
  GDExternalLayoutDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90initialInstanceList*: Object;
    f90associatedLayout*: Object;
  END;
VAR
  GDExternalLayout9090sinit: BOOLEAN;
PROCEDURE GDExternalLayout9090clinit*();
BEGIN
    IF GDExternalLayout9090sinit THEN RETURN END;
    GDExternalLayout9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDExternalLayout9090clinit;
PROCEDURE GDExternalLayout9090initFields*(this: GDExternalLayout);
BEGIN
    this.f90initialInstanceList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDExternalLayout9090initFields;
PROCEDURE GDExternalLayout9090init9019090pO*(this: GDExternalLayout; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90initialInstancesJSONArray: Object;
    l90size: INTEGER;
    l90nextJSONObject: Object;
    l90index: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDExternalLayout9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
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
        this.f90associatedLayout := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90ASSOCIATED90LAYOUT9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDExternalLayout9090init9019090pO;
PROCEDURE GDExternalLayout9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDExternalLayout;
BEGIN
    GDExternalLayout9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExternalLayout9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExternalLayout9090new9019090pO;

