(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDViewControl extends Object*)
TYPE
  GDViewControl* = POINTER TO GDViewControlDesc;
  GDViewControlDesc* = RECORD (ObjectDesc)
    f90width*: INTEGER;
    f90size*: INTEGER;
    f90color*: INTEGER;
    f90trackHeight*: INTEGER;
    f90low*: LONGREAL;
    f90high*: LONGREAL;
    f90spacing*: LONGREAL;
    f90value*: LONGREAL;
    f90checkbox*: BOOLEAN;
    f90checked*: BOOLEAN;
    f90readOnly*: BOOLEAN;
    f90topAligned*: BOOLEAN;
    f90border*: BOOLEAN;
    f90left*: INTEGER;
    f90top*: INTEGER;
    f90right*: INTEGER;
    f90bottom*: INTEGER;
    f90outline*: INTEGER;
    f90thickness*: INTEGER;
    f90drawBorder*: BOOLEAN;
    f90pixels*: JIntArray;
    f90lineColor*: INTEGER;
    f90filledWidth*: INTEGER;
  END;
VAR
  GDViewControl9090sinit: BOOLEAN;
  GDViewControl9090sv90EMPTY*: Object;
PROCEDURE GDViewControl9090sget90EMPTY*(): Object; BEGIN GDViewControl9090clinit(); RETURN GDViewControl9090sv90EMPTY END GDViewControl9090sget90EMPTY;
PROCEDURE GDViewControl9090sset90EMPTY*(v: Object): Object; BEGIN GDViewControl9090clinit(); GDViewControl9090sv90EMPTY := v; RETURN v END GDViewControl9090sset90EMPTY;
PROCEDURE GDViewControl9090clinit*();
BEGIN
    IF GDViewControl9090sinit THEN RETURN END;
    GDViewControl9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDViewControl9090sv90EMPTY := GDViewControl9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDViewControl9090clinit;
PROCEDURE GDViewControl9090initFields*(this: GDViewControl);
BEGIN
    this.f90thickness := 1;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90filledWidth := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDViewControl9090initFields;
PROCEDURE GDViewControl9090init9009090p*(this: GDViewControl);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDViewControl9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDViewControl9090init9009090p;
PROCEDURE GDViewControl9090new9009090p*(): Object;
  VAR this: GDViewControl;
BEGIN
    GDViewControl9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDViewControl9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDViewControl9090new9009090p;
