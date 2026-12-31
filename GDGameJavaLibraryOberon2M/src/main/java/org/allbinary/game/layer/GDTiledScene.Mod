(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDTiledScene extends Object*)
TYPE
  GDTiledScene* = POINTER TO GDTiledSceneDesc;
  GDTiledSceneDesc* = RECORD (ObjectDesc)
    f90maps*: Object;
    f90atlas*: JIntArray;
    f90frame*: JIntArray;
    f90stride*: INTEGER;
    f90width*: INTEGER;
    f90height*: INTEGER;
    f90fps*: LONGREAL;
    f90elapsed*: LONGREAL;
    f90lastIndex*: INTEGER;
    f90lastMode*: Object;
    f90lastFile*: Object;
    f90lastFrame*: INTEGER;
    f90tick*: INTEGER;
    f90file*: Object;
    f90mode*: Object;
    f90index*: INTEGER;
    f90speed*: LONGREAL;
  END;
VAR
  GDTiledScene9090sinit: BOOLEAN;
  GDTiledScene9090sv90EMPTY*: Object;
PROCEDURE GDTiledScene9090sget90EMPTY*(): Object; BEGIN GDTiledScene9090clinit(); RETURN GDTiledScene9090sv90EMPTY END GDTiledScene9090sget90EMPTY;
PROCEDURE GDTiledScene9090sset90EMPTY*(v: Object): Object; BEGIN GDTiledScene9090clinit(); GDTiledScene9090sv90EMPTY := v; RETURN v END GDTiledScene9090sset90EMPTY;
PROCEDURE GDTiledScene9090clinit*();
BEGIN
    IF GDTiledScene9090sinit THEN RETURN END;
    GDTiledScene9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDTiledScene9090sv90EMPTY := GDTiledScene9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDTiledScene9090clinit;
PROCEDURE GDTiledScene9090initFields*(this: GDTiledScene);
BEGIN
    this.f90maps := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90atlas := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90frame := jr90newIntArray(0);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastIndex := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastMode := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastFile := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90lastFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90file := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90mode := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
END GDTiledScene9090initFields;
PROCEDURE GDTiledScene9090init9009090p*(this: GDTiledScene);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTiledScene9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDTiledScene9090init9009090p;
PROCEDURE GDTiledScene9090new9009090p*(): Object;
  VAR this: GDTiledScene;
BEGIN
    GDTiledScene9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTiledScene9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTiledScene9090new9009090p;
