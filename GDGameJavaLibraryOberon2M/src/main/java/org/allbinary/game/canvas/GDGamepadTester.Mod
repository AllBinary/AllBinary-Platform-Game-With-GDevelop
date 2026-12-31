(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGamepadTester extends Object*)
TYPE
  GDGamepadTester* = POINTER TO GDGamepadTesterDesc;
  GDGamepadTesterDesc* = RECORD (ObjectDesc)
    f90state*: Object;
    f90controls*: Object;
    f90sceneWidth*: INTEGER;
    f90sceneHeight*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90player*: INTEGER;
  END;
VAR
  GDGamepadTester9090sinit: BOOLEAN;
  GDGamepadTester9090sv90NONE*: JObjArray;
  GDGamepadTester9090sv90CELL*: INTEGER;
  GDGamepadTester9090sv90MARKER*: INTEGER;
  GDGamepadTester9090sv90TRAVEL*: INTEGER;
  GDGamepadTester9090sv90WHITE*: INTEGER;
PROCEDURE GDGamepadTester9090sget90NONE*(): JObjArray; BEGIN GDGamepadTester9090clinit(); RETURN GDGamepadTester9090sv90NONE END GDGamepadTester9090sget90NONE;
PROCEDURE GDGamepadTester9090sset90NONE*(v: JObjArray): JObjArray; BEGIN GDGamepadTester9090clinit(); GDGamepadTester9090sv90NONE := v; RETURN v END GDGamepadTester9090sset90NONE;
PROCEDURE GDGamepadTester9090sget90CELL*(): INTEGER; BEGIN GDGamepadTester9090clinit(); RETURN GDGamepadTester9090sv90CELL END GDGamepadTester9090sget90CELL;
PROCEDURE GDGamepadTester9090sset90CELL*(v: INTEGER): INTEGER; BEGIN GDGamepadTester9090clinit(); GDGamepadTester9090sv90CELL := v; RETURN v END GDGamepadTester9090sset90CELL;
PROCEDURE GDGamepadTester9090sget90MARKER*(): INTEGER; BEGIN GDGamepadTester9090clinit(); RETURN GDGamepadTester9090sv90MARKER END GDGamepadTester9090sget90MARKER;
PROCEDURE GDGamepadTester9090sset90MARKER*(v: INTEGER): INTEGER; BEGIN GDGamepadTester9090clinit(); GDGamepadTester9090sv90MARKER := v; RETURN v END GDGamepadTester9090sset90MARKER;
PROCEDURE GDGamepadTester9090sget90TRAVEL*(): INTEGER; BEGIN GDGamepadTester9090clinit(); RETURN GDGamepadTester9090sv90TRAVEL END GDGamepadTester9090sget90TRAVEL;
PROCEDURE GDGamepadTester9090sset90TRAVEL*(v: INTEGER): INTEGER; BEGIN GDGamepadTester9090clinit(); GDGamepadTester9090sv90TRAVEL := v; RETURN v END GDGamepadTester9090sset90TRAVEL;
PROCEDURE GDGamepadTester9090sget90WHITE*(): INTEGER; BEGIN GDGamepadTester9090clinit(); RETURN GDGamepadTester9090sv90WHITE END GDGamepadTester9090sget90WHITE;
PROCEDURE GDGamepadTester9090sset90WHITE*(v: INTEGER): INTEGER; BEGIN GDGamepadTester9090clinit(); GDGamepadTester9090sv90WHITE := v; RETURN v END GDGamepadTester9090sset90WHITE;
PROCEDURE GDGamepadTester9090clinit*();
BEGIN
    IF GDGamepadTester9090sinit THEN RETURN END;
    GDGamepadTester9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGamepadTester9090sv90NONE := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    GDGamepadTester9090sv90CELL := 100;
    GDGamepadTester9090sv90MARKER := 16;
    GDGamepadTester9090sv90TRAVEL := 34;
    GDGamepadTester9090sv90WHITE := 16777215;
END GDGamepadTester9090clinit;
PROCEDURE GDGamepadTester9090initFields*(this: GDGamepadTester);
BEGIN
    this.f90controls := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGamepadTester9090initFields;
