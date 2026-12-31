(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDWorldImage extends Object*)
TYPE
  GDWorldImage* = POINTER TO GDWorldImageDesc;
  GDWorldImageDesc* = RECORD (ObjectDesc)
    f90source*: Object;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90original*: JIntArray;
    f90suppliedFrame*: BOOLEAN;
    f90rotated*: JIntArray;
    f90lastWidth*: INTEGER;
    f90lastHeight*: INTEGER;
    f90lastAngle*: INTEGER;
    f90panelPixels*: JIntArray;
    f90panelWidth*: INTEGER;
    f90panelHeight*: INTEGER;
    f90panelBorders*: JIntArray;
    f90tiledPanel*: BOOLEAN;
    f90lastAlpha*: INTEGER;
    f90translucent*: JObjArray;
    f90repeated*: JObjArray;
    f90lastTint*: INTEGER;
  END;
VAR
  GDWorldImage9090sinit: BOOLEAN;
  GDWorldImage9090sv90loader*: Object;
PROCEDURE GDWorldImage9090sget90loader*(): Object; BEGIN GDWorldImage9090clinit(); RETURN GDWorldImage9090sv90loader END GDWorldImage9090sget90loader;
PROCEDURE GDWorldImage9090sset90loader*(v: Object): Object; BEGIN GDWorldImage9090clinit(); GDWorldImage9090sv90loader := v; RETURN v END GDWorldImage9090sset90loader;
PROCEDURE GDWorldImage9090clinit*();
BEGIN
    IF GDWorldImage9090sinit THEN RETURN END;
    GDWorldImage9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDWorldImage9090sv90loader := Source9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDWorldImage9090clinit;
PROCEDURE GDWorldImage9090initFields*(this: GDWorldImage);
BEGIN
    this.f90original := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90rotated := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastAngle := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90panelPixels := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90panelBorders := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastAlpha := 255;
    this.f90translucent := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90repeated := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastTint := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDWorldImage9090initFields;
PROCEDURE (VAR this: GDWorldImageDesc) m90setFrame9019090pAI90rV*(l90pixels: JIntArray);
BEGIN
        IF (jr90alen(l90pixels) # (this.f90width * this.f90height)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Incorrect frame dimensions")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90original) # jr90alen(l90pixels)) THEN
            this.f90original := jr90newIntArray(jr90alen(l90pixels));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        System9090s90arraycopy9059090hAIIAIII(l90pixels, 0, this.f90original, 0, jr90alen(l90pixels));
        IF jr90exc # NIL THEN RETURN END;
        this.f90suppliedFrame := TRUE;
        this.f90lastAngle := (-1);
        IF jr90exc # NIL THEN RETURN END;
END m90setFrame9019090pAI90rV;
(*jparams GDWorldImage__s_install_1__pO Source*)
PROCEDURE GDWorldImage9090s90install9019090pO*(l90loader: Object);
BEGIN
    GDWorldImage9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDWorldImage9090sget90loader(), l90loader);
        IF jr90exc # NIL THEN RETURN END;
END GDWorldImage9090s90install9019090pO;
(*jparams GDWorldImage__s_load_1__pT String*)
PROCEDURE GDWorldImage9090s90load9019090pT*(l90resource: Object): Object;
BEGIN
    GDWorldImage9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90load9019090hT9090cSource(GDWorldImage9090sget90loader(), l90resource);
    RETURN NIL;
