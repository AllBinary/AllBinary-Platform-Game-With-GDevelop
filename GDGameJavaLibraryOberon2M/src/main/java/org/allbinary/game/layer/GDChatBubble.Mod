(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDChatBubble extends Object*)
TYPE
  GDChatBubble* = POINTER TO GDChatBubbleDesc;
  GDChatBubbleDesc* = RECORD (ObjectDesc)
    f90background*: INTEGER;
    f90tag*: INTEGER;
    f90message*: Object;
    f90title*: Object;
    f90lines*: JObjArray;
    f90x*: INTEGER;
    f90y*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90style*: Object;
    f90nameStyle*: Object;
    f90nameLayers*: JObjArray;
    f90pixels*: JIntArray;
    f90heading*: JIntArray;
  END;
VAR
  GDChatBubble9090sinit: BOOLEAN;
  GDChatBubble9090sv90NONE*: Object;
PROCEDURE GDChatBubble9090sget90NONE*(): Object; BEGIN GDChatBubble9090clinit(); RETURN GDChatBubble9090sv90NONE END GDChatBubble9090sget90NONE;
PROCEDURE GDChatBubble9090sset90NONE*(v: Object): Object; BEGIN GDChatBubble9090clinit(); GDChatBubble9090sv90NONE := v; RETURN v END GDChatBubble9090sset90NONE;
PROCEDURE GDChatBubble9090clinit*();
BEGIN
    IF GDChatBubble9090sinit THEN RETURN END;
    GDChatBubble9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDChatBubble9090sv90NONE := GDChatBubble9090new9029090hTT(jr90str("255;255;255"), jr90str(""));
    IF jr90exc # NIL THEN RETURN END;
END GDChatBubble9090clinit;
PROCEDURE GDChatBubble9090initFields*(this: GDChatBubble);
BEGIN
    this.f90message := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90title := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90lines := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90style := GDRichText9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nameStyle := GDRichText9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nameLayers := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90heading := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDChatBubble9090initFields;