PROCEDURE (VAR this: GDViewControlDesc) m90meter9049090pIIDD90rV*(l90width: INTEGER; l90height: INTEGER; l90maximum: LONGREAL; l90value: LONGREAL);
BEGIN
        IF (((((l90width < 1) OR (l90height < 1)) OR (l90width > 4096)) OR (l90height > 4096)) OR ((l90width * l90height) > 4194304)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Invalid continuous bar dimensions")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDViewControl9090u90slider9089090hIIIIIDID(this.jself, l90width, l90height, 1, 1603539, 0, l90maximum, 0, l90value);
        IF jr90exc # NIL THEN RETURN END;
        this.f90readOnly := TRUE;
        this.f90topAligned := TRUE;
END m90meter9049090pIIDD90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90maximum9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90high;
    RETURN 0.0D0;
END m90maximum9009090p90rD;
PROCEDURE (VAR this: GDViewControlDesc) m90isMeter9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90topAligned;
    RETURN FALSE;
END m90isMeter9009090p90rZ;
(*jparams GDViewControl__m_parseColor_1__pT_rI String*)
PROCEDURE (VAR this: GDViewControlDesc) m90parseColor9019090pT90rI*(l90tint: Object): INTEGER;
BEGIN
        RETURN GDRichText9090s90rgb9019090hT(jm90replace9029090hTT9090cString(l90tint, jr90str(" "), jr90str("")));
    RETURN 0;
END m90parseColor9019090pT90rI;
PROCEDURE (VAR this: GDViewControlDesc) m90slider9089090pIIIIDDDD90rV*(l90length: INTEGER; l90height: INTEGER; l90thumb: INTEGER; l90tint90j1: INTEGER; l90minimum: LONGREAL; l90maximum: LONGREAL; l90interval: LONGREAL; l90initial: LONGREAL);
BEGIN
        this.f90width := Math9090s90max9029090hII(1, l90length);
        IF jr90exc # NIL THEN RETURN END;
        this.f90trackHeight := Math9090s90max9029090hII(1, l90height);
        IF jr90exc # NIL THEN RETURN END;
        this.f90size := Math9090s90max9029090hII(1, l90thumb);
        IF jr90exc # NIL THEN RETURN END;
        this.f90color := l90tint90j1;
        this.f90low := l90minimum;
        this.f90high := l90maximum;
        this.f90spacing := l90interval;
        GDViewControl9090u90setValue9019090hD(this.jself, l90initial);
        IF jr90exc # NIL THEN RETURN END;
END m90slider9089090pIIIIDDDD90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90checkbox9039090pIIZ90rV*(l90side: INTEGER; l90tint90j1: INTEGER; l90initial90j1: BOOLEAN);
BEGIN
        this.f90checkbox := TRUE;
        this.f90color := l90tint90j1;
        this.f90size := l90side;
        this.f90checked := l90initial90j1;
END m90checkbox9039090pIIZ90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90setChecked9019090pZ90rV*(l90value90j1: BOOLEAN);
BEGIN
        this.f90checked := l90value90j1;
END m90setChecked9019090pZ90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90setReadOnly9019090pZ90rV*(l90readOnly: BOOLEAN);
BEGIN
        this.f90readOnly := l90readOnly;
END m90setReadOnly9019090pZ90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90checked9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90checked;
    RETURN FALSE;
END m90checked9009090p90rZ;
PROCEDURE (VAR this: GDViewControlDesc) m90setValue9019090pD90rV*(l90next: LONGREAL);
BEGIN
        this.f90value := Math9090s90min9029090hDD(this.f90high, Math9090s90max9029090hDD(this.f90low, l90next));
        IF jr90exc # NIL THEN RETURN END;
END m90setValue9019090pD90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90setMaximum9019090pD90rV*(l90maximum: LONGREAL);
BEGIN
        this.f90high := Math9090s90max9029090hDD(this.f90low, l90maximum);
        IF jr90exc # NIL THEN RETURN END;
        GDViewControl9090u90setValue9019090hD(this.jself, this.f90value);
        IF jr90exc # NIL THEN RETURN END;
END m90setMaximum9019090pD90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90value9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90value;
    RETURN 0.0D0;
END m90value9009090p90rD;
PROCEDURE (VAR this: GDViewControlDesc) m90contains9029090pII90rZ*(l90x: INTEGER; l90y: INTEGER): BOOLEAN;
BEGIN
        IF this.f90readOnly THEN
            RETURN FALSE;
        END;
        IF this.f90checkbox THEN
            RETURN ((((l90x >= 0) & (l90y >= 0)) & (l90x < this.f90size)) & (l90y < this.f90size));
        END;
        RETURN ((((~this.f90border) & (l90x >= jr90idiv((-this.f90size), 2))) & (l90x <= (this.f90width + jr90idiv(this.f90size, 2)))) & (Math9090s90abs9019090hI(l90y) <= this.f90size));
    RETURN FALSE;
END m90contains9029090pII90rZ;
PROCEDURE (VAR this: GDViewControlDesc) m90input9029090pIZ90rV*(l90x: INTEGER; l90press: BOOLEAN);
  VAR
    l90offset: LONGREAL;
    l90ticks: LONGINT;
    l90inverse: LONGREAL;
  PROCEDURE jif90N72362(): LONGREAL;
  BEGIN
    IF (l90inverse = Math9090s90rint9019090hD(l90inverse)) THEN RETURN (jr90d(jr90d(l90ticks)) / l90inverse) ELSE RETURN (jr90d(jr90d(l90ticks)) * this.f90spacing) END;
  END jif90N72362;
BEGIN
        IF this.f90readOnly THEN
            RETURN;
        END;
        IF this.f90checkbox THEN
            IF l90press THEN
                this.f90checked := (~this.f90checked);
                IF jr90exc # NIL THEN RETURN END;
            END;
            RETURN;
        END;
        l90offset := ((jr90d(jr90d(l90x)) * ((this.f90high - this.f90low))) / jr90d(jr90d(this.f90width)));
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90spacing > jr90d(0.0D0)) THEN
            l90ticks := Math9090s90round9019090hD((l90offset / this.f90spacing));
            IF jr90exc # NIL THEN RETURN END;
            l90inverse := (1.0D0 / this.f90spacing);
            IF jr90exc # NIL THEN RETURN END;
            GDViewControl9090u90setValue9019090hD(this.jself, (this.f90low + (jif90N72362())));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            GDViewControl9090u90setValue9019090hD(this.jself, (this.f90low + l90offset));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90input9029090pIZ90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90rectangle9059090pIIIII90rV*(l90x1: INTEGER; l90y1: INTEGER; l90x2: INTEGER; l90y2: INTEGER; l90tint90j1: INTEGER);
