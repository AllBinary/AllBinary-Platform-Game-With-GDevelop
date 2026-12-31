(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDCharacterSelector extends Object*)
TYPE
  GDCharacterSelector* = POINTER TO GDCharacterSelectorDesc;
  GDCharacterSelectorDesc* = RECORD (ObjectDesc)
    f90cards*: Object;
    f90labels*: JObjArray;
    f90bounds*: JIntArray;
    f90animations*: JObjArray;
    f90focused*: INTEGER;
    f90selected*: Object;
    f90lockedChoice*: Object;
    f90selectedFrame*: LONGINT;
    f90lockedFrame*: LONGINT;
    f90inputFrame*: LONGINT;
  END;
VAR
  GDCharacterSelector9090sinit: BOOLEAN;
  GDCharacterSelector9090sv90EMPTY*: Object;
PROCEDURE GDCharacterSelector9090sget90EMPTY*(): Object; BEGIN GDCharacterSelector9090clinit(); RETURN GDCharacterSelector9090sv90EMPTY END GDCharacterSelector9090sget90EMPTY;
PROCEDURE GDCharacterSelector9090sset90EMPTY*(v: Object): Object; BEGIN GDCharacterSelector9090clinit(); GDCharacterSelector9090sv90EMPTY := v; RETURN v END GDCharacterSelector9090sset90EMPTY;
PROCEDURE GDCharacterSelector9090clinit*();
BEGIN
    IF GDCharacterSelector9090sinit THEN RETURN END;
    GDCharacterSelector9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDCharacterSelector9090sv90EMPTY := GDCharacterSelector9090new9039090hATAIAT2(jr90newObjArray(0), jr90newIntArray(0), jr90newObjArray(0));
    IF jr90exc # NIL THEN RETURN END;
END GDCharacterSelector9090clinit;
PROCEDURE GDCharacterSelector9090initFields*(this: GDCharacterSelector);
BEGIN
    this.f90cards := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90selected := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90lockedChoice := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90selectedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lockedFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90inputFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDCharacterSelector9090initFields;
PROCEDURE GDCharacterSelector9090init9039090pATAIAT2*(this: GDCharacterSelector; l90labels: JObjArray; l90bounds: JIntArray; l90animations: JObjArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDCharacterSelector9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90labels := l90labels;
        this.f90bounds := l90bounds;
        this.f90animations := l90animations;
END GDCharacterSelector9090init9039090pATAIAT2;
PROCEDURE GDCharacterSelector9090new9039090pATAIAT2*(l90labels: JObjArray; l90bounds: JIntArray; l90animations: JObjArray): Object;
  VAR this: GDCharacterSelector;
BEGIN
    GDCharacterSelector9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCharacterSelector9090init9039090pATAIAT2(this, l90labels, l90bounds, l90animations);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCharacterSelector9090new9039090pATAIAT2;
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90cards);
        IF jr90exc # NIL THEN RETURN END;
        this.f90focused := 0;
        this.f90selected := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90lockedChoice := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90selectedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90lockedFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90inputFrame := (-1);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;
(*jparams GDCharacterSelector__m_find_1__pT_rI String*)
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90find9019090pT90rI*(l90id: Object): INTEGER;
  VAR
    l90index: INTEGER;
BEGIN
        l90index := 0;
        WHILE (l90index < jm90size9009090h9090cArrayList(this.f90cards)) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            IF jm90equals9019090hT9090cString(l90id, jgetf90id9090cGDCharacterSelector90Card(jm90get9019090hI9090cArrayList(this.f90cards, l90index))) THEN
                RETURN l90index;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (-1);
    RETURN 0;
END m90find9019090pT90rI;
(*jparams GDCharacterSelector__m_add_2__pOO_rV GDInstructionState,GDCharacterSelector_Card*)
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90add9029090pOO90rV*(l90state: Object; l90card: Object);
  VAR
    l90i: INTEGER;
    l90frames: JObjArray;
    l90index: INTEGER;
    jfi90N995202: INTEGER;
    jfit90N995202: JObjArray;
