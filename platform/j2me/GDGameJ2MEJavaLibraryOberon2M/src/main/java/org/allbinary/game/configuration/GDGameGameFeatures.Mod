(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.configuration*)

(*jclass GDGameGameFeatures extends Object implements InitInterface*)
TYPE
  GDGameGameFeatures* = POINTER TO GDGameGameFeaturesDesc;
  GDGameGameFeaturesDesc* = RECORD (ObjectDesc)
    f90GRAPHICS90OPTIONS*: Object;
  END;
VAR
  GDGameGameFeatures9090sinit: BOOLEAN;
PROCEDURE GDGameGameFeatures9090clinit*();
BEGIN
    IF GDGameGameFeatures9090sinit THEN RETURN END;
    GDGameGameFeatures9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGameGameFeatures9090clinit;
PROCEDURE GDGameGameFeatures9090initFields*(this: GDGameGameFeatures);
BEGIN
    this.f90GRAPHICS90OPTIONS := jr90str("Graphics Options");
    IF jr90exc # NIL THEN RETURN END;
END GDGameGameFeatures9090initFields;
PROCEDURE GDGameGameFeatures9090init9009090p*(this: GDGameGameFeatures);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameGameFeatures9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameGameFeatures9090init9009090p;
PROCEDURE GDGameGameFeatures9090new9009090p*(): Object;
  VAR this: GDGameGameFeatures;
BEGIN
    GDGameGameFeatures9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameGameFeatures9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameGameFeatures9090new9009090p;
PROCEDURE (VAR this: GDGameGameFeaturesDesc) m90init9009090p90rV*();
  VAR
    l90sensorFeatureFactory: Object;
    l90gameFeatureFactory: Object;
    l90gameConfigurationSingleton: Object;
    l90gameConfigurationCentral: Object;
    l90multipleList: Object;
BEGIN
        l90sensorFeatureFactory := SensorFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90gameFeatureFactory := GameFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90gameConfigurationSingleton := GameConfigurationSingleton9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90gameConfigurationCentral := GameConfigurationCentral9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cGameConfigurationSingleton(l90gameConfigurationSingleton, jgetf90VIBRATION9090cGameConfigurationCentral(l90gameConfigurationCentral));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cGameConfigurationSingleton(l90gameConfigurationSingleton, jgetf90ORIENTATION9090cGameConfigurationCentral(l90gameConfigurationCentral));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cGameConfigurationSingleton(l90gameConfigurationSingleton, jgetf90SPEED9090cGameConfigurationCentral(l90gameConfigurationCentral));
        IF jr90exc # NIL THEN RETURN END;
        l90multipleList := BasicArrayListD9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(l90multipleList, jgetf90SOUND9090cGameFeatureFactory(l90gameFeatureFactory));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hO9090cBasicArrayList(l90multipleList, jgetf90SCREEN90SHAKE9090cGameFeatureFactory(l90gameFeatureFactory));
        IF jr90exc # NIL THEN RETURN END;
        jm90add9029090hTO9090cGameFeatureChoiceGroups(GameFeatureChoiceGroups9090s90getMultipleInstance9009090h(), this.f90GRAPHICS90OPTIONS, l90multipleList);
        IF jr90exc # NIL THEN RETURN END;
END m90init9009090p90rV;

