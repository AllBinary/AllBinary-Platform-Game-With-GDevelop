(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDDialogueBox extends Object*)
TYPE
  GDDialogueBox* = POINTER TO GDDialogueBoxDesc;
  GDDialogueBoxDesc* = RECORD (ObjectDesc)
    f90lines*: Object;
    f90ids*: Object;
    f90labels*: Object;
    f90starts*: Object;
    f90ends*: Object;
    f90initialSpeed*: LONGREAL;
    f90openOnAdd*: BOOLEAN;
    f90anywhere*: BOOLEAN;
    f90initialPause*: BOOLEAN;
    f90escape*: BOOLEAN;
    f90initialPortrait*: BOOLEAN;
    f90closeAtEnd*: BOOLEAN;
    f90controls*: BOOLEAN;
    f90widthMode*: Object;
    f90spacing*: INTEGER;
    f90style*: JIntArray;
    f90bounds*: JIntArray;
    f90current*: INTEGER;
    f90focused*: INTEGER;
    f90speed*: LONGREAL;
    f90revealed*: LONGREAL;
    f90priorScale*: LONGREAL;
    f90open*: BOOLEAN;
    f90pause*: BOOLEAN;
    f90portrait*: BOOLEAN;
    f90pendingClose*: BOOLEAN;
    f90layoutDirty*: BOOLEAN;
    f90picked*: Object;
    f90inputFrame*: LONGINT;
    f90openedFrame*: LONGINT;
    f90pickedFrame*: LONGINT;
    f90advancedFrame*: LONGINT;
    f90typedFrame*: LONGINT;
    f90finishedFrame*: LONGINT;
  END;
VAR
  GDDialogueBox9090sinit: BOOLEAN;
  GDDialogueBox9090sv90EMPTY*: Object;
  GDDialogueBox9090sv90WIDTH*: INTEGER;
  GDDialogueBox9090sv90HEIGHT*: INTEGER;
  GDDialogueBox9090sv90BODY90LEFT*: INTEGER;
  GDDialogueBox9090sv90BODY90TOP*: INTEGER;
  GDDialogueBox9090sv90BODY90WIDTH*: INTEGER;
  GDDialogueBox9090sv90FULL90LEFT*: INTEGER;
  GDDialogueBox9090sv90BUTTON90WIDTH*: INTEGER;
  GDDialogueBox9090sv90BUTTON90HEIGHT*: INTEGER;
  GDDialogueBox9090sv90SIDE90MARGIN*: INTEGER;
  GDDialogueBox9090sv90MINIMUM90WIDTH*: INTEGER;
  GDDialogueBox9090sv90GAP*: INTEGER;