END GDWorldImage9090s90load9019090pT;
PROCEDURE GDWorldImage9090init9019090pT*(this: GDWorldImage; l90resource: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDWorldImage9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90source := GDWorldImage9090s90load9019090hT(l90resource);
        IF jr90exc # NIL THEN RETURN END;
        this.f90width := jm90getWidth9009090h9090cImage(this.f90source);
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jm90getHeight9009090h9090cImage(this.f90source);
        IF jr90exc # NIL THEN RETURN END;
END GDWorldImage9090init9019090pT;
(*jparams GDWorldImage__new_1__pT String*)
PROCEDURE GDWorldImage9090new9019090pT*(l90resource: Object): Object;
  VAR this: GDWorldImage;
BEGIN
    GDWorldImage9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWorldImage9090init9019090pT(this, l90resource);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWorldImage9090new9019090pT;
PROCEDURE (VAR this: GDWorldImageDesc) m90getSource9009090p90rO*(): Object;
BEGIN
        RETURN this.f90source;
    RETURN NIL;
END m90getSource9009090p90rO;
PROCEDURE GDWorldImage9090init9019090pO*(this: GDWorldImage; l90image: Object);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDWorldImage9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90source := l90image;
        this.f90width := jm90getWidth9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jm90getHeight9009090h9090cImage(l90image);
        IF jr90exc # NIL THEN RETURN END;
END GDWorldImage9090init9019090pO;
(*jparams GDWorldImage__new_1__pO Image*)
PROCEDURE GDWorldImage9090new9019090pO*(l90image: Object): Object;
  VAR this: GDWorldImage;
BEGIN
    GDWorldImage9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDWorldImage9090init9019090pO(this, l90image);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDWorldImage9090new9019090pO;
(*jparams GDWorldImage__m_filter_3__pTII_rO String,_,_*)
PROCEDURE (VAR this: GDWorldImageDesc) m90filter9039090pTII90rO*(l90type: Object; l90amount: INTEGER; l90color: INTEGER): Object;
  VAR
    l90pixels: JIntArray;
    l90result: JIntArray;
    l90size: INTEGER;
    l90pixelate: BOOLEAN;
    l90index: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
    l90sx: INTEGER;
    l90sy: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        l90pixels := jr90newIntArray((this.f90width * this.f90height));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90result := jr90newIntArray(jr90alen(l90pixels));
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90getRGB9079090hAIIIIIII9090cImage(this.f90source, l90pixels, 0, this.f90width, 0, 0, this.f90width, this.f90height);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := Math9090s90max9029090hII(1, Math9090s90min9029090hII(l90amount, Math9090s90max9029090hII(this.f90width, this.f90height)));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90pixelate := jm90equals9019090hT9090cString(l90type, jr90str("Pixelate"));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90y := 0;
        WHILE (l90y < this.f90height) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90x := 0;
        LOOP
                IF ~((l90x < this.f90width)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN NIL END;
                LOOP
                l90index := ((l90y * this.f90width) + l90x);
                IF jr90exc # NIL THEN RETURN NIL END;
                IF l90pixelate THEN
                    l90sx := Math9090s90min9029090hII((this.f90width - 1), ((jr90idiv(l90x, l90size) * l90size) + jr90idiv(l90size, 2)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90sy := Math9090s90min9029090hII((this.f90height - 1), ((jr90idiv(l90y, l90size) * l90size) + jr90idiv(l90size, 2)));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90result.a[l90index] := l90pixels.a[((l90sy * this.f90width) + l90sx)];
                    IF jr90exc # NIL THEN RETURN NIL END;
                ELSE
                    l90result.a[l90index] := l90pixels.a[l90index];
                    IF ((jr90iushr(l90pixels.a[l90index], 24)) > 0) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90row := Math9090s90max9029090hII(0, (l90y - l90size));
                    IF jr90exc # NIL THEN RETURN NIL END;
        LOOP
                        IF ~((l90row <= Math9090s90min9029090hII((this.f90height - 1), (l90y + l90size)))) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN NIL END;
                        l90col := Math9090s90max9029090hII(0, (l90x - l90size));
                        IF jr90exc # NIL THEN RETURN NIL END;
        LOOP
                            IF ~((l90col <= Math9090s90min9029090hII((this.f90width - 1), (l90x + l90size)))) THEN EXIT END;
                            IF jr90exc # NIL THEN RETURN NIL END;
                            IF ((((((l90col - l90x)) * ((l90col - l90x))) + (((l90row - l90y)) * ((l90row - l90y)))) <= (l90size * l90size)) & ((jr90iushr(l90pixels.a[((l90row * this.f90width) + l90col)], 24)) > 0)) THEN
                                l90result.a[l90index] := l90color;
                                EXIT;
                            END;
                            IF jr90exc # NIL THEN RETURN NIL END;
            l90col := l90col + 1;
                        END;
                        IF (l90result.a[l90index] = l90color) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN NIL END;
            l90row := l90row + 1;
                    END;
                END;
                    EXIT;
                END;
            l90x := l90x + 1;
            END;
            l90y := l90y + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDWorldImage9090new9019090hO(Image9090s90createRGBImage9049090hAIIIZ(l90result, this.f90width, this.f90height, TRUE));
    RETURN NIL;
END m90filter9039090pTII90rO;
PROCEDURE GDWorldImage9090s90panelCoordinate9069090pIIIIIZ*(l90position: INTEGER; l90span: INTEGER; l90sourceSpan: INTEGER; l90start: INTEGER; l90end: INTEGER; l90tiled: BOOLEAN): INTEGER;
  VAR
    l90first: INTEGER;
    l90last: INTEGER;
    l90center: INTEGER;
  PROCEDURE jif90N74162(): INTEGER;
  BEGIN
    IF l90tiled THEN RETURN jr90irem(((l90position - l90first)), l90center) ELSE RETURN jr90idiv((((l90position - l90first)) * l90center), (((l90span - l90first) - l90last))) END;
  END jif90N74162;
BEGIN
    GDWorldImage9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        l90first := Math9090s90max9029090hII(0, Math9090s90min9029090hII(l90start, Math9090s90min9029090hII(l90sourceSpan, l90span)));
        IF jr90exc # NIL THEN RETURN 0 END;
        l90last := Math9090s90max9029090hII(0, Math9090s90min9029090hII(l90end, (Math9090s90min9029090hII(l90sourceSpan, l90span) - l90first)));
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90position < l90first) THEN
            RETURN l90position;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90position >= (l90span - l90last)) THEN
            RETURN (l90sourceSpan - ((l90span - l90position)));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90center := ((l90sourceSpan - l90first) - l90last);
        IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90center <= 0) THEN
            RETURN Math9090s90min9029090hII(l90first, (l90sourceSpan - 1));
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN (l90first + (jif90N74162()));
    RETURN 0;
END GDWorldImage9090s90panelCoordinate9069090pIIIIIZ;
(*jparams GDWorldImage__m_panel_7__pOIIIIAIZ_rV Graphics,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDWorldImageDesc) m90panel9079090pOIIIIAIZ90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90w: INTEGER; l90h: INTEGER; l90borders: JIntArray; l90tiled: BOOLEAN);
  VAR
    l90sy: INTEGER;
    l90sx: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
