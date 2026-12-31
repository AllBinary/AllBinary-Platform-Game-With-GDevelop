(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDNodes extends Object*)
TYPE
  GDNodes* = POINTER TO GDNodesDesc;
  GDNodesDesc* = RECORD (ObjectDesc)
    f90runnableList*: Object;
  END;
VAR
  GDNodes9090sinit: BOOLEAN;
PROCEDURE GDNodes9090clinit*();
BEGIN
    IF GDNodes9090sinit THEN RETURN END;
    GDNodes9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDNodes9090clinit;
PROCEDURE GDNodes9090initFields*(this: GDNodes);
BEGIN
    this.f90runnableList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDNodes9090initFields;
PROCEDURE GDNodes9090init9009090p*(this: GDNodes);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDNodes9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDNodes9090init9009090p;
PROCEDURE GDNodes9090new9009090p*(): Object;
  VAR this: GDNodes;
BEGIN
    GDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDNodes9090new9009090p;
PROCEDURE (VAR this: GDNodesDesc) m90process9009090p90rV*();
  VAR
    l90gdNode: Object;
    l90size2: INTEGER;
    l90index: INTEGER;
BEGIN
        
        l90size2 := jm90size9009090h9090cBasicArrayList(this.f90runnableList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size2) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gdNode := jcast90GDNode(jm90get9019090hI9090cBasicArrayList(this.f90runnableList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jm90run9009090h9090cRunnable(jgetf90currentRunnable9090cGDNode(l90gdNode));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90process9009090p90rV;
PROCEDURE (VAR this: GDNodesDesc) m90clear9009090p90rV*();
  VAR
    l90gdNode: Object;
    l90size2: INTEGER;
    l90index: INTEGER;
BEGIN
        
        l90size2 := jm90size9009090h9090cBasicArrayList(this.f90runnableList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size2) DO
            IF jr90exc # NIL THEN RETURN END;
            l90gdNode := jcast90GDNode(jm90get9019090hI9090cBasicArrayList(this.f90runnableList, l90index));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90currentRunnable9090cGDNode(l90gdNode), NullRunnable9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;