PROCEDURE GDDialogueBox9090sget90EMPTY*(): Object; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90EMPTY END GDDialogueBox9090sget90EMPTY;
PROCEDURE GDDialogueBox9090sset90EMPTY*(v: Object): Object; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90EMPTY := v; RETURN v END GDDialogueBox9090sset90EMPTY;
PROCEDURE GDDialogueBox9090sget90WIDTH*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90WIDTH END GDDialogueBox9090sget90WIDTH;
PROCEDURE GDDialogueBox9090sset90WIDTH*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90WIDTH := v; RETURN v END GDDialogueBox9090sset90WIDTH;
PROCEDURE GDDialogueBox9090sget90HEIGHT*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90HEIGHT END GDDialogueBox9090sget90HEIGHT;
PROCEDURE GDDialogueBox9090sset90HEIGHT*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90HEIGHT := v; RETURN v END GDDialogueBox9090sset90HEIGHT;
PROCEDURE GDDialogueBox9090sget90BODY90LEFT*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90BODY90LEFT END GDDialogueBox9090sget90BODY90LEFT;
PROCEDURE GDDialogueBox9090sset90BODY90LEFT*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90BODY90LEFT := v; RETURN v END GDDialogueBox9090sset90BODY90LEFT;
PROCEDURE GDDialogueBox9090sget90BODY90TOP*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90BODY90TOP END GDDialogueBox9090sget90BODY90TOP;
PROCEDURE GDDialogueBox9090sset90BODY90TOP*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90BODY90TOP := v; RETURN v END GDDialogueBox9090sset90BODY90TOP;
PROCEDURE GDDialogueBox9090sget90BODY90WIDTH*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90BODY90WIDTH END GDDialogueBox9090sget90BODY90WIDTH;
PROCEDURE GDDialogueBox9090sset90BODY90WIDTH*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90BODY90WIDTH := v; RETURN v END GDDialogueBox9090sset90BODY90WIDTH;
PROCEDURE GDDialogueBox9090sget90FULL90LEFT*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90FULL90LEFT END GDDialogueBox9090sget90FULL90LEFT;
PROCEDURE GDDialogueBox9090sset90FULL90LEFT*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90FULL90LEFT := v; RETURN v END GDDialogueBox9090sset90FULL90LEFT;
PROCEDURE GDDialogueBox9090sget90BUTTON90WIDTH*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90BUTTON90WIDTH END GDDialogueBox9090sget90BUTTON90WIDTH;
PROCEDURE GDDialogueBox9090sset90BUTTON90WIDTH*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90BUTTON90WIDTH := v; RETURN v END GDDialogueBox9090sset90BUTTON90WIDTH;
PROCEDURE GDDialogueBox9090sget90BUTTON90HEIGHT*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90BUTTON90HEIGHT END GDDialogueBox9090sget90BUTTON90HEIGHT;
PROCEDURE GDDialogueBox9090sset90BUTTON90HEIGHT*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90BUTTON90HEIGHT := v; RETURN v END GDDialogueBox9090sset90BUTTON90HEIGHT;
PROCEDURE GDDialogueBox9090sget90SIDE90MARGIN*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90SIDE90MARGIN END GDDialogueBox9090sget90SIDE90MARGIN;
PROCEDURE GDDialogueBox9090sset90SIDE90MARGIN*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90SIDE90MARGIN := v; RETURN v END GDDialogueBox9090sset90SIDE90MARGIN;
PROCEDURE GDDialogueBox9090sget90MINIMUM90WIDTH*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90MINIMUM90WIDTH END GDDialogueBox9090sget90MINIMUM90WIDTH;
PROCEDURE GDDialogueBox9090sset90MINIMUM90WIDTH*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90MINIMUM90WIDTH := v; RETURN v END GDDialogueBox9090sset90MINIMUM90WIDTH;
PROCEDURE GDDialogueBox9090sget90GAP*(): INTEGER; BEGIN GDDialogueBox9090clinit(); RETURN GDDialogueBox9090sv90GAP END GDDialogueBox9090sget90GAP;
PROCEDURE GDDialogueBox9090sset90GAP*(v: INTEGER): INTEGER; BEGIN GDDialogueBox9090clinit(); GDDialogueBox9090sv90GAP := v; RETURN v END GDDialogueBox9090sset90GAP;
PROCEDURE GDDialogueBox9090clinit*();
BEGIN
    IF GDDialogueBox9090sinit THEN RETURN END;
    GDDialogueBox9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueBox9090sv90EMPTY := GDDialogueBox9090new90119090hIZZZZZZZTIAI(0, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, jr90str(""), 0, jr90newIntArray(0));
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueBox9090sv90WIDTH := 0;
    GDDialogueBox9090sv90HEIGHT := 1;
    GDDialogueBox9090sv90BODY90LEFT := 2;
    GDDialogueBox9090sv90BODY90TOP := 3;
    GDDialogueBox9090sv90BODY90WIDTH := 4;
    GDDialogueBox9090sv90FULL90LEFT := 5;
    GDDialogueBox9090sv90BUTTON90WIDTH := 6;
    GDDialogueBox9090sv90BUTTON90HEIGHT := 7;
    GDDialogueBox9090sv90SIDE90MARGIN := 8;
    GDDialogueBox9090sv90MINIMUM90WIDTH := 9;
    GDDialogueBox9090sv90GAP := 10;
END GDDialogueBox9090clinit;
PROCEDURE GDDialogueBox9090initFields*(this: GDDialogueBox);
BEGIN
    this.f90lines := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ids := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90labels := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90starts := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90ends := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90bounds := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90priorScale := 1.0D0;
    this.f90picked := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90inputFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90openedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pickedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90advancedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90typedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90finishedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDDialogueBox9090initFields;
PROCEDURE GDDialogueBox9090init90119090pDZZZZZZZTIAI*(this: GDDialogueBox; l90speed: LONGREAL; l90openOnAdd: BOOLEAN; l90anywhere: BOOLEAN; l90pause: BOOLEAN; l90escape: BOOLEAN; l90portrait90j2: BOOLEAN; l90closeAtEnd: BOOLEAN; l90controls: BOOLEAN; l90widthMode: Object; l90spacing: INTEGER; l90style: JIntArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueBox9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90initialSpeed := l90speed;
        this.f90openOnAdd := l90openOnAdd;
        this.f90anywhere := l90anywhere;
        this.f90initialPause := l90pause;
        this.f90escape := l90escape;
        this.f90initialPortrait := l90portrait90j2;
        this.f90closeAtEnd := l90closeAtEnd;
        this.f90controls := l90controls;
        this.f90widthMode := l90widthMode;
        this.f90spacing := l90spacing;
        this.f90style := l90style;
        GDDialogueBox9090u90reset9009090h(this);
        IF jr90exc # NIL THEN RETURN END;
END GDDialogueBox9090init90119090pDZZZZZZZTIAI;
PROCEDURE GDDialogueBox9090new90119090pDZZZZZZZTIAI*(l90speed: LONGREAL; l90openOnAdd: BOOLEAN; l90anywhere: BOOLEAN; l90pause: BOOLEAN; l90escape: BOOLEAN; l90portrait90j2: BOOLEAN; l90closeAtEnd: BOOLEAN; l90controls: BOOLEAN; l90widthMode: Object; l90spacing: INTEGER; l90style: JIntArray): Object;
  VAR this: GDDialogueBox;
BEGIN
    GDDialogueBox9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDialogueBox9090init90119090pDZZZZZZZTIAI(this, l90speed, l90openOnAdd, l90anywhere, l90pause, l90escape, l90portrait90j2, l90closeAtEnd, l90controls, l90widthMode, l90spacing, l90style);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDialogueBox9090new90119090pDZZZZZZZTIAI;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90reset9009090p90rV*();
BEGIN
        GDDialogueBox9090u90clear9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
        this.f90open := FALSE;
        this.f90pause := this.f90initialPause;
        this.f90portrait := this.f90initialPortrait;
        this.f90speed := this.f90initialSpeed;
        this.f90inputFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90openedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90pickedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90finishedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90advancedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90typedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90picked := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90clear9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90lines);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90ids);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90labels);
        IF jr90exc # NIL THEN RETURN END;
        this.f90current := 0;
        this.f90focused := 0;
        this.f90revealed := 0.0D0;
        this.f90layoutDirty := TRUE;
        this.f90bounds := jr90newIntArray(0);
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
(*jparams GDDialogueBox__m_setPause_2__pOZ_rV GDInstructionState,_*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90setPause9029090pOZ90rV*(l90state: Object; l90pause: BOOLEAN);
BEGIN
        IF (this.f90open & (this.f90pause # l90pause)) THEN
            IF l90pause THEN
                this.f90priorScale := jgetf90timeScale9090cGDInstructionState(l90state);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), 0.0D0);
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), this.f90priorScale);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90pause := l90pause;
END m90setPause9029090pOZ90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90setPortrait9019090pZ90rV*(l90portrait90j2: BOOLEAN);
BEGIN
        this.f90portrait := l90portrait90j2;
        this.f90layoutDirty := TRUE;
