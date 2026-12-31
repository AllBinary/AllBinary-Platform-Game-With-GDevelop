(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDEventForces extends Object*)
TYPE
  GDEventForces* = POINTER TO GDEventForcesDesc;
  GDEventForcesDesc* = RECORD (ObjectDesc)
    f90motions*: Object;
  END;
VAR
  GDEventForces9090sinit: BOOLEAN;
PROCEDURE GDEventForces9090clinit*();
BEGIN
    IF GDEventForces9090sinit THEN RETURN END;
    GDEventForces9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDEventForces9090clinit;
PROCEDURE GDEventForces9090initFields*(this: GDEventForces);
BEGIN
    this.f90motions := WeakHashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDEventForces9090initFields;
PROCEDURE GDEventForces9090init9009090p*(this: GDEventForces);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEventForces9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDEventForces9090init9009090p;
PROCEDURE GDEventForces9090new9009090p*(): Object;
  VAR this: GDEventForces;
BEGIN
    GDEventForces9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEventForces9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEventForces9090new9009090p;
(*jparams GDEventForces__m_setVelocity_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90setVelocity9039090pODD90rV*(l90layer: Object; l90x: LONGREAL; l90y: LONGREAL);
  VAR
    l90motion: Object;
BEGIN
        l90motion := GDEventForces90Motion9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vx9090cGDEventForces90Motion(l90motion), l90x);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vy9090cGDEventForces90Motion(l90motion), l90y);
        IF jr90exc # NIL THEN RETURN END;
        jm90put9029090hOO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer), l90motion);
        IF jr90exc # NIL THEN RETURN END;
END m90setVelocity9039090pODD90rV;
(*jparams GDEventForces__m_add_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90add9039090pODD90rV*(l90layer: Object; l90degrees: LONGREAL; l90speed: LONGREAL);
  VAR
    l90motion: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer), GDEventForces90Motion9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vx9090cGDEventForces90Motion(l90motion), (jgetf90vx9090cGDEventForces90Motion(l90motion) + (Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(l90degrees)) * l90speed)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vy9090cGDEventForces90Motion(l90motion), (jgetf90vy9090cGDEventForces90Motion(l90motion) + (Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(l90degrees)) * l90speed)));
        IF jr90exc # NIL THEN RETURN END;
END m90add9039090pODD90rV;
(*jparams GDEventForces__m_speed_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDEventForcesDesc) m90speed9019090pO90rD*(l90layer: Object): LONGREAL;
  VAR
    l90motion: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN Math9090s90hypot9029090hDD(jgetf90vx9090cGDEventForces90Motion(l90motion), jgetf90vy9090cGDEventForces90Motion(l90motion));
    RETURN 0.0D0;
END m90speed9019090pO90rD;
(*jparams GDEventForces__m_angle_1__pO_rD GDGameLayer*)
PROCEDURE (VAR this: GDEventForcesDesc) m90angle9019090pO90rD*(l90layer: Object): LONGREAL;
  VAR
    l90motion: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            RETURN jr90d(jm90ForceAngle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)));
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN jr90drem(((jr90d(360.0D0) + Math9090s90toDegrees9019090hD(Math9090s90atan29029090hDD(jgetf90vy9090cGDEventForces90Motion(l90motion), jgetf90vx9090cGDEventForces90Motion(l90motion))))), 360.0D0);
    RETURN 0.0D0;
