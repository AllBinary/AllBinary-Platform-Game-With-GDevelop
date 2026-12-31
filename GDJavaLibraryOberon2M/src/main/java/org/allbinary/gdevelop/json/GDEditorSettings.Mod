(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDEditorSettings extends Object*)
TYPE
  GDEditorSettings* = POINTER TO GDEditorSettingsDesc;
  GDEditorSettingsDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDEditorSettings9090sinit: BOOLEAN;
PROCEDURE GDEditorSettings9090clinit*();
BEGIN
    IF GDEditorSettings9090sinit THEN RETURN END;
    GDEditorSettings9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDEditorSettings9090clinit;
PROCEDURE GDEditorSettings9090initFields*(this: GDEditorSettings);
BEGIN
END GDEditorSettings9090initFields;
PROCEDURE GDEditorSettings9090init9019090pO*(this: GDEditorSettings; l90jsonObject: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEditorSettings9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDEditorSettings9090init9019090pO;
PROCEDURE GDEditorSettings9090new9019090pO*(l90jsonObject: Object): Object;
  VAR this: GDEditorSettings;
BEGIN
    GDEditorSettings9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEditorSettings9090init9019090pO(this, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEditorSettings9090new9019090pO;