PROCEDURE GDGamepadTester9090init9079090pOIAT2IIII*(this: GDGamepadTester; l90state: Object; l90player: INTEGER; l90specs: JObjArray; l90width: INTEGER; l90height: INTEGER; l90sceneWidth: INTEGER; l90sceneHeight: INTEGER);
  VAR
    l90spec: JObjArray;
    jfi90N9999825: INTEGER;
    jfit90N9999825: JObjArray;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGamepadTester9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90state := l90state;
        this.f90player := l90player;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90sceneWidth := l90sceneWidth;
        this.f90sceneHeight := l90sceneHeight;
        jfit90N9999825 := l90specs;
        jfi90N9999825 := 0;
        LOOP
            IF jfi90N9999825 >= jfit90N9999825.jlen THEN EXIT END;
            l90spec := jr90toObjArray(jfit90N9999825.a[jfi90N9999825]); jfi90N9999825 := jfi90N9999825 + 1;
            IF jr90exc # NIL THEN RETURN END;
            IF ((jr90alen(l90spec) = 5) & (~jm90isEmpty9009090h9090cString(l90spec.a[2]))) THEN
                jm90add9019090hO9090cArrayList(this.f90controls, GDGamepadTester90Control9090new9029090hOAT(l90state, l90spec));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GDGamepadTester9090init9079090pOIAT2IIII;
PROCEDURE GDGamepadTester9090new9079090pOIAT2IIII*(l90state: Object; l90player: INTEGER; l90specs: JObjArray; l90width: INTEGER; l90height: INTEGER; l90sceneWidth: INTEGER; l90sceneHeight: INTEGER): Object;
  VAR this: GDGamepadTester;
BEGIN
    GDGamepadTester9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGamepadTester9090init9079090pOIAT2IIII(this, l90state, l90player, l90specs, l90width, l90height, l90sceneWidth, l90sceneHeight);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamepadTester9090new9079090pOIAT2IIII;
PROCEDURE (VAR this: GDGamepadTesterDesc) m90connected9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (~jm90isEmpty9009090h9090cString(jm90gamepadType9019090hI9090cGDInstructionState(this.f90state, this.f90player)));
    RETURN FALSE;
END m90connected9009090p90rZ;
PROCEDURE (VAR this: GDGamepadTesterDesc) m90direction9009090p90rT*(): Object;
BEGIN
        IF jm90buttonHeld9029090hIT9090cGDInstructionState(this.f90state, this.f90player, jr90str("Right")) THEN
            RETURN jr90str("Right");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90buttonHeld9029090hIT9090cGDInstructionState(this.f90state, this.f90player, jr90str("Left")) THEN
            RETURN jr90str("Left");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90buttonHeld9029090hIT9090cGDInstructionState(this.f90state, this.f90player, jr90str("Down")) THEN
            RETURN jr90str("Down");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90buttonHeld9029090hIT9090cGDInstructionState(this.f90state, this.f90player, jr90str("Up")) THEN
            RETURN jr90str("Up");
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jr90str("Default");
    RETURN NIL;
END m90direction9009090p90rT;
PROCEDURE (VAR this: GDGamepadTesterDesc) m90offset9029090pZZ90rI*(l90right: BOOLEAN; l90vertical: BOOLEAN): INTEGER;
  PROCEDURE ^ jif90N100588(): Object;
  PROCEDURE ^ jif90N100608(): Object;
  PROCEDURE jif90N100588(): Object;
  BEGIN
    IF l90right THEN RETURN jr90str("Right") ELSE RETURN jr90str("Left") END;
  END jif90N100588;
  PROCEDURE jif90N100608(): Object;
  BEGIN
    IF l90vertical THEN RETURN jr90str("Vertical") ELSE RETURN jr90str("Horizontal") END;
  END jif90N100608;
BEGIN
        RETURN Math9090s90round9019090hF((jr90d2f(jr90d(jr90d2f(GDGamepadTester9090sget90TRAVEL()))) * jm90axisValue9039090hITT9090cGDInstructionState(this.f90state, this.f90player, jif90N100588(), jif90N100608())));
    RETURN 0;
