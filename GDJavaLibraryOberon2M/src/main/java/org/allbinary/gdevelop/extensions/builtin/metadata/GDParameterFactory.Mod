(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.extensions.builtin.metadata*)

(*jclass GDParameterFactory extends Object*)
TYPE
  GDParameterFactory* = POINTER TO GDParameterFactoryDesc;
  GDParameterFactoryDesc* = RECORD (ObjectDesc)
    f90OBJECT*: Object;
    f90OBJECT90PTR*: Object;
    f90OBJECT90LIST*: Object;
    f90OBJECT90LIST90WITHOUT90PICKING*: Object;
    f90BEHAVIOR*: Object;
    f90NUMBER*: Object;
    f90EXPRESSION*: Object;
    f90CAMERA*: Object;
    f90FORCE90MULTIPLIER*: Object;
    f90STRING*: Object;
    f90LAYER*: Object;
    f90COLOR*: Object;
    f90FILE*: Object;
    f90JOY90AXIS*: Object;
    f90STRING90WITH90SELECTOR*: Object;
    f90SCENE90NAME*: Object;
    f90OBJECT90POINT90NAME*: Object;
    f90OBJECT90ANIMATION90NAME*: Object;
    f90VARIABLE*: Object;
    f90OBJECT90VAR*: Object;
    f90GLOBAL90VAR*: Object;
    f90SCENE90VAR*: Object;
    f90RELATIONAL90OPERATOR*: Object;
    f90OPERATOR*: Object;
    f90TRUE90OR90FALSE*: Object;
    f90YES90OR90NO*: Object;
  END;
VAR
  GDParameterFactory9090sinit: BOOLEAN;
  GDParameterFactory9090sv90instance*: Object;
PROCEDURE GDParameterFactory9090sget90instance*(): Object; BEGIN GDParameterFactory9090clinit(); RETURN GDParameterFactory9090sv90instance END GDParameterFactory9090sget90instance;
PROCEDURE GDParameterFactory9090sset90instance*(v: Object): Object; BEGIN GDParameterFactory9090clinit(); GDParameterFactory9090sv90instance := v; RETURN v END GDParameterFactory9090sset90instance;
PROCEDURE GDParameterFactory9090clinit*();
BEGIN
    IF GDParameterFactory9090sinit THEN RETURN END;
    GDParameterFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDParameterFactory9090sv90instance := GDParameterFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDParameterFactory9090clinit;
PROCEDURE GDParameterFactory9090initFields*(this: GDParameterFactory);
BEGIN
    this.f90OBJECT := jr90str("anyType");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OBJECT90PTR := jr90str("objectPtr");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OBJECT90LIST := jr90str("objectList");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OBJECT90LIST90WITHOUT90PICKING := jr90str("objectListWithoutPicking");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BEHAVIOR := jr90str("behavior");
    IF jr90exc # NIL THEN RETURN END;
    this.f90NUMBER := jr90str("number");
    IF jr90exc # NIL THEN RETURN END;
    this.f90EXPRESSION := jr90str("expression");
    IF jr90exc # NIL THEN RETURN END;
    this.f90CAMERA := jr90str("camera");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FORCE90MULTIPLIER := jr90str("forceMultiplier");
    IF jr90exc # NIL THEN RETURN END;
    this.f90STRING := jr90str("string");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LAYER := jr90str("layer");
    IF jr90exc # NIL THEN RETURN END;
    this.f90COLOR := jr90str("color");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FILE := jr90str("file");
    IF jr90exc # NIL THEN RETURN END;
    this.f90JOY90AXIS := jr90str("joyaxis");
    IF jr90exc # NIL THEN RETURN END;
    this.f90STRING90WITH90SELECTOR := jr90str("stringWithSelector");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCENE90NAME := jr90str("sceneName");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OBJECT90POINT90NAME := jr90str("objectPointName");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OBJECT90ANIMATION90NAME := jr90str("objectAnimationName");
    IF jr90exc # NIL THEN RETURN END;
    this.f90VARIABLE := jr90str("variable");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OBJECT90VAR := jr90str("objectvar");
    IF jr90exc # NIL THEN RETURN END;
    this.f90GLOBAL90VAR := jr90str("globalvar");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SCENE90VAR := jr90str("scenevar");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RELATIONAL90OPERATOR := jr90str("relationalOperator");
    IF jr90exc # NIL THEN RETURN END;
    this.f90OPERATOR := jr90str("operator");
    IF jr90exc # NIL THEN RETURN END;
    this.f90TRUE90OR90FALSE := jr90str("trueorfale");
    IF jr90exc # NIL THEN RETURN END;
    this.f90YES90OR90NO := jr90str("yesorno");
    IF jr90exc # NIL THEN RETURN END;