END m90setPortrait9019090pZ90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90setSpeed9019090pD90rV*(l90speed: LONGREAL);
BEGIN
        this.f90speed := l90speed;
        IF (l90speed <= jr90d(0.0D0)) THEN
            GDDialogueBox9090u90skip9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setSpeed9019090pD90rV;
(*jparams GDDialogueBox__m_open_1__pO_rV GDInstructionState*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90open9019090pO90rV*(l90state: Object);
BEGIN
        IF ((~this.f90open) & this.f90pause) THEN
            this.f90priorScale := jgetf90timeScale9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), 0.0D0);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90open := TRUE;
        this.f90openedFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        this.f90inputFrame := this.f90openedFrame;
        this.f90pendingClose := FALSE;
        this.f90current := 0;
        GDDialogueBox9090u90loadLine9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90open9019090pO90rV;
(*jparams GDDialogueBox__m_close_1__pO_rV GDInstructionState*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90close9019090pO90rV*(l90state: Object);
BEGIN
        IF (this.f90open & this.f90pause) THEN
            jr90setget(jgetf90timeScale9090cGDInstructionState(l90state), this.f90priorScale);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90open := FALSE;
        this.f90pendingClose := FALSE;
END m90close9019090pO90rV;
(*jparams GDDialogueBox__m_addLine_5__pOTTTZ_rV GDInstructionState,String,String,String,_*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90addLine9059090pOTTTZ90rV*(l90state: Object; l90speaker: Object; l90body: Object; l90portrait90j1: Object; l90replace: BOOLEAN);
BEGIN
        IF l90replace THEN
            GDDialogueBox9090u90clear9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90add9019090hO9090cArrayList(this.f90lines, GDDialogueBox90Line9090new9039090hTTT(l90speaker, l90body, l90portrait90j1));
        IF jr90exc # NIL THEN RETURN END;
        this.f90pendingClose := FALSE;
        IF ((~this.f90open) & ((this.f90openOnAdd OR l90replace))) THEN
            GDDialogueBox9090u90open9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jm90size9009090h9090cArrayList(this.f90lines) = 1) THEN
            GDDialogueBox9090u90loadLine9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90addLine9059090pOTTTZ90rV;
(*jparams GDDialogueBox__m_addChoice_2__pTT_rV String,String*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90addChoice9029090pTT90rV*(l90id: Object; l90label: Object);
BEGIN
        jm90add9019090hT9090cArrayList(this.f90ids, l90id);
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hT9090cArrayList(this.f90labels, l90label);
        IF jr90exc # NIL THEN RETURN END;
        this.f90layoutDirty := TRUE;
END m90addChoice9029090pTT90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90loadLine9009090p90rV*();
BEGIN
        this.f90focused := 0;
        this.f90revealed := 0.0D0;
        this.f90layoutDirty := TRUE;
        IF (this.f90speed <= jr90d(0.0D0)) THEN
            GDDialogueBox9090u90skip9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90loadLine9009090p90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90skip9009090p90rV*();
BEGIN
        IF (this.f90current < jm90size9009090h9090cArrayList(this.f90lines)) THEN
            this.f90revealed := jr90d(jm90length9009090h9090cString(jgetf90body9090cGDDialogueBox90Line(jm90get9019090hI9090cArrayList(this.f90lines, this.f90current))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90skip9009090p90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90typing9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN ((this.f90open & (this.f90current < jm90size9009090h9090cArrayList(this.f90lines))) & (this.f90revealed < jr90d(jr90d(jm90length9009090h9090cString(jgetf90body9090cGDDialogueBox90Line(jm90get9019090hI9090cArrayList(this.f90lines, this.f90current)))))));
    RETURN FALSE;
END m90typing9009090p90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90waiting9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (((this.f90open & (~GDDialogueBox9090u90typing9009090h(this.jself))) & ((this.f90current + 1) = jm90size9009090h9090cArrayList(this.f90lines))) & (~jm90isEmpty9009090h9090cArrayList(this.f90ids)));
    RETURN FALSE;
END m90waiting9009090p90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90isOpen9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90open;
    RETURN FALSE;
END m90isOpen9009090p90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90finished9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90finishedFrame = l90frame);
    RETURN FALSE;
END m90finished9019090pJ90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90advanced9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90advancedFrame = l90frame);
    RETURN FALSE;
END m90advanced9019090pJ90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90typed9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90typedFrame = l90frame);
    RETURN FALSE;
END m90typed9019090pJ90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90chose9019090pJ90rZ*(l90frame: LONGINT): BOOLEAN;
BEGIN
        RETURN (this.f90pickedFrame = l90frame);
    RETURN FALSE;
END m90chose9019090pJ90rZ;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90picked9019090pJ90rT*(l90frame: LONGINT): Object;
  PROCEDURE jif90N995774(): Object;
  BEGIN
    IF GDDialogueBox9090u90chose9019090hJ(this.jself, l90frame) THEN RETURN this.f90picked ELSE RETURN jr90str("") END;
  END jif90N995774;
BEGIN
        RETURN jif90N995774();
    RETURN NIL;
END m90picked9019090pJ90rT;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90focusedChoice9009090p90rT*(): Object;
  PROCEDURE jif90N995865(): Object;
  BEGIN
    IF GDDialogueBox9090u90waiting9009090h(this.jself) THEN RETURN jm90get9019090hI9090cArrayList(this.f90ids, this.f90focused) ELSE RETURN jr90str("") END;
  END jif90N995865;
BEGIN
        RETURN jif90N995865();
    RETURN NIL;
END m90focusedChoice9009090p90rT;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90speaker9009090p90rT*(): Object;
  PROCEDURE jif90N9959944(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90lines) THEN RETURN jr90str("") ELSE RETURN jgetf90speaker9090cGDDialogueBox90Line(jm90get9019090hI9090cArrayList(this.f90lines, this.f90current)) END;
  END jif90N9959944;
BEGIN
        RETURN jif90N9959944();
    RETURN NIL;
END m90speaker9009090p90rT;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90portrait9009090p90rT*(): Object;
  PROCEDURE jif90N9960399(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90lines) THEN RETURN jr90str("") ELSE RETURN jgetf90portrait9090cGDDialogueBox90Line(jm90get9019090hI9090cArrayList(this.f90lines, this.f90current)) END;
  END jif90N9960399;
BEGIN
        RETURN jif90N9960399();
    RETURN NIL;
END m90portrait9009090p90rT;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90lineIndex9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90current;
    RETURN 0;
END m90lineIndex9009090p90rI;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90lineCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90lines);
    RETURN 0;