END m90offset9029090pZZ90rI;
(*jparams GDGamepadTester__m_draw_7__pOOIIDIT_rV Graphics,GDGamepadTester_Control,_,_,_,_,String*)
PROCEDURE (VAR this: GDGamepadTesterDesc) m90draw9079090pOOIIDIT90rV*(l90graphics: Object; l90control: Object; l90left: INTEGER; l90top: INTEGER; l90scale: LONGREAL; l90alpha: INTEGER; l90direction: Object);
  VAR
    l90down: BOOLEAN;
    l90x: INTEGER;
    l90y: INTEGER;
    l90w: INTEGER;
    l90h: INTEGER;
    l90right: BOOLEAN;
    l90screenX: INTEGER;
    l90screenY: INTEGER;
    l90screenW: INTEGER;
    l90screenH: INTEGER;
BEGIN
        IF (jm90equals9019090hT9090cString(jr90str("Dpad"), jgetf90name9090cGDGamepadTester90Control(l90control)) & (~jm90equals9019090hT9090cString(l90direction, jgetf90frame9090cGDGamepadTester90Control(l90control)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90down := jm90buttonHeld9029090hIT9090cGDInstructionState(this.f90state, this.f90player, jgetf90button9090cGDGamepadTester90Control(l90control));
        IF jr90exc # NIL THEN RETURN END;
        l90x := jgetf90x9090cGDGamepadTester90Control(l90control);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jgetf90y9090cGDGamepadTester90Control(l90control);
        IF jr90exc # NIL THEN RETURN END;
        l90w := GDGamepadTester9090sget90CELL();
        IF jr90exc # NIL THEN RETURN END;
        l90h := GDGamepadTester9090sget90CELL();
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hT9090cString(jr90str("Cursor"), jgetf90frame9090cGDGamepadTester90Control(l90control)) THEN
            l90right := jm90equals9019090hT9090cString(jr90str("RightStick"), jgetf90name9090cGDGamepadTester90Control(l90control));
            IF jr90exc # NIL THEN RETURN END;
            l90w := GDGamepadTester9090sget90MARKER();
            IF jr90exc # NIL THEN RETURN END;
            l90h := GDGamepadTester9090sget90MARKER();
            IF jr90exc # NIL THEN RETURN END;
            l90x := (l90x + (jr90idiv(((GDGamepadTester9090sget90CELL() - l90w)), 2) + GDGamepadTester9090u90offset9029090hZZ(this.jself, l90right, FALSE)));
            IF jr90exc # NIL THEN RETURN END;
            l90y := (l90y + (jr90idiv(((GDGamepadTester9090sget90CELL() - l90h)), 2) + GDGamepadTester9090u90offset9029090hZZ(this.jself, l90right, TRUE)));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF jm90equals9019090hT9090cString(jr90str("Bar"), jgetf90frame9090cGDGamepadTester90Control(l90control)) THEN
            IF (~l90down) THEN
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90x := (l90x + 14);
            IF jr90exc # NIL THEN RETURN END;
            l90y := (l90y + 90);
            IF jr90exc # NIL THEN RETURN END;
            l90w := 72;
            l90h := 6;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90screenX := (l90left + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90x)) * l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        l90screenY := (l90top + jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90y)) * l90scale))));
        IF jr90exc # NIL THEN RETURN END;
        l90screenW := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90w)) * l90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90screenH := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90h)) * l90scale)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90down & (~jm90equals9019090hT9090cString(jr90str("Bar"), jgetf90frame9090cGDGamepadTester90Control(l90control)))) THEN
            jm90setColor9019090hI9090cGraphics(l90graphics, (-541357));
            IF jr90exc # NIL THEN RETURN END;
            jm90fillRect9049090hIIII9090cGraphics(l90graphics, l90screenX, l90screenY, l90screenW, l90screenH);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90alpha = 255) & (l90screenW = jm90getWidth9009090h9090cImage(jm90getSource9009090h9090cGDWorldImage(jgetf90image9090cGDGamepadTester90Control(l90control))))) & (l90screenH = jm90getHeight9009090h9090cImage(jm90getSource9009090h9090cGDWorldImage(jgetf90image9090cGDGamepadTester90Control(l90control))))) THEN
            jm90drawImage9049090hOIII9090cGraphics(l90graphics, jm90getSource9009090h9090cGDWorldImage(jgetf90image9090cGDGamepadTester90Control(l90control)), l90screenX, l90screenY, jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jm90draw9079090hOIIIIII9090cGDWorldImage(jgetf90image9090cGDGamepadTester90Control(l90control), l90graphics, l90screenX, l90screenY, 0, l90screenW, l90screenH, jr90borI(jr90ishl(l90alpha, 24), GDGamepadTester9090sget90WHITE()));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90draw9079090pOOIIDIT90rV;
(*jparams GDGamepadTester__m_paint_4__pOOII_rV Graphics,GDGameLayer,_,_*)
PROCEDURE (VAR this: GDGamepadTesterDesc) m90paint9049090pOOII90rV*(l90graphics: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90alpha: INTEGER;
    l90availableWidth: INTEGER;
    l90availableHeight: INTEGER;
    l90scale: LONGREAL;
    l90left: INTEGER;
    l90top: INTEGER;
    l90oldColor: INTEGER;
    l90oldFont: Object;
    l90online: BOOLEAN;
    l90direction: Object;
    l90control: Object;
    l90center: INTEGER;
    jfi90N103556: INTEGER;
    jfit90N103556: Object;
    jres90N103205: Object;
    jexc90N103205: Object;
    jtbrk90N103205: BOOLEAN;
    jtcont90N103205: BOOLEAN;
  PROCEDURE ^ jif90N102738(): LONGREAL;
  PROCEDURE ^ jif90N103343(): INTEGER;
  PROCEDURE ^ jif90N1037899(): INTEGER;
  PROCEDURE ^ jif90N104214(): Object;
  PROCEDURE ^ jtry90N103205();
  PROCEDURE jif90N102738(): LONGREAL;
  BEGIN
    IF ((((this.f90sceneWidth > 0) & (this.f90sceneHeight > 0)) & (l90availableWidth > 0)) & (l90availableHeight > 0)) THEN RETURN Math9090s90min9029090hDD(1.0D0, Math9090s90min9029090hDD((jr90d(l90availableWidth) / jr90d(jr90d(this.f90sceneWidth))), (jr90d(l90availableHeight) / jr90d(jr90d(this.f90sceneHeight))))) ELSE RETURN 1 END;
  END jif90N102738;
  PROCEDURE jif90N103343(): INTEGER;
  BEGIN
    IF l90online THEN RETURN (-12566464) ELSE RETURN (-14079703) END;
  END jif90N103343;
  PROCEDURE jif90N1037899(): INTEGER;
  BEGIN
    IF l90online THEN RETURN (-1776412) ELSE RETURN (-6776680) END;
  END jif90N1037899;
  PROCEDURE jif90N104214(): Object;
  BEGIN
    IF l90online THEN RETURN jr90str("Connected") ELSE RETURN jr90str("Disconnected") END;
  END jif90N104214;
  PROCEDURE jtry90N103205();
  BEGIN
            l90online := GDGamepadTester9090u90connected9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, jif90N103343());
            IF jr90exc # NIL THEN RETURN END;
            jm90fillRect9049090hIIII9090cGraphics(l90graphics, l90left, l90top, jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90width)) * l90scale))), jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90height)) * l90scale))));
            IF jr90exc # NIL THEN RETURN END;
            l90direction := GDGamepadTester9090u90direction9009090h(this.jself);
            IF jr90exc # NIL THEN RETURN END;
            jfit90N103556 := jm90iterator9009090h(this.f90controls);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N103556 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N103556) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90control := jm90next9009090h9090cIterator(jfit90N103556);
                IF jr90exc # NIL THEN RETURN END;
                GDGamepadTester9090u90draw9079090hOOIIDIT(this.jself, l90graphics, l90control, l90left, l90top, l90scale, l90alpha, l90direction);
                IF jr90exc # NIL THEN RETURN END;
            END;
            l90center := (l90left + jr90l2i(Math9090s90round9019090hD((jr90d(65.0D0) * l90scale))));
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, jif90N1037899());
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90BOLD(), Math9090s90max9029090hII(12, jr90d2i(((jr90d(46.0D0) * l90scale))))));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawString9049090hTIII9090cGraphics(l90graphics, jr90concat(jr90str("P"), jr90strI(this.f90player)), l90center, (l90top + jr90d2i(((jr90d(53.0D0) * l90scale)))), jr90borI(Graphics9090sget90HCENTER(), Graphics9090sget90TOP()));
            IF jr90exc # NIL THEN RETURN END;
            jm90setFont9019090hO9090cGraphics(l90graphics, Font9090s90getFont9039090hIII(Font9090sget90FACE90SYSTEM(), Font9090sget90STYLE90PLAIN(), Math9090s90max9029090hII(9, jr90d2i(((jr90d(16.0D0) * l90scale))))));
            IF jr90exc # NIL THEN RETURN END;
            jm90drawString9049090hTIII9090cGraphics(l90graphics, jif90N104214(), l90center, (l90top + jr90d2i(((jr90d(123.0D0) * l90scale)))), jr90borI(Graphics9090sget90HCENTER(), Graphics9090sget90TOP()));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N103205;