BEGIN
        IF (((l90w <= 0) OR (l90h <= 0)) OR ((l90w * l90h) > jr90long(4194304))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((this.f90panelWidth # l90w) OR (this.f90panelHeight # l90h)) OR (this.f90panelBorders # l90borders)) OR (this.f90tiledPanel # l90tiled)) THEN
            IF (jr90alen(this.f90original) = 0) THEN
                this.f90original := jr90newIntArray((this.f90width * this.f90height));
                IF jr90exc # NIL THEN RETURN END;
                jm90getRGB9079090hAIIIIIII9090cImage(this.f90source, this.f90original, 0, this.f90width, 0, 0, this.f90width, this.f90height);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jr90alen(this.f90panelPixels) # (l90w * l90h)) THEN
                this.f90panelPixels := jr90newIntArray((l90w * l90h));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := 0;
            WHILE (l90row < l90h) DO
                IF jr90exc # NIL THEN RETURN END;
                l90sy := GDWorldImage9090s90panelCoordinate9069090hIIIIIZ(l90row, l90h, this.f90height, l90borders.a[1], l90borders.a[3], l90tiled);
                IF jr90exc # NIL THEN RETURN END;
                l90col := 0;
            WHILE (l90col < l90w) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90sx := GDWorldImage9090s90panelCoordinate9069090hIIIIIZ(l90col, l90w, this.f90width, l90borders.a[0], l90borders.a[2], l90tiled);
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90panelPixels.a[((l90row * l90w) + l90col)] := this.f90original.a[((l90sy * this.f90width) + l90sx)];
                    IF jr90exc # NIL THEN RETURN END;
                l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90panelWidth := l90w;
            this.f90panelHeight := l90h;
            this.f90panelBorders := l90borders;
            this.f90tiledPanel := l90tiled;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90panelPixels, 0, l90w, l90x, l90y, l90w, l90h, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90panel9079090pOIIIIAIZ90rV;
PROCEDURE (VAR this: GDWorldImageDesc) m90tileImage9019090pI90rO*(l90opacity: INTEGER): Object;
  VAR
    l90tinted: JIntArray;
    l90alpha: INTEGER;
    l90i: INTEGER;
BEGIN
        IF (l90opacity >= 255) THEN
            RETURN this.f90source;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (this.f90lastAlpha # l90opacity) THEN
            l90tinted := jr90newIntArray((this.f90width * this.f90height));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90getRGB9079090hAIIIIIII9090cImage(this.f90source, l90tinted, 0, this.f90width, 0, 0, this.f90width, this.f90height);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90i := 0;
            WHILE (l90i < jr90alen(l90tinted)) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90alpha := jr90idiv(((jr90iushr(l90tinted.a[l90i], 24)) * l90opacity), 255);
                IF jr90exc # NIL THEN RETURN NIL END;
                l90tinted.a[l90i] := jr90borI((jr90bandI(l90tinted.a[l90i], 16777215)), (jr90ishl(l90alpha, 24)));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90translucent := jr90putObj(jr90newObjArray(1), 0, Image9090s90createRGBImage9049090hAIIIZ(l90tinted, this.f90width, this.f90height, TRUE));
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90lastAlpha := l90opacity;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.f90translucent.a[0];
    RETURN NIL;
END m90tileImage9019090pI90rO;
PROCEDURE (VAR this: GDWorldImageDesc) m90repeatedTile9009090p90rO*(): Object;
  VAR
    l90width: INTEGER;
    l90height: INTEGER;
    l90sourcePixels: JIntArray;
    l90pixels: JIntArray;
    l90x: INTEGER;
    l90y: INTEGER;
BEGIN
        IF (jr90alen(this.f90repeated) = 0) THEN
            l90width := (jr90idiv(256, this.f90width) * this.f90width);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90height := (jr90idiv(256, this.f90height) * this.f90height);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90sourcePixels := jr90newIntArray((this.f90width * this.f90height));
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90getRGB9079090hAIIIIIII9090cImage(this.f90source, l90sourcePixels, 0, this.f90width, 0, 0, this.f90width, this.f90height);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90pixels := jr90newIntArray((l90width * l90height));
            IF jr90exc # NIL THEN RETURN NIL END;
            l90y := 0;
            WHILE (l90y < l90height) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                l90x := 0;
            WHILE (l90x < l90width) DO
                IF jr90exc # NIL THEN RETURN NIL END;
                    System9090s90arraycopy9059090hAIIAIII(l90sourcePixels, ((jr90irem(l90y, this.f90height)) * this.f90width), l90pixels, ((l90y * l90width) + l90x), this.f90width);
                    IF jr90exc # NIL THEN RETURN NIL END;
                l90x := (l90x + this.f90width);
                IF jr90exc # NIL THEN RETURN NIL END;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90y := l90y + 1;
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            this.f90repeated := jr90putObj(jr90newObjArray(1), 0, Image9090s90createRGBImage9049090hAIIIZ(l90pixels, l90width, l90height, TRUE));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN this.f90repeated.a[0];
    RETURN NIL;
END m90repeatedTile9009090p90rO;
(*jparams GDWorldImage__m_tile_8__pOIIIIIII_rV Graphics,_,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDWorldImageDesc) m90tile9089090pOIIIIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90w: INTEGER; l90h: INTEGER; l90offsetX: INTEGER; l90offsetY: INTEGER; l90opacity: INTEGER);
  VAR
    l90repeat: BOOLEAN;
    l90tile: Object;
    l90tileWidth: INTEGER;
    l90tileHeight: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90sy: INTEGER;
    l90rows: INTEGER;
    l90sx: INTEGER;
    l90columns: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N779941(): Object;
  PROCEDURE ^ jif90N779955(): Object;
  PROCEDURE jif90N779941(): Object;
  BEGIN
    IF this.f90suppliedFrame THEN RETURN this.f90source ELSE RETURN jif90N779955() END;
  END jif90N779941;
  PROCEDURE jif90N779955(): Object;
  BEGIN
    IF l90repeat THEN RETURN GDWorldImage9090u90repeatedTile9009090h(this.jself) ELSE RETURN GDWorldImage9090u90tileImage9019090hI(this.jself, l90opacity) END;
  END jif90N779955;
BEGIN
        IF (l90opacity <= 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90repeat := (((((((~this.f90suppliedFrame) & (l90opacity >= 255)) & (this.f90width > 0)) & (this.f90height > 0)) & (this.f90width <= 128)) & (this.f90height <= 128)) & ((l90w * l90h) > (jr90long(256) * 256)));
        IF jr90exc # NIL THEN RETURN END;
        l90tile := jif90N779941();
        IF jr90exc # NIL THEN RETURN END;
        l90tileWidth := jm90getWidth9009090h9090cImage(l90tile);
        IF jr90exc # NIL THEN RETURN END;
        l90tileHeight := jm90getHeight9009090h9090cImage(l90tile);
        IF jr90exc # NIL THEN RETURN END;
        l90left := Math9090s90max9029090hII(l90x, jm90getClipX9009090h9090cGraphics(l90graphics));
        IF jr90exc # NIL THEN RETURN END;
        l90top := Math9090s90max9029090hII(l90y, jm90getClipY9009090h9090cGraphics(l90graphics));
        IF jr90exc # NIL THEN RETURN END;
        l90right := Math9090s90min9029090hII((l90x + l90w), (jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)));
        IF jr90exc # NIL THEN RETURN END;
        l90bottom := Math9090s90min9029090hII((l90y + l90h), (jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)));
        IF jr90exc # NIL THEN RETURN END;
        l90row := l90top;
        WHILE (l90row < l90bottom) DO
            IF jr90exc # NIL THEN RETURN END;
            l90sy := Math9090s90floorMod9029090hII(((l90row - l90y) + l90offsetY), l90tileHeight);
            IF jr90exc # NIL THEN RETURN END;
            l90rows := Math9090s90min9029090hII((l90tileHeight - l90sy), (l90bottom - l90row));
            IF jr90exc # NIL THEN RETURN END;
            l90col := l90left;
        WHILE (l90col < l90right) DO
            IF jr90exc # NIL THEN RETURN END;
                l90sx := Math9090s90floorMod9029090hII(((l90col - l90x) + l90offsetX), l90tileWidth);
                IF jr90exc # NIL THEN RETURN END;
                l90columns := Math9090s90min9029090hII((l90tileWidth - l90sx), (l90right - l90col));
                IF jr90exc # NIL THEN RETURN END;
                IF this.f90suppliedFrame THEN
                    jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90original, ((l90sy * l90tileWidth) + l90sx), l90tileWidth, l90col, l90row, l90columns, l90rows, TRUE);
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90drawRegion90999090hOIIIIIIII9090cGraphics(l90graphics, l90tile, l90sx, l90sy, l90columns, l90rows, 0, l90col, l90row, jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                l90col := (l90col + l90columns);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90row := (l90row + l90rows);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90tile9089090pOIIIIIII90rV;
(*jparams GDWorldImage__m_region_7__pOIIIIII_rV Graphics,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDWorldImageDesc) m90region9079090pOIIIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90maskX: INTEGER; l90maskY: INTEGER; l90maskWidth: INTEGER; l90maskHeight: INTEGER);
  VAR
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
BEGIN
        l90left := Math9090s90max9029090hII(l90x, l90maskX);
        IF jr90exc # NIL THEN RETURN END;
        l90top := Math9090s90max9029090hII(l90y, l90maskY);
        IF jr90exc # NIL THEN RETURN END;
        l90right := Math9090s90min9029090hII((l90x + this.f90width), (l90maskX + l90maskWidth));
        IF jr90exc # NIL THEN RETURN END;
        l90bottom := Math9090s90min9029090hII((l90y + this.f90height), (l90maskY + l90maskHeight));
        IF jr90exc # NIL THEN RETURN END;
        IF ((l90left < l90right) & (l90top < l90bottom)) THEN
            jm90drawRegion90999090hOIIIIIIII9090cGraphics(l90graphics, this.f90source, (l90left - l90x), (l90top - l90y), (l90right - l90left), (l90bottom - l90top), 0, l90left, l90top, jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90region9079090pOIIIIII90rV;
PROCEDURE GDWorldImage9090s90tint9029090pII*(l90pixel: INTEGER; l90tint: INTEGER): INTEGER;
  VAR
    l90alpha: INTEGER;
    l90red: INTEGER;
    l90green: INTEGER;
    l90blue: INTEGER;
BEGIN
    GDWorldImage9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        IF (l90tint = (-1)) THEN
            RETURN l90pixel;
        END;
        IF jr90exc # NIL THEN RETURN 0 END;
        l90alpha := jr90idiv(((jr90iushr(l90pixel, 24)) * (jr90iushr(l90tint, 24))), 255);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90red := jr90idiv(((jr90bandI(jr90ishr(l90pixel, 16), 255)) * (jr90bandI(jr90ishr(l90tint, 16), 255))), 255);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90green := jr90idiv(((jr90bandI(jr90ishr(l90pixel, 8), 255)) * (jr90bandI(jr90ishr(l90tint, 8), 255))), 255);
        IF jr90exc # NIL THEN RETURN 0 END;
        l90blue := jr90idiv(((jr90bandI(l90pixel, 255)) * (jr90bandI(l90tint, 255))), 255);
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN jr90borI(jr90borI(jr90borI(jr90ishl(l90alpha, 24), jr90ishl(l90red, 16)), jr90ishl(l90green, 8)), l90blue);
    RETURN 0;
END GDWorldImage9090s90tint9029090pII;
(*jparams GDWorldImage__m_draw_6__pOIIIII_rV Graphics,_,_,_,_,_*)
PROCEDURE (VAR this: GDWorldImageDesc) m90draw9069090pOIIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90angle: INTEGER; l90w: INTEGER; l90h: INTEGER);
BEGIN
        GDWorldImage9090u90draw9079090hOIIIIII(this.jself, l90graphics, l90x, l90y, l90angle, l90w, l90h, (-1));
        IF jr90exc # NIL THEN RETURN END;
END m90draw9069090pOIIIII90rV;
(*jparams GDWorldImage__m_draw_7__pOIIIIII_rV Graphics,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDWorldImageDesc) m90draw9079090pOIIIIII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90angle: INTEGER; l90w: INTEGER; l90h: INTEGER; l90tint: INTEGER);
  VAR
    l90heading: INTEGER;
    l90left: INTEGER;
    l90top: INTEGER;
    l90right: INTEGER;
    l90bottom: INTEGER;
    l90columns: INTEGER;
    l90rows: INTEGER;
    l90drawX: INTEGER;
    l90drawY: INTEGER;
    l90cos: LONGREAL;
    l90sin: LONGREAL;
    l90dy: LONGREAL;
    l90dx: LONGREAL;
    l90sx: INTEGER;
    l90sy: INTEGER;
    l90col: INTEGER;
    l90row: INTEGER;
  PROCEDURE ^ jif90N82140(): INTEGER;
  PROCEDURE ^ jif90N82261(): INTEGER;
  PROCEDURE ^ jif90N83782(): INTEGER;
  PROCEDURE jif90N82140(): INTEGER;
  BEGIN
    IF (l90heading = 0) THEN RETURN l90w ELSE RETURN jr90d2i(Math9090s90ceil9019090hD(Math9090s90hypot9029090hII(l90w, l90h))) END;
  END jif90N82140;
  PROCEDURE jif90N82261(): INTEGER;
  BEGIN
    IF (l90heading = 0) THEN RETURN l90h ELSE RETURN l90columns END;
  END jif90N82261;
  PROCEDURE jif90N83782(): INTEGER;
  BEGIN
    IF ((((l90sx < 0) OR (l90sy < 0)) OR (l90sx >= this.f90width)) OR (l90sy >= this.f90height)) THEN RETURN 0 ELSE RETURN GDWorldImage9090s90tint9029090hII(this.f90original.a[((l90sy * this.f90width) + l90sx)], l90tint) END;
  END jif90N83782;
