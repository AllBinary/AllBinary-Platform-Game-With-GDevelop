(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.init*)

(*jclass GDSwtRichText extends GDRichText_Renderer*)
TYPE
  GDSwtRichText* = POINTER TO GDSwtRichTextDesc;
  GDSwtRichTextDesc* = RECORD (GDRichText90RendererDesc)
    f90cache*: Object;
  END;
VAR
  GDSwtRichText9090sinit: BOOLEAN;
  GDSwtRichText9090sv90CONTEXT*: Object;
PROCEDURE GDSwtRichText9090sget90CONTEXT*(): Object; BEGIN GDSwtRichText9090clinit(); RETURN GDSwtRichText9090sv90CONTEXT END GDSwtRichText9090sget90CONTEXT;
PROCEDURE GDSwtRichText9090sset90CONTEXT*(v: Object): Object; BEGIN GDSwtRichText9090clinit(); GDSwtRichText9090sv90CONTEXT := v; RETURN v END GDSwtRichText9090sset90CONTEXT;
PROCEDURE GDSwtRichText9090clinit*();
BEGIN
    IF GDSwtRichText9090sinit THEN RETURN END;
    GDSwtRichText9090sinit := TRUE;
    GDRichText90Renderer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDSwtRichText9090sv90CONTEXT := FontRenderContext9090new9039090hOZZ(AffineTransform9090new9009090h(), TRUE, TRUE);
    IF jr90exc # NIL THEN RETURN END;
END GDSwtRichText9090clinit;
PROCEDURE GDSwtRichText9090initFields*(this: GDSwtRichText);
BEGIN
    this.f90cache := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDSwtRichText9090initFields;
PROCEDURE GDSwtRichText9090init9009090p*(this: GDSwtRichText);
BEGIN
    GDRichText90Renderer9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSwtRichText9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDSwtRichText9090init9009090p;
PROCEDURE GDSwtRichText9090new9009090p*(): Object;
  VAR this: GDSwtRichText;
BEGIN
    GDSwtRichText9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSwtRichText9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtRichText9090new9009090p;
(*jparams GDSwtRichText__s_parse_3__pTOO String,GDRichText,ArrayList*)
PROCEDURE GDSwtRichText9090s90parse9039090pTOO*(l90source: Object; l90base: Object; l90spans: Object): Object;
  VAR
    l90stack: Object;
    l90plain: Object;
    l90current: Object;
    l90ch: INTEGER;
    l90end: INTEGER;
    l90tag: Object;
    l90close: BOOLEAN;
    l90next: Object;
    l90i: INTEGER;
  PROCEDURE jif90N106776(): Object;
  BEGIN
    IF l90close THEN RETURN Span9090new9019090hO(jm90get9019090hI9090cArrayList(l90stack, (jm90size9009090h9090cArrayList(l90stack) - 1))) ELSE RETURN Span9090new9019090hO(l90current) END;
  END jif90N106776;