BEGIN
        jfit90N995202 := this.f90animations;
        jfi90N995202 := 0;
        LOOP
            IF jfi90N995202 >= jfit90N995202.jlen THEN EXIT END;
            l90frames := jr90toObjArray(jfit90N995202.a[jfi90N995202]); jfi90N995202 := jfi90N995202 + 1;
            IF jr90exc # NIL THEN RETURN END;
            IF ((jr90alen(l90frames) > 1) & jm90equals9019090hT9090cString(l90frames.a[0], jgetf90animation9090cGDCharacterSelector90Card(l90card))) THEN
                jr90setget(jgetf90images9090cGDCharacterSelector90Card(l90card), jr90newObjArray((jr90alen(l90frames) - 1)));
                IF jr90exc # NIL THEN RETURN END;
                l90i := 1;
                WHILE (l90i < jr90alen(l90frames)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    jr90asetObjArray(jgetf90images9090cGDCharacterSelector90Card(l90card), (l90i - 1), jr90elemObjArray(jm90worldImage9019090hT9090cGDInstructionState(l90state, l90frames.a[l90i]), 0));
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90index := GDCharacterSelector9090u90find9019090hT(this.jself, jgetf90id9090cGDCharacterSelector90Card(l90card));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90index < 0) THEN
            jm90add9019090hO9090cArrayList(this.f90cards, l90card);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90set9029090hIO9090cArrayList(this.f90cards, l90index, l90card);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90add9029090pOO90rV;
(*jparams GDCharacterSelector__m_confirm_2__pOJ_rV GDCharacterSelector_Card,_*)
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90confirm9029090pOJ90rV*(l90card: Object; l90frame: LONGINT);
BEGIN
        IF jgetf90locked9090cGDCharacterSelector90Card(l90card) THEN
            this.f90lockedChoice := jgetf90id9090cGDCharacterSelector90Card(l90card);
            IF jr90exc # NIL THEN RETURN END;
            this.f90lockedFrame := l90frame;
        ELSE
            this.f90selected := jgetf90id9090cGDCharacterSelector90Card(l90card);
            IF jr90exc # NIL THEN RETURN END;
            this.f90selectedFrame := l90frame;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90confirm9029090pOJ90rV;
(*jparams GDCharacterSelector__m_input_2__pOO_rV GDInstructionState,GDGameLayer*)
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90input9029090pOO90rV*(l90state: Object; l90layer: Object);
  VAR
    l90frame: LONGINT;
    l90hit: INTEGER;