END m90angle9019090pO90rD;
(*jparams GDEventForces__m_reflectNormal_3__pODD_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90reflectNormal9039090pODD90rV*(l90layer: Object; l90nx: LONGREAL; l90ny: LONGREAL);
  VAR
    l90motion: Object;
    l90dot: LONGREAL;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        l90dot := ((jgetf90vx9090cGDEventForces90Motion(l90motion) * l90nx) + (jgetf90vy9090cGDEventForces90Motion(l90motion) * l90ny));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90dot >= jr90d(0.0D0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vx9090cGDEventForces90Motion(l90motion), (jgetf90vx9090cGDEventForces90Motion(l90motion) - ((jr90d(2.0D0) * l90dot) * l90nx)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90vy9090cGDEventForces90Motion(l90motion), (jgetf90vy9090cGDEventForces90Motion(l90motion) - ((jr90d(2.0D0) * l90dot) * l90ny)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90xFraction9090cGDEventForces90Motion(l90motion), 0);
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90yFraction9090cGDEventForces90Motion(l90motion), 0);
        IF jr90exc # NIL THEN RETURN END;
END m90reflectNormal9039090pODD90rV;
(*jparams GDEventForces__m_reflect_3__pOZI_rV GDGameLayer,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90reflect9039090pOZI90rV*(l90layer: Object; l90horizontal: BOOLEAN; l90sign: INTEGER);
  VAR
    l90motion: Object;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        IF l90horizontal THEN
            jr90setget(jgetf90vx9090cGDEventForces90Motion(l90motion), (jr90d(l90sign) * Math9090s90abs9019090hD(jgetf90vx9090cGDEventForces90Motion(l90motion))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90xFraction9090cGDEventForces90Motion(l90motion), 0);
            IF jr90exc # NIL THEN RETURN END;
        ELSE
            jr90setget(jgetf90vy9090cGDEventForces90Motion(l90motion), (jr90d(l90sign) * Math9090s90abs9019090hD(jgetf90vy9090cGDEventForces90Motion(l90motion))));
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90yFraction9090cGDEventForces90Motion(l90motion), 0);
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90reflect9039090pOZI90rV;
(*jparams GDEventForces__m_stop_1__pO_rV GDGameLayer*)
PROCEDURE (VAR this: GDEventForcesDesc) m90stop9019090pO90rV*(l90layer: Object);
BEGIN
        jm90remove9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jm90StopForce9009090h9090cGDGameLayer(l90layer);
        IF jr90exc # NIL THEN RETURN END;
END m90stop9019090pO90rV;
(*jparams GDEventForces__m_impulse_4__pODDJ_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90impulse9049090pODDJ90rV*(l90layer: Object; l90degrees: LONGREAL; l90speed: LONGREAL; l90elapsed: LONGINT);
  VAR
    l90motion: Object;
    l90distance: LONGREAL;
BEGIN
        IF ((l90elapsed <= 0) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer), GDEventForces90Motion9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        l90distance := ((l90speed * jr90d(jr90d(l90elapsed))) / 1000.0D0);
        IF jr90exc # NIL THEN RETURN END;
        GDEventForces9090u90advance9059090hOODDJ(this.jself, l90layer, l90motion, (Math9090s90cos9019090hD(Math9090s90toRadians9019090hD(l90degrees)) * l90distance), (Math9090s90sin9019090hD(Math9090s90toRadians9019090hD(l90degrees)) * l90distance), l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
END m90impulse9049090pODDJ90rV;
(*jparams GDEventForces__m_component_3__pOZJ_rD GDGameLayer,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90component9039090pOZJ90rD*(l90layer: Object; l90horizontal: BOOLEAN; l90frame: LONGINT): LONGREAL;
  VAR
    l90motion: Object;
    l90base: LONGREAL;
  PROCEDURE ^ jif90N829938(): LONGREAL;
  PROCEDURE ^ jif90N83064(): LONGREAL;
  PROCEDURE jif90N829938(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90vx9090cGDEventForces90Motion(l90motion) ELSE RETURN jgetf90vy9090cGDEventForces90Motion(l90motion) END;
  END jif90N829938;
  PROCEDURE jif90N83064(): LONGREAL;
  BEGIN
    IF l90horizontal THEN RETURN jgetf90frameX9090cGDEventForces90Motion(l90motion) ELSE RETURN jgetf90frameY9090cGDEventForces90Motion(l90motion) END;
  END jif90N83064;
BEGIN
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (l90motion = NIL) THEN
            RETURN 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        l90base := jif90N829938();
        IF jr90exc # NIL THEN RETURN 0.0 END;
        IF (jgetf90impulseFrame9090cGDEventForces90Motion(l90motion) # l90frame) THEN
            RETURN l90base;
        END;
        IF jr90exc # NIL THEN RETURN 0.0 END;
        RETURN (l90base + (jif90N83064()));
    RETURN 0.0D0;
END m90component9039090pOZJ90rD;
(*jparams GDEventForces__m_impulseXY_4__pODDJ_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90impulseXY9049090pODDJ90rV*(l90layer: Object; l90vx: LONGREAL; l90vy: LONGREAL; l90elapsed: LONGINT);
BEGIN
        GDEventForces9090u90moveBy9049090hODDJ(this.jself, l90layer, ((l90vx * jr90d(jr90d(l90elapsed))) / 1000.0D0), ((l90vy * jr90d(jr90d(l90elapsed))) / 1000.0D0), l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
END m90impulseXY9049090pODDJ90rV;
(*jparams GDEventForces__m_impulseXY_5__pODDJJ_rV GDGameLayer,_,_,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90impulseXY9059090pODDJJ90rV*(l90layer: Object; l90vx: LONGREAL; l90vy: LONGREAL; l90elapsed: LONGINT; l90frame: LONGINT);
  VAR
    l90motion: Object;
BEGIN
        GDEventForces9090u90impulseXY9049090hODDJ(this.jself, l90layer, l90vx, l90vy, l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        IF (jgetf90impulseFrame9090cGDEventForces90Motion(l90motion) # l90frame) THEN
            jr90setget(jgetf90frameX9090cGDEventForces90Motion(l90motion), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90frameY9090cGDEventForces90Motion(l90motion), 0);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90impulseFrame9090cGDEventForces90Motion(l90motion), l90frame);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90frameX9090cGDEventForces90Motion(l90motion), (jgetf90frameX9090cGDEventForces90Motion(l90motion) + l90vx));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90frameY9090cGDEventForces90Motion(l90motion), (jgetf90frameY9090cGDEventForces90Motion(l90motion) + l90vy));
        IF jr90exc # NIL THEN RETURN END;
END m90impulseXY9059090pODDJJ90rV;
(*jparams GDEventForces__m_moveBy_4__pODDJ_rV GDGameLayer,_,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90moveBy9049090pODDJ90rV*(l90layer: Object; l90dx: LONGREAL; l90dy: LONGREAL; l90elapsed: LONGINT);
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer), GDEventForces90Motion9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDEventForces9090u90advance9059090hOODDJ(this.jself, l90layer, jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer)), l90dx, l90dy, l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
END m90moveBy9049090pODDJ90rV;
(*jparams GDEventForces__m_rotate_2__pOD_rV GDGameLayer,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90rotate9029090pOD90rV*(l90layer: Object; l90degrees: LONGREAL);
  VAR
    l90motion: Object;
    l90turn: INTEGER;
BEGIN
        IF (~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) THEN
            jm90put9029090hOO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer), GDEventForces90Motion9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90angleFraction9090cGDEventForces90Motion(l90motion), (jgetf90angleFraction9090cGDEventForces90Motion(l90motion) + l90degrees));
        IF jr90exc # NIL THEN RETURN END;
        l90turn := jr90l2i(Math9090s90round9019090hD(jgetf90angleFraction9090cGDEventForces90Motion(l90motion)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90angleFraction9090cGDEventForces90Motion(l90motion), (jgetf90angleFraction9090cGDEventForces90Motion(l90motion) - l90turn));
        IF jr90exc # NIL THEN RETURN END;
        IF (l90turn # 0) THEN
            jm90setAngle9029090hIO9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer), jr90i16(((jm90Angle9009090h9090cGDObject(jgetf90gdObject9090cGDGameLayer(l90layer)) + l90turn))), l90layer);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90rotate9029090pOD90rV;
(*jparams GDEventForces__m_advance_5__pOODDJ_rV GDGameLayer,GDEventForces_Motion,_,_,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90advance9059090pOODDJ90rV*(l90layer: Object; l90motion: Object; l90x: LONGREAL; l90y: LONGREAL; l90elapsed: LONGINT);
  VAR
    l90dx90j1: INTEGER;
    l90dy90j1: INTEGER;
BEGIN
        jr90setget(jgetf90xFraction9090cGDEventForces90Motion(l90motion), (jgetf90xFraction9090cGDEventForces90Motion(l90motion) + l90x));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90yFraction9090cGDEventForces90Motion(l90motion), (jgetf90yFraction9090cGDEventForces90Motion(l90motion) + l90y));
        IF jr90exc # NIL THEN RETURN END;
        l90dx90j1 := jr90l2i(Math9090s90round9019090hD(jgetf90xFraction9090cGDEventForces90Motion(l90motion)));
        IF jr90exc # NIL THEN RETURN END;
        l90dy90j1 := jr90l2i(Math9090s90round9019090hD(jgetf90yFraction9090cGDEventForces90Motion(l90motion)));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90xFraction9090cGDEventForces90Motion(l90motion), (jgetf90xFraction9090cGDEventForces90Motion(l90motion) - l90dx90j1));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90yFraction9090cGDEventForces90Motion(l90motion), (jgetf90yFraction9090cGDEventForces90Motion(l90motion) - l90dy90j1));
        IF jr90exc # NIL THEN RETURN END;
        jm90setPosition9039090hIII9090cGDGameLayer(l90layer, (jm90getXP9009090h9090cGDGameLayer(l90layer) + l90dx90j1), (jm90getYP9009090h9090cGDGameLayer(l90layer) + l90dy90j1), jm90getZP9009090h9090cGDGameLayer(l90layer));
        IF jr90exc # NIL THEN RETURN END;
        jm90updateGDObject9019090hJ9090cGDGameLayer(l90layer, l90elapsed);
        IF jr90exc # NIL THEN RETURN END;
END m90advance9059090pOODDJ90rV;
(*jparams GDEventForces__m_step_2__pOJ_rV BasicArrayList,_*)
PROCEDURE (VAR this: GDEventForcesDesc) m90step9029090pOJ90rV*(l90layers: Object; l90elapsed: LONGINT);
  VAR
    l90layer: Object;
    l90motion: Object;
    l90i: INTEGER;
BEGIN
        IF (l90elapsed <= 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        LOOP
            IF ~((l90i < jm90size9009090h9090cBasicArrayList(l90layers))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90layer := jcast90GDGameLayer(jm90get9019090hI9090cBasicArrayList(l90layers, l90i));
            IF jr90exc # NIL THEN RETURN END;
            IF ((~jm90containsKey9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer))) OR jm90isDestroyed9009090h9090cGDGameLayer(l90layer)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90motion := jm90get9019090hO9090cWeakHashMap(this.f90motions, jgetf90gdObject9090cGDGameLayer(l90layer));
            IF jr90exc # NIL THEN RETURN END;
            GDEventForces9090u90advance9059090hOODDJ(this.jself, l90layer, l90motion, ((jgetf90vx9090cGDEventForces90Motion(l90motion) * jr90d(l90elapsed)) / 1000.0D0), ((jgetf90vy9090cGDEventForces90Motion(l90motion) * jr90d(l90elapsed)) / 1000.0D0), l90elapsed);
            IF jr90exc # NIL THEN RETURN END;
                EXIT;
            END;
            l90i := l90i + 1;
        END;
END m90step9029090pOJ90rV;
PROCEDURE (VAR this: GDEventForcesDesc) m90reset9009090p90rV*();
BEGIN
        jm90clear9009090h9090cWeakHashMap(this.f90motions);
        IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;

(*jclass GDEventForces_Motion extends Object*)
(*jouter GDEventForces_Motion GDEventForces static*)
TYPE
  GDEventForces90Motion* = POINTER TO GDEventForces90MotionDesc;
  GDEventForces90MotionDesc* = RECORD (ObjectDesc)
    f90vx*: LONGREAL;
    f90vy*: LONGREAL;
    f90xFraction*: LONGREAL;
    f90yFraction*: LONGREAL;
    f90angleFraction*: LONGREAL;
    f90impulseFrame*: LONGINT;
    f90frameX*: LONGREAL;
    f90frameY*: LONGREAL;
  END;
VAR
  GDEventForces90Motion9090sinit: BOOLEAN;
PROCEDURE GDEventForces90Motion9090clinit*();
BEGIN
    IF GDEventForces90Motion9090sinit THEN RETURN END;
    GDEventForces90Motion9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDEventForces90Motion9090clinit;
PROCEDURE GDEventForces90Motion9090initFields*(this: GDEventForces90Motion);
BEGIN
    this.f90impulseFrame := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDEventForces90Motion9090initFields;
PROCEDURE GDEventForces90Motion9090init9009090p*(this: GDEventForces90Motion);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDEventForces90Motion9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDEventForces90Motion9090init9009090p;
PROCEDURE GDEventForces90Motion9090new9009090p*(): Object;
  VAR this: GDEventForces90Motion;
BEGIN
    GDEventForces90Motion9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDEventForces90Motion9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDEventForces90Motion9090new9009090p;