BEGIN
    GDSwtRichText9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90stack := ArrayList9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90plain := StringBuilder9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90current := Span9090new9019090hO(l90base);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90length9009090h9090cString(l90source))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            LOOP
            l90ch := jm90charAt9019090hI9090cString(l90source, l90i);
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (jgetf90markup9090cGDRichText(l90base) & (l90ch = 91)) THEN
                l90end := jm90indexOf9029090hCI9090cString(l90source, 93, (l90i + 1));
                IF jr90exc # NIL THEN RETURN NIL END;
                IF (l90end > l90i) THEN
                    l90tag := jm90substring9029090hII9090cString(l90source, (l90i + 1), l90end);
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90close := (jm90startsWith9019090hT9090cString(l90tag, jr90str("/")) & (~jm90isEmpty9009090h9090cArrayList(l90stack)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90next := jif90N106776();
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (l90close OR jm90apply9019090hT9090cSpan(l90next, l90tag)) THEN
                        jr90setget(jgetf90end9090cSpan(l90current), jm90length9009090h9090cStringBuilder(l90plain));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF (jgetf90end9090cSpan(l90current) > jgetf90begin9090cSpan(l90current)) THEN
                            jm90add9019090hO9090cArrayList(l90spans, l90current);
                            IF jr90exc # NIL THEN RETURN NIL END;
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        IF l90close THEN
                            jm90remove9019090hI9090cArrayList(l90stack, (jm90size9009090h9090cArrayList(l90stack) - 1));
                            IF jr90exc # NIL THEN RETURN NIL END;
                        ELSE
                            jm90add9019090hO9090cArrayList(l90stack, l90current);
                            IF jr90exc # NIL THEN RETURN NIL END;
                        END;
                        l90current := l90next;
                        jr90setget(jgetf90begin9090cSpan(l90current), jm90length9009090h9090cStringBuilder(l90plain));
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90i := l90end;
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            IF (l90ch # 13) THEN
                jm90append9019090hC9090cStringBuilder(l90plain, l90ch);
                IF jr90exc # NIL THEN RETURN NIL END;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        jr90setget(jgetf90end9090cSpan(l90current), jm90length9009090h9090cStringBuilder(l90plain));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jgetf90end9090cSpan(l90current) > jgetf90begin9090cSpan(l90current)) THEN
            jm90add9019090hO9090cArrayList(l90spans, l90current);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cStringBuilder(l90plain);
    RETURN NIL;
END GDSwtRichText9090s90parse9039090pTOO;
(*jparams GDSwtRichText__m_paint_5__pOOOII_rZ GDRichText,Graphics,GDGameLayer,_,_*)
PROCEDURE (VAR this: GDSwtRichTextDesc) m90paint9059090pOOOII90rZ*(l90style90j1: Object; l90graphics: Object; l90layer: Object; l90x90j1: INTEGER; l90y: INTEGER): BOOLEAN;
  VAR
    l90content: Object;
    l90signature: INTEGER;
    l90frame: Object;
    l90alpha: INTEGER;
    l90pixels: JIntArray;
    l90rgba: INTEGER;
    l90i: INTEGER;
BEGIN
        l90content := jm90Text9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90signature := Objects9090s90hash90119090hTTIIIZIIIID(jgetf90family9090cGDRichText(l90style90j1), jgetf90align9090cGDRichText(l90style90j1), jgetf90size9090cGDRichText(l90style90j1), jgetf90color9090cGDRichText(l90style90j1), jgetf90wrap9090cGDRichText(l90style90j1), jgetf90shadow9090cGDRichText(l90style90j1), jgetf90shadowColor9090cGDRichText(l90style90j1), jgetf90outline9090cGDRichText(l90style90j1), jgetf90outlineWidth9090cGDRichText(l90style90j1), jgetf90distance9090cGDRichText(l90style90j1), jgetf90direction9090cGDRichText(l90style90j1));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90frame := jm90get9019090hO9090cWeakHashMap(this.f90cache, l90style90j1);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((l90frame = NIL) OR (jgetf90signature9090cGDSwtRichText90Frame(l90frame) # l90signature)) OR (~jm90equals9019090hT9090cString(jgetf90source9090cGDSwtRichText90Frame(l90frame), l90content))) THEN
            l90frame := GDSwtRichText90Frame9090new9039090hOTI(l90style90j1, l90content, l90signature);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90put9029090hOO9090cWeakHashMap(this.f90cache, l90style90j1, l90frame);
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90setTextGeometry9029090hII9090cGDGameLayer(l90layer, jgetf90width9090cGDSwtRichText90Frame(l90frame), jgetf90height9090cGDSwtRichText90Frame(l90frame));
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90alpha := Math9090s90min9029090hII(255, Math9090s90max9029090hII(0, jr90d2i(jgetf90opacity9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90alpha > 0) THEN
            
            IF (l90alpha = 255) THEN
                l90pixels := jgetf90pixels9090cGDSwtRichText90Frame(l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
            ELSE
                l90pixels := jr90newIntArray(jr90alen(jgetf90pixels9090cGDSwtRichText90Frame(l90frame)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90i := 0;
                WHILE (l90i < jr90alen(l90pixels)) DO
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90rgba := jr90elemIntArray(jgetf90pixels9090cGDSwtRichText90Frame(l90frame), l90i);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90pixels.a[l90i] := jr90borI((jr90ishl((jr90idiv((((jr90iushr(l90rgba, 24)) * l90alpha)), 255)), 24)), (jr90bandI(l90rgba, 16777215)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, l90pixels, 0, jgetf90width9090cGDSwtRichText90Frame(l90frame), l90x90j1, l90y, jgetf90width9090cGDSwtRichText90Frame(l90frame), jgetf90height9090cGDSwtRichText90Frame(l90frame), TRUE);
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN TRUE;
    RETURN FALSE;
END m90paint9059090pOOOII90rZ;

(*jclass Span extends Object*)
(*jouter Span GDSwtRichText static*)
TYPE
  Span* = POINTER TO SpanDesc;
  SpanDesc* = RECORD (ObjectDesc)
    f90begin*: INTEGER;
    f90end*: INTEGER;
    f90style*: INTEGER;
    f90size*: INTEGER;
    f90color*: INTEGER;
    f90outline*: INTEGER;
    f90shadow*: INTEGER;
    f90spacing*: REAL;
    f90family*: Object;
  END;
VAR
  Span9090sinit: BOOLEAN;
PROCEDURE Span9090clinit*();
BEGIN
    IF Span9090sinit THEN RETURN END;
    Span9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Span9090clinit;
PROCEDURE Span9090initFields*(this: Span);
BEGIN
END Span9090initFields;
PROCEDURE Span9090init9019090pO*(this: Span; l90base: Object);
  PROCEDURE ^ jif90N103523(): INTEGER;
  PROCEDURE ^ jif90N1035997(): INTEGER;
  PROCEDURE jif90N103523(): INTEGER;
  BEGIN
    IF (jgetf90outlineWidth9090cGDRichText(l90base) > 0) THEN RETURN jgetf90outline9090cGDRichText(l90base) ELSE RETURN (-1) END;
  END jif90N103523;
  PROCEDURE jif90N1035997(): INTEGER;
  BEGIN
    IF jgetf90shadow9090cGDRichText(l90base) THEN RETURN jgetf90shadowColor9090cGDRichText(l90base) ELSE RETURN (-1) END;
  END jif90N1035997;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Span9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90size := jgetf90size9090cGDRichText(l90base);
            IF jr90exc # NIL THEN RETURN END;
            this.f90color := jgetf90color9090cGDRichText(l90base);
            IF jr90exc # NIL THEN RETURN END;
            this.f90outline := jif90N103523();
            IF jr90exc # NIL THEN RETURN END;
            this.f90shadow := jif90N1035997();
            IF jr90exc # NIL THEN RETURN END;
            this.f90family := jgetf90family9090cGDRichText(l90base);
            IF jr90exc # NIL THEN RETURN END;
END Span9090init9019090pO;
(*jparams Span__new_1__pO GDRichText*)
PROCEDURE Span9090new9019090pO*(l90base: Object): Object;
  VAR this: Span;
BEGIN
    Span9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Span9090init9019090pO(this, l90base);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Span9090new9019090pO;
PROCEDURE Span9090init90b9019090pO*(this: Span; l90source90j1: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Span9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90style := jgetf90style9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90size := jgetf90size9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90family := jgetf90family9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90color := jgetf90color9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90spacing := jgetf90spacing9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90outline := jgetf90outline9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
            this.f90shadow := jgetf90shadow9090cSpan(l90source90j1);
            IF jr90exc # NIL THEN RETURN END;
END Span9090init90b9019090pO;
(*jparams Span__new_b_1__pO Span*)
PROCEDURE Span9090new90b9019090pO*(l90source90j1: Object): Object;
  VAR this: Span;
BEGIN
    Span9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Span9090init90b9019090pO(this, l90source90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Span9090new90b9019090pO;
(*jparams Span__s_color_1__pT String*)
PROCEDURE Span9090s90color9019090pT*(l90value: Object): INTEGER;
  VAR
    jsw90N104016: Object;
    jswcont90N104016: BOOLEAN;
BEGIN
    Span9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
            jswcont90N104016 := FALSE;
            jsw90N104016 := jm90toLowerCase9019090hO9090cString(l90value, Locale9090sget90ROOT());
            IF jr90exc # NIL THEN RETURN 0 END;
            LOOP
                IF FALSE THEN
                ELSIF (jsw90N104016 = jr90str("red")) THEN
                    RETURN 16711680;
                ELSIF (jsw90N104016 = jr90str("blue")) THEN
                    RETURN 255;
                ELSIF (jsw90N104016 = jr90str("green")) THEN
                    RETURN 32768;
                ELSIF (jsw90N104016 = jr90str("yellow")) THEN
                    RETURN 16776960;
                ELSIF (jsw90N104016 = jr90str("white")) THEN
                    RETURN 16777215;
                ELSIF (jsw90N104016 = jr90str("black")) THEN
                    RETURN 0;
                ELSE
                    RETURN GDRichText9090s90rgb9019090hT(l90value);
                END;
                IF jr90exc # NIL THEN RETURN 0 END;
                EXIT;
            END;
    RETURN 0;
END Span9090s90color9019090pT;
(*jparams Span__m_apply_1__pT_rZ String*)
PROCEDURE (VAR this: SpanDesc) m90apply9019090pT90rZ*(l90tag: Object): BOOLEAN;
  VAR
    l90equal: INTEGER;
    l90token: Object;
    l90value: Object;
    l90invalid: Object;
    jsw90N104524: Object;
    jswcont90N104524: BOOLEAN;
    jres90N104516: Object;
    jexc90N104516: Object;
    jtbrk90N104516: BOOLEAN;
    jtcont90N104516: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE ^ jif90N104370(): Object;
  PROCEDURE ^ jif90N104877(): Object;
  PROCEDURE ^ jtry90N104516();
  PROCEDURE jif90N104370(): Object;
  BEGIN
    IF (l90equal < 0) THEN RETURN l90tag ELSE RETURN jm90substring9029090hII9090cString(l90tag, 0, l90equal) END;
  END jif90N104370;
  PROCEDURE jif90N104877(): Object;
  BEGIN
    IF jm90equalsIgnoreCase9019090hT9090cString(jr90str("times"), l90value) THEN RETURN jr90str("Serif") ELSE RETURN l90value END;
  END jif90N104877;
  PROCEDURE jtry90N104516();
  BEGIN
                jswcont90N104524 := FALSE;
                jsw90N104524 := l90token;
                LOOP
                    IF FALSE THEN
                    ELSIF (jsw90N104524 = jr90str("b")) THEN
                        this.f90style := jr90borI(this.f90style, Font9090sget90BOLD());
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("i")) THEN
                        this.f90style := jr90borI(this.f90style, Font9090sget90ITALIC());
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("color")) THEN
                        this.f90color := Span9090s90color9019090hT(l90value);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("outline")) THEN
                        this.f90outline := Span9090s90color9019090hT(l90value);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("shadow")) THEN
                        this.f90shadow := Span9090s90color9019090hT(l90value);
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("font")) THEN
                        this.f90family := jif90N104877();
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("size")) THEN
                        this.f90size := Math9090s90min9029090hII(512, Math9090s90max9029090hII(1, Integer9090s90parseInt9019090hT(l90value)));
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSIF (jsw90N104524 = jr90str("spacing")) THEN
                        this.f90spacing := (Float9090s90parseFloat9019090hT(l90value) / jr90d2f(jr90d(Math9090s90max9029090hII(1, this.f90size))));
                        IF jr90exc # NIL THEN RETURN END;
                        EXIT;
                    ELSE
                        jretv := FALSE; jret := TRUE; RETURN;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                jretv := TRUE; jret := TRUE; RETURN;
  END jtry90N104516;
BEGIN
            l90equal := jm90indexOf9019090hC9090cString(l90tag, 61);
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90token := jif90N104370();
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90value := jm90substring9019090hI9090cString(l90tag, (l90equal + 1));
            IF jr90exc # NIL THEN RETURN FALSE END;
            jtbrk90N104516 := FALSE; jtcont90N104516 := FALSE; jres90N104516 := NIL;
            jtry90N104516(); jres90N104516 := jr90takeExc();
            IF jres90N104516 # NIL THEN
                jexc90N104516 := jr90excObj(jres90N104516);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jisa90IllegalArgumentException(jexc90N104516) THEN
                    l90invalid := jexc90N104516;
                RETURN FALSE;
                ELSE
                    jr90throw(jres90N104516);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jret THEN RETURN jretv END;
    RETURN FALSE;
END m90apply9019090pT90rZ;
(*jparams Span__m_attribute_1__pO_rV AttributedString*)
PROCEDURE (VAR this: SpanDesc) m90attribute9019090pO90rV*(l90text: Object);
  VAR
    l90font: Object;
BEGIN
            l90font := Font9090new9039090hTII(this.f90family, this.f90style, this.f90size);
            IF jr90exc # NIL THEN RETURN END;
            jm90addAttribute9049090hUUII9090cAttributedString(l90text, TextAttribute9090sget90FAMILY(), jm90getFamily9009090h9090cFont(l90font), this.f90begin, this.f90end);
            IF jr90exc # NIL THEN RETURN END;
            jm90addAttribute9049090hUFII9090cAttributedString(l90text, TextAttribute9090sget90SIZE(), jr90d2f(this.f90size), this.f90begin, this.f90end);
            IF jr90exc # NIL THEN RETURN END;
            jm90addAttribute9049090hIOII9090cAttributedString(l90text, TextAttribute9090sget90FOREGROUND(), Color9090new9019090hI(this.f90color), this.f90begin, this.f90end);
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isBold9009090h9090cFont(l90font) THEN
                jm90addAttribute9049090hUUII9090cAttributedString(l90text, TextAttribute9090sget90WEIGHT(), TextAttribute9090sget90WEIGHT90BOLD(), this.f90begin, this.f90end);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isItalic9009090h9090cFont(l90font) THEN
                jm90addAttribute9049090hUUII9090cAttributedString(l90text, TextAttribute9090sget90POSTURE(), TextAttribute9090sget90POSTURE90OBLIQUE(), this.f90begin, this.f90end);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90spacing # jr90d2f(jr90d(0.0E0))) THEN
                jm90addAttribute9049090hUFII9090cAttributedString(l90text, TextAttribute9090sget90TRACKING(), this.f90spacing, this.f90begin, this.f90end);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
END m90attribute9019090pO90rV;

(*jclass GDSwtRichText_Line extends Object*)
(*jouter GDSwtRichText_Line GDSwtRichText static*)
TYPE
  GDSwtRichText90Line* = POINTER TO GDSwtRichText90LineDesc;
  GDSwtRichText90LineDesc* = RECORD (ObjectDesc)
    f90layout*: Object;
    f90start*: INTEGER;
    f90baseline*: INTEGER;
  END;
VAR
  GDSwtRichText90Line9090sinit: BOOLEAN;
PROCEDURE GDSwtRichText90Line9090clinit*();
BEGIN
    IF GDSwtRichText90Line9090sinit THEN RETURN END;
    GDSwtRichText90Line9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSwtRichText90Line9090clinit;
PROCEDURE GDSwtRichText90Line9090initFields*(this: GDSwtRichText90Line);
BEGIN
END GDSwtRichText90Line9090initFields;
PROCEDURE GDSwtRichText90Line9090init9039090pOII*(this: GDSwtRichText90Line; l90layout: Object; l90start: INTEGER; l90baseline: INTEGER);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSwtRichText90Line9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90layout := l90layout;
            this.f90start := l90start;
            this.f90baseline := l90baseline;
END GDSwtRichText90Line9090init9039090pOII;
PROCEDURE GDSwtRichText90Line9090new9039090pOII*(l90layout: Object; l90start: INTEGER; l90baseline: INTEGER): Object;
  VAR this: GDSwtRichText90Line;
BEGIN
    GDSwtRichText90Line9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSwtRichText90Line9090init9039090pOII(this, l90layout, l90start, l90baseline);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtRichText90Line9090new9039090pOII;

(*jclass GDSwtRichText_Frame extends Object*)
(*jouter GDSwtRichText_Frame GDSwtRichText static*)
TYPE
  GDSwtRichText90Frame* = POINTER TO GDSwtRichText90FrameDesc;
  GDSwtRichText90FrameDesc* = RECORD (ObjectDesc)
    f90source*: Object;
    f90signature*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90pixels*: JIntArray;
  END;
VAR
  GDSwtRichText90Frame9090sinit: BOOLEAN;
PROCEDURE GDSwtRichText90Frame9090clinit*();
BEGIN
    IF GDSwtRichText90Frame9090sinit THEN RETURN END;
    GDSwtRichText90Frame9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDSwtRichText90Frame9090clinit;
PROCEDURE GDSwtRichText90Frame9090initFields*(this: GDSwtRichText90Frame);
BEGIN
END GDSwtRichText90Frame9090initFields;
PROCEDURE GDSwtRichText90Frame9090init9039090pOTI*(this: GDSwtRichText90Frame; l90style90j1: Object; l90source: Object; l90signature: INTEGER);
  VAR
    l90spans: Object;
    l90plain90j1: Object;
    l90text: Object;
    l90span: Object;
    l90lines: Object;
    l90measure: Object;
    l90top: INTEGER;
    l90widest: INTEGER;
    l90widthLimit: INTEGER;
    l90first: INTEGER;
    l90next90j1: INTEGER;
    l90layout: Object;
    l90image: Object;
    l90g: Object;
    l90spare: REAL;
    l90x: REAL;
    l90position: Object;
    l90start: INTEGER;
    l90end: INTEGER;
    l90glyphs: Object;
    l90selection: Object;
    l90distance: INTEGER;
    l90angle: LONGREAL;
    l90shadow90j1: Object;
    l90line: Object;
    jfi90N108138: INTEGER;
    jfit90N108138: Object;
    jfi90N10999907: INTEGER;
    jfit90N10999907: Object;
    jfi90N110255: INTEGER;
    jfit90N110255: Object;
    jres90N1099762: Object;
    jexc90N1099762: Object;
    jtbrk90N1099762: BOOLEAN;
    jtcont90N1099762: BOOLEAN;
  PROCEDURE ^ jif90N108088(): Object;
  PROCEDURE ^ jif90N1085599(): INTEGER;
  PROCEDURE ^ jif90N1089924(): INTEGER;
  PROCEDURE ^ jif90N1099510(): INTEGER;
  PROCEDURE ^ jif90N110065(): REAL;
  PROCEDURE ^ jif90N11009999(): REAL;
  PROCEDURE ^ jif90N1107990(): INTEGER;
  PROCEDURE ^ jif90N110860(): LONGREAL;
  PROCEDURE ^ jtry90N1099762();
  PROCEDURE jif90N108088(): Object;
  BEGIN
    IF jm90isEmpty9009090h9090cString(l90plain90j1) THEN RETURN jr90str(" ") ELSE RETURN l90plain90j1 END;
  END jif90N108088;
  PROCEDURE jif90N1085599(): INTEGER;
  BEGIN
    IF (jgetf90wrap9090cGDRichText(l90style90j1) > 0) THEN RETURN Math9090s90min9029090hII(jgetf90wrap9090cGDRichText(l90style90j1), 4096) ELSE RETURN 4096 END;
  END jif90N1085599;
  PROCEDURE jif90N1089924(): INTEGER;
  BEGIN
    IF (l90next90j1 < 0) THEN RETURN jm90length9009090h9090cString(l90plain90j1) ELSE RETURN l90next90j1 END;
  END jif90N1089924;
  PROCEDURE jif90N1099510(): INTEGER;
  BEGIN
    IF (jgetf90wrap9090cGDRichText(l90style90j1) > 0) THEN RETURN l90widthLimit ELSE RETURN l90widest END;
  END jif90N1099510;
  PROCEDURE jif90N110065(): REAL;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("center"), jgetf90align9090cGDRichText(l90style90j1)) THEN RETURN (l90spare / jr90d2f(jr90d(2.0E0))) ELSE RETURN jif90N11009999() END;
  END jif90N110065;
  PROCEDURE jif90N11009999(): REAL;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("right"), jgetf90align9090cGDRichText(l90style90j1)) THEN RETURN l90spare ELSE RETURN 0 END;
  END jif90N11009999;
  PROCEDURE jif90N1107990(): INTEGER;
  BEGIN
    IF jgetf90markup9090cGDRichText(l90style90j1) THEN RETURN 2 ELSE RETURN jgetf90distance9090cGDRichText(l90style90j1) END;
  END jif90N1107990;
  PROCEDURE jif90N110860(): LONGREAL;
  BEGIN
    IF jgetf90markup9090cGDRichText(l90style90j1) THEN RETURN (Math9090sget90PI() / jr90d(4.0D0)) ELSE RETURN Math9090s90toRadians9019090hD(jgetf90direction9090cGDRichText(l90style90j1)) END;
  END jif90N110860;
  PROCEDURE jtry90N1099762();
  BEGIN
                jm90setRenderingHint9029090hUU9090cGraphics2D(l90g, RenderingHints9090sget90KEY90ANTIALIASING(), RenderingHints9090sget90VALUE90ANTIALIAS90ON());
                IF jr90exc # NIL THEN RETURN END;
                jm90setRenderingHint9029090hUU9090cGraphics2D(l90g, RenderingHints9090sget90KEY90TEXT90ANTIALIASING(), RenderingHints9090sget90VALUE90TEXT90ANTIALIAS90ON());
                IF jr90exc # NIL THEN RETURN END;
                jfit90N10999907 := jm90iterator9009090h(l90lines);
                IF jr90exc # NIL THEN RETURN END;
                jfi90N10999907 := 0;
                LOOP
                    IF ~jm90hasNext9009090h9090cIterator(jfit90N10999907) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90line := jm90next9009090h9090cIterator(jfit90N10999907);
                    IF jr90exc # NIL THEN RETURN END;
                    l90layout := jgetf90layout9090cGDSwtRichText90Line(l90line);
                    IF jr90exc # NIL THEN RETURN END;
                    l90spare := ((this.f90width - 8) - jm90getAdvance9009090h9090cTextLayout(l90layout));
                    IF jr90exc # NIL THEN RETURN END;
                    l90x := (jr90d2f(jr90d(2)) + (jif90N110065()));
                    IF jr90exc # NIL THEN RETURN END;
                    l90position := AffineTransform9090s90getTranslateInstance9029090hFI(l90x, jgetf90baseline9090cGDSwtRichText90Line(l90line));
                    IF jr90exc # NIL THEN RETURN END;
                    jfit90N110255 := jm90iterator9009090h(l90spans);
                    IF jr90exc # NIL THEN RETURN END;
                    jfi90N110255 := 0;
                    LOOP
                        IF ~jm90hasNext9009090h9090cIterator(jfit90N110255) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        LOOP
                            l90span := jm90next9009090h9090cIterator(jfit90N110255);
                            IF jr90exc # NIL THEN RETURN END;
                        IF ((jgetf90shadow9090cSpan(l90span) < 0) & (jgetf90outline9090cSpan(l90span) < 0)) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90start := Math9090s90max9029090hII(0, (jgetf90begin9090cSpan(l90span) - jgetf90start9090cGDSwtRichText90Line(l90line)));
                        IF jr90exc # NIL THEN RETURN END;
                        l90end := Math9090s90min9029090hII(jm90getCharacterCount9009090h9090cTextLayout(l90layout), (jgetf90end9090cSpan(l90span) - jgetf90start9090cGDSwtRichText90Line(l90line)));
                        IF jr90exc # NIL THEN RETURN END;
                        IF (l90start >= l90end) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90glyphs := jm90getOutline9019090hO9090cTextLayout(l90layout, l90position);
                        IF jr90exc # NIL THEN RETURN END;
                        l90selection := jm90createTransformedShape9019090hU9090cAffineTransform(l90position, jm90getLogicalHighlightShape9029090hII9090cTextLayout(l90layout, l90start, l90end));
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setClip9019090hO9090cGraphics2D(l90g, l90selection);
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90shadow9090cSpan(l90span) >= 0) THEN
                            l90distance := jif90N1107990();
                            IF jr90exc # NIL THEN RETURN END;
                            l90angle := jif90N110860();
                            IF jr90exc # NIL THEN RETURN END;
                            l90shadow90j1 := AffineTransform9090s90getTranslateInstance9029090hDD((jr90d(jr90d(l90distance)) * Math9090s90cos9019090hD(l90angle)), (jr90d(jr90d(l90distance)) * Math9090s90sin9019090hD(l90angle)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90setColor9019090hO9090cGraphics2D(l90g, Color9090new9019090hI(jgetf90shadow9090cSpan(l90span)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90fill9019090hU9090cGraphics2D(l90g, jm90createTransformedShape9019090hO9090cAffineTransform(l90shadow90j1, l90glyphs));
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jgetf90outline9090cSpan(l90span) >= 0) THEN
                            jm90setColor9019090hO9090cGraphics2D(l90g, Color9090new9019090hI(jgetf90outline9090cSpan(l90span)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90setStroke9019090hO9090cGraphics2D(l90g, BasicStroke9090new9019090hF((jr90d2f(jr90d(Math9090s90max9029090hII(1, jgetf90outlineWidth9090cGDRichText(l90style90j1)))) * 2.0E0)));
                            IF jr90exc # NIL THEN RETURN END;
                            jm90draw9019090hO9090cGraphics2D(l90g, l90glyphs);
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        jm90setClip9019090hN9090cGraphics2D(l90g, NIL);
                        IF jr90exc # NIL THEN RETURN END;
                            EXIT;
                        END;
                    END;
                    jm90draw9039090hOFI9090cTextLayout(l90layout, l90g, l90x, jgetf90baseline9090cGDSwtRichText90Line(l90line));
                    IF jr90exc # NIL THEN RETURN END;
                END;
  END jtry90N1099762;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDSwtRichText90Frame9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90source := l90source;
            this.f90signature := l90signature;
            l90spans := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90plain90j1 := GDSwtRichText9090s90parse9039090hTOO(l90source, l90style90j1, l90spans);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90drawnStyles9090cGDRichText(l90style90j1), jm90size9009090h9090cArrayList(l90spans));
            IF jr90exc # NIL THEN RETURN END;
            l90text := AttributedString9090new9019090hT(jif90N108088());
            IF jr90exc # NIL THEN RETURN END;
            jfit90N108138 := jm90iterator9009090h(l90spans);
            IF jr90exc # NIL THEN RETURN END;
            jfi90N108138 := 0;
            LOOP
                IF ~jm90hasNext9009090h9090cIterator(jfit90N108138) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90span := jm90next9009090h9090cIterator(jfit90N108138);
                IF jr90exc # NIL THEN RETURN END;
                jm90attribute9019090hO9090cSpan(l90span, l90text);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jm90isEmpty9009090h9090cString(l90plain90j1) THEN
                jm90addAttribute9029090hIO9090cAttributedString(l90text, TextAttribute9090sget90FONT(), Font9090new9039090hTII(jgetf90family9090cGDRichText(l90style90j1), Font9090sget90PLAIN(), jgetf90size9090cGDRichText(l90style90j1)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90lines := ArrayList9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90measure := LineBreakMeasurer9090new9029090hUO(jm90getIterator9009090h9090cAttributedString(l90text), GDSwtRichText9090sget90CONTEXT());
            IF jr90exc # NIL THEN RETURN END;
            l90top := 2;
            l90widest := 1;
            l90widthLimit := jif90N1085599();
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                IF ~(((jm90getPosition9009090h9090cLineBreakMeasurer(l90measure) < jm90length9009090h9090cString(l90plain90j1)) & (l90top < 4096))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                l90first := jm90getPosition9009090h9090cLineBreakMeasurer(l90measure);
                IF jr90exc # NIL THEN RETURN END;
                IF (jm90charAt9019090hI9090cString(l90plain90j1, l90first) = 10) THEN
                    jm90setPosition9019090hI9090cLineBreakMeasurer(l90measure, (l90first + 1));
                    IF jr90exc # NIL THEN RETURN END;
                    l90top := (l90top + jgetf90size9090cGDRichText(l90style90j1));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90next90j1 := jm90indexOf9029090hCI9090cString(l90plain90j1, 10, l90first);
                IF jr90exc # NIL THEN RETURN END;
                l90layout := jm90nextLayout9039090hIIZ9090cLineBreakMeasurer(l90measure, l90widthLimit, jif90N1089924(), FALSE);
                IF jr90exc # NIL THEN RETURN END;
                l90top := (l90top + jr90d2i(Math9090s90ceil9019090hI(jm90getAscent9009090h9090cTextLayout(l90layout))));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cArrayList(l90lines, GDSwtRichText90Line9090new9039090hOII(l90layout, l90first, l90top));
                IF jr90exc # NIL THEN RETURN END;
                l90widest := Math9090s90max9029090hII(l90widest, jr90d2i(Math9090s90ceil9019090hU(jm90getAdvance9009090h9090cTextLayout(l90layout))));
                IF jr90exc # NIL THEN RETURN END;
                l90top := (l90top + jr90d2i(Math9090s90ceil9019090hI((jm90getDescent9009090h9090cTextLayout(l90layout) + jm90getLeading9009090h9090cTextLayout(l90layout)))));
                IF jr90exc # NIL THEN RETURN END;
                IF (l90next90j1 = jm90getPosition9009090h9090cLineBreakMeasurer(l90measure)) THEN
                    jm90setPosition9019090hI9090cLineBreakMeasurer(l90measure, (l90next90j1 + 1));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
            END;
            jr90setget(jgetf90drawnLines9090cGDRichText(l90style90j1), jm90size9009090h9090cArrayList(l90lines));
            IF jr90exc # NIL THEN RETURN END;
            this.f90width := Math9090s90min9029090hII(4104, ((jif90N1099510()) + 8));
            IF jr90exc # NIL THEN RETURN END;
            this.f90height := Math9090s90min9029090hII(4104, (l90top + 6));
            IF jr90exc # NIL THEN RETURN END;
            l90image := BufferedImage9090new9039090hIIU(this.f90width, this.f90height, BufferedImage9090sget90TYPE90INT90ARGB());
            IF jr90exc # NIL THEN RETURN END;
            l90g := jm90createGraphics9009090h9090cBufferedImage(l90image);
            IF jr90exc # NIL THEN RETURN END;
            jtbrk90N1099762 := FALSE; jtcont90N1099762 := FALSE; jres90N1099762 := NIL;
            jtry90N1099762(); jres90N1099762 := jr90takeExc();
            IF jres90N1099762 # NIL THEN
                jexc90N1099762 := jr90excObj(jres90N1099762);
                IF jr90exc # NIL THEN RETURN END;
                IF TRUE THEN
                jm90dispose9009090h9090cGraphics2D(l90g);
                IF jr90exc # NIL THEN RETURN END;
                    jr90throw(jres90N1099762);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
                jm90dispose9009090h9090cGraphics2D(l90g);
                IF jr90exc # NIL THEN RETURN END;
            this.f90pixels := jr90toIntArray(jm90getData9009090h9090cDataBufferInt((jcast90DataBufferInt(jm90getDataBuffer9009090h(jm90getRaster9009090h9090cBufferedImage(l90image))))));
            IF jr90exc # NIL THEN RETURN END;
END GDSwtRichText90Frame9090init9039090pOTI;
PROCEDURE GDSwtRichText90Frame9090new9039090pOTI*(l90style90j1: Object; l90source: Object; l90signature: INTEGER): Object;
  VAR this: GDSwtRichText90Frame;
BEGIN
    GDSwtRichText90Frame9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDSwtRichText90Frame9090init9039090pOTI(this, l90style90j1, l90source, l90signature);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDSwtRichText90Frame9090new9039090pOTI;