BEGIN
        this.f90border := TRUE;
        this.f90drawBorder := TRUE;
        this.f90left := l90x1;
        this.f90top := l90y1;
        this.f90right := l90x2;
        this.f90bottom := l90y2;
        this.f90color := l90tint90j1;
END m90rectangle9059090pIIIII90rV;
PROCEDURE (VAR this: GDViewControlDesc) m90beginFrame9009090p90rV*();
BEGIN
        this.f90drawBorder := FALSE;
END m90beginFrame9009090p90rV;
(*jparams GDViewControl__m_paintMeter_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDViewControlDesc) m90paintMeter9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90filled: INTEGER;
    l90length: INTEGER;
    l90paint: INTEGER;
    l90column: INTEGER;
    l90offset90j1: INTEGER;
  PROCEDURE ^ jif90N73025(): INTEGER;
  PROCEDURE ^ jif90N73573(): INTEGER;
  PROCEDURE ^ jif90N738998(): INTEGER;
  PROCEDURE jif90N73025(): INTEGER;
  BEGIN
    IF (this.f90high > this.f90low) THEN RETURN jr90l2i(Math9090s90round9019090hD(((jr90d(jr90d(this.f90width)) * ((this.f90value - this.f90low))) / ((this.f90high - this.f90low))))) ELSE RETURN 0 END;
  END jif90N73025;
  PROCEDURE jif90N73573(): INTEGER;
  BEGIN
    IF (l90column < l90filled) THEN RETURN l90paint ELSE RETURN 1620814264 END;
  END jif90N73573;
  PROCEDURE jif90N738998(): INTEGER;
  BEGIN
    IF this.f90topAligned THEN RETURN l90y ELSE RETURN (l90y - jr90idiv(this.f90trackHeight, 2)) END;
  END jif90N738998;