PROCEDURE GDChatBubble9090init9029090pTT*(this: GDChatBubble; l90background90j1: Object; l90tag90j1: Object);
  PROCEDURE jif90N79999899(): INTEGER;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90tag90j1) THEN RETURN this.f90background ELSE RETURN GDRichText9090s90rgb9019090hT(l90tag90j1) END;
  END jif90N79999899;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDChatBubble9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90background := GDRichText9090s90rgb9019090hT(l90background90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90tag := jif90N79999899();
        IF jr90exc # NIL THEN RETURN END;
END GDChatBubble9090init9029090pTT;
PROCEDURE GDChatBubble9090new9029090pTT*(l90background90j1: Object; l90tag90j1: Object): Object;
  VAR this: GDChatBubble;
BEGIN
    GDChatBubble9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDChatBubble9090init9029090pTT(this, l90background90j1, l90tag90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDChatBubble9090new9029090pTT;
(*jparams GDChatBubble__m_update_4__pIITT_rV _,_,String,String*)
PROCEDURE (VAR this: GDChatBubbleDesc) m90update9049090pIITT90rV*(l90x: INTEGER; l90y: INTEGER; l90message: Object; l90title: Object);
BEGIN
        this.f90x := l90x;
        this.f90y := l90y;
        this.f90title := l90title;
        IF (~jm90equals9019090hT9090cString(this.f90message, l90message)) THEN
            this.f90message := l90message;
            this.f90lines := jr90toObjArray(DesktopStringSupport9090s90split9039090hTTI(l90message, jr90strx("\n"), (-1)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90update9049090pIITT90rV;
(*jparams GDChatBubble__m_nameLayer_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDChatBubbleDesc) m90nameLayer9019090pO90rV*(l90layer: Object);
BEGIN
        IF ((jr90alen(this.f90nameLayers) = 0) OR (this.f90nameLayers.a[0] # l90layer)) THEN
            this.f90nameLayers := jr90putObj(jr90newObjArray(1), 0, l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90nameLayer9019090pO90rV;
(*jparams GDChatBubble__m_paint_2__pOO_rV Graphics,GDGameLayer*)
PROCEDURE (VAR this: GDChatBubbleDesc) m90paint9029090pOO90rV*(l90graphics: Object; l90layer: Object);
  VAR
    l90w: INTEGER;
    l90h: INTEGER;
    l90px: INTEGER;
    l90py: INTEGER;
    l90radius: INTEGER;
    l90inset: INTEGER;
    l90start: INTEGER;
    l90end: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
    l90labelWidth: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N809905(): INTEGER;
  PROCEDURE ^ jif90N815995(): INTEGER;
  PROCEDURE ^ jif90N81720(): INTEGER;
  PROCEDURE ^ jif90N81787(): INTEGER;
  PROCEDURE jif90N809905(): INTEGER;
  BEGIN
    IF (jr90alen(this.f90lines) > 4) THEN RETURN 16 ELSE RETURN 20 END;
  END jif90N809905;
  PROCEDURE jif90N815995(): INTEGER;
  BEGIN
    IF (l90row < l90h) THEN RETURN (10 - jr90d2i(Math9090s90sqrt9019090hI((100 - (l90radius * l90radius))))) ELSE RETURN 0 END;
  END jif90N815995;
  PROCEDURE jif90N81720(): INTEGER;
  BEGIN
    IF (l90row < l90h) THEN RETURN l90inset ELSE RETURN 32 END;
  END jif90N81720;
  PROCEDURE jif90N81787(): INTEGER;
  BEGIN
    IF (l90row < l90h) THEN RETURN (l90w - l90inset) ELSE RETURN (((32 + l90h) + 24) - l90row) END;
  END jif90N81787;
BEGIN
        jr90setget(jgetf90size9090cGDRichText(this.f90style), jif90N809905());
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90color9090cGDRichText(this.f90style), 0);
        IF jr90exc # NIL THEN RETURN END;
        l90w := Math9090s90max9029090hII(100, (jgetf90width9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + 48));
        IF jr90exc # NIL THEN RETURN END;
        l90h := Math9090s90max9029090hII(60, (jgetf90height9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + 36));
        IF jr90exc # NIL THEN RETURN END;
        l90px := (this.f90x - 32);
        IF jr90exc # NIL THEN RETURN END;
        l90py := ((this.f90y - 24) - l90h);
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90w # this.f90width) OR (l90h # this.f90height)) THEN
            this.f90width := l90w;
            this.f90height := l90h;
            this.f90pixels := jr90newIntArray((l90w * ((l90h + 24))));
            IF jr90exc # NIL THEN RETURN END;
            l90row := 0;
            WHILE (l90row < (l90h + 24)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90radius := Math9090s90max9029090hII(0, (10 - Math9090s90min9029090hII(l90row, ((l90h - 1) - l90row))));
                IF jr90exc # NIL THEN RETURN END;
                l90inset := jif90N815995();
                IF jr90exc # NIL THEN RETURN END;
                l90start := jif90N81720();
                IF jr90exc # NIL THEN RETURN END;
                l90end := jif90N81787();
                IF jr90exc # NIL THEN RETURN END;
                l90col := l90start;
            WHILE (l90col < l90end) DO
                IF jr90exc # NIL THEN RETURN END;
                    this.f90pixels.a[((l90row * l90w) + l90col)] := jr90borI((-16777216), this.f90background);
                    IF jr90exc # NIL THEN RETURN END;
                l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, l90w, l90px, l90py, l90w, (l90h + 24), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isEmpty9009090h9090cString(this.f90title)) THEN
            l90labelWidth := (15 + (jm90length9009090h9090cString(this.f90title) * 10));
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(this.f90heading) # (l90labelWidth * 24)) THEN
                this.f90heading := jr90newIntArray((l90labelWidth * 24));
                IF jr90exc # NIL THEN RETURN END;
                l90i := 0;
                WHILE (l90i < jr90alen(this.f90heading)) DO
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90heading.a[l90i] := jr90borI((-16777216), this.f90tag);
                    IF jr90exc # NIL THEN RETURN END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90heading, 0, l90labelWidth, (l90px - 3), (l90py - 15), l90labelWidth, 24, TRUE);
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(this.f90nameLayers) # 0) THEN
                jr90setget(jgetf90size9090cGDRichText(this.f90nameStyle), 15);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90color9090cGDRichText(this.f90nameStyle), 16777215);
                IF jr90exc # NIL THEN RETURN END;
                jm90paint9049090hOOII9090cGDRichText(this.f90nameStyle, l90graphics, this.f90nameLayers.a[0], (l90px + 4), (l90py - 12));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90paint9049090hOOII9090cGDRichText(this.f90style, l90graphics, l90layer, (l90px + 24), (l90py + 18))) THEN
            GDChatBubble9090u90fallback9019090hO(this.jself, l90graphics);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90paint9029090pOO90rV;
(*jparams GDChatBubble__m_fallback_1__pO_rV Graphics*)
PROCEDURE (VAR this: GDChatBubbleDesc) m90fallback9019090pO90rV*(l90graphics: Object);
  VAR
    l90font: Object;
    l90row: INTEGER;
    l90longest: INTEGER;
    l90line: Object;
    l90left: INTEGER;
    l90top: INTEGER;
    l90previous: INTEGER;
    l90index: INTEGER;
    jfi90N83170: INTEGER;
    jfit90N83170: JObjArray;
BEGIN
        l90font := jm90getFont9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        l90row := jm90getHeight9009090h9090cFont(l90font);
        IF jr90exc # NIL THEN RETURN END;
        l90longest := jm90stringWidth9019090hT9090cFont(l90font, this.f90title);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N83170 := this.f90lines;
        jfi90N83170 := 0;
        LOOP
            IF jfi90N83170 >= jfit90N83170.jlen THEN EXIT END;
            l90line := jfit90N83170.a[jfi90N83170]; jfi90N83170 := jfi90N83170 + 1;
            l90longest := Math9090s90max9029090hII(l90longest, jm90stringWidth9019090hT9090cFont(l90font, l90line));
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90left := (this.f90x - 32);
        IF jr90exc # NIL THEN RETURN END;
        l90top := ((this.f90y - 24) - this.f90height);
        IF jr90exc # NIL THEN RETURN END;
        l90previous := jm90getColor9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, this.f90background);
        IF jr90exc # NIL THEN RETURN END;
        jm90fillRoundRect9069090hIIIIII9090cGraphics(l90graphics, l90left, l90top, (l90longest + 48), ((l90row * jr90alen(this.f90lines)) + 36), 20, 20);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < 25) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90drawLine9049090hIIII9090cGraphics(l90graphics, this.f90x, (this.f90y - l90index), (this.f90x + l90index), (this.f90y - l90index));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, 0);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        WHILE (l90index < jr90alen(this.f90lines)) DO
            IF jr90exc # NIL THEN RETURN END;
            jm90drawString9049090hTIII9090cGraphics(l90graphics, this.f90lines.a[l90index], (l90left + 24), ((l90top + 18) + (l90index * l90row)), jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
            IF jr90exc # NIL THEN RETURN END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isEmpty9009090h9090cString(this.f90title)) THEN
            jm90setColor9019090hI9090cGraphics(l90graphics, this.f90tag);
            IF jr90exc # NIL THEN RETURN END;
            jm90fillRoundRect9069090hIIIIII9090cGraphics(l90graphics, (l90left - 3), (l90top - jr90idiv(l90row, 2)), (jm90stringWidth9019090hT9090cFont(l90font, this.f90title) + 16), (l90row + 6), 10, 10);
            IF jr90exc # NIL THEN RETURN END;
            jm90setColor9019090hI9090cGraphics(l90graphics, 16777215);
            IF jr90exc # NIL THEN RETURN END;
            jm90drawString9049090hTIII9090cGraphics(l90graphics, this.f90title, (l90left + 4), ((l90top - jr90idiv(l90row, 2)) + 3), jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90setColor9019090hI9090cGraphics(l90graphics, l90previous);
        IF jr90exc # NIL THEN RETURN END;
END m90fallback9019090pO90rV;

