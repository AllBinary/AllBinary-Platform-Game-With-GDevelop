(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.input*)

(*jclass PlayerInput extends PlayerGameInput implements DownKeyEventListenerInterface UpKeyEventListenerInterface*)
TYPE
  PlayerInput* = POINTER TO PlayerInputDesc;
  PlayerInputDesc* = RECORD (PlayerGameInputDesc)
    f90keyEventList*: Object;
    f90removalKeyEventList*: Object;
  END;
VAR
  PlayerInput9090sinit: BOOLEAN;
PROCEDURE PlayerInput9090clinit*();
BEGIN
    IF PlayerInput9090sinit THEN RETURN END;
    PlayerInput9090sinit := TRUE;
    PlayerGameInput9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END PlayerInput9090clinit;
PROCEDURE PlayerInput9090initFields*(this: PlayerInput);
BEGIN
END PlayerInput9090initFields;
PROCEDURE PlayerInput9090init9059090pOOOOI*(this: PlayerInput; l90keyEventList: Object; l90removalKeyEventList: Object; l90gameKeyEventList: Object; l90removalGameKeyEventList: Object; l90playerInputId: INTEGER);
BEGIN
        PlayerGameInput9090init9039090hOOI(this, l90gameKeyEventList, l90removalGameKeyEventList, l90playerInputId);
        IF jr90exc # NIL THEN RETURN END;
        PlayerInput9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90keyEventList := l90keyEventList;
        this.f90removalKeyEventList := l90removalKeyEventList;
END PlayerInput9090init9059090pOOOOI;
PROCEDURE PlayerInput9090new9059090pOOOOI*(l90keyEventList: Object; l90removalKeyEventList: Object; l90gameKeyEventList: Object; l90removalGameKeyEventList: Object; l90playerInputId: INTEGER): Object;
  VAR this: PlayerInput;
BEGIN
    PlayerInput9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    PlayerInput9090init9059090pOOOOI(this, l90keyEventList, l90removalKeyEventList, l90gameKeyEventList, l90removalGameKeyEventList, l90playerInputId);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END PlayerInput9090new9059090pOOOOI;
(*jparams PlayerInput__m_onDownKey_1__pO_rV Integer*)
PROCEDURE (VAR this: PlayerInputDesc) m90onDownKey9019090pO90rV*(l90keyInteger: Object);
BEGIN
        IF (jm90intValue9009090h9090cInteger(l90keyInteger) > 0) THEN
            PlayerInput9090u90addKey9019090hO(this.jself, l90keyInteger);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90onDownKey9019090pO90rV;
(*jparams PlayerInput__m_onUpKeyEvent_1__pO_rV Integer*)
PROCEDURE (VAR this: PlayerInputDesc) m90onUpKeyEvent9019090pO90rV*(l90keyInteger: Object);
BEGIN
        IF (jm90intValue9009090h9090cInteger(l90keyInteger) > 0) THEN
            PlayerInput9090u90addKeyForRemoval9019090hO(this.jself, l90keyInteger);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90onUpKeyEvent9019090pO90rV;
(*jparams PlayerInput__m_addKey_1__pO_rV Integer*)
PROCEDURE (VAR this: PlayerInputDesc) m90addKey9019090pO90rV*(l90keyInteger: Object);
BEGIN
        IF (this.f90isRemoveDuplicateKeyPresses & jm90contains9019090hO9090cBasicArrayList(this.f90keyEventList, l90keyInteger)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90keyInteger # NIL) THEN
            jm90add9019090hO9090cBasicArrayList(this.f90keyEventList, l90keyInteger);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90str("Danger Passed Null KeyEvent"), this.jself, jgetf90ADD9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addKey9019090pO90rV;
(*jparams PlayerInput__m_addKeyForRemoval_1__pO_rV Integer*)
PROCEDURE (VAR this: PlayerInputDesc) m90addKeyForRemoval9019090pO90rV*(l90keyInteger: Object);
BEGIN
        jm90add9019090hO9090cBasicArrayList(this.f90removalKeyEventList, l90keyInteger);
        IF jr90exc # NIL THEN RETURN END;
END m90addKeyForRemoval9019090pO90rV;
(*jparams PlayerInput__m_isKeyForRemoval_1__pO_rZ Integer*)
PROCEDURE (VAR this: PlayerInputDesc) m90isKeyForRemoval9019090pO90rZ*(l90keyInteger: Object): BOOLEAN;
BEGIN
        RETURN jm90contains9019090hO9090cBasicArrayList(this.f90removalKeyEventList, l90keyInteger);
    RETURN FALSE;
END m90isKeyForRemoval9019090pO90rZ;
PROCEDURE (VAR this: PlayerInputDesc) m90clear9009090p90rV*();
BEGIN
        PlayerInput9090super90clear9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(this.f90keyEventList);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
PROCEDURE (VAR this: PlayerInputDesc) m90removeNonAIInputGameKeyEvents9009090p90rV*();
  VAR
    l90list: Object;
    l90index: INTEGER;
BEGIN
        PlayerInput9090super90removeNonAIInputGameKeyEvents9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        l90list := this.f90keyEventList;
        l90index := jm90size9009090h9090cBasicArrayList(l90list);
        IF jr90exc # NIL THEN RETURN END;
        WHILE (jr90predecI(l90index) >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90removeAt9019090hI9090cBasicArrayList(l90list, l90index);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90removeNonAIInputGameKeyEvents9009090p90rV;
PROCEDURE (VAR this: PlayerInputDesc) m90update9009090p90rV*();
  VAR
    l90removeList: Object;
    l90list: Object;
    l90size: INTEGER;
    l90anyType: Object;
    l90index2: INTEGER;
    l90index: INTEGER;
BEGIN
        PlayerInput9090super90update9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        l90removeList := this.f90removalKeyEventList;
        l90list := this.f90keyEventList;
        l90size := jm90size9009090h9090cBasicArrayList(l90removeList);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90anyType := jr90elemObjArray(jgetf90objectArray9090cBasicArrayList(l90removeList), l90index);
            IF jr90exc # NIL THEN RETURN END;
            l90index2 := jm90size9009090h9090cBasicArrayList(l90list);
            IF jr90exc # NIL THEN RETURN END;
        WHILE (jr90predecI(l90index2) >= 0) DO
            IF jr90exc # NIL THEN RETURN END;
                IF (jr90elemObjArray(jgetf90objectArray9090cBasicArrayList(l90list), l90index2) = l90anyType) THEN
                    jm90removeAt9019090hI9090cBasicArrayList(l90list, l90index2);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cBasicArrayList(l90removeList);
        IF jr90exc # NIL THEN RETURN END;
END m90update9009090p90rV;

