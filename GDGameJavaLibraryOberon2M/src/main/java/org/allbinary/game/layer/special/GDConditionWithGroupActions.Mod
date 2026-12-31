(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass GDConditionWithGroupActions extends Object*)
TYPE
  GDConditionWithGroupActions* = POINTER TO GDConditionWithGroupActionsDesc;
  GDConditionWithGroupActionsDesc* = RECORD (ObjectDesc)
    f90groupWithActionsList*: Object;
    f90actionForGroupsList*: Object;
  END;
VAR
  GDConditionWithGroupActions9090sinit: BOOLEAN;
  GDConditionWithGroupActions9090sv90NULL90GD90CONDITION90WITH90GROUP90ACTIONS*: Object;
PROCEDURE GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS*(): Object; BEGIN GDConditionWithGroupActions9090clinit(); RETURN GDConditionWithGroupActions9090sv90NULL90GD90CONDITION90WITH90GROUP90ACTIONS END GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS;
PROCEDURE GDConditionWithGroupActions9090sset90NULL90GD90CONDITION90WITH90GROUP90ACTIONS*(v: Object): Object; BEGIN GDConditionWithGroupActions9090clinit(); GDConditionWithGroupActions9090sv90NULL90GD90CONDITION90WITH90GROUP90ACTIONS := v; RETURN v END GDConditionWithGroupActions9090sset90NULL90GD90CONDITION90WITH90GROUP90ACTIONS;
PROCEDURE GDConditionWithGroupActions9090clinit*();
BEGIN
    IF GDConditionWithGroupActions9090sinit THEN RETURN END;
    GDConditionWithGroupActions9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDConditionWithGroupActions9090sv90NULL90GD90CONDITION90WITH90GROUP90ACTIONS := GDConditionWithGroupActions9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDConditionWithGroupActions9090clinit;
PROCEDURE GDConditionWithGroupActions9090initFields*(this: GDConditionWithGroupActions);
BEGIN
    this.f90groupWithActionsList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90actionForGroupsList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDConditionWithGroupActions9090initFields;
PROCEDURE GDConditionWithGroupActions9090init9009090p*(this: GDConditionWithGroupActions);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDConditionWithGroupActions9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDConditionWithGroupActions9090init9009090p;
PROCEDURE GDConditionWithGroupActions9090new9009090p*(): Object;
  VAR this: GDConditionWithGroupActions;
BEGIN
    GDConditionWithGroupActions9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDConditionWithGroupActions9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDConditionWithGroupActions9090new9009090p;
(*jparams GDConditionWithGroupActions__m_append_1__pO_rV StringMaker*)
PROCEDURE (VAR this: GDConditionWithGroupActionsDesc) m90append9019090pO90rV*(l90stringBuilder: Object);
  VAR
    l90size: INTEGER;
    l90index: INTEGER;
BEGIN
        jm90append9019090hT9090cStringMaker(l90stringBuilder, jr90str("GDConditionWithGroupActions: "));
        IF jr90exc # NIL THEN RETURN END;
        l90size := jm90size9009090h9090cBasicArrayList(this.f90groupWithActionsList);
        IF jr90exc # NIL THEN RETURN END;
        jm90appendint9019090hI9090cStringMaker(l90stringBuilder, l90size);
        IF jr90exc # NIL THEN RETURN END;
        jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90SPACE9090cCommonSeps(CommonSeps9090s90getInstance9009090h()));
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90append9019090hT9090cStringMaker(l90stringBuilder, jm90toString9009090h9090cObject(jm90get9019090hI9090cBasicArrayList(this.f90groupWithActionsList, l90index)));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90append9019090pO90rV;

