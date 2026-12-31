(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDTurret extends Object*)
TYPE
  GDTurret* = POINTER TO GDTurretDesc;
  GDTurretDesc* = RECORD (ObjectDesc)
    f90name*: Object;
    f90minimum*: LONGREAL;
    f90maximum*: LONGREAL;
    f90speedMax*: LONGREAL;
    f90acceleration*: LONGREAL;
    f90deceleration*: LONGREAL;
    f90rotate*: BOOLEAN;
    f90origin*: LONGREAL;
    f90angle*: LONGREAL;
    f90speed*: LONGREAL;
    f90clockwise*: BOOLEAN;
    f90counterClockwise*: BOOLEAN;
    f90moved*: BOOLEAN;
  END;
VAR
  GDTurret9090sinit: BOOLEAN;
PROCEDURE GDTurret9090clinit*();
BEGIN
    IF GDTurret9090sinit THEN RETURN END;
    GDTurret9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDTurret9090clinit;
PROCEDURE GDTurret9090initFields*(this: GDTurret);
BEGIN
END GDTurret9090initFields;
PROCEDURE GDTurret9090init9079090pTDDDDDZ*(this: GDTurret; l90name: Object; l90minimum: LONGREAL; l90maximum: LONGREAL; l90speedMax: LONGREAL; l90acceleration: LONGREAL; l90deceleration: LONGREAL; l90rotate: BOOLEAN);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDTurret9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        this.f90name := l90name;
        this.f90minimum := l90minimum;
        this.f90maximum := l90maximum;
        this.f90speedMax := l90speedMax;
        this.f90acceleration := l90acceleration;
        this.f90deceleration := l90deceleration;
        this.f90rotate := l90rotate;
        this.f90angle := GDTurret9090u90limit9019090hD(this, (((l90minimum + l90maximum)) / jr90d(2.0D0)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90origin := ((((l90minimum + l90maximum)) / jr90d(2.0D0)) - jr90d(180.0D0));
        IF jr90exc # NIL THEN RETURN END;
END GDTurret9090init9079090pTDDDDDZ;
PROCEDURE GDTurret9090new9079090pTDDDDDZ*(l90name: Object; l90minimum: LONGREAL; l90maximum: LONGREAL; l90speedMax: LONGREAL; l90acceleration: LONGREAL; l90deceleration: LONGREAL; l90rotate: BOOLEAN): Object;
  VAR this: GDTurret;
BEGIN
    GDTurret9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTurret9090init9079090pTDDDDDZ(this, l90name, l90minimum, l90maximum, l90speedMax, l90acceleration, l90deceleration, l90rotate);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTurret9090new9079090pTDDDDDZ;
PROCEDURE GDTurret9090s90degrees9019090pD*(l90value: LONGREAL): LONGREAL;
BEGIN
    GDTurret9090clinit();
    IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (l90value - (jr90d(360.0D0) * Math9090s90floor9019090hD((l90value / jr90d(360.0D0)))));
    RETURN 0.0D0;
END GDTurret9090s90degrees9019090pD;
PROCEDURE (VAR this: GDTurretDesc) m90limit9019090pD90rD*(l90value: LONGREAL): LONGREAL;
BEGIN
        IF (this.f90minimum = this.f90maximum) THEN
            RETURN GDTurret9090s90degrees9019090hD(l90value);
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (this.f90minimum < this.f90maximum) THEN
            RETURN Math9090s90max9029090hDD(this.f90minimum, Math9090s90min9029090hDD(this.f90maximum, l90value));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN l90value;
    RETURN 0.0D0;
END m90limit9019090pD90rD;
(*jparams GDTurret__m_target_3__pODD_rD GDObject,_,_*)
PROCEDURE (VAR this: GDTurretDesc) m90target9039090pODD90rD*(l90anyType: Object; l90x: LONGREAL; l90y: LONGREAL): LONGREAL;
  VAR
    l90direction: LONGREAL;
BEGIN
        l90direction := Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD((l90y - jr90d(jr90d(jm90Y9009090h9090cGDObject(l90anyType)))), (l90x - jr90d(jr90d(jm90X9009090h9090cGDObject(l90anyType))))));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (this.f90origin + GDTurret9090s90degrees9019090hD((l90direction - this.f90origin)));
    RETURN 0.0D0;
END m90target9039090pODD90rD;
PROCEDURE (VAR this: GDTurretDesc) m90angle9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90angle;
    RETURN 0.0D0;
END m90angle9009090p90rD;
PROCEDURE (VAR this: GDTurretDesc) m90moving9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90moved;
    RETURN FALSE;
END m90moving9009090p90rZ;
PROCEDURE (VAR this: GDTurretDesc) m90moveClockwise9009090p90rV*();
BEGIN
        this.f90clockwise := TRUE;
END m90moveClockwise9009090p90rV;
PROCEDURE (VAR this: GDTurretDesc) m90moveCounterClockwise9009090p90rV*();
BEGIN
        this.f90counterClockwise := TRUE;
END m90moveCounterClockwise9009090p90rV;
(*jparams GDTurret__m_moveToward_4__pODDD_rV GDObject,_,_,_*)
PROCEDURE (VAR this: GDTurretDesc) m90moveToward9049090pODDD90rV*(l90anyType: Object; l90x: LONGREAL; l90y: LONGREAL; l90margin: LONGREAL);
  VAR
    l90target: LONGREAL;
BEGIN
        l90target := GDTurret9090u90target9039090hODD(this.jself, l90anyType, l90x, l90y);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90minimum < this.f90maximum) THEN
            IF (this.f90angle > (l90target + l90margin)) THEN
                GDTurret9090u90moveCounterClockwise9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (this.f90angle < (l90target - l90margin)) THEN
                GDTurret9090u90moveClockwise9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (this.f90minimum = this.f90maximum) THEN
            IF (GDTurret9090s90degrees9019090hD(((jr90d(180.0D0) + l90target) - this.f90angle)) < (jr90d(180.0D0) - l90margin)) THEN
                GDTurret9090u90moveCounterClockwise9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (GDTurret9090s90degrees9019090hD(((jr90d(180.0D0) + this.f90angle) - l90target)) < (jr90d(180.0D0) - l90margin)) THEN
                GDTurret9090u90moveClockwise9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90moveToward9049090pODDD90rV;
