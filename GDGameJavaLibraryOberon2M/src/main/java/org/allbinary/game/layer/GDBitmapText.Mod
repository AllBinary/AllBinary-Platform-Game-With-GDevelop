(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDBitmapText extends Object*)
TYPE
  GDBitmapText* = POINTER TO GDBitmapTextDesc;
  GDBitmapTextDesc* = RECORD (ObjectDesc)
    f90glyphs*: Object;
    f90lineHeight*: INTEGER;
    f90wrap*: INTEGER;
    f90atlasWidth*: INTEGER;
    f90scale*: LONGREAL;
    f90atlas*: JIntArray;
    f90pixels*: JIntArray;
    f90mask*: JIntArray;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90tint*: INTEGER;
    f90text*: Object;
    f90recolor*: BOOLEAN;
    f90outlined*: Object;
    f90buttonThickness*: INTEGER;
    f90buttonColor*: INTEGER;
    f90buttonPixels*: JIntArray;
  END;
VAR
  GDBitmapText9090sinit: BOOLEAN;
  GDBitmapText9090sv90EMPTY*: Object;
PROCEDURE GDBitmapText9090sget90EMPTY*(): Object; BEGIN GDBitmapText9090clinit(); RETURN GDBitmapText9090sv90EMPTY END GDBitmapText9090sget90EMPTY;
PROCEDURE GDBitmapText9090sset90EMPTY*(v: Object): Object; BEGIN GDBitmapText9090clinit(); GDBitmapText9090sv90EMPTY := v; RETURN v END GDBitmapText9090sset90EMPTY;
PROCEDURE GDBitmapText9090clinit*();
BEGIN
    IF GDBitmapText9090sinit THEN RETURN END;
    GDBitmapText9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDBitmapText9090sv90EMPTY := GDBitmapText9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDBitmapText9090clinit;
PROCEDURE GDBitmapText9090initFields*(this: GDBitmapText);
BEGIN
    this.f90glyphs := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90atlas := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90pixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90mask := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90text := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90recolor := TRUE;
    this.f90outlined := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90buttonPixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDBitmapText9090initFields;
(*jparams GDBitmapText__m_buttonOutline_2__pIT_rV _,String*)
PROCEDURE (VAR this: GDBitmapTextDesc) m90buttonOutline9029090pIT90rV*(l90thickness: INTEGER; l90color: Object);
  VAR
    l90edge: INTEGER;
  PROCEDURE jif90N71870(): INTEGER;
  BEGIN
    IF ((l90thickness > 0) & (~jm90isEmpty9009090h9090cString(l90color))) THEN RETURN GDRichText9090s90rgb9019090hT(l90color) ELSE RETURN 0 END;
  END jif90N71870;
BEGIN
        IF (this.jself = GDBitmapText9090sget90EMPTY()) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90edge := jif90N71870();
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90buttonThickness = l90thickness) & (this.f90buttonColor = l90edge)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90buttonThickness := l90thickness;
        this.f90buttonColor := l90edge;
        this.f90recolor := TRUE;
END m90buttonOutline9029090pIT90rV;
PROCEDURE GDBitmapText9090init9009090p*(this: GDBitmapText);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDBitmapText9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDBitmapText9090init9009090p;
PROCEDURE GDBitmapText9090new9009090p*(): Object;
  VAR this: GDBitmapText;
BEGIN
    GDBitmapText9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBitmapText9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBitmapText9090new9009090p;