BEGIN
        IF ((l90w <= 0) OR (l90h <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90heading := Math9090s90floorMod9029090hII(l90angle, 360);
        IF jr90exc # NIL THEN RETURN END;
        IF ((((this.f90suppliedFrame & (l90heading = 0)) & (l90w = this.f90width)) & (l90h = this.f90height)) & (l90tint = (-1))) THEN
            jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90original, 0, l90w, l90x, l90y, l90w, l90h, TRUE);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((~this.f90suppliedFrame) & (((((((l90tint = (-1)) & (l90heading = 0)) & (l90w = this.f90width)) & (l90h = this.f90height))) OR ((l90w * l90h) > 1048576)))) THEN
            l90left := Math9090s90max9029090hII(l90x, jm90getClipX9009090h9090cGraphics(l90graphics));
            IF jr90exc # NIL THEN RETURN END;
            l90top := Math9090s90max9029090hII(l90y, jm90getClipY9009090h9090cGraphics(l90graphics));
            IF jr90exc # NIL THEN RETURN END;
            l90right := Math9090s90min9029090hII((l90x + this.f90width), (jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)));
            IF jr90exc # NIL THEN RETURN END;
            l90bottom := Math9090s90min9029090hII((l90y + this.f90height), (jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)));
            IF jr90exc # NIL THEN RETURN END;
            IF ((l90left < l90right) & (l90top < l90bottom)) THEN
                jm90drawRegion90999090hOIIIIIIII9090cGraphics(l90graphics, this.f90source, (l90left - l90x), (l90top - l90y), (l90right - l90left), (l90bottom - l90top), 0, l90left, l90top, jr90borI(Graphics9090sget90LEFT(), Graphics9090sget90TOP()));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90columns := jif90N82140();
        IF jr90exc # NIL THEN RETURN END;
        l90rows := jif90N82261();
        IF jr90exc # NIL THEN RETURN END;
        l90drawX := (l90x + jr90idiv(((l90w - l90columns)), 2));
        IF jr90exc # NIL THEN RETURN END;
        l90drawY := (l90y + jr90idiv(((l90h - l90rows)), 2));
        IF jr90exc # NIL THEN RETURN END;
        IF (((((l90drawX + l90columns) <= jm90getClipX9009090h9090cGraphics(l90graphics)) OR ((l90drawY + l90rows) <= jm90getClipY9009090h9090cGraphics(l90graphics))) OR (l90drawX >= (jm90getClipX9009090h9090cGraphics(l90graphics) + jm90getClipWidth9009090h9090cGraphics(l90graphics)))) OR (l90drawY >= (jm90getClipY9009090h9090cGraphics(l90graphics) + jm90getClipHeight9009090h9090cGraphics(l90graphics)))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90original) = 0) THEN
            this.f90original := jr90newIntArray((this.f90width * this.f90height));
            IF jr90exc # NIL THEN RETURN END;
            jm90getRGB9079090hAIIIIIII9090cImage(this.f90source, this.f90original, 0, this.f90width, 0, 0, this.f90width, this.f90height);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (jr90alen(this.f90rotated) # (l90columns * l90rows)) THEN
            this.f90rotated := jr90newIntArray((l90columns * l90rows));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((this.f90lastAngle # l90heading) OR (this.f90lastWidth # l90w)) OR (this.f90lastHeight # l90h)) OR (this.f90lastTint # l90tint)) THEN
            l90cos := Math9090s90cos9019090hD(Math9090s90toRadians9019090hI(l90heading));
            IF jr90exc # NIL THEN RETURN END;
            l90sin := Math9090s90sin9019090hD(Math9090s90toRadians9019090hI(l90heading));
            IF jr90exc # NIL THEN RETURN END;
            l90row := 0;
            WHILE (l90row < l90rows) DO
                IF jr90exc # NIL THEN RETURN END;
                l90dy := ((jr90d(jr90d(l90row)) + 0.5D0) - (jr90d(jr90d(l90rows)) * 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                l90col := 0;
            WHILE (l90col < l90columns) DO
                IF jr90exc # NIL THEN RETURN END;
                    l90dx := ((jr90d(jr90d(l90col)) + 0.5D0) - (jr90d(jr90d(l90columns)) * 0.5D0));
                    IF jr90exc # NIL THEN RETURN END;
                    l90sx := jr90d2i(Math9090s90floor9019090hD(((jr90d(jr90d(this.f90width)) * 0.5D0) + (((((l90cos * l90dx) + (l90sin * l90dy))) * jr90d(jr90d(this.f90width))) / jr90d(jr90d(l90w))))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90sy := jr90d2i(Math9090s90floor9019090hD(((jr90d(jr90d(this.f90height)) * 0.5D0) + ((((((-l90sin) * l90dx) + (l90cos * l90dy))) * jr90d(jr90d(this.f90height))) / jr90d(jr90d(l90h))))));
                    IF jr90exc # NIL THEN RETURN END;
                    this.f90rotated.a[((l90row * l90columns) + l90col)] := jif90N83782();
                    IF jr90exc # NIL THEN RETURN END;
                l90col := l90col + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90row := l90row + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90lastWidth := l90w;
            this.f90lastHeight := l90h;
            this.f90lastAngle := l90heading;
            this.f90lastTint := l90tint;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90drawRGB9089090hAIIIIIIIZ9090cGraphics(l90graphics, this.f90rotated, 0, l90columns, l90drawX, l90drawY, l90columns, l90rows, TRUE);
        IF jr90exc # NIL THEN RETURN END;
END m90draw9079090pOIIIIII90rV;

(*jclass Source extends Object*)
(*jouter Source GDWorldImage static*)
TYPE
  Source* = POINTER TO SourceDesc;
  SourceDesc* = RECORD (ObjectDesc)
  END;
VAR
  Source9090sinit: BOOLEAN;
PROCEDURE Source9090clinit*();
BEGIN
    IF Source9090sinit THEN RETURN END;
    Source9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END Source9090clinit;
PROCEDURE Source9090initFields*(this: Source);
BEGIN
END Source9090initFields;
PROCEDURE Source9090init9009090p*(this: Source);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    Source9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END Source9090init9009090p;
PROCEDURE Source9090new9009090p*(): Object;
  VAR this: Source;
BEGIN
    Source9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    Source9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END Source9090new9009090p;
(*jparams Source__m_load_1__pT_rO String*)
PROCEDURE (VAR this: SourceDesc) m90load9019090pT90rO*(l90resource: Object): Object;
BEGIN
            RETURN Image9090s90createImage9019090hT(jr90concat(jr90str("/"), l90resource));
    RETURN NIL;
END m90load9019090pT90rO;

