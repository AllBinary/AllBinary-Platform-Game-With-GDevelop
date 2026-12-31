(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRichText extends Object*)
TYPE
  GDRichText* = POINTER TO GDRichTextDesc;
  GDRichTextDesc* = RECORD (ObjectDesc)
    f90markup*: BOOLEAN;
    f90family*: Object;
    f90align*: Object;
    f90size*: INTEGER;
    f90fontScale*: LONGREAL;
    f90fontPixels*: LONGREAL;
    f90naturalWrap*: LONGREAL;
    f90wrap*: INTEGER;
    f90color*: INTEGER;
    f90outline*: INTEGER;
    f90outlineWidth*: INTEGER;
    f90shadow*: BOOLEAN;
    f90shadowColor*: INTEGER;
    f90distance*: INTEGER;
    f90direction*: LONGREAL;
    f90drawnLines*: INTEGER;
    f90drawnStyles*: INTEGER;
  END;
VAR
  GDRichText9090sinit: BOOLEAN;
  GDRichText9090sv90NONE*: Object;
  GDRichText9090sv90renderer*: Object;
PROCEDURE GDRichText9090sget90NONE*(): Object; BEGIN GDRichText9090clinit(); RETURN GDRichText9090sv90NONE END GDRichText9090sget90NONE;
PROCEDURE GDRichText9090sset90NONE*(v: Object): Object; BEGIN GDRichText9090clinit(); GDRichText9090sv90NONE := v; RETURN v END GDRichText9090sset90NONE;
PROCEDURE GDRichText9090sget90renderer*(): Object; BEGIN GDRichText9090clinit(); RETURN GDRichText9090sv90renderer END GDRichText9090sget90renderer;
PROCEDURE GDRichText9090sset90renderer*(v: Object): Object; BEGIN GDRichText9090clinit(); GDRichText9090sv90renderer := v; RETURN v END GDRichText9090sset90renderer;
PROCEDURE GDRichText9090clinit*();
BEGIN
    IF GDRichText9090sinit THEN RETURN END;
    GDRichText9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRichText9090sv90NONE := GDRichText9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDRichText9090sv90renderer := GDRichText90Renderer9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRichText9090clinit;
PROCEDURE GDRichText9090initFields*(this: GDRichText);
BEGIN
    this.f90family := jr90str("Arial");
    IF jr90exc # NIL THEN RETURN END;
    this.f90align := jr90str("left");
    IF jr90exc # NIL THEN RETURN END;
    this.f90size := 24;
    this.f90fontScale := 1.0D0;
    this.f90fontPixels := 24.0D0;
    this.f90color := 16777215;
END GDRichText9090initFields;
PROCEDURE GDRichText9090init9009090p*(this: GDRichText);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRichText9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRichText9090init9009090p;
PROCEDURE GDRichText9090new9009090p*(): Object;
  VAR this: GDRichText;
BEGIN
    GDRichText9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRichText9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRichText9090new9009090p;
(*jparams GDRichText__s_install_1__pO GDRichText_Renderer*)
PROCEDURE GDRichText9090s90install9019090pO*(l90renderer: Object);
BEGIN
    GDRichText9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDRichText9090sget90renderer(), l90renderer);
        IF jr90exc # NIL THEN RETURN END;
END GDRichText9090s90install9019090pO;
PROCEDURE (VAR this: GDRichTextDesc) m90refreshDimensions9009090p90rV*();
BEGIN
        this.f90size := Math9090s90max9029090hII(1, jr90l2i(Math9090s90round9019090hD((this.f90fontPixels * this.f90fontScale))));
        IF jr90exc # NIL THEN RETURN END;
        this.f90wrap := Math9090s90max9029090hII(0, jr90l2i(Math9090s90round9019090hD((this.f90naturalWrap * this.f90fontScale))));
        IF jr90exc # NIL THEN RETURN END;
END m90refreshDimensions9009090p90rV;
(*jparams GDRichText__m_configure_5__pTTIII_rV String,String,_,_,_*)
PROCEDURE (VAR this: GDRichTextDesc) m90configure9059090pTTIII90rV*(l90font: Object; l90alignment: Object; l90fontSize: INTEGER; l90color: INTEGER; l90width: INTEGER);
BEGIN
        this.f90markup := TRUE;
        this.f90family := l90font;
        this.f90align := l90alignment;
        this.f90size := l90fontSize;
        this.f90fontPixels := jr90d(l90fontSize);
        IF jr90exc # NIL THEN RETURN END;
        this.f90naturalWrap := jr90d(l90width);
        IF jr90exc # NIL THEN RETURN END;
        this.f90color := l90color;
        this.f90wrap := l90width;