BEGIN
        l90alpha := jr90d2i(jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90alpha <= 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90availableWidth := jm90getClipWidth9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90availableHeight := jm90getClipHeight9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90scale := jif90N102738();
        IF jr90exc # NIL THEN RETURN END;
        l90left := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90x)) * l90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90top := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90y)) * l90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90oldColor := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90oldFont := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N103205 := FALSE; jtcont90N103205 := FALSE; jres90N103205 := NIL;
        jtry90N103205(); jres90N103205 := jr90takeExc();
        IF jres90N103205 # NIL THEN
            jexc90N103205 := jr90excObj(jres90N103205);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90setFont9019090hO9090cGraphics(l90graphics, l90oldFont);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90oldColor);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N103205);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90setFont9019090hO9090cGraphics(l90graphics, l90oldFont);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, l90oldColor);
            IF jr90exc # NIL THEN RETURN END;
END m90paint9049090pOOII90rV;

(*jclass GDGamepadTester_Control extends Object*)
(*jouter GDGamepadTester_Control GDGamepadTester static*)
TYPE
  GDGamepadTester90Control* = POINTER TO GDGamepadTester90ControlDesc;
  GDGamepadTester90ControlDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90frame*: Object;
    f90button*: Object;
    f90x*: INTEGER;
    f90y*: INTEGER;
    f90image*: Object;
  END;
