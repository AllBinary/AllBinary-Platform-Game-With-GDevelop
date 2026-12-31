(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json*)

(*jclass GDObjectFactory extends Object*)
TYPE
  GDObjectFactory* = POINTER TO GDObjectFactoryDesc;
  GDObjectFactoryDesc* = RECORD (ObjectDesc)
    f90SPRITE*: Object;
    f90TILE90MAP*: Object;
    f90PARTICLE90SYSTEM90PARTICLE90EMITTER*: Object;
  END;
VAR
  GDObjectFactory9090sinit: BOOLEAN;
  GDObjectFactory9090sv90instance*: Object;
PROCEDURE GDObjectFactory9090sget90instance*(): Object; BEGIN GDObjectFactory9090clinit(); RETURN GDObjectFactory9090sv90instance END GDObjectFactory9090sget90instance;
PROCEDURE GDObjectFactory9090sset90instance*(v: Object): Object; BEGIN GDObjectFactory9090clinit(); GDObjectFactory9090sv90instance := v; RETURN v END GDObjectFactory9090sset90instance;
PROCEDURE GDObjectFactory9090clinit*();
BEGIN
    IF GDObjectFactory9090sinit THEN RETURN END;
    GDObjectFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDObjectFactory9090sv90instance := GDObjectFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDObjectFactory9090clinit;
PROCEDURE GDObjectFactory9090initFields*(this: GDObjectFactory);
BEGIN
    this.f90SPRITE := jr90str("Sprite");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TILE90MAP := jr90str("TileMap::TileMap");
    IF jr90exc # NIL THEN RETURN END;
    this.f90PARTICLE90SYSTEM90PARTICLE90EMITTER := jr90str("ParticleSystem::ParticleEmitter");
    IF jr90exc # NIL THEN RETURN END;
END GDObjectFactory9090initFields;
PROCEDURE GDObjectFactory9090init9009090p*(this: GDObjectFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDObjectFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDObjectFactory9090init9009090p;
PROCEDURE GDObjectFactory9090new9009090p*(): Object;
  VAR this: GDObjectFactory;
BEGIN
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDObjectFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDObjectFactory9090new9009090p;
PROCEDURE GDObjectFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDObjectFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDObjectFactory9090sget90instance();
    RETURN NIL;
END GDObjectFactory9090s90getInstance9009090p;
(*jparams GDObjectFactory__m_create_1__pO_rO JSONObject*)
PROCEDURE (VAR this: GDObjectFactoryDesc) m90create9019090pO90rO*(l90jsonObject: Object): Object;
  VAR
    l90gdProjectStrings: Object;
    l90type: Object;
BEGIN
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90type := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90TYPE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90compareTo9019090hT9090cString(l90type, this.f90SPRITE) = 0) THEN
            RETURN GDSpriteObject9090new9029090hTO(this.f90SPRITE, l90jsonObject);
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90PARTICLE90SYSTEM90PARTICLE90EMITTER) = 0) THEN
            RETURN GDParticleSystemParticleEmitterObject9090new9029090hTO(this.f90PARTICLE90SYSTEM90PARTICLE90EMITTER, l90jsonObject);
        ELSIF (jm90compareTo9019090hT9090cString(l90type, this.f90TILE90MAP) = 0) THEN
            RETURN GDTileMapObject9090new9029090hTO(this.f90TILE90MAP, l90jsonObject);
        ELSE
            RETURN GDObject9090new9029090hTO(l90type, l90jsonObject);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90create9019090pO90rO;

