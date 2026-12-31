(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDRoomCamera extends Object*)
TYPE
  GDRoomCamera* = POINTER TO GDRoomCameraDesc;
  GDRoomCameraDesc* = RECORD (ObjectDesc)
    f90active*: Object;
    f90centerX*: LONGREAL;
    f90centerY*: LONGREAL;
    f90changed*: BOOLEAN;
    f90moving*: BOOLEAN;
    f90zooming*: BOOLEAN;
  END;
VAR
  GDRoomCamera9090sinit: BOOLEAN;
PROCEDURE GDRoomCamera9090clinit*();
BEGIN
    IF GDRoomCamera9090sinit THEN RETURN END;
    GDRoomCamera9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDRoomCamera9090clinit;
PROCEDURE GDRoomCamera9090initFields*(this: GDRoomCamera);
BEGIN
    this.f90active := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRoomCamera9090initFields;
PROCEDURE GDRoomCamera9090init9009090p*(this: GDRoomCamera);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDRoomCamera9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDRoomCamera9090init9009090p;
PROCEDURE GDRoomCamera9090new9009090p*(): Object;
  VAR this: GDRoomCamera;
BEGIN
    GDRoomCamera9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRoomCamera9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRoomCamera9090new9009090p;
PROCEDURE (VAR this: GDRoomCameraDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cArrayList(this.f90active);
        IF jr90exc # NIL THEN RETURN END;
        this.f90changed := FALSE;
        this.f90moving := FALSE;
        this.f90zooming := FALSE;
END m90reset9009090p90rV;
PROCEDURE GDRoomCamera9090s90target9059090pDIIID*(l90position: LONGREAL; l90start: INTEGER; l90size: INTEGER; l90view: INTEGER; l90margin: LONGREAL): LONGREAL;
BEGIN
    GDRoomCamera9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((jr90d(jr90d(l90size)) + (jr90d(2.0D0) * l90margin)) <= jr90d(jr90d(l90view))) THEN
            RETURN (jr90d(jr90d(l90start)) + (jr90d(jr90d(l90size)) * 0.5D0));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90max9029090hDD(((jr90d(jr90d(l90start)) - l90margin) + (jr90d(jr90d(l90view)) * 0.5D0)), Math9090s90min9029090hDD(l90position, ((jr90d(jr90d((l90start + l90size))) + l90margin) - (jr90d(jr90d(l90view)) * 0.5D0))));
    RETURN 0.0D0;
END GDRoomCamera9090s90target9059090pDIIID;
(*jparams GDRoomCamera__m_follow_10__pOOOTDDDDII_rV GDInstructionState,ArrayList,GDObject,String,_,_,_,_,_,_*)
PROCEDURE (VAR this: GDRoomCameraDesc) m90follow90109090pOOOTDDDDII90rV*(l90state: Object; l90rooms: Object; l90trigger: Object; l90camera: Object; l90speed: LONGREAL; l90maxZoom: LONGREAL; l90minZoom: LONGREAL; l90margin: LONGREAL; l90width: INTEGER; l90height: INTEGER);
  VAR
    l90x: INTEGER;
    l90y: INTEGER;
    l90room: Object;
    l90goalX: LONGREAL;
    l90goalY: LONGREAL;
    l90fit: LONGREAL;
    l90goalZoom: LONGREAL;
    l90ratio: LONGREAL;
    l90zoom: LONGREAL;
    l90nextZoom: LONGREAL;
    l90nextX: LONGREAL;
    l90nextY: LONGREAL;
    l90layer: Object;
    jfi90N990710: INTEGER;
    jfit90N990710: Object;
  PROCEDURE ^ jif90N991704(): LONGREAL;
  PROCEDURE ^ jif90N9917799(): LONGREAL;
  PROCEDURE jif90N991704(): LONGREAL;
  BEGIN
    IF (l90maxZoom > jr90d(0.0D0)) THEN RETURN l90maxZoom ELSE RETURN 1 END;
  END jif90N991704;
  PROCEDURE jif90N9917799(): LONGREAL;
  BEGIN
    IF (l90speed > jr90d(0.0D0)) THEN RETURN l90speed ELSE RETURN 0.1D0 END;
  END jif90N9917799;
BEGIN
        this.f90changed := FALSE;
        this.f90moving := FALSE;
        this.f90zooming := FALSE;
        l90x := jm90CenterX9009090h9090cGDObject(l90trigger);
        IF jr90exc # NIL THEN RETURN END;
        l90y := jm90CenterY9009090h9090cGDObject(l90trigger);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N990710 := jm90iterator9009090h(l90rooms);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N990710 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N990710) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
                l90layer := jm90next9009090h9090cIterator(jfit90N990710);
                IF jr90exc # NIL THEN RETURN END;
            l90room := jgetf90gdObject9090cGDGameLayer(l90layer);
            IF jr90exc # NIL THEN RETURN END;
            IF ((((jm90isDestroyed9009090h9090cGDGameLayer(l90layer) OR (l90x < jm90X9009090h9090cGDObject(l90room))) OR (l90x >= (jm90X9009090h9090cGDObject(l90room) + jgetf90width9090cGDObject(l90room)))) OR (l90y < jm90Y9009090h9090cGDObject(l90room))) OR (l90y >= (jm90Y9009090h9090cGDObject(l90room) + jgetf90height9090cGDObject(l90room)))) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF jm90isEmpty9009090h9090cArrayList(this.f90active) THEN
                this.f90centerX := (jr90d(jr90d(jm90cameraLeft9019090hT9090cGDInstructionState(l90state, l90camera))) + (jr90d(jr90d(l90width)) * 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
                this.f90centerY := (jr90d(jr90d(jm90cameraTop9019090hT9090cGDInstructionState(l90state, l90camera))) + (jr90d(jr90d(l90height)) * 0.5D0));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (jm90get9019090hI9090cArrayList(this.f90active, 0) # l90layer) THEN
                this.f90changed := TRUE;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cArrayList(this.f90active);
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cArrayList(this.f90active, l90layer);
            IF jr90exc # NIL THEN RETURN END;
            l90goalX := GDRoomCamera9090s90target9059090hIIIID(l90x, jm90X9009090h9090cGDObject(l90room), jgetf90width9090cGDObject(l90room), l90width, l90margin);
            IF jr90exc # NIL THEN RETURN END;
            l90goalY := GDRoomCamera9090s90target9059090hIIIID(l90y, jm90Y9009090h9090cGDObject(l90room), jgetf90height9090cGDObject(l90room), l90height, l90margin);
            IF jr90exc # NIL THEN RETURN END;
            l90fit := Math9090s90min9029090hDD((jr90d(jr90d(l90width)) / ((jr90d(jr90d(jgetf90width9090cGDObject(l90room))) + (jr90d(2.0D0) * l90margin)))), (jr90d(jr90d(l90height)) / ((jr90d(jr90d(jgetf90height9090cGDObject(l90room))) + (jr90d(2.0D0) * l90margin)))));
            IF jr90exc # NIL THEN RETURN END;
            l90goalZoom := Math9090s90max9029090hDD(l90minZoom, Math9090s90min9029090hDD(jif90N991704(), l90fit));
            IF jr90exc # NIL THEN RETURN END;
            l90ratio := jif90N9917799();
            IF jr90exc # NIL THEN RETURN END;
            l90zoom := jm90cameraZoom9019090hT9090cGDInstructionState(l90state, l90camera);
            IF jr90exc # NIL THEN RETURN END;
            l90nextZoom := (Math9090s90ceil9019090hD((((l90zoom + (((l90goalZoom - l90zoom)) * l90ratio))) * jr90d(1000.0D0))) / jr90d(1000.0D0));
            IF jr90exc # NIL THEN RETURN END;
            l90nextX := (Math9090s90ceil9019090hD((((this.f90centerX + (((l90goalX - this.f90centerX)) * l90ratio))) * jr90d(100.0D0))) / jr90d(100.0D0));
            IF jr90exc # NIL THEN RETURN END;
            l90nextY := (Math9090s90ceil9019090hD((((this.f90centerY + (((l90goalY - this.f90centerY)) * l90ratio))) * jr90d(100.0D0))) / jr90d(100.0D0));
            IF jr90exc # NIL THEN RETURN END;
            this.f90moving := ((l90nextX # this.f90centerX) OR (l90nextY # this.f90centerY));
            IF jr90exc # NIL THEN RETURN END;
            this.f90zooming := (l90nextZoom # l90zoom);
            IF jr90exc # NIL THEN RETURN END;
            this.f90centerX := l90nextX;
            this.f90centerY := l90nextY;
            jm90easeView9059090hTDDDI9090cGDInstructionState(l90state, l90camera, (l90nextX - (jr90d(jr90d(l90width)) * 0.5D0)), (l90nextY - (jr90d(jr90d(l90height)) * 0.5D0)), l90nextZoom, 1);
            IF jr90exc # NIL THEN RETURN END;
            RETURN;
                EXIT;
            END;
        END;
END m90follow90109090pOOOTDDDDII90rV;

