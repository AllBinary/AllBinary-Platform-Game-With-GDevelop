(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDObjectGroups extends Object*)
TYPE
  GDObjectGroups* = POINTER TO GDObjectGroupsDesc;
  GDObjectGroupsDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDObjectGroups9090sinit: BOOLEAN;
PROCEDURE GDObjectGroups9090clinit*();
BEGIN
    IF GDObjectGroups9090sinit THEN RETURN END;
    GDObjectGroups9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDObjectGroups9090clinit;
PROCEDURE GDObjectGroups9090initFields*(this: GDObjectGroups);
BEGIN
END GDObjectGroups9090initFields;
PROCEDURE GDObjectGroups9090init9009090p*(this: GDObjectGroups);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObjectGroups9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDObjectGroups9090init9009090p;
PROCEDURE GDObjectGroups9090new9009090p*(): Object;
  VAR this: GDObjectGroups;
BEGIN
    GDObjectGroups9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObjectGroups9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObjectGroups9090new9009090p;

