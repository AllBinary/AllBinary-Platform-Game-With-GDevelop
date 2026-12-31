(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDResourceFactory extends Object*)
TYPE
  GDResourceFactory* = POINTER TO GDResourceFactoryDesc;
  GDResourceFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90KIND*: Object;
    f90IMAGE*: Object;
    f90AUDIO*: Object;
    f90ATLAS*: Object;
    f90SPINE*: Object;
    f90MODEL903D*: Object;
    f90FONT*: Object;
    f90VIDEO*: Object;
    f90JSON*: Object;
    f90BITMAP90FONT*: Object;
    f90TILE90MAP*: Object;
    f90TILE90SET*: Object;
  END;
VAR
  GDResourceFactory9090sinit: BOOLEAN;
  GDResourceFactory9090sv90instance*: Object;
PROCEDURE GDResourceFactory9090sget90instance*(): Object; BEGIN GDResourceFactory9090clinit(); RETURN GDResourceFactory9090sv90instance END GDResourceFactory9090sget90instance;
PROCEDURE GDResourceFactory9090sset90instance*(v: Object): Object; BEGIN GDResourceFactory9090clinit(); GDResourceFactory9090sv90instance := v; RETURN v END GDResourceFactory9090sset90instance;
PROCEDURE GDResourceFactory9090clinit*();
BEGIN
    IF GDResourceFactory9090sinit THEN RETURN END;
    GDResourceFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDResourceFactory9090sv90instance := GDResourceFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDResourceFactory9090clinit;
PROCEDURE GDResourceFactory9090initFields*(this: GDResourceFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90KIND := jr90str("kind");
    IF jr90exc # NIL THEN RETURN END;
    this.f90IMAGE := jr90str("image");
    IF jr90exc # NIL THEN RETURN END;
    this.f90AUDIO := jr90str("audio");
    IF jr90exc # NIL THEN RETURN END;
    this.f90ATLAS := jr90str("atlas");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SPINE := jr90str("spine");
    IF jr90exc # NIL THEN RETURN END;
    this.f90MODEL903D := jr90str("model3D");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FONT := jr90str("font");
    IF jr90exc # NIL THEN RETURN END;
    this.f90VIDEO := jr90str("video");
    IF jr90exc # NIL THEN RETURN END;
    this.f90JSON := jr90str("json");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BITMAP90FONT := jr90str("bitmapFont");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TILE90MAP := jr90str("tilemap");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TILE90SET := jr90str("tileset");
    IF jr90exc # NIL THEN RETURN END;
END GDResourceFactory9090initFields;
PROCEDURE GDResourceFactory9090init9009090p*(this: GDResourceFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDResourceFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDResourceFactory9090init9009090p;
PROCEDURE GDResourceFactory9090new9009090p*(): Object;
  VAR this: GDResourceFactory;
BEGIN
    GDResourceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDResourceFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDResourceFactory9090new9009090p;
PROCEDURE GDResourceFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDResourceFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDResourceFactory9090sget90instance();
    RETURN NIL;
END GDResourceFactory9090s90getInstance9009090p;
(*jparams GDResourceFactory__m_get_1__pT_rT String*)
PROCEDURE (VAR this: GDResourceFactoryDesc) m90get9019090pT90rT*(l90kind: Object): Object;
  VAR
    l90commonStrings: Object;
BEGIN
        IF jm90equals9019090hT9090cString(this.f90ATLAS, l90kind) THEN
            RETURN this.f90ATLAS;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90equals9019090hT9090cString(this.f90SPINE, l90kind) THEN
            RETURN this.f90SPINE;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90equals9019090hT9090cString(this.f90MODEL903D, l90kind) THEN
            RETURN this.f90MODEL903D;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90compareTo9019090hT9090cString(l90kind, this.f90IMAGE) = 0) THEN
            RETURN this.f90IMAGE;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90AUDIO) = 0) THEN
            RETURN this.f90AUDIO;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90FONT) = 0) THEN
            RETURN this.f90FONT;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90VIDEO) = 0) THEN
            RETURN this.f90VIDEO;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90JSON) = 0) THEN
            RETURN this.f90JSON;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90TILE90MAP) = 0) THEN
            RETURN this.f90TILE90MAP;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90TILE90SET) = 0) THEN
            RETURN this.f90TILE90SET;
        ELSIF (jm90compareTo9019090hT9090cString(l90kind, this.f90BITMAP90FONT) = 0) THEN
            RETURN this.f90BITMAP90FONT;
        ELSE
            l90commonStrings := CommonStrings9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, l90kind, this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(l90commonStrings));
            IF jr90exc # NIL THEN RETURN NIL END;
            jr90throw(RuntimeException9090new9019090hT(l90kind));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90get9019090pT90rT;
(*jparams GDResourceFactory__m_create_1__pO_rO JSONObject*)
PROCEDURE (VAR this: GDResourceFactoryDesc) m90create9019090pO90rO*(l90jsonObject: Object): Object;
  VAR
    l90kind: Object;
BEGIN
        l90kind := GDResourceFactory9090u90get9019090hT(this.jself, jm90getString9019090hT9090cJSONObject(l90jsonObject, this.f90KIND));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (((l90kind = this.f90ATLAS) OR (l90kind = this.f90SPINE)) OR (l90kind = this.f90MODEL903D)) THEN
            RETURN GDResource9090new9029090hTO(l90kind, l90jsonObject);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90kind = this.f90IMAGE) THEN
            RETURN GDImageResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90AUDIO) THEN
            RETURN GDAudioResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90FONT) THEN
            RETURN GDFontResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90VIDEO) THEN
            RETURN GDVideoResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90JSON) THEN
            RETURN GDJsonResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90TILE90MAP) THEN
            RETURN GDJsonResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90TILE90SET) THEN
            RETURN GDJsonResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSIF (l90kind = this.f90BITMAP90FONT) THEN
            RETURN GDBitmapFontResource9090new9029090hTO(l90kind, l90jsonObject);
        ELSE
            jr90throw(RuntimeException9090new9019090hT(l90kind));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90create9019090pO90rO;