PROCEDURE GDTiledScene9090init9059090pTTIDD*(this: GDTiledScene; l90file: Object; l90mode: Object; l90index: INTEGER; l90fps: LONGREAL; l90speed: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTiledScene9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90file := l90file;
        this.f90mode := l90mode;
        this.f90index := l90index;
        this.f90fps := l90fps;
        this.f90speed := l90speed;
END GDTiledScene9090init9059090pTTIDD;
PROCEDURE GDTiledScene9090new9059090pTTIDD*(l90file: Object; l90mode: Object; l90index: INTEGER; l90fps: LONGREAL; l90speed: LONGREAL): Object;
  VAR this: GDTiledScene;
BEGIN
    GDTiledScene9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTiledScene9090init9059090pTTIDD(this, l90file, l90mode, l90index, l90fps, l90speed);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTiledScene9090new9059090pTTIDD;
(*jparams GDTiledScene__m_add_7__pTTIIIZAT_rV String,String,_,_,_,_,_*)
PROCEDURE (VAR this: GDTiledSceneDesc) m90add9079090pTTIIIZAT90rV*(l90file: Object; l90texture: Object; l90w: INTEGER; l90h: INTEGER; l90tileSize: INTEGER; l90animated: BOOLEAN; l90layers90j1: JObjArray);
  VAR
    l90source: Object;
BEGIN
        IF (jr90alen(this.f90atlas) = 0) THEN
            l90source := GDWorldImage9090s90load9019090hT(l90texture);
            IF jr90exc # NIL THEN RETURN END;
            this.f90stride := jm90getWidth9009090h9090cImage(l90source);
            IF jr90exc # NIL THEN RETURN END;
            this.f90atlas := jr90newIntArray((this.f90stride * jm90getHeight9009090h9090cImage(l90source)));
            IF jr90exc # NIL THEN RETURN END;
            jm90getRGB9079090hAIIIIIII9090cImage(l90source, this.f90atlas, 0, this.f90stride, 0, 0, this.f90stride, jm90getHeight9009090h9090cImage(l90source));
            IF jr90exc # NIL THEN RETURN END;
            this.f90width := l90w;
            this.f90height := l90h;
            this.f90frame := jr90newIntArray((l90w * l90h));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((this.f90width # l90w) OR (this.f90height # l90h)) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Inconsistent map size "), l90file)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hTO9090cHashMap(this.f90maps, l90file, GDTiledScene90MapData9090new9039090hIZAT(l90tileSize, l90animated, l90layers90j1));
        IF jr90exc # NIL THEN RETURN END;
END m90add9079090pTTIIIZAT90rV;
(*jparams GDTiledScene__m_update_2__pOJ_rV GDWorldImage,_*)
PROCEDURE (VAR this: GDTiledSceneDesc) m90update9029090pOJ90rV*(l90image: Object; l90milliseconds: LONGINT);
  VAR
    l90map: Object;
    l90frames: INTEGER;
    l90layer: JIntArray;
    l90size: INTEGER;
    l90offset: INTEGER;
    l90x: INTEGER;
    l90y: INTEGER;
    l90flags: INTEGER;
    l90count: INTEGER;
    l90sample: INTEGER;
    l90u: INTEGER;
    l90v: INTEGER;
    l90iy: INTEGER;
    l90ix: INTEGER;
    l90pixel: INTEGER;
    l90dx: INTEGER;
    l90dy: INTEGER;
    l90i: INTEGER;
  PROCEDURE ^ jif90N75221(): BOOLEAN;
  PROCEDURE ^ jif90N759988(): INTEGER;
  PROCEDURE ^ jif90N76184(): INTEGER;
  PROCEDURE ^ jif90N76286(): INTEGER;
  PROCEDURE jif90N75221(): BOOLEAN;
  BEGIN
    IF jm90equals9019090hT9090cString(jr90str("index"), this.f90mode) THEN RETURN (l90i # this.f90index) ELSE RETURN (jm90equals9019090hT9090cString(jr90str("visible"), this.f90mode) & (l90layer.a[0] = 0)) END;
  END jif90N75221;
  PROCEDURE jif90N759988(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90flags, 2)) = 0) THEN RETURN l90dy ELSE RETURN ((l90size - 1) - l90dy) END;
  END jif90N759988;
  PROCEDURE jif90N76184(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90flags, 4)) = 0) THEN RETURN l90dx ELSE RETURN ((l90size - 1) - l90dx) END;
  END jif90N76184;
  PROCEDURE jif90N76286(): INTEGER;
  BEGIN
    IF ((jr90bandI(l90flags, 1)) = 0) THEN RETURN this.f90atlas.a[(((((l90v + l90iy)) * this.f90stride) + l90u) + l90ix)] ELSE RETURN this.f90atlas.a[(((((l90v + l90ix)) * this.f90stride) + l90u) + l90iy)] END;
  END jif90N76286;