VAR
  GDGamepadTester90Control9090sinit: BOOLEAN;
PROCEDURE GDGamepadTester90Control9090clinit*();
BEGIN
    IF GDGamepadTester90Control9090sinit THEN RETURN END;
    GDGamepadTester90Control9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGamepadTester90Control9090clinit;
PROCEDURE GDGamepadTester90Control9090initFields*(this: GDGamepadTester90Control);
BEGIN
END GDGamepadTester90Control9090initFields;
PROCEDURE GDGamepadTester90Control9090init9029090pOAT*(this: GDGamepadTester90Control; l90state: Object; l90spec: JObjArray);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGamepadTester90Control9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90name := l90spec.a[0];
            this.f90frame := l90spec.a[1];
            this.f90image := jr90elemObjArray(jm90worldImage9019090hT9090cGDInstructionState(l90state, l90spec.a[2]), 0);
            IF jr90exc # NIL THEN RETURN END;
            this.f90x := jr90d2i(Double9090s90parseDouble9019090hT(l90spec.a[3]));
            IF jr90exc # NIL THEN RETURN END;
            this.f90y := jr90d2i(Double9090s90parseDouble9019090hT(l90spec.a[4]));
            IF jr90exc # NIL THEN RETURN END;
            IF jm90endsWith9019090hT9090cString(this.f90name, jr90str("_Button")) THEN
                this.f90button := jm90substring9029090hII9090cString(this.f90name, 0, (jm90length9009090h9090cString(this.f90name) - 7));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hT9090cString(jr90str("LeftTrigger"), this.f90name) THEN
                this.f90button := jr90str("LT");
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hT9090cString(jr90str("RightTrigger"), this.f90name) THEN
                this.f90button := jr90str("RT");
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                this.f90button := this.f90name;
            END;
            IF jr90exc # NIL THEN RETURN END;
END GDGamepadTester90Control9090init9029090pOAT;
PROCEDURE GDGamepadTester90Control9090new9029090pOAT*(l90state: Object; l90spec: JObjArray): Object;
  VAR this: GDGamepadTester90Control;
BEGIN
    GDGamepadTester90Control9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGamepadTester90Control9090init9029090pOAT(this, l90state, l90spec);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGamepadTester90Control9090new9029090pOAT;

