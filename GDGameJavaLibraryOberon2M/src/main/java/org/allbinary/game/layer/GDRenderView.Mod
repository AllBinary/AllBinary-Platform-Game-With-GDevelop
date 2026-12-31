(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDRenderView extends Object*)
TYPE
  GDRenderView* = POINTER TO GDRenderViewDesc;
  GDRenderViewDesc* = RECORD (ObjectDesc)
    f90layers*: Object;
    f90left*: INTEGER;
    f90top*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90excluded*: Object;
  END;
VAR
  GDRenderView9090sinit: BOOLEAN;
  GDRenderView9090sv90EMPTY*: Object;
PROCEDURE GDRenderView9090sget90EMPTY*(): Object; BEGIN GDRenderView9090clinit(); RETURN GDRenderView9090sv90EMPTY END GDRenderView9090sget90EMPTY;
PROCEDURE GDRenderView9090sset90EMPTY*(v: Object): Object; BEGIN GDRenderView9090clinit(); GDRenderView9090sv90EMPTY := v; RETURN v END GDRenderView9090sset90EMPTY;
PROCEDURE GDRenderView9090clinit*();
BEGIN
    IF GDRenderView9090sinit THEN RETURN END;
    GDRenderView9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRenderView9090sv90EMPTY := GDRenderView9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRenderView9090clinit;
PROCEDURE GDRenderView9090initFields*(this: GDRenderView);
BEGIN
    this.f90layers := AllBinaryGameLayerManager9090s90getNullInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90excluded := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDRenderView9090initFields;
PROCEDURE GDRenderView9090init9009090p*(this: GDRenderView);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRenderView9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRenderView9090init9009090p;
PROCEDURE GDRenderView9090new9009090p*(): Object;
  VAR this: GDRenderView;
BEGIN
    GDRenderView9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRenderView9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRenderView9090new9009090p;
(*jparams GDRenderView__m_capture_6__pOIIIIT_rV AllBinaryGameLayerManager,_,_,_,_,String*)
PROCEDURE (VAR this: GDRenderViewDesc) m90capture9069090pOIIIIT90rV*(l90layers: Object; l90left: INTEGER; l90top: INTEGER; l90width: INTEGER; l90height: INTEGER; l90excluded: Object);
BEGIN
        this.f90layers := l90layers;
        this.f90left := l90left;
        this.f90top := l90top;
        this.f90width := l90width;
        this.f90height := l90height;
        this.f90excluded := l90excluded;
END m90capture9069090pOIIIIT90rV;
(*jparams GDRenderView__m_paint_5__pOIIII_rZ Graphics,_,_,_,_*)
PROCEDURE (VAR this: GDRenderViewDesc) m90paint9059090pOIIII90rZ*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER; l90width: INTEGER; l90height: INTEGER): BOOLEAN;
  VAR
    l90clipX: INTEGER;
    l90clipY: INTEGER;
    l90clipW: INTEGER;
    l90clipH: INTEGER;
    l90projection: Object;
    l90saved: INTEGER;
    l90mapped: BOOLEAN;
    l90item: Object;
    l90i: INTEGER;
    jres90N82101: Object;
    jexc90N82101: Object;
    jtbrk90N82101: BOOLEAN;
    jtcont90N82101: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N82101();
  BEGIN
            l90mapped := jm90viewport9059090hOIIFF9090cGDCameraProjection(l90projection, l90graphics, l90x, l90y, (jr90d2f(l90width) / jr90d2f(jr90d(jr90d2f(this.f90width)))), (jr90d2f(l90height) / jr90d2f(jr90d(jr90d2f(this.f90height)))));
            IF jr90exc # NIL THEN RETURN END;
            IF (~l90mapped) THEN
                jretv := FALSE; jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90i := (jm90getSize9009090h9090cAllBinaryGameLayerManager(this.f90layers) - 1);
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                IF ~((l90i >= 0)) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                LOOP
                IF (~(jisa90GDGameLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(this.f90layers, l90i)))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90item := jcast90GDGameLayer(jm90getLayerAt9019090hI9090cAllBinaryGameLayerManager(this.f90layers, l90i));
                IF jr90exc # NIL THEN RETURN END;
                IF ((((~jm90isVisible9009090h9090cGDGameLayer(l90item)) OR jm90isDestroyed9009090h9090cGDGameLayer(l90item)) OR (jgetf90renderView9090cGDGameLayer(l90item) # GDRenderView9090sget90EMPTY())) OR jm90equals9019090hT9090cString(this.f90excluded, jgetf90name9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90item)))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90paintView9049090hOIIZ9090cGDGameLayer(l90item, l90graphics, this.f90left, this.f90top, TRUE);
                IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                l90i := l90i - 1;
            END;
  END jtry90N82101;
BEGIN
        IF ((((this.f90width <= 0) OR (this.f90height <= 0)) OR (l90width <= 0)) OR (l90height <= 0)) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90clipX := jm90getClipX9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90clipY := jm90getClipY9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90clipW := jm90getClipWidth9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90clipH := jm90getClipHeight9009090h9090cGraphics(l90graphics);
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((((l90x >= (l90clipX + l90clipW)) OR (l90y >= (l90clipY + l90clipH))) OR ((l90x + l90width) <= l90clipX)) OR ((l90y + l90height) <= l90clipY)) THEN
            RETURN TRUE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90projection := GDCameraProjection9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90saved := jm90clipViewport9059090hOIIII9090cGDCameraProjection(l90projection, l90graphics, l90x, l90y, l90width, l90height);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90mapped := FALSE;
        jtbrk90N82101 := FALSE; jtcont90N82101 := FALSE; jres90N82101 := NIL;
        jtry90N82101(); jres90N82101 := jr90takeExc();
        IF jres90N82101 # NIL THEN
            jexc90N82101 := jr90excObj(jres90N82101);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF TRUE THEN
            IF l90mapped THEN
                jm90transform9029090hOD9090cGDCameraProjection(l90projection, l90graphics, 1.0D0);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            jm90restoreViewport9069090hOIIIII9090cGDCameraProjection(l90projection, l90graphics, l90saved, l90clipX, l90clipY, l90clipW, l90clipH);
            IF jr90exc # NIL THEN RETURN FALSE END;
                jr90throw(jres90N82101);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
        END;
            IF l90mapped THEN
                jm90transform9029090hOD9090cGDCameraProjection(l90projection, l90graphics, 1.0D0);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            jm90restoreViewport9069090hOIIIII9090cGDCameraProjection(l90projection, l90graphics, l90saved, l90clipX, l90clipY, l90clipW, l90clipH);
            IF jr90exc # NIL THEN RETURN FALSE END;
        IF jret THEN RETURN jretv END;
        RETURN TRUE;
    RETURN FALSE;
END m90paint9059090pOIIII90rZ;