PROCEDURE GDBitmapText9090init9069090pTTDIIT*(this: GDBitmapText; l90asset: Object; l90metrics: Object; l90scale: LONGREAL; l90wrap: INTEGER; l90tint: INTEGER; l90initial: Object);
  VAR
    l90image: Object;
    l90fields: JObjArray;
    l90glyph: JIntArray;
    l90k: INTEGER;
    l90i: INTEGER;
    l90value: Object;
    l90code: Object;
    jfi90N73103: INTEGER;
    jfit90N73103: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDBitmapText9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90image := GDWorldImage9090s90load9019090hT(l90asset);
        IF jr90exc # NIL THEN RETURN END;
        this.f90atlasWidth := jm90getWidth9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
        this.f90atlas := jr90newIntArray((this.f90atlasWidth * jm90getHeight9009090h9090cImage(l90image)));
        IF jr90exc # NIL THEN RETURN END;
        jm90getRGB9079090hAIIIIIII9090cImage(l90image, this.f90atlas, 0, this.f90atlasWidth, 0, 0, this.f90atlasWidth, jm90getHeight9009090h9090cImage(l90image));
        IF jr90exc # NIL THEN RETURN END;
        this.f90scale := l90scale;
        this.f90wrap := l90wrap;
        this.f90tint := l90tint;
        l90fields := jr90toObjArray(jm90split9019090hT9090cString(l90metrics, jr90str(",")));
        IF jr90exc # NIL THEN RETURN END;
        this.f90lineHeight := Integer9090s90parseInt9019090hT(l90fields.a[0]);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 1;
        WHILE ((l90i + 7) < jr90alen(l90fields)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90glyph := jr90newIntArray(7);
            IF jr90exc # NIL THEN RETURN END;
            l90k := 0;
        WHILE (l90k < 7) DO
            IF jr90exc # NIL THEN RETURN END;
                l90glyph.a[l90k] := Integer9090s90parseInt9019090hT(l90fields.a[((l90i + l90k) + 1)]);
                IF jr90exc # NIL THEN RETURN END;
            l90k := l90k + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hIAI9090cHashMap(this.f90glyphs, Integer9090s90parseInt9019090hT(l90fields.a[l90i]), l90glyph);
            IF jr90exc # NIL THEN RETURN END;
            l90i := (l90i + 8);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90value := StringBuilder9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90isEmpty9009090h9090cString(l90initial)) THEN
            jfit90N73103 := jm90iterator9009090h(jm90split9019090hT9090cString(l90initial, jr90str(",")));
            IF jr90exc # NIL THEN RETURN END;
            jfi90N73103 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N73103) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90code := jm90next9009090h9090cIterator(jfit90N73103);
                IF jr90exc # NIL THEN RETURN END;
                jm90append9019090hC9090cStringBuilder(l90value, jr90c16(Integer9090s90parseInt9019090hT(l90code)));
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDBitmapText9090u90setText9019090hT(this, jm90toString9009090h9090cStringBuilder(l90value));
        IF jr90exc # NIL THEN RETURN END;
END GDBitmapText9090init9069090pTTDIIT;
PROCEDURE GDBitmapText9090new9069090pTTDIIT*(l90asset: Object; l90metrics: Object; l90scale: LONGREAL; l90wrap: INTEGER; l90tint: INTEGER; l90initial: Object): Object;
  VAR this: GDBitmapText;
BEGIN
    GDBitmapText9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBitmapText9090init9069090pTTDIIT(this, l90asset, l90metrics, l90scale, l90wrap, l90tint, l90initial);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBitmapText9090new9069090pTTDIIT;
PROCEDURE (VAR this: GDBitmapTextDesc) m90text9009090p90rT*(): Object;
BEGIN
        RETURN this.f90text;
    RETURN NIL;
END m90text9009090p90rT;
PROCEDURE (VAR this: GDBitmapTextDesc) m90tint9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90tint;
    RETURN 0;
END m90tint9009090p90rI;
PROCEDURE (VAR this: GDBitmapTextDesc) m90width9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90width;
    RETURN 0;
END m90width9009090p90rI;
PROCEDURE (VAR this: GDBitmapTextDesc) m90height9009090p90rI*(): INTEGER;
BEGIN
        RETURN this.f90height;
    RETURN 0;