BEGIN
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(l90state);
        IF jr90exc # NIL THEN RETURN END;
        IF (((this.f90inputFrame = l90frame) OR jm90isEmpty9009090h9090cArrayList(this.f90cards)) OR (~jm90isVisible9009090h9090cGDGameLayer(l90layer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90inputFrame := l90frame;
        l90hit := jm90titleHit9029090hOAI9090cGDInstructionState(l90state, l90layer, this.f90bounds);
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90hit = 0) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Left"))) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("a"))) THEN
            this.f90focused := jr90irem((((this.f90focused + jm90size9009090h9090cArrayList(this.f90cards)) - 1)), jm90size9009090h9090cArrayList(this.f90cards));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (((l90hit = 1) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Right"))) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("d"))) THEN
            this.f90focused := jr90irem(((this.f90focused + 1)), jm90size9009090h9090cArrayList(this.f90cards));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((l90hit = 2) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Return"))) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("Space"))) OR jm90justPressed9019090hT9090cGDInstructionState(l90state, jr90str("NumpadReturn"))) THEN
            GDCharacterSelector9090u90confirm9029090hOJ(this.jself, jm90get9019090hI9090cArrayList(this.f90cards, this.f90focused), l90frame);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90input9029090pOO90rV;
(*jparams GDCharacterSelector__m_process_3__pOOT_rZ GDInstruction,GDGameLayer,String*)
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90process9039090pOOT90rZ*(l90data: Object; l90layer: Object; l90operation: Object): BOOLEAN;
  VAR
    l90frame: LONGINT;
    l90id: Object;
    l90index: INTEGER;
    l90card: Object;
    l90i: INTEGER;
    jsw90N997577: Object;
    jswcont90N997577: BOOLEAN;
  PROCEDURE jif90N997045(): BOOLEAN;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("WasItemSelected"), l90operation) THEN RETURN (this.f90selectedFrame = l90frame) ELSE RETURN (this.f90lockedFrame = l90frame) END;
  END jif90N997045;
BEGIN
        l90frame := jm90frameIndex9009090h9090cGDInstructionState(jgetf90state9090cGDInstruction(l90data));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (jm90equals9019090hT9090cString(jr90str("WasItemSelected"), l90operation) OR jm90equals9019090hT9090cString(jr90str("WasLockedItemChosen"), l90operation)) THEN
            GDCharacterSelector9090u90input9029090hOO(this.jself, jgetf90state9090cGDInstruction(l90data), l90layer);
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN jif90N997045();
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90id := jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF jm90equals9019090hT9090cString(jr90str("AddItem"), l90operation) THEN
            GDCharacterSelector9090u90add9029090hOO(this.jself, jgetf90state9090cGDInstruction(l90data), GDCharacterSelector90Card9090new9049090hTTTT(l90id, jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 2)), jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 3)), jm90text9019090hT9090cGDInstruction(l90data, jm90p9019090hI9090cGDInstruction(l90data, 4))));
            IF jr90exc # NIL THEN RETURN FALSE END;
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := GDCharacterSelector9090u90find9019090hT(this.jself, l90id);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90index < 0) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90card := jm90get9019090hI9090cArrayList(this.f90cards, l90index);
        IF jr90exc # NIL THEN RETURN FALSE END;
        jswcont90N997577 := FALSE;
        jsw90N997577 := l90operation;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N997577 = jr90str("SetItemStats")) THEN
                l90i := 0;
                WHILE (l90i < jr90alen(jgetf90stats9090cGDCharacterSelector90Card(l90card))) DO
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jr90asetIntArray(jgetf90stats9090cGDCharacterSelector90Card(l90card), l90i, Math9090s90max9029090hII(0, Math9090s90min9029090hII(100, jr90l2i(Math9090s90round9019090hD(jm90n9019090hI9090cGDInstruction(l90data, (l90i + 2)))))));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N997577 = jr90str("LockItem")) THEN
                jr90setget(jgetf90locked9090cGDCharacterSelector90Card(l90card), (jm90equalsIgnoreCase9019090hT9090cString(jr90str("yes"), jm90p9019090hI9090cGDInstruction(l90data, 2)) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), jm90p9019090hI9090cGDInstruction(l90data, 2))));
                IF jr90exc # NIL THEN RETURN FALSE END;
                jr90setget(jgetf90price9090cGDCharacterSelector90Card(l90card), jr90d2i(jm90n9019090hI9090cGDInstruction(l90data, 3)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N997577 = jr90str("SelectItem")) THEN
                this.f90selected := l90id;
                this.f90focused := l90index;
                EXIT;
            ELSIF (jsw90N997577 = jr90str("FocusItem")) THEN
                this.f90focused := l90index;
                EXIT;
            ELSIF (jsw90N997577 = jr90str("ChooseItem")) THEN
                GDCharacterSelector9090u90confirm9029090hOJ(this.jself, l90card, l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N997577 = jr90str("IsItemLocked")) THEN
                RETURN jgetf90locked9090cGDCharacterSelector90Card(l90card);
            ELSE
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90process9039090pOOT90rZ;
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90selected9009090p90rT*(): Object;
BEGIN
        RETURN this.f90selected;
    RETURN NIL;
END m90selected9009090p90rT;
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90lockedChoice9009090p90rT*(): Object;
BEGIN
        RETURN this.f90lockedChoice;
    RETURN NIL;
END m90lockedChoice9009090p90rT;
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90focused9009090p90rT*(): Object;
  PROCEDURE jif90N998448(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cArrayList(this.f90cards) THEN RETURN jr90str("") ELSE RETURN jgetf90id9090cGDCharacterSelector90Card(jm90get9019090hI9090cArrayList(this.f90cards, this.f90focused)) END;
  END jif90N998448;
BEGIN
        RETURN jif90N998448();
    RETURN NIL;
END m90focused9009090p90rT;
(*jparams GDCharacterSelector__s_button_6__pOAIIIIT Graphics,_,_,_,_,String*)
PROCEDURE GDCharacterSelector9090s90button9069090pOAIIIIT*(l90g: Object; l90bounds: JIntArray; l90index: INTEGER; l90x: INTEGER; l90y: INTEGER; l90label: Object);
  VAR
    l90start: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
BEGIN
    GDCharacterSelector9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90start := (2 + (l90index * 4));
        IF jr90exc # NIL THEN RETURN END;
        l90left := (l90x + l90bounds.a[l90start]);
        IF jr90exc # NIL THEN RETURN END;
        l90top := (l90y + l90bounds.a[(l90start + 1)]);
        IF jr90exc # NIL THEN RETURN END;
        l90width := l90bounds.a[(l90start + 2)];
        IF jr90exc # NIL THEN RETURN END;
        l90height := l90bounds.a[(l90start + 3)];
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90left, l90top, l90width, l90height, 3762080);
        IF jr90exc # NIL THEN RETURN END;
        GDSettingsDialog9090s90center9049090hOTII(l90g, l90label, (l90left + jr90idiv(l90width, 2)), (l90top + jr90idiv(l90height, 2)));
        IF jr90exc # NIL THEN RETURN END;
END GDCharacterSelector9090s90button9069090pOAIIIIT;
(*jparams GDCharacterSelector__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDCharacterSelectorDesc) m90paint9039090pOII90rV*(l90g: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90original: Object;
    l90color: INTEGER;
    l90center: INTEGER;
    l90card: Object;
    l90mid: INTEGER;
    l90top: INTEGER;
    l90width: INTEGER;
    l90height: INTEGER;
    l90image: Object;
    l90size: INTEGER;
    l90imageWidth: INTEGER;
    l90imageHeight: INTEGER;
    l90largest: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    l90row: INTEGER;
    l90start: INTEGER;
    l90i: INTEGER;
    l90delta: INTEGER;
    jres90N99993099: Object;
    jexc90N99993099: Object;
    jtbrk90N99993099: BOOLEAN;
    jtcont90N99993099: BOOLEAN;
  PROCEDURE ^ jif90N100056(): INTEGER;
  PROCEDURE ^ jif90N100115(): INTEGER;
  PROCEDURE ^ jif90N100274(): INTEGER;
  PROCEDURE ^ jif90N100578(): INTEGER;
  PROCEDURE ^ jif90N102063(): Object;
  PROCEDURE ^ jif90N102531(): Object;
  PROCEDURE ^ jtry90N99993099();
  PROCEDURE jif90N100056(): INTEGER;
  BEGIN
    IF (l90delta = 0) THEN RETURN 268 ELSE RETURN 190 END;
  END jif90N100056;
  PROCEDURE jif90N100115(): INTEGER;
  BEGIN
    IF (l90delta = 0) THEN RETURN 362 ELSE RETURN 304 END;
  END jif90N100115;
  PROCEDURE jif90N100274(): INTEGER;
  BEGIN
    IF (l90delta = 0) THEN RETURN 15319140 ELSE RETURN 3426409 END;
  END jif90N100274;
  PROCEDURE jif90N100578(): INTEGER;
  BEGIN
    IF (l90delta = 0) THEN RETURN 128 ELSE RETURN 92 END;
  END jif90N100578;
  PROCEDURE jif90N102063(): Object;
  BEGIN
    IF jgetf90locked9090cGDCharacterSelector90Card(l90card) THEN RETURN jr90concat(jr90concat(this.f90labels.a[6], jr90str(" ")), jr90strI(jgetf90price9090cGDCharacterSelector90Card(l90card))) ELSE RETURN this.f90labels.a[5] END;
  END jif90N102063;
  PROCEDURE jif90N102531(): Object;
  BEGIN
    IF jgetf90locked9090cGDCharacterSelector90Card(jm90get9019090hI9090cArrayList(this.f90cards, this.f90focused)) THEN RETURN this.f90labels.a[6] ELSE RETURN this.f90labels.a[4] END;
  END jif90N102531;
  PROCEDURE jtry90N99993099();
  BEGIN
            l90center := (l90x + jr90idiv(this.f90bounds.a[0], 2));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90x, l90y, this.f90bounds.a[0], this.f90bounds.a[1], 1320510);
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 32));
            IF jr90exc # NIL THEN RETURN END;
            GDSettingsDialog9090s90center9049090hOTII(l90g, this.f90labels.a[0], l90center, (l90y + 66));
            IF jr90exc # NIL THEN RETURN END;
            l90delta := (-1);
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                IF ~((l90delta <= 1)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                IF (Math9090s90abs9019090hI(l90delta) >= jm90size9009090h9090cArrayList(this.f90cards)) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90card := jm90get9019090hU9090cArrayList(this.f90cards, Math9090s90floorMod9029090hII((this.f90focused + l90delta), jm90size9009090h9090cArrayList(this.f90cards)));
                IF jr90exc # NIL THEN RETURN END;
                l90mid := (l90center + (l90delta * 258));
                IF jr90exc # NIL THEN RETURN END;
                l90top := ((l90y + 128) + (28 * Math9090s90abs9019090hI(l90delta)));
                IF jr90exc # NIL THEN RETURN END;
                l90width := jif90N100056();
                IF jr90exc # NIL THEN RETURN END;
                l90height := jif90N100115();
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90g, ((l90mid - jr90idiv(l90width, 2)) - 3), (l90top - 3), (l90width + 6), (l90height + 6), jif90N100274());
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90box9069090hOIIIII(l90g, (l90mid - jr90idiv(l90width, 2)), l90top, l90width, l90height, 2242903);
                IF jr90exc # NIL THEN RETURN END;
                IF (jr90alen(jgetf90images9090cGDCharacterSelector90Card(l90card)) > 0) THEN
                    l90image := jr90elemObjArray(jgetf90images9090cGDCharacterSelector90Card(l90card), jr90l2i((jr90lrem((jr90ldiv(System9090s90currentTimeMillis9009090h(), 120)), jr90alen(jgetf90images9090cGDCharacterSelector90Card(l90card))))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90size := jif90N100578();
                    IF jr90exc # NIL THEN RETURN END;
                    l90imageWidth := jm90getWidth9009090h9090cImage(jm90getSource9009090h9090cGDWorldImage(l90image));
                    IF jr90exc # NIL THEN RETURN END;
                    l90imageHeight := jm90getHeight9009090h9090cImage(jm90getSource9009090h9090cGDWorldImage(l90image));
                    IF jr90exc # NIL THEN RETURN END;
                    l90largest := Math9090s90max9029090hII(1, Math9090s90max9029090hII(l90imageWidth, l90imageHeight));
                    IF jr90exc # NIL THEN RETURN END;
                    l90w := jr90idiv((l90imageWidth * l90size), l90largest);
                    IF jr90exc # NIL THEN RETURN END;
                    l90h := jr90idiv((l90imageHeight * l90size), l90largest);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90draw9069090hOIIIII9090cGDWorldImage(l90image, l90g, (l90mid - jr90idiv(l90w, 2)), ((l90top + 20) + jr90idiv(((l90size - l90h)), 2)), 0, l90w, l90h);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 21));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90g, jgetf90name9090cGDCharacterSelector90Card(l90card), l90mid, ((l90top + l90height) - 176));
                IF jr90exc # NIL THEN RETURN END;
                jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90PLAIN(), 15));
                IF jr90exc # NIL THEN RETURN END;
                GDSettingsDialog9090s90center9049090hOTII(l90g, jgetf90description9090cGDCharacterSelector90Card(l90card), l90mid, ((l90top + l90height) - 148));
                IF jr90exc # NIL THEN RETURN END;
                l90i := 0;
            WHILE (l90i < jr90alen(jgetf90stats9090cGDCharacterSelector90Card(l90card))) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90row := (((l90top + l90height) - 112) + (27 * l90i));
                    IF jr90exc # NIL THEN RETURN END;
                    l90start := ((l90mid - jr90idiv(l90width, 2)) + 82);
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90center9049090hOTII(l90g, this.f90labels.a[(l90i + 1)], ((l90mid - jr90idiv(l90width, 2)) + 44), l90row);
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90start, (l90row - 5), (l90width - 100), 10, 1320510);
                    IF jr90exc # NIL THEN RETURN END;
                    GDSettingsDialog9090s90box9069090hOIIIII(l90g, l90start, (l90row - 5), jr90idiv((((l90width - 100)) * jr90elemIntArray(jgetf90stats9090cGDCharacterSelector90Card(l90card), l90i)), 100), 10, 5297852);
                    IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90locked9090cGDCharacterSelector90Card(l90card) OR jm90equals9019090hT9090cString(this.f90selected, jgetf90id9090cGDCharacterSelector90Card(l90card))) THEN
                    GDSettingsDialog9090s90center9049090hOTII(l90g, jif90N102063(), l90mid, ((l90top + l90height) - 24));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                l90delta := l90delta + 1;
            END;
            jm90setFont9019090hO9090cGraphics(l90g, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), 23));
            IF jr90exc # NIL THEN RETURN END;
            GDCharacterSelector9090s90button9069090hOAIIIIT(l90g, this.f90bounds, 0, l90x, l90y, jr90str("<"));
            IF jr90exc # NIL THEN RETURN END;
            GDCharacterSelector9090s90button9069090hOAIIIIT(l90g, this.f90bounds, 1, l90x, l90y, jr90str(">"));
            IF jr90exc # NIL THEN RETURN END;
            GDCharacterSelector9090s90button9069090hOAIIIIO(l90g, this.f90bounds, 2, l90x, l90y, jif90N102531());
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N99993099;
BEGIN
        IF jm90isEmpty9009090h9090cArrayList(this.f90cards) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90original := jm90getFont9009090h9090cGraphics(l90g);
        IF jr90exc # NIL THEN RETURN END;
        l90color := jm90getColor9009090h9090cGraphics(l90g);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N99993099 := FALSE; jtcont90N99993099 := FALSE; jres90N99993099 := NIL;
        jtry90N99993099(); jres90N99993099 := jr90takeExc();
        IF jres90N99993099 # NIL THEN
            jexc90N99993099 := jr90excObj(jres90N99993099);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90g, l90original);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90g, l90color);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N99993099);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90g, l90original);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90g, l90color);
            IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