END m90lineCount9009090p90rI;
(*jparams GDDialogueBox__m_advance_1__pO_rV GDInstructionState*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90advance9019090pO90rV*(l90state: Object);
BEGIN
        IF ((~this.f90open) OR jm90isEmpty9009090h9090cArrayList(this.f90lines)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF GDDialogueBox9090u90typing9009090h(this.jself) THEN
            GDDialogueBox9090u90skip9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        ELSIF GDDialogueBox9090u90waiting9009090h(this.jself) THEN
            this.f90picked := jm90get9019090hI9090cArrayList(this.f90ids, this.f90focused);
            IF jr90exc # NIL THEN RETURN END;
            this.f90pickedFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            GDDialogueBox9090u90clear9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            this.f90pendingClose := this.f90closeAtEnd;
        ELSIF ((this.f90current + 1) < jm90size9009090h9090cArrayList(this.f90lines)) THEN
            this.f90current := this.f90current + 1;
            this.f90advancedFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            GDDialogueBox9090u90loadLine9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90finishedFrame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
            IF jr90exc # NIL THEN RETURN END;
            GDDialogueBox9090u90clear9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90closeAtEnd THEN
                GDDialogueBox9090u90close9019090hO(this.jself, l90state);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90advance9019090pO90rV;
(*jparams GDDialogueBox__m_input_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90input9029090pOO90rV*(l90state: Object; l90layer: Object);
  VAR
    l90frame: LONGINT;
    l90before: INTEGER;
    l90hit: INTEGER;
  PROCEDURE jif90N997437(): BOOLEAN;
  BEGIN
    IF this.f90anywhere THEN RETURN jm90hasDialogueClick9009090h9090cGDInstructionState(l90state) ELSE RETURN jm90clicked9019090hO9090cGDInstructionState(l90state, l90layer) END;
  END jif90N997437;
BEGIN
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        IF ((~this.f90open) OR (this.f90inputFrame = l90frame)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90inputFrame := l90frame;
        IF this.f90pendingClose THEN
            GDDialogueBox9090u90close9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF GDDialogueBox9090u90typing9009090h(this.jself) THEN
            l90before := jr90d2i(this.f90revealed);
            IF jr90exc # NIL THEN RETURN END;
            this.f90revealed := Math9090s90min9029090hID(jm90length9009090h9090cString(jgetf90body9090cGDDialogueBox90Line(jm90get9019090hI9090cArrayList(this.f90lines, this.f90current))), (this.f90revealed + (this.f90speed * jgetf90dialogueDelta9090cGDInstructionState(l90state))));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90d2i(this.f90revealed) > l90before) THEN
                this.f90typedFrame := l90frame;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((~this.f90controls) OR (~jm90isVisible9009090h9090cGDGameLayer(l90layer))) OR (~jm90layerVisible9019090hT9090cGDInstructionState(l90state, jgetf90gdLayerName9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer))))) OR ((l90frame - this.f90openedFrame) < 2)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90escape & jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Escape"))) THEN
            GDDialogueBox9090u90close9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF GDDialogueBox9090u90waiting9009090h(this.jself) THEN
            IF (jr90alen(this.f90bounds) # (2 + (4 * jm90size9009090h9090cArrayList(this.f90ids)))) THEN
                GDDialogueBox9090u90choiceBounds9029090hIAI(this.jself, jm90getYP9009090h9090cGDGameLayer(l90layer), jr90newIntArray(0));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90hit := jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, this.f90bounds);
            IF jr90exc # NIL THEN RETURN END;
            IF (l90hit >= 0) THEN
                this.f90focused := l90hit;
                GDDialogueBox9090u90advance9019090hO(this.jself, l90state);
                IF jr90exc # NIL THEN RETURN END;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Up")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("w"))) THEN
                this.f90focused := jr90irem((((this.f90focused + jm90size9009090h9090cArrayList(this.f90ids)) - 1)), jm90size9009090h9090cArrayList(this.f90ids));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Down")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("s"))) THEN
                this.f90focused := jr90irem(((this.f90focused + 1)), jm90size9009090h9090cArrayList(this.f90ids));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jif90N997437() THEN
            GDDialogueBox9090u90advance9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Space")) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Return"))) THEN
            GDDialogueBox9090u90advance9019090hO(this.jself, l90state);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90input9029090pOO90rV;