END m90height9009090p90rI;
PROCEDURE (VAR this: GDBitmapTextDesc) m90setTint9019090pI90rV*(l90color90j1: INTEGER);
BEGIN
        IF ((this.jself # GDBitmapText9090sget90EMPTY()) & (this.f90tint # l90color90j1)) THEN
            this.f90tint := l90color90j1;
            this.f90recolor := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90setTint9019090pI90rV;
PROCEDURE (VAR this: GDBitmapTextDesc) m90wordWidth9019090pI90rI*(l90start: INTEGER): INTEGER;
  VAR
    l90length: INTEGER;
    l90glyph: JIntArray;
    l90i: INTEGER;
BEGIN
        l90length := 0;
        l90i := l90start;
        WHILE ((l90i < jm90length9009090h9090cString(this.f90text)) & (~Character9090s90isWhitespace9019090hC(jm90charAt9019090hI9090cString(this.f90text, l90i)))) DO
            IF jr90exc # NIL THEN RETURN 0 END;
            l90glyph := jr90toIntArray(jm90get9019090hI9090cHashMap(this.f90glyphs, jm90charAt9019090hI9090cString(this.f90text, l90i)));
            IF jr90exc # NIL THEN RETURN 0 END;
            IF (l90glyph # NIL) THEN
                l90length := (l90length + l90glyph.a[6]);
                IF jr90exc # NIL THEN RETURN 0 END;
            END;
            IF jr90exc # NIL THEN RETURN 0 END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90length;
    RETURN 0;
END m90wordWidth9019090pI90rI;
(*jparams GDBitmapText__m_colorGlyphs_2__pTI_rV String,_*)
PROCEDURE (VAR this: GDBitmapTextDesc) m90colorGlyphs9029090pTI90rV*(l90symbols: Object; l90rgb: INTEGER);
  VAR
    l90glyph: JIntArray;
    l90start: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90i: INTEGER;
  PROCEDURE jif90N74171(): Object;
  BEGIN
    IF ((jr90bandI(l90rgb, 16777215)) = 16777215) THEN RETURN l90symbols ELSE RETURN jr90str("") END;
  END jif90N74171;
BEGIN
        this.f90outlined := jif90N74171();
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90length9009090h9090cString(l90symbols))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90glyph := jr90toIntArray(jm90get9019090hI9090cHashMap(this.f90glyphs, jm90charAt9019090hI9090cString(l90symbols, l90i)));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90glyph = NIL) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90y := 0;
        WHILE (l90y < l90glyph.a[3]) DO
            IF jr90exc # NIL THEN RETURN END;
                l90start := ((((l90glyph.a[1] + l90y)) * this.f90atlasWidth) + l90glyph.a[0]);
                IF jr90exc # NIL THEN RETURN END;
                l90x := 0;
        WHILE (l90x < l90glyph.a[2]) DO
            IF jr90exc # NIL THEN RETURN END;
                    this.f90atlas.a[(l90start + l90x)] := jr90borI((jr90bandI(this.f90atlas.a[(l90start + l90x)], (-16777216))), (jr90bandI(l90rgb, 16777215)));
                    IF jr90exc # NIL THEN RETURN END;
            l90x := l90x + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
            l90y := l90y + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90colorGlyphs9029090pTI90rV;
(*jparams GDBitmapText__m_setText_1__pT_rV String*)
PROCEDURE (VAR this: GDBitmapTextDesc) m90setText9019090pT90rV*(l90value90j1: Object);
  VAR
    l90maxWidth: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90letter: INTEGER;
    l90glyph: JIntArray;
    l90i: INTEGER;
    l90pass: INTEGER;
BEGIN
        IF ((this.jself = GDBitmapText9090sget90EMPTY()) OR jm90equals9019090hT9090cString(this.f90text, l90value90j1)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90text := l90value90j1;
        l90maxWidth := 0;
        l90pass := 0;
        WHILE (l90pass < 2) DO
            IF jr90exc # NIL THEN RETURN END;
            l90x := 0;
            l90y := 0;
            l90i := 0;
        LOOP
                IF ~((l90i < jm90length9009090h9090cString(l90value90j1))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90letter := jm90charAt9019090hI9090cString(l90value90j1, l90i);
                IF jr90exc # NIL THEN RETURN END;
                IF (l90letter = 10) THEN
                    l90x := 0;
                    l90y := (l90y + this.f90lineHeight);
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90glyph := jr90toIntArray(jm90get9019090hI9090cHashMap(this.f90glyphs, l90letter));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90glyph = NIL) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (((((this.f90wrap > 0) & (l90x > 0)) & (l90i > 0)) & Character9090s90isWhitespace9019090hC(jm90charAt9019090hI9090cString(l90value90j1, (l90i - 1)))) & ((jr90d(jr90d(((l90x + GDBitmapText9090u90wordWidth9019090hI(this.jself, l90i))))) * this.f90scale) > jr90d(jr90d(this.f90wrap)))) THEN
                    l90x := 0;
                    l90y := (l90y + this.f90lineHeight);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF (l90pass = 1) THEN
                    IF (jm90indexOf9019090hC9090cString(this.f90outlined, l90letter) >= 0) THEN
                        GDBitmapText9090u90outline9039090hAIII(this.jself, l90glyph, (l90x + l90glyph.a[4]), (l90y + l90glyph.a[5]));
                        IF jr90exc # NIL THEN RETURN END;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    GDBitmapText9090u90drawGlyph9039090hAIII(this.jself, l90glyph, (l90x + l90glyph.a[4]), (l90y + l90glyph.a[5]));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90maxWidth := Math9090s90max9029090hII(l90maxWidth, ((l90x + l90glyph.a[4]) + l90glyph.a[2]));
                IF jr90exc # NIL THEN RETURN END;
                l90x := (l90x + l90glyph.a[6]);
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            l90i := l90i + 1;
            END;
            IF (l90pass = 0) THEN
                this.f90width := Math9090s90max9029090hII(1, jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(l90maxWidth)) * this.f90scale))));
                IF jr90exc # NIL THEN RETURN END;
                this.f90height := Math9090s90max9029090hII(1, jr90d2i(Math9090s90ceil9019090hD((jr90d(jr90d(((l90y + this.f90lineHeight)))) * this.f90scale))));
                IF jr90exc # NIL THEN RETURN END;
                this.f90mask := jr90newIntArray((this.f90width * this.f90height));
                IF jr90exc # NIL THEN RETURN END;
                this.f90pixels := jr90newIntArray(jr90alen(this.f90mask));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90pass := l90pass + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90recolor := TRUE;