END m90configure9059090pTTIII90rV;
(*jparams GDRichText__m_configureOutlined_6__pTIIITI_rV String,_,_,_,String,_*)
PROCEDURE (VAR this: GDRichTextDesc) m90configureOutlined9069090pTIIITI90rV*(l90alignment: Object; l90fontSize: INTEGER; l90color: INTEGER; l90width: INTEGER; l90strokeColor: Object; l90strokeWidth: INTEGER);
BEGIN
        GDRichText9090u90configure9059090hTTIII(this.jself, this.f90family, l90alignment, l90fontSize, l90color, l90width);
        IF jr90exc # NIL THEN RETURN END;
        this.f90markup := FALSE;
        this.f90outline := GDRichText9090s90rgb9019090hT(l90strokeColor);
        IF jr90exc # NIL THEN RETURN END;
        this.f90outlineWidth := l90strokeWidth;
END m90configureOutlined9069090pTIIITI90rV;
(*jparams GDRichText__s_rgb_1__pT String*)
PROCEDURE GDRichText9090s90rgb9019090pT*(l90value: Object): INTEGER;
  VAR
    l90first: INTEGER;
    l90last: INTEGER;
BEGIN
    GDRichText9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        IF jm90startsWith9019090hT9090cString(l90value, jr90str("#")) THEN
            RETURN Integer9090s90parseInt9029090hTI(jm90substring9019090hI9090cString(l90value, 1), 16);
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90first := jm90indexOf9019090hC9090cString(l90value, 59);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90last := jm90lastIndexOf9019090hC9090cString(l90value, 59);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF ((l90first <= 0) OR (l90first = l90last)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(l90value));
            IF jr90exc # NIL THEN RETURN 0 END;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90borI(jr90borI((jr90ishl(Integer9090s90parseInt9019090hT(jm90substring9029090hII9090cString(l90value, 0, l90first)), 16)), (jr90ishl(Integer9090s90parseInt9019090hT(jm90substring9029090hII9090cString(l90value, (l90first + 1), l90last)), 8))), Integer9090s90parseInt9019090hT(jm90substring9019090hI9090cString(l90value, (l90last + 1))));
    RETURN 0;
END GDRichText9090s90rgb9019090pT;
(*jparams GDRichText__m_paint_4__pOOII_rZ Graphics,GDGameLayer,_,_*)
PROCEDURE (VAR this: GDRichTextDesc) m90paint9049090pOOII90rZ*(l90graphics: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
BEGIN
        RETURN jm90paint9059090hOOOII9090cGDRichText90Renderer(GDRichText9090sget90renderer(), this.jself, l90graphics, l90layer, l90x, l90y);
    RETURN FALSE;
END m90paint9049090pOOII90rZ;

(*jclass GDRichText_Renderer extends Object*)
(*jouter GDRichText_Renderer GDRichText static*)
TYPE
  GDRichText90Renderer* = POINTER TO GDRichText90RendererDesc;
  GDRichText90RendererDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDRichText90Renderer9090sinit: BOOLEAN;
PROCEDURE GDRichText90Renderer9090clinit*();
BEGIN
    IF GDRichText90Renderer9090sinit THEN RETURN END;
    GDRichText90Renderer9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRichText90Renderer9090clinit;
PROCEDURE GDRichText90Renderer9090initFields*(this: GDRichText90Renderer);
BEGIN
END GDRichText90Renderer9090initFields;
PROCEDURE GDRichText90Renderer9090init9009090p*(this: GDRichText90Renderer);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRichText90Renderer9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRichText90Renderer9090init9009090p;
PROCEDURE GDRichText90Renderer9090new9009090p*(): Object;
  VAR this: GDRichText90Renderer;
BEGIN
    GDRichText90Renderer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRichText90Renderer9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRichText90Renderer9090new9009090p;
(*jparams GDRichText_Renderer__m_paint_5__pOOOII_rZ GDRichText,Graphics,GDGameLayer,_,_*)
PROCEDURE (VAR this: GDRichText90RendererDesc) m90paint9059090pOOOII90rZ*(l90style: Object; l90graphics: Object; l90layer: Object; l90x: INTEGER; l90y: INTEGER): BOOLEAN;
BEGIN
            RETURN FALSE;
    RETURN FALSE;
END m90paint9059090pOOOII90rZ;