END GDParameterFactory9090initFields;
PROCEDURE GDParameterFactory9090init9009090p*(this: GDParameterFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDParameterFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDParameterFactory9090init9009090p;
PROCEDURE GDParameterFactory9090new9009090p*(): Object;
  VAR this: GDParameterFactory;
BEGIN
    GDParameterFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDParameterFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDParameterFactory9090new9009090p;
PROCEDURE GDParameterFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDParameterFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDParameterFactory9090sget90instance();
    RETURN NIL;
END GDParameterFactory9090s90getInstance9009090p;
(*jparams GDParameterFactory__m_get_1__pT_rT String*)
PROCEDURE (VAR this: GDParameterFactoryDesc) m90get9019090pT90rT*(l90parameterType: Object): Object;
BEGIN
        IF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT) = 0) THEN
            RETURN this.f90OBJECT;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT90PTR) = 0) THEN
            RETURN this.f90OBJECT90PTR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT90LIST) = 0) THEN
            RETURN this.f90OBJECT90LIST;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT90LIST90WITHOUT90PICKING) = 0) THEN
            RETURN this.f90OBJECT90LIST90WITHOUT90PICKING;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90BEHAVIOR) = 0) THEN
            RETURN this.f90BEHAVIOR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90NUMBER) = 0) THEN
            RETURN this.f90NUMBER;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90EXPRESSION) = 0) THEN
            RETURN this.f90EXPRESSION;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90CAMERA) = 0) THEN
            RETURN this.f90CAMERA;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90FORCE90MULTIPLIER) = 0) THEN
            RETURN this.f90FORCE90MULTIPLIER;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90STRING) = 0) THEN
            RETURN this.f90STRING;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90LAYER) = 0) THEN
            RETURN this.f90LAYER;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90COLOR) = 0) THEN
            RETURN this.f90COLOR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90FILE) = 0) THEN
            RETURN this.f90FILE;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90JOY90AXIS) = 0) THEN
            RETURN this.f90JOY90AXIS;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90STRING90WITH90SELECTOR) = 0) THEN
            RETURN this.f90STRING90WITH90SELECTOR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90SCENE90NAME) = 0) THEN
            RETURN this.f90SCENE90NAME;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT90POINT90NAME) = 0) THEN
            RETURN this.f90OBJECT90POINT90NAME;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT90ANIMATION90NAME) = 0) THEN
            RETURN this.f90OBJECT90ANIMATION90NAME;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90VARIABLE) = 0) THEN
            RETURN this.f90VARIABLE;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90OBJECT90VAR) = 0) THEN
            RETURN this.f90OBJECT90VAR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90GLOBAL90VAR) = 0) THEN
            RETURN this.f90GLOBAL90VAR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90SCENE90VAR) = 0) THEN
            RETURN this.f90SCENE90VAR;
        ELSIF (jm90compareTo9019090hT9090cString(l90parameterType, this.f90RELATIONAL90OPERATOR) = 0) THEN
            RETURN this.f90RELATIONAL90OPERATOR;
        ELSE
            jr90throw(RuntimeException9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END m90get9019090pT90rT;
(*jparams GDParameterFactory__m_isObject_1__pT_rZ String*)
PROCEDURE (VAR this: GDParameterFactoryDesc) m90isObject9019090pT90rZ*(l90parameterType: Object): BOOLEAN;
BEGIN
        RETURN ((((l90parameterType = this.f90OBJECT) OR (l90parameterType = this.f90OBJECT90PTR)) OR (l90parameterType = this.f90OBJECT90LIST)) OR (l90parameterType = this.f90OBJECT90LIST90WITHOUT90PICKING));
    RETURN FALSE;
END m90isObject9019090pT90rZ;
(*jparams GDParameterFactory__m_isBehavior_1__pT_rZ String*)
PROCEDURE (VAR this: GDParameterFactoryDesc) m90isBehavior9019090pT90rZ*(l90parameterType: Object): BOOLEAN;
BEGIN
        RETURN (l90parameterType = this.f90BEHAVIOR);
    RETURN FALSE;
END m90isBehavior9019090pT90rZ;
(*jparams GDParameterFactory__m_isExpression_2__pTT_rZ String,String*)
PROCEDURE (VAR this: GDParameterFactoryDesc) m90isExpression9029090pTT90rZ*(l90type: Object; l90parameterType: Object): BOOLEAN;
BEGIN
        IF (l90type = this.f90NUMBER) THEN
            RETURN (((l90parameterType = this.f90EXPRESSION) OR (l90parameterType = this.f90CAMERA)) OR (l90parameterType = this.f90FORCE90MULTIPLIER));
        ELSIF (l90type = jr90str("string")) THEN
            RETURN (((((((((l90parameterType = this.f90STRING) OR (l90parameterType = this.f90LAYER)) OR (l90parameterType = this.f90COLOR)) OR (l90parameterType = this.f90FILE)) OR (l90parameterType = this.f90JOY90AXIS)) OR (l90parameterType = this.f90STRING90WITH90SELECTOR)) OR (l90parameterType = this.f90SCENE90NAME)) OR (l90parameterType = this.f90OBJECT90POINT90NAME)) OR (l90parameterType = this.f90OBJECT90ANIMATION90NAME));
        ELSIF (l90type = this.f90VARIABLE) THEN
            RETURN (((l90parameterType = this.f90OBJECT90VAR) OR (l90parameterType = this.f90GLOBAL90VAR)) OR (l90parameterType = this.f90SCENE90VAR));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN FALSE;
    RETURN FALSE;
END m90isExpression9029090pTT90rZ;