END m90setText9019090pT90rV;
PROCEDURE (VAR this: GDBitmapTextDesc) m90drawGlyph9039090pAIII90rV*(l90glyph: JIntArray; l90dx: INTEGER; l90dy: INTEGER);
  VAR
    l90left: INTEGER;
    l90top: INTEGER;
    l90pixel: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        l90left := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90dx)) * this.f90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90top := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(l90dy)) * this.f90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90y := 0;
        LOOP
            IF ~(((jr90d(jr90d(l90y)) < (jr90d(jr90d(l90glyph.a[3])) * this.f90scale)) & ((l90top + l90y) < this.f90height))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            IF ((l90top + l90y) < 0) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90x := 0;
        LOOP
                IF ~(((jr90d(jr90d(l90x)) < (jr90d(jr90d(l90glyph.a[2])) * this.f90scale)) & ((l90left + l90x) < this.f90width))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                IF ((l90left + l90x) < 0) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90pixel := this.f90atlas.a[(((((l90glyph.a[1] + jr90d2i(((jr90d(jr90d(l90y)) / this.f90scale))))) * this.f90atlasWidth) + l90glyph.a[0]) + jr90d2i(((jr90d(jr90d(l90x)) / this.f90scale))))];
                IF jr90exc # NIL THEN RETURN END;
                IF ((jr90iushr(l90pixel, 24)) # 0) THEN
                    this.f90mask.a[(((((l90top + l90y)) * this.f90width) + l90left) + l90x)] := l90pixel;
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            l90x := l90x + 1;
            END;
                EXIT;
            END;
            l90y := l90y + 1;
        END;
END m90drawGlyph9039090pAIII90rV;
PROCEDURE (VAR this: GDBitmapTextDesc) m90outline9039090pAIII90rV*(l90glyph: JIntArray; l90dx: INTEGER; l90dy: INTEGER);
  VAR
    l90left: INTEGER;
    l90top: INTEGER;
    l90pixel: INTEGER;
    l90index: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        l90left := jr90d2i(((jr90d(jr90d(l90dx)) * this.f90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90top := jr90d2i(((jr90d(jr90d(l90dy)) * this.f90scale)));
        IF jr90exc # NIL THEN RETURN END;
        l90y := 0;
        WHILE (jr90d(jr90d(l90y)) < (jr90d(jr90d(l90glyph.a[3])) * this.f90scale)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90x := 0;
        LOOP
                IF ~((jr90d(jr90d(l90x)) < (jr90d(jr90d(l90glyph.a[2])) * this.f90scale))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90pixel := this.f90atlas.a[(((((l90glyph.a[1] + jr90d2i(((jr90d(jr90d(l90y)) / this.f90scale))))) * this.f90atlasWidth) + l90glyph.a[0]) + jr90d2i(((jr90d(jr90d(l90x)) / this.f90scale))))];
                IF jr90exc # NIL THEN RETURN END;
                IF ((jr90iushr(l90pixel, 24)) < 128) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := Math9090s90max9029090hII(0, ((l90top + l90y) - 1));
                IF jr90exc # NIL THEN RETURN END;
        WHILE (l90row <= Math9090s90min9029090hII((this.f90height - 1), ((l90top + l90y) + 1))) DO
            IF jr90exc # NIL THEN RETURN END;
                    l90col := Math9090s90max9029090hII(0, ((l90left + l90x) - 1));
                    IF jr90exc # NIL THEN RETURN END;
        WHILE (l90col <= Math9090s90min9029090hII((this.f90width - 1), ((l90left + l90x) + 1))) DO
            IF jr90exc # NIL THEN RETURN END;
                        l90index := ((l90row * this.f90width) + l90col);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (this.f90mask.a[l90index] = 0) THEN
                            this.f90mask.a[l90index] := (-14671840);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
            l90col := l90col + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
            l90row := l90row + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            l90x := l90x + 1;
            END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90outline9039090pAIII90rV;
(*jparams GDBitmapText__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDBitmapTextDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90pixel: INTEGER;
    l90red: INTEGER;
    l90green: INTEGER;
    l90blue: INTEGER;
    l90i: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90step: INTEGER;
BEGIN
        IF (jr90alen(this.f90pixels) = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90recolor THEN
            IF ((this.f90buttonThickness > 0) & (jr90alen(this.f90buttonPixels) # jr90alen(this.f90mask))) THEN
                this.f90buttonPixels := jr90newIntArray(jr90alen(this.f90mask));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jr90alen(this.f90mask)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90pixel := this.f90mask.a[l90i];
                IF (this.f90buttonThickness > 0) THEN
                    this.f90buttonPixels.a[l90i] := jr90borI((jr90bandI(l90pixel, (-16777216))), (jr90bandI(this.f90buttonColor, 16777215)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90red := jr90idiv(((jr90bandI((jr90iushr(l90pixel, 16)), 255)) * (jr90bandI((jr90iushr(this.f90tint, 16)), 255))), 255);
                IF jr90exc # NIL THEN RETURN END;
                l90green := jr90idiv(((jr90bandI((jr90iushr(l90pixel, 8)), 255)) * (jr90bandI((jr90iushr(this.f90tint, 8)), 255))), 255);
                IF jr90exc # NIL THEN RETURN END;
                l90blue := jr90idiv(((jr90bandI(l90pixel, 255)) * (jr90bandI(this.f90tint, 255))), 255);
                IF jr90exc # NIL THEN RETURN END;
                this.f90pixels.a[l90i] := jr90borI(jr90borI(jr90borI((jr90bandI(l90pixel, (-16777216))), (jr90ishl(l90red, 16))), (jr90ishl(l90green, 8))), l90blue);
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90recolor := FALSE;
        END;
        IF (this.f90buttonThickness > 0) THEN
            l90step := 0;
            WHILE (l90step < 16) DO
                IF jr90exc # NIL THEN RETURN END;
                l90dx := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90buttonThickness)) * Math9090s90cos9019090hD(((jr90d(jr90d(l90step)) * Math9090sget90PI()) / jr90d(8.0D0))))));
                IF jr90exc # NIL THEN RETURN END;
                l90dy := jr90l2i(Math9090s90round9019090hD((jr90d(jr90d(this.f90buttonThickness)) * Math9090s90sin9019090hD(((jr90d(jr90d(l90step)) * Math9090sget90PI()) / jr90d(8.0D0))))));
                IF jr90exc # NIL THEN RETURN END;
                jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90buttonPixels, 0, this.f90width, (l90x + l90dx), (l90y + l90dy), this.f90width, this.f90height, TRUE);
                IF jr90exc # NIL THEN RETURN END;
                l90step := l90step + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90pixels, 0, this.f90width, l90x, l90y, this.f90width, this.f90height, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

