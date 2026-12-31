(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer.special*)

(*jclass TempGameLayerUtil extends Object*)
TYPE
  TempGameLayerUtil* = POINTER TO TempGameLayerUtilDesc;
  TempGameLayerUtilDesc* = RECORD (ObjectDesc)
    f90gameLayerArray*: JObjArray;
  END;
VAR
  TempGameLayerUtil9090sinit: BOOLEAN;
  TempGameLayerUtil9090sv90instance*: Object;
PROCEDURE TempGameLayerUtil9090sget90instance*(): Object; BEGIN TempGameLayerUtil9090clinit(); RETURN TempGameLayerUtil9090sv90instance END TempGameLayerUtil9090sget90instance;
PROCEDURE TempGameLayerUtil9090sset90instance*(v: Object): Object; BEGIN TempGameLayerUtil9090clinit(); TempGameLayerUtil9090sv90instance := v; RETURN v END TempGameLayerUtil9090sset90instance;
PROCEDURE TempGameLayerUtil9090clinit*();
BEGIN
    IF TempGameLayerUtil9090sinit THEN RETURN END;
    TempGameLayerUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    TempGameLayerUtil9090sv90instance := TempGameLayerUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END TempGameLayerUtil9090clinit;
PROCEDURE TempGameLayerUtil9090initFields*(this: TempGameLayerUtil);
BEGIN
    this.f90gameLayerArray := jr90newObjArray(5);
    IF jr90exc # NIL THEN RETURN END;
END TempGameLayerUtil9090initFields;
PROCEDURE TempGameLayerUtil9090init9009090p*(this: TempGameLayerUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    TempGameLayerUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END TempGameLayerUtil9090init9009090p;
PROCEDURE TempGameLayerUtil9090new9009090p*(): Object;
  VAR this: TempGameLayerUtil;
BEGIN
    TempGameLayerUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    TempGameLayerUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END TempGameLayerUtil9090new9009090p;
PROCEDURE TempGameLayerUtil9090s90getInstance9009090p*(): Object;
BEGIN
    TempGameLayerUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN TempGameLayerUtil9090sget90instance();
    RETURN NIL;
END TempGameLayerUtil9090s90getInstance9009090p;
PROCEDURE (VAR this: TempGameLayerUtilDesc) m90clear9009090p90rV*();
  VAR
    l90index: INTEGER;
BEGIN
        l90index := 0;
        WHILE (l90index < 5) DO
            IF jr90exc # NIL THEN RETURN END;
            this.f90gameLayerArray.a[l90index] := NIL;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90clear9009090p90rV;
PROCEDURE (VAR this: TempGameLayerUtilDesc) m90clear29009090p90rV*();
BEGIN
        TempGameLayerUtil9090u90clear9009090h(this.jself);
        IF jr90exc # NIL THEN RETURN END;
END m90clear29009090p90rV;

