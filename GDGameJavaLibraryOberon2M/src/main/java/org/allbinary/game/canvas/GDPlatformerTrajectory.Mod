(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDPlatformerTrajectory extends Object*)
TYPE
  GDPlatformerTrajectory* = POINTER TO GDPlatformerTrajectoryDesc;
  GDPlatformerTrajectoryDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDPlatformerTrajectory9090sinit: BOOLEAN;
PROCEDURE GDPlatformerTrajectory9090clinit*();
BEGIN
    IF GDPlatformerTrajectory9090sinit THEN RETURN END;
    GDPlatformerTrajectory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformerTrajectory9090clinit;
PROCEDURE GDPlatformerTrajectory9090initFields*(this: GDPlatformerTrajectory);
BEGIN
END GDPlatformerTrajectory9090initFields;
PROCEDURE GDPlatformerTrajectory9090init9009090p*(this: GDPlatformerTrajectory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDPlatformerTrajectory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDPlatformerTrajectory9090init9009090p;
PROCEDURE GDPlatformerTrajectory9090new9009090p*(): Object;
  VAR this: GDPlatformerTrajectory;
BEGIN
    GDPlatformerTrajectory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDPlatformerTrajectory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDPlatformerTrajectory9090new9009090p;
PROCEDURE GDPlatformerTrajectory9090s90jumpY9059090pDDDDD*(l90time: LONGREAL; l90sustain: LONGREAL; l90speed: LONGREAL; l90gravity: LONGREAL; l90maxFall: LONGREAL): LONGREAL;
  VAR
    l90fallTime: LONGREAL;
    l90falling: LONGREAL;
    l90held: LONGREAL;
    l90decay: LONGREAL;
BEGIN
    GDPlatformerTrajectory9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90gravity <= jr90d(0.0D0)) THEN
            RETURN ((-l90speed) * l90time);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90fallTime := Math9090s90min9029090hDD(l90time, (l90maxFall / l90gravity));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90falling := ((((l90gravity * l90fallTime) * l90fallTime) / jr90d(2.0D0)) + (l90maxFall * ((l90time - l90fallTime))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90held := Math9090s90min9029090hDD(l90time, l90sustain);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90decay := Math9090s90min9029090hDD((l90time - l90held), (l90speed / l90gravity));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((l90falling - (l90speed * ((l90held + l90decay)))) + (((l90gravity * l90decay) * l90decay) / jr90d(2.0D0)));
    RETURN 0.0D0;
END GDPlatformerTrajectory9090s90jumpY9059090pDDDDD;
PROCEDURE GDPlatformerTrajectory9090s90peakTime9049090pDDDD*(l90sustain: LONGREAL; l90speed: LONGREAL; l90gravity: LONGREAL; l90maxFall: LONGREAL): LONGREAL;
  VAR
    l90peak: LONGREAL;
BEGIN
    GDPlatformerTrajectory9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90gravity <= jr90d(0.0D0)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90speed <= Math9090s90min9029090hDD(l90maxFall, (l90gravity * l90sustain))) THEN
            RETURN (l90speed / l90gravity);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90peak := (((l90sustain + (l90speed / l90gravity))) / jr90d(2.0D0));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90peak <= (l90maxFall / l90gravity)) THEN
            RETURN l90peak;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (l90sustain + (((l90speed - l90maxFall)) / l90gravity));
    RETURN 0.0D0;
END GDPlatformerTrajectory9090s90peakTime9049090pDDDD;
PROCEDURE GDPlatformerTrajectory9090s90speedForHeight9049090pDDDD*(l90height: LONGREAL; l90sustain: LONGREAL; l90gravity: LONGREAL; l90maxFall: LONGREAL): LONGREAL;
  VAR
    l90energy: LONGREAL;
    l90heldSpeed: LONGREAL;
    l90change: LONGREAL;
    l90common: LONGREAL;
BEGIN
    GDPlatformerTrajectory9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90gravity <= jr90d(0.0D0)) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90energy := ((jr90d(2) * Math9090s90abs9019090hD(l90height)) * l90gravity);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90heldSpeed := Math9090s90sqrt9019090hD(l90energy);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90change := (l90gravity * l90sustain);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90heldSpeed <= Math9090s90min9029090hDD(l90change, l90maxFall)) THEN
            RETURN l90heldSpeed;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90common := Math9090s90sqrt9019090hD((jr90d(2.0D0) * (((l90change * l90change) + l90energy))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90common <= (jr90d(2.0D0) * l90maxFall)) THEN
            RETURN (l90common - l90change);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN ((l90maxFall - l90change) + Math9090s90sqrt9019090hD(Math9090s90max9029090hID(0, (((l90change * l90change) + l90energy) - (l90maxFall * l90maxFall)))));
    RETURN 0.0D0;
END GDPlatformerTrajectory9090s90speedForHeight9049090pDDDD;
PROCEDURE GDPlatformerTrajectory9090s90crossingTime9069090pDZDDDD*(l90y: LONGREAL; l90descending: BOOLEAN; l90sustain: LONGREAL; l90speed: LONGREAL; l90gravity: LONGREAL; l90maxFall: LONGREAL): LONGREAL;
  VAR
    l90peak: LONGREAL;
    l90left: LONGREAL;
    l90right: LONGREAL;
    l90terminalY: LONGREAL;
    l90middle: LONGREAL;
    l90i: INTEGER;
  PROCEDURE ^ jif90N68042(): LONGREAL;
  PROCEDURE ^ jif90N680899(): LONGREAL;
  PROCEDURE jif90N68042(): LONGREAL;
  BEGIN
    IF l90descending THEN RETURN l90peak ELSE RETURN 0 END;
  END jif90N68042;
  PROCEDURE jif90N680899(): LONGREAL;
  BEGIN
    IF l90descending THEN RETURN Math9090s90max9029090hDD((l90sustain + (l90speed / l90gravity)), (l90maxFall / l90gravity)) ELSE RETURN l90peak END;
  END jif90N680899;
BEGIN
    GDPlatformerTrajectory9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((l90gravity <= jr90d(0.0D0)) OR (l90maxFall <= jr90d(0.0D0))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90peak := GDPlatformerTrajectory9090s90peakTime9049090hDDDD(l90sustain, l90speed, l90gravity, l90maxFall);
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90y <= GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(l90peak, l90sustain, l90speed, l90gravity, l90maxFall)) THEN
            RETURN l90peak;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF ((~l90descending) & (l90y >= jr90d(0.0D0))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90left := jif90N68042();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90right := jif90N680899();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF l90descending THEN
            l90terminalY := GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(l90right, l90sustain, l90speed, l90gravity, l90maxFall);
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (l90y >= l90terminalY) THEN
                RETURN (l90right + (((l90y - l90terminalY)) / l90maxFall));
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
        END;
        l90i := 0;
        WHILE (l90i < 48) DO
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90middle := (((l90left + l90right)) / jr90d(2.0D0));
            IF jr90exc # NIL THEN RETURN 0.0 END;
            IF (((GDPlatformerTrajectory9090s90jumpY9059090hDDDDD(l90middle, l90sustain, l90speed, l90gravity, l90maxFall) < l90y)) = l90descending) THEN
                l90left := l90middle;
            ELSE
                l90right := l90middle;
            END;
            IF jr90exc # NIL THEN RETURN 0.0 END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (((l90left + l90right)) / jr90d(2.0D0));
    RETURN 0.0D0;
END GDPlatformerTrajectory9090s90crossingTime9069090pDZDDDD;

