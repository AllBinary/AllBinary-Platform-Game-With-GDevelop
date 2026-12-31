(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDIdeLayout extends Object*)
TYPE
  GDIdeLayout* = POINTER TO GDIdeLayoutDesc;
  GDIdeLayoutDesc* = RECORD (ObjectDesc)
    f90editorSettings*: Object;
    f90objectsGroups*: Object;
  END;
VAR
  GDIdeLayout9090sinit: BOOLEAN;
PROCEDURE GDIdeLayout9090clinit*();
BEGIN
    IF GDIdeLayout9090sinit THEN RETURN END;
    GDIdeLayout9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDIdeLayout9090clinit;
PROCEDURE GDIdeLayout9090initFields*(this: GDIdeLayout);
BEGIN
END GDIdeLayout9090initFields;
PROCEDURE GDIdeLayout9090init9019090pO*(this: GDIdeLayout; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDIdeLayout9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90editorSettings := GDEditorSettings9090new9019090hO(jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90EDITOR90SETTINGS9090cGDProjectStrings(l90gdProjectStrings)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90objectsGroups := jm90getJSONArray9019090hT9090cJSONObject(l90jsonObject, jgetf90OBJECT90GROUPS9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDIdeLayout9090init9019090pO;
PROCEDURE GDIdeLayout9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDIdeLayout;
BEGIN
    GDIdeLayout9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDIdeLayout9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDIdeLayout9090new9019090pO;