(*jparams GDTurret__m_aimToward_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDTurretDesc) m90aimToward9039090pODD90rV*(l90layer: Object; l90x: LONGREAL; l90y: LONGREAL);
BEGIN
        GDTurret9090u90aim9029090hOD(this.jself, l90layer, GDTurret9090u90target9039090hODD(this.jself, jgetf90gdObject9090cGDGameLayer(l90layer), l90x, l90y));
        IF jr90exc # NIL THEN RETURN END;
END m90aimToward9039090pODD90rV;
(*jparams GDTurret__m_aim_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDTurretDesc) m90aim9029090pOD90rV*(l90layer: Object; l90value: LONGREAL);
BEGIN
        this.f90angle := GDTurret9090u90limit9019090hD(this.jself, l90value);
        IF jr90exc # NIL THEN RETURN END;
        IF this.f90rotate THEN
            jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(jr90d2i(this.f90angle)), l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90aim9029090pOD90rV;
(*jparams GDTurret__m_step_2__pOJ_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDTurretDesc) m90step9029090pOJ90rV*(l90layer: Object; l90elapsedMillis: LONGINT);
  VAR
    l90seconds: LONGREAL;
  PROCEDURE jif90N81673(): LONGREAL;
  BEGIN
    IF this.f90clockwise THEN RETURN this.f90acceleration ELSE RETURN (-this.f90acceleration) END;
  END jif90N81673;
BEGIN
        l90seconds := (jr90d(jr90d(l90elapsedMillis)) / 1000.0D0);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90clockwise = this.f90counterClockwise) THEN
            IF (this.f90speed > jr90d(0.0D0)) THEN
                this.f90speed := Math9090s90max9029090hID(0, (this.f90speed - (this.f90deceleration * l90seconds)));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF (this.f90speed < jr90d(0.0D0)) THEN
                this.f90speed := Math9090s90min9029090hID(0, (this.f90speed + (this.f90deceleration * l90seconds)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            this.f90speed := (this.f90speed + ((jif90N81673()) * l90seconds));
            IF jr90exc # NIL THEN RETURN END;
            this.f90speed := Math9090s90max9029090hDD((-this.f90speedMax), Math9090s90min9029090hDD(this.f90speedMax, this.f90speed));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDTurret9090u90aim9029090hOD(this.jself, l90layer, (this.f90angle + (this.f90speed * l90seconds)));
        IF jr90exc # NIL THEN RETURN END;
        this.f90moved := (this.f90speed # jr90d(0.0D0));
        IF jr90exc # NIL THEN RETURN END;
        this.f90clockwise := FALSE;
        this.f90counterClockwise := FALSE;
END m90step9029090pOJ90rV;

