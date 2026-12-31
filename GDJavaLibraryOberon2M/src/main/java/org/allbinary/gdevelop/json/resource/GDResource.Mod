(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.gdevelop.json.resource*)

(*jclass GDResource extends Object*)
TYPE
  GDResource* = POINTER TO GDResourceDesc;
  GDResourceDesc* = RECORD (ObjectDesc)
    f90kind*: Object;
    f90name*: Object;
    f90metadata*: Object;
    f90originName*: Object;
    f90originIdentifier*: Object;
    f90userAdded*: BOOLEAN;
    f90fileAsString*: Object;
  END;
VAR
  GDResource9090sinit: BOOLEAN;
PROCEDURE GDResource9090clinit*();
BEGIN
    IF GDResource9090sinit THEN RETURN END;
    GDResource9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDResource9090clinit;
PROCEDURE GDResource9090initFields*(this: GDResource);
BEGIN
END GDResource9090initFields;
PROCEDURE GDResource9090init9029090pTO*(this: GDResource; l90kind: Object; l90jsonObject: Object);
  VAR
    l90gdProjectStrings: Object;
    l90originJSONObject: Object;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDResource9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90gdProjectStrings := GDProjectStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        this.f90kind := l90kind;
        this.f90name := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90metadata := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90METADATA9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        this.f90userAdded := jm90getBoolean9019090hT9090cJSONObject(l90jsonObject, jgetf90USER90ADDED9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90has9019090hT9090cJSONObject(l90jsonObject, jgetf90ORIGIN9090cGDProjectStrings(l90gdProjectStrings)) THEN
            l90originJSONObject := jm90getJSONObject9019090hT9090cJSONObject(l90jsonObject, jgetf90ORIGIN9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            this.f90originName := jm90getString9019090hT9090cJSONObject(l90originJSONObject, jgetf90NAME9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
            this.f90originIdentifier := jm90getString9019090hT9090cJSONObject(l90originJSONObject, jgetf90IDENTIFIER9090cGDProjectStrings(l90gdProjectStrings));
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90originName := jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            this.f90originIdentifier := jgetf90NULL90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90fileAsString := jm90getString9019090hT9090cJSONObject(l90jsonObject, jgetf90FILE9090cGDProjectStrings(l90gdProjectStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDResource9090init9029090pTO;
PROCEDURE GDResource9090new9029090pTO*(l90kind: Object; l90jsonObject: Object): Object;
  VAR this: GDResource;
BEGIN
    GDResource9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDResource9090init9029090pTO(this, l90kind, l90jsonObject);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDResource9090new9029090pTO;