BEGIN
        l90map := jm90get9019090hT9090cHashMap(this.f90maps, this.f90file);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90map = NIL) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90concat(jr90str("Unknown Tiled map "), this.f90file)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((jgetf90animated9090cGDTiledScene90MapData(l90map) & (this.f90speed > jr90d(0.0D0))) & (this.f90fps > jr90d(0.0D0))) THEN
            this.f90elapsed := (this.f90elapsed + (((jr90d(jr90d(l90milliseconds)) * 0.001D0) * this.f90fps) * this.f90speed));
            IF jr90exc # NIL THEN RETURN END;
            l90frames := jr90d2i(this.f90elapsed);
            IF jr90exc # NIL THEN RETURN END;
            this.f90tick := (this.f90tick + l90frames);
            IF jr90exc # NIL THEN RETURN END;
            this.f90elapsed := (this.f90elapsed - jr90d(jr90d(l90frames)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF ((((this.f90tick = this.f90lastFrame) & (this.f90index = this.f90lastIndex)) & jm90equals9019090hT9090cString(this.f90mode, this.f90lastMode)) & jm90equals9019090hT9090cString(this.f90file, this.f90lastFile)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        Arrays9090s90fill9029090hAII(this.f90frame, 0);
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jr90alen(jgetf90layers9090cGDTiledScene90MapData(l90map)))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jr90toIntArray(jr90elemObjArray(jgetf90layers9090cGDTiledScene90MapData(l90map), l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF jif90N75221() THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90size := jgetf90tileSize9090cGDTiledScene90MapData(l90map);
            IF jr90exc # NIL THEN RETURN END;
            l90offset := 1;
            WHILE (l90offset < jr90alen(l90layer)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90x := l90layer.a[jr90postincI(l90offset)];
                IF jr90exc # NIL THEN RETURN END;
                l90y := l90layer.a[jr90postincI(l90offset)];
                IF jr90exc # NIL THEN RETURN END;
                l90flags := l90layer.a[jr90postincI(l90offset)];
                IF jr90exc # NIL THEN RETURN END;
                l90count := l90layer.a[jr90postincI(l90offset)];
                IF jr90exc # NIL THEN RETURN END;
                l90sample := (l90offset + (Math9090s90floorMod9029090hII(this.f90tick, l90count) * 2));
                IF jr90exc # NIL THEN RETURN END;
                l90u := l90layer.a[l90sample];
                l90v := l90layer.a[(l90sample + 1)];
                IF jr90exc # NIL THEN RETURN END;
                l90offset := (l90offset + (l90count * 2));
                IF jr90exc # NIL THEN RETURN END;
                l90dy := 0;
        LOOP
                    IF ~((l90dy < l90size)) THEN EXIT END;
                    IF jr90exc # NIL THEN RETURN END;
                    LOOP
                    IF (((l90y + l90dy) < 0) OR ((l90y + l90dy) >= this.f90height)) THEN
                        EXIT;
                    END;
                    IF jr90exc # NIL THEN RETURN END;
                    l90iy := jif90N759988();
                    IF jr90exc # NIL THEN RETURN END;
                    l90dx := 0;
        LOOP
                        IF ~((l90dx < l90size)) THEN EXIT END;
                        IF jr90exc # NIL THEN RETURN END;
                        LOOP
                        IF (((l90x + l90dx) < 0) OR ((l90x + l90dx) >= this.f90width)) THEN
                            EXIT;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                        l90ix := jif90N76184();
                        IF jr90exc # NIL THEN RETURN END;
                        l90pixel := jif90N76286();
                        IF jr90exc # NIL THEN RETURN END;
                        IF (jr90iushr(l90pixel, 24) # 0) THEN
                            this.f90frame.a[(((((l90y + l90dy)) * this.f90width) + l90x) + l90dx)] := l90pixel;
                            IF jr90exc # NIL THEN RETURN END;
                        END;
                        IF jr90exc # NIL THEN RETURN END;
                            EXIT;
                        END;
            l90dx := l90dx + 1;
                    END;
                        EXIT;
                    END;
            l90dy := l90dy + 1;
                END;
            END;
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
        this.f90lastFrame := this.f90tick;
        this.f90lastIndex := this.f90index;
        this.f90lastMode := this.f90mode;
        this.f90lastFile := this.f90file;
        jm90setFrame9019090hAI9090cGDWorldImage(l90image, this.f90frame);
        IF jr90exc # NIL THEN RETURN END;
END m90update9029090pOJ90rV;

(*jclass GDTiledScene_MapData extends Object*)
(*jouter GDTiledScene_MapData GDTiledScene static*)
TYPE
  GDTiledScene90MapData* = POINTER TO GDTiledScene90MapDataDesc;
  GDTiledScene90MapDataDesc* = RECORD (ObjectDesc)
    f90layers*: JObjArray;
    f90animated*: BOOLEAN;
    f90tileSize*: INTEGER;
  END;
VAR
  GDTiledScene90MapData9090sinit: BOOLEAN;
PROCEDURE GDTiledScene90MapData9090clinit*();
BEGIN
    IF GDTiledScene90MapData9090sinit THEN RETURN END;
    GDTiledScene90MapData9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTiledScene90MapData9090clinit;
PROCEDURE GDTiledScene90MapData9090initFields*(this: GDTiledScene90MapData);
BEGIN
END GDTiledScene90MapData9090initFields;
PROCEDURE GDTiledScene90MapData9090init9039090pIZAT*(this: GDTiledScene90MapData; l90tileSize: INTEGER; l90animated: BOOLEAN; l90layers90j1: JObjArray);
  VAR
    l90tokens: JObjArray;
    l90k: INTEGER;
    l90i: INTEGER;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTiledScene90MapData9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
            this.f90tileSize := l90tileSize;
            this.f90animated := l90animated;
            this.f90layers := jr90newObjArray(jr90alen(l90layers90j1));
            IF jr90exc # NIL THEN RETURN END;
            l90i := 0;
            WHILE (l90i < jr90alen(l90layers90j1)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90tokens := jr90toObjArray(jm90split9019090hT9090cString(l90layers90j1.a[l90i], jr90str(",")));
                IF jr90exc # NIL THEN RETURN END;
                this.f90layers.a[l90i] := jr90newIntArray(jr90alen(l90tokens));
                IF jr90exc # NIL THEN RETURN END;
                l90k := 0;
            WHILE (l90k < jr90alen(l90tokens)) DO
                IF jr90exc # NIL THEN RETURN END;
                    this.f90layers.a[l90i](JIntArray).a[l90k] := Integer9090s90parseInt9019090hT(l90tokens.a[l90k]);
                    IF jr90exc # NIL THEN RETURN END;
                l90k := l90k + 1;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90i := l90i + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
END GDTiledScene90MapData9090init9039090pIZAT;
PROCEDURE GDTiledScene90MapData9090new9039090pIZAT*(l90tileSize: INTEGER; l90animated: BOOLEAN; l90layers90j1: JObjArray): Object;
  VAR this: GDTiledScene90MapData;
BEGIN
    GDTiledScene90MapData9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTiledScene90MapData9090init9039090pIZAT(this, l90tileSize, l90animated, l90layers90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTiledScene90MapData9090new9039090pIZAT;