PROCEDURE (VAR this: GDDialogueBoxDesc) m90choiceBounds9029090pIAI90rV*(l90originY: INTEGER; l90measured: JIntArray);
  VAR
    l90width: INTEGER;
    l90height: INTEGER;
    l90margin: INTEGER;
    l90h: INTEGER;
    l90stack: INTEGER;
    l90gap: INTEGER;
    l90top: INTEGER;
    l90shape: JIntArray;
    l90widest: INTEGER;
    l90label90j1: INTEGER;
    l90w: INTEGER;
    l90text: INTEGER;
    l90start: INTEGER;
    l90i: INTEGER;
    jfi90N9999384: INTEGER;
    jfit90N9999384: JIntArray;
  PROCEDURE ^ jif90N99990998(): INTEGER;
  PROCEDURE ^ jif90N99996299(): INTEGER;
  PROCEDURE jif90N99990998(): INTEGER;
  BEGIN
    IF (l90originY >= ((l90stack + l90gap) + 8)) THEN RETURN ((-l90stack) - l90gap) ELSE RETURN (l90height + l90gap) END;
  END jif90N99990998;
  PROCEDURE jif90N99996299(): INTEGER;
  BEGIN
    IF jm90equals9019090hT9090cString(this.f90widthMode, jr90str("Fit to each label")) THEN RETURN l90measured.a[l90i] ELSE RETURN l90widest END;
  END jif90N99996299;