(*jclass GDCharacterSelector_Card extends Object*)
(*jouter GDCharacterSelector_Card GDCharacterSelector static*)
TYPE
  GDCharacterSelector90Card* = POINTER TO GDCharacterSelector90CardDesc;
  GDCharacterSelector90CardDesc* = RECORD (ObjectDesc)
    f90id*: Object;
    f90name*: Object;
    f90description*: Object;
    f90animation*: Object;
    f90stats*: JIntArray;
    f90images*: JObjArray;
    f90locked*: BOOLEAN;
    f90price*: INTEGER;
  END;
VAR
  GDCharacterSelector90Card9090sinit: BOOLEAN;
PROCEDURE GDCharacterSelector90Card9090clinit*();
BEGIN
    IF GDCharacterSelector90Card9090sinit THEN RETURN END;
    GDCharacterSelector90Card9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCharacterSelector90Card9090clinit;
PROCEDURE GDCharacterSelector90Card9090initFields*(this: GDCharacterSelector90Card);
BEGIN
    this.f90stats := jr90newIntArray(3);
    IF jr90exc # NIL THEN RETURN END;
    this.f90images := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDCharacterSelector90Card9090initFields;
PROCEDURE GDCharacterSelector90Card9090init9049090pTTTT*(this: GDCharacterSelector90Card; l90id: Object; l90name: Object; l90description: Object; l90animation: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDCharacterSelector90Card9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90id := l90id;
            this.f90name := l90name;
            this.f90description := l90description;
            this.f90animation := l90animation;
END GDCharacterSelector90Card9090init9049090pTTTT;
PROCEDURE GDCharacterSelector90Card9090new9049090pTTTT*(l90id: Object; l90name: Object; l90description: Object; l90animation: Object): Object;
  VAR this: GDCharacterSelector90Card;
BEGIN
    GDCharacterSelector90Card9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCharacterSelector90Card9090init9049090pTTTT(this, l90id, l90name, l90description, l90animation);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCharacterSelector90Card9090new9049090pTTTT;