BEGIN
        l90filled := jif90N73025();
        IF jr90exc # NIL THEN RETURN END;
        l90length := (this.f90width * this.f90trackHeight);
        IF jr90exc # NIL THEN RETURN END;
        IF (((l90length # jr90alen(this.f90pixels)) OR (l90filled # this.f90filledWidth)) OR (this.f90lineColor # this.f90color)) THEN
            IF (jr90alen(this.f90pixels) # l90length) THEN
                this.f90pixels := jr90newIntArray(l90length);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90lineColor := this.f90color;
            this.f90filledWidth := l90filled;
            l90paint := jr90borI((-16777216), this.f90color);
            IF jr90exc # NIL THEN RETURN END;
            l90column := 0;
            WHILE (l90column < this.f90width) DO
                IF jr90exc # NIL THEN RETURN END;
                this.f90pixels.a[l90column] := jif90N73573();
                IF jr90exc # NIL THEN RETURN END;
                l90column := l90column + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90offset90j1 := this.f90width;
            WHILE (l90offset90j1 < l90length) DO
                IF jr90exc # NIL THEN RETURN END;
                System9090s90arraycopy9059090hAIIAIII(this.f90pixels, 0, this.f90pixels, l90offset90j1, this.f90width);
                IF jr90exc # NIL THEN RETURN END;
                l90offset90j1 := (l90offset90j1 + this.f90width);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, this.f90width, l90x, jif90N738998(), this.f90width, this.f90trackHeight, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90paintMeter9039090pOII90rV;
(*jparams GDViewControl__m_edge_5__pOIIII_rV Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDViewControlDesc) m90edge9059090pOIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER);
  VAR
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90length: INTEGER;
BEGIN
        l90left := Math9090s90max9029090hII(l90x, jm90getClipX9009090h9090cGraphics(l90graphics));
        IF jr90exc # NIL THEN RETURN END;
        l90top := Math9090s90max9029090hII(l90y, jm90getClipY9009090h9090cGraphics(l90graphics));
        IF jr90exc # NIL THEN RETURN END;
        l90right := Math9090s90min9029090hII((l90x + l90width), (jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)));
        IF jr90exc # NIL THEN RETURN END;
        l90bottom := Math9090s90min9029090hII((l90y + l90height), (jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90left >= l90right) OR (l90top >= l90bottom)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90length := (((l90right - l90left)) * ((l90bottom - l90top)));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90length > jr90alen(this.f90pixels)) OR (this.f90lineColor # this.f90color)) THEN
            this.f90pixels := jr90newIntArray(l90length);
            IF jr90exc # NIL THEN RETURN END;
            this.f90lineColor := this.f90color;
            Arrays9090s90fill9029090hAII(this.f90pixels, jr90borI((-16777216), this.f90color));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, (l90right - l90left), l90left, l90top, (l90right - l90left), (l90bottom - l90top), TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90edge9059090pOIIII90rV;
(*jparams GDViewControl__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDViewControlDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90width: INTEGER;
    l90height: INTEGER;
    l90radius: INTEGER;
    l90thumb: INTEGER;
    l90ink: INTEGER;
    l90pixel: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90edge: BOOLEAN;
    l90tick: BOOLEAN;
    l90column: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N75810(): INTEGER;
  PROCEDURE ^ jif90N76082(): INTEGER;
  PROCEDURE ^ jif90N76732(): INTEGER;
  PROCEDURE ^ jif90N77216(): INTEGER;
  PROCEDURE ^ jif90N77527(): INTEGER;
  PROCEDURE ^ jif90N77571(): INTEGER;
  PROCEDURE jif90N75810(): INTEGER;
  BEGIN
    IF this.f90checkbox THEN RETURN this.f90size ELSE RETURN (this.f90width + this.f90size) END;
  END jif90N75810;
  PROCEDURE jif90N76082(): INTEGER;
  BEGIN
    IF (this.f90high > this.f90low) THEN RETURN jr90l2i(Math9090s90round9019090hD(((jr90d(jr90d(this.f90width)) * ((this.f90value - this.f90low))) / ((this.f90high - this.f90low))))) ELSE RETURN 0 END;
  END jif90N76082;
  PROCEDURE jif90N76732(): INTEGER;
  BEGIN
    IF (l90column < l90thumb) THEN RETURN l90ink ELSE RETURN (-6575688) END;
  END jif90N76732;
  PROCEDURE jif90N77216(): INTEGER;
  BEGIN
    IF (l90edge OR ((this.f90checked & (~l90tick)))) THEN RETURN l90ink ELSE RETURN (-1) END;
  END jif90N77216;
  PROCEDURE jif90N77527(): INTEGER;
  BEGIN
    IF this.f90checkbox THEN RETURN l90x ELSE RETURN (l90x - l90radius) END;
  END jif90N77527;
  PROCEDURE jif90N77571(): INTEGER;
  BEGIN
    IF this.f90checkbox THEN RETURN l90y ELSE RETURN (l90y - l90radius) END;
  END jif90N77571;
BEGIN
        IF this.f90border THEN
            IF this.f90drawBorder THEN
                l90width := (this.f90right - this.f90left);
                IF jr90exc # NIL THEN RETURN END;
                l90height := (this.f90bottom - this.f90top);
                IF jr90exc # NIL THEN RETURN END;
                GDViewControl9090u90edge9059090hOIIII(this.jself, l90graphics, (l90x + this.f90left), (l90y + this.f90top), l90width, this.f90thickness);
                IF jr90exc # NIL THEN RETURN END;
                GDViewControl9090u90edge9059090hOIIII(this.jself, l90graphics, (l90x + this.f90left), ((l90y + this.f90bottom) - this.f90thickness), l90width, this.f90thickness);
                IF jr90exc # NIL THEN RETURN END;
                GDViewControl9090u90edge9059090hOIIII(this.jself, l90graphics, (l90x + this.f90left), (l90y + this.f90top), this.f90thickness, l90height);
                IF jr90exc # NIL THEN RETURN END;
                GDViewControl9090u90edge9059090hOIIII(this.jself, l90graphics, ((l90x + this.f90right) - this.f90thickness), (l90y + this.f90top), this.f90thickness, l90height);
                IF jr90exc # NIL THEN RETURN END;
            END;
            RETURN;
        END;
        IF ((this.f90readOnly & (~this.f90checkbox)) & ((this.f90topAligned OR (this.f90trackHeight >= this.f90size)))) THEN
            GDViewControl9090u90paintMeter9039090hOII(this.jself, l90graphics, l90x, l90y);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90radius := jr90idiv(this.f90size, 2);
        IF jr90exc # NIL THEN RETURN END;
        l90width := jif90N75810();
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90width <= 0) OR (this.f90size <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90pixels) # (l90width * this.f90size)) THEN
            this.f90pixels := jr90newIntArray((l90width * this.f90size));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90thumb := (l90radius + (jif90N76082()));
        IF jr90exc # NIL THEN RETURN END;
        l90ink := jr90borI((-16777216), this.f90color);
        IF jr90exc # NIL THEN RETURN END;
        l90row := 0;
        WHILE (l90row < this.f90size) DO
            IF jr90exc # NIL THEN RETURN END;
            l90column := 0;
        WHILE (l90column < l90width) DO
            IF jr90exc # NIL THEN RETURN END;
                l90pixel := 0;
                IF this.f90checkbox THEN
                    l90edge := ((((l90row < 2) OR (l90column < 2)) OR (l90row >= (this.f90size - 2))) OR (l90column >= (this.f90size - 2)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90tick := (((Math9090s90abs9019090hI(((l90row + Math9090s90abs9019090hI((l90column - jr90idiv(this.f90size, 3)))) - jr90idiv((this.f90size * 2), 3))) <= 1) & (l90column >= jr90idiv(this.f90size, 6))) & (l90column < jr90idiv((this.f90size * 5), 6)));
                    IF jr90exc # NIL THEN RETURN END;
                    l90pixel := jif90N77216();
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    l90dx := (l90column - l90thumb);
                    IF jr90exc # NIL THEN RETURN END;
                    l90dy := (l90row - l90radius);
                    IF jr90exc # NIL THEN RETURN END;
                    IF (((l90dx * l90dx) + (l90dy * l90dy)) <= (l90radius * l90radius)) THEN
                        l90pixel := l90ink;
                    ELSIF ((((l90column >= l90radius) & (l90column < (l90width - l90radius))) & (l90row >= (l90radius - jr90idiv(this.f90trackHeight, 2)))) & (l90row < ((l90radius - jr90idiv(this.f90trackHeight, 2)) + this.f90trackHeight))) THEN
                        l90pixel := jif90N76732();
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                this.f90pixels.a[((l90row * l90width) + l90column)] := l90pixel;
                IF jr90exc # NIL THEN RETURN END;
            l90column := l90column + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, l90width, jif90N77527(), jif90N77571(), l90width, this.f90size, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