BEGIN
        l90width := this.f90style.a[GDDialogueBox9090sget90WIDTH()];
        IF jr90exc # NIL THEN RETURN END;
        l90height := this.f90style.a[GDDialogueBox9090sget90HEIGHT()];
        IF jr90exc # NIL THEN RETURN END;
        l90margin := this.f90style.a[GDDialogueBox9090sget90SIDE90MARGIN()];
        IF jr90exc # NIL THEN RETURN END;
        l90h := this.f90style.a[GDDialogueBox9090sget90BUTTON90HEIGHT()];
        IF jr90exc # NIL THEN RETURN END;
        l90stack := ((jm90size9009090h9090cArrayList(this.f90ids) * ((l90h + this.f90spacing))) - this.f90spacing);
        IF jr90exc # NIL THEN RETURN END;
        l90gap := this.f90style.a[GDDialogueBox9090sget90GAP()];
        IF jr90exc # NIL THEN RETURN END;
        l90top := jif90N99990998();
        IF jr90exc # NIL THEN RETURN END;
        l90shape := jr90newIntArray((2 + (4 * jm90size9009090h9090cArrayList(this.f90ids))));
        IF jr90exc # NIL THEN RETURN END;
        l90shape.a[0] := l90width;
        l90shape.a[1] := l90height;
        l90widest := 0;
        jfit90N9999384 := l90measured;
        jfi90N9999384 := 0;
        LOOP
            IF jfi90N9999384 >= jfit90N9999384.jlen THEN EXIT END;
            l90label90j1 := jfit90N9999384.a[jfi90N9999384]; jfi90N9999384 := jfi90N9999384 + 1;
            l90widest := Math9090s90max9029090hII(l90widest, l90label90j1);
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90i := 0;
        WHILE (l90i < jm90size9009090h9090cArrayList(this.f90ids)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90w := this.f90style.a[GDDialogueBox9090sget90BUTTON90WIDTH()];
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90i < jr90alen(l90measured)) & jm90startsWith9019090hT9090cString(this.f90widthMode, jr90str("Fit to"))) THEN
                l90text := jif90N99996299();
                IF jr90exc # NIL THEN RETURN END;
                l90w := Math9090s90min9029090hII((l90width - (2 * l90margin)), Math9090s90max9029090hII(this.f90style.a[GDDialogueBox9090sget90MINIMUM90WIDTH()], (l90text + l90h)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90start := (2 + (l90i * 4));
            IF jr90exc # NIL THEN RETURN END;
            l90shape.a[l90start] := ((l90width - l90margin) - l90w);
            IF jr90exc # NIL THEN RETURN END;
            l90shape.a[(l90start + 1)] := (l90top + (l90i * ((l90h + this.f90spacing))));
            IF jr90exc # NIL THEN RETURN END;
            l90shape.a[(l90start + 2)] := l90w;
            IF jr90exc # NIL THEN RETURN END;
            l90shape.a[(l90start + 3)] := l90h;
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90bounds := l90shape;
END m90choiceBounds9029090pIAI90rV;
(*jparams GDDialogueBox__m_layoutBodyText_3__pTOI_rV String,Font,_*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90layoutBodyText9039090pTOI90rV*(l90text90j1: Object; l90font: Object; l90width: INTEGER);
  VAR
    l90first: INTEGER;
    l90end: INTEGER;
    l90space: INTEGER;
BEGIN
        jm90clear9009090h9090cArrayList(this.f90starts);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90ends);
        IF jr90exc # NIL THEN RETURN END;
        l90first := 0;
        WHILE (l90first < jm90length9009090h9090cString(l90text90j1)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90end := l90first;
            l90space := (-1);
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                IF ~(((l90end < jm90length9009090h9090cString(l90text90j1)) & (jm90charAt9019090hI9090cString(l90text90j1, l90end) # 10))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90end > l90first) & (jm90stringWidth9019090hT9090cFont(l90font, jm90substring9029090hII9090cString(l90text90j1, l90first, (l90end + 1))) > l90width)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90charAt9019090hI9090cString(l90text90j1, l90end) = 32) THEN
                    l90space := l90end;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90end := l90end + 1;
            END;
            IF (((l90end < jm90length9009090h9090cString(l90text90j1)) & (jm90charAt9019090hI9090cString(l90text90j1, l90end) # 10)) & (l90space > l90first)) THEN
                l90end := l90space;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hI9090cArrayList(this.f90starts, l90first);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hI9090cArrayList(this.f90ends, l90end);
            IF jr90exc # NIL THEN RETURN END;
            l90first := l90end;
            WHILE ((l90first < jm90length9009090h9090cString(l90text90j1)) & (jm90charAt9019090hI9090cString(l90text90j1, l90first) = 32)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90first := l90first + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90first < jm90length9009090h9090cString(l90text90j1)) & (jm90charAt9019090hI9090cString(l90text90j1, l90first) = 10)) THEN
                l90first := l90first + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90layoutBodyText9039090pTOI90rV;
(*jparams GDDialogueBox__m_paint_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDDialogueBoxDesc) m90paint9059090pOIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER);
  VAR
    l90line: Object;
    l90previous: Object;
    l90color: INTEGER;
    l90sx: LONGREAL;
    l90sy: LONGREAL;
    l90hasPortrait: BOOLEAN;
    l90left: INTEGER;
    l90textWidth: INTEGER;
    l90top: INTEGER;
    l90accent: INTEGER;
    l90normal: Object;
    l90bold: Object;
    l90widths: JIntArray;
    l90i: INTEGER;
    l90plate: INTEGER;
    l90inset: INTEGER;
    l90size: INTEGER;
    l90start: INTEGER;
    l90end: INTEGER;
    l90bx: INTEGER;
    l90by: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    jres90N102322: Object;
    jexc90N102322: Object;
    jtbrk90N102322: BOOLEAN;
    jtcont90N102322: BOOLEAN;
  PROCEDURE ^ jif90N1018993(): INTEGER;
  PROCEDURE ^ jif90N102258(): INTEGER;
  PROCEDURE ^ jif90N105362(): INTEGER;
  PROCEDURE ^ jtry90N102322();
  PROCEDURE jif90N1018993(): INTEGER;
  BEGIN
    IF l90hasPortrait THEN RETURN this.f90style.a[GDDialogueBox9090sget90BODY90LEFT()] ELSE RETURN this.f90style.a[GDDialogueBox9090sget90FULL90LEFT()] END;
  END jif90N1018993;
  PROCEDURE jif90N102258(): INTEGER;
  BEGIN
    IF (this.f90style.a[GDDialogueBox9090sget90WIDTH()] > 800) THEN RETURN 2712657 ELSE RETURN 2384257 END;
  END jif90N102258;
  PROCEDURE jif90N105362(): INTEGER;
  BEGIN
    IF (l90i = this.f90focused) THEN RETURN 9198374 ELSE RETURN l90accent END;
  END jif90N105362;
  PROCEDURE jtry90N102322();
  BEGIN
            l90normal := Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90PLAIN(), Math9090s90max9029090hII(10, jr90idiv(l90height, 11)));
            IF jr90exc # NIL THEN RETURN END;
            l90bold := Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), Math9090s90max9029090hII(10, jr90idiv(l90height, 11)));
            IF jr90exc # NIL THEN RETURN END;
            IF this.f90layoutDirty THEN
                GDDialogueBox9090u90layoutBodyText9039090hTOI(this.jself, jgetf90body9090cGDDialogueBox90Line(l90line), l90normal, l90textWidth);
                IF jr90exc # NIL THEN RETURN END;
                l90widths := jr90newIntArray(jm90size9009090h9090cArrayList(this.f90labels));
                IF jr90exc # NIL THEN RETURN END;
                l90i := 0;
                WHILE (l90i < jr90alen(l90widths)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90widths.a[l90i] := jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(jm90stringWidth9019090hO9090cFont(l90bold, jm90get9019090hI9090cArrayList(this.f90labels, l90i)))) / l90sx)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                GDDialogueBox9090u90choiceBounds9029090hIAI(this.jself, jr90d2i(((jr90d(jr90d(l90y)) / l90sy))), l90widths);
                IF jr90exc # NIL THEN RETURN END;
                this.f90layoutDirty := FALSE;
            END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90x, (l90y + jr90idiv(l90height, 8)), l90width, jr90idiv((l90height * 7), 8), l90accent);
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90x + 4), ((l90y + jr90idiv(l90height, 8)) + 4), (l90width - 8), (jr90idiv((l90height * 7), 8) - 8), 1450808);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90bold);
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(jgetf90speaker9090cGDDialogueBox90Line(l90line))) THEN
                l90plate := Math9090s90min9029090hII(jr90idiv((l90width * 4), 5), Math9090s90max9029090hII(jr90idiv(l90width, 4), (jm90stringWidth9019090hT9090cFont(l90bold, jgetf90speaker9090cGDDialogueBox90Line(l90line)) + 40)));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, (l90x + jr90idiv(l90width, 16)), l90y, l90plate, jr90idiv(l90height, 4), l90accent);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, jgetf90speaker9090cGDDialogueBox90Line(l90line), ((l90x + jr90idiv(l90width, 16)) + jr90idiv(l90plate, 2)), (l90y + jr90idiv(l90height, 8)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF l90hasPortrait THEN
                l90inset := (l90x + jr90d2i(((jr90d(jr90d(this.f90style.a[GDDialogueBox9090sget90FULL90LEFT()])) * l90sx))));
                IF jr90exc # NIL THEN RETURN END;
                l90size := (jr90d2i(((jr90d(jr90d(((l90left - this.f90style.a[GDDialogueBox9090sget90FULL90LEFT()])))) * l90sx))) - 14);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90inset, l90top, l90size, l90size, l90accent);
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90graphics, jgetf90portrait9090cGDDialogueBox90Line(l90line), (l90inset + jr90idiv(l90size, 2)), (l90top + jr90idiv(l90size, 2)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90normal);
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            LOOP
                IF ~((l90i < jm90size9009090h9090cArrayList(this.f90starts))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90start := jm90intValue9009090h9090cNumber(jm90get9019090hI9090cArrayList(this.f90starts, l90i));
                IF jr90exc # NIL THEN RETURN END;
                l90end := Math9090s90min9029090hII(jm90intValue9009090h9090cNumber(jm90get9019090hI9090cArrayList(this.f90ends, l90i)), jr90d2i(this.f90revealed));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90end <= l90start) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jm90substring9029090hII9090cString(jgetf90body9090cGDDialogueBox90Line(l90line), l90start, l90end), (l90x + jr90d2i(((jr90d(jr90d(l90left)) * l90sx)))), ((l90top + (l90i * jm90getHeight9009090h9090cFont(l90normal))) + jr90idiv(jm90getHeight9009090h9090cFont(l90normal), 2)), 16777215);
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                l90i := l90i + 1;
            END;
            IF GDDialogueBox9090u90waiting9009090h(this.jself) THEN
                jm90setFont9019090hO9090cGraphics(l90graphics, l90bold);
                IF jr90exc # NIL THEN RETURN END;
                l90i := 0;
                WHILE (l90i < jm90size9009090h9090cArrayList(this.f90ids)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90start := (2 + (4 * l90i));
                    IF jr90exc # NIL THEN RETURN END;
                    l90bx := (l90x + jr90d2i(((jr90d(jr90d(this.f90bounds.a[l90start])) * l90sx))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90by := (l90y + jr90d2i(((jr90d(jr90d(this.f90bounds.a[(l90start + 1)])) * l90sy))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90w := jr90d2i(((jr90d(jr90d(this.f90bounds.a[(l90start + 2)])) * l90sx)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90h := jr90d2i(((jr90d(jr90d(this.f90bounds.a[(l90start + 3)])) * l90sy)));
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90box9069090hOIIIII(l90graphics, l90bx, l90by, l90w, l90h, jif90N105362());
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90center9049090hOOII(l90graphics, jm90get9019090hI9090cArrayList(this.f90labels, l90i), (l90bx + jr90idiv(l90w, 2)), (l90by + jr90idiv(l90h, 2)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (~GDDialogueBox9090u90typing9009090h(this.jself)) THEN
                GDSettingsDialog9090s90text9059090hOTIII(l90graphics, jr90str(">"), ((l90x + l90width) - 46), ((l90y + l90height) - 34), 16768132);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N102322;
BEGIN
        IF ((((~this.f90open) OR jm90isEmpty9009090h9090cArrayList(this.f90lines)) OR (l90width <= 0)) OR (l90height <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90line := jm90get9019090hI9090cArrayList(this.f90lines, this.f90current);
        IF jr90exc # NIL THEN RETURN END;
        l90previous := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90sx := (jr90d(l90width) / jr90d(jr90d(this.f90style.a[GDDialogueBox9090sget90WIDTH()])));
        IF jr90exc # NIL THEN RETURN END;
        l90sy := (jr90d(l90height) / jr90d(jr90d(this.f90style.a[GDDialogueBox9090sget90HEIGHT()])));
        IF jr90exc # NIL THEN RETURN END;
        l90hasPortrait := ((this.f90portrait & (~jm90isEmpty9009090h9090cString(jgetf90portrait9090cGDDialogueBox90Line(l90line)))) & (this.f90style.a[GDDialogueBox9090sget90FULL90LEFT()] < this.f90style.a[GDDialogueBox9090sget90BODY90LEFT()]));
        IF jr90exc # NIL THEN RETURN END;
        l90left := jif90N1018993();
        IF jr90exc # NIL THEN RETURN END;
        l90textWidth := Math9090s90max9029090hII(1, jr90d2i(((jr90d(jr90d((((this.f90style.a[GDDialogueBox9090sget90BODY90WIDTH()] + this.f90style.a[GDDialogueBox9090sget90BODY90LEFT()]) - l90left)))) * l90sx))));
        IF jr90exc # NIL THEN RETURN END;
        l90top := (l90y + jr90d2i(((jr90d(jr90d(this.f90style.a[GDDialogueBox9090sget90BODY90TOP()])) * l90sy))));
        IF jr90exc # NIL THEN RETURN END;
        l90accent := jif90N102258();
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N102322 := FALSE; jtcont90N102322 := FALSE; jres90N102322 := NIL;
        jtry90N102322(); jres90N102322 := jr90takeExc();
        IF jres90N102322 # NIL THEN
            jexc90N102322 := jr90excObj(jres90N102322);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90graphics, l90previous);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N102322);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90previous);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90color);
            IF jr90exc # NIL THEN RETURN END;
END m90paint9059090pOIIII90rV;

(*jclass GDDialogueBox_Line extends Object*)
(*jouter GDDialogueBox_Line GDDialogueBox static*)
TYPE
  GDDialogueBox90Line* = POINTER TO GDDialogueBox90LineDesc;
  GDDialogueBox90LineDesc* = RECORD (ObjectDesc)
    f90speaker*: Object;
    f90body*: Object;
    f90portrait*: Object;
  END;
VAR
  GDDialogueBox90Line9090sinit: BOOLEAN;
PROCEDURE GDDialogueBox90Line9090clinit*();
BEGIN
    IF GDDialogueBox90Line9090sinit THEN RETURN END;
    GDDialogueBox90Line9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDDialogueBox90Line9090clinit;
PROCEDURE GDDialogueBox90Line9090initFields*(this: GDDialogueBox90Line);
BEGIN
END GDDialogueBox90Line9090initFields;
PROCEDURE GDDialogueBox90Line9090init9039090pTTT*(this: GDDialogueBox90Line; l90speaker: Object; l90body: Object; l90portrait90j1: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueBox90Line9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90speaker := l90speaker;
            this.f90body := l90body;
            this.f90portrait := l90portrait90j1;
END GDDialogueBox90Line9090init9039090pTTT;
PROCEDURE GDDialogueBox90Line9090new9039090pTTT*(l90speaker: Object; l90body: Object; l90portrait90j1: Object): Object;
  VAR this: GDDialogueBox90Line;
BEGIN
    GDDialogueBox90Line9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDialogueBox90Line9090init9039090pTTT(this, l90speaker, l90body, l90portrait90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDialogueBox90Line9090new9039090pTTT;

