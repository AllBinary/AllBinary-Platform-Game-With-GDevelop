(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layout*)

(*jclass GDVideoTimeline extends Object*)
TYPE
  GDVideoTimeline* = POINTER TO GDVideoTimelineDesc;
  GDVideoTimelineDesc* = RECORD (ObjectDesc)
    f90frames*: INTEGER;
    f90stripSize*: INTEGER;
    f90rate*: LONGREAL;
    f90time*: LONGREAL;
    f90playing*: BOOLEAN;
    f90loop*: BOOLEAN;
    f90muted*: BOOLEAN;
    f90toggleHeld*: BOOLEAN;
    f90playingAtToggle*: BOOLEAN;
    f90volume*: LONGREAL;
  END;
VAR
  GDVideoTimeline9090sinit: BOOLEAN;
  GDVideoTimeline9090sv90EMPTY*: Object;
PROCEDURE GDVideoTimeline9090sget90EMPTY*(): Object; BEGIN GDVideoTimeline9090clinit(); RETURN GDVideoTimeline9090sv90EMPTY END GDVideoTimeline9090sget90EMPTY;
PROCEDURE GDVideoTimeline9090sset90EMPTY*(v: Object): Object; BEGIN GDVideoTimeline9090clinit(); GDVideoTimeline9090sv90EMPTY := v; RETURN v END GDVideoTimeline9090sset90EMPTY;
PROCEDURE GDVideoTimeline9090clinit*();
BEGIN
    IF GDVideoTimeline9090sinit THEN RETURN END;
    GDVideoTimeline9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDVideoTimeline9090sv90EMPTY := GDVideoTimeline9090new9059090hIIIZI(0, 1, 1, FALSE, 0);
    IF jr90exc # NIL THEN RETURN END;
END GDVideoTimeline9090clinit;
PROCEDURE GDVideoTimeline9090initFields*(this: GDVideoTimeline);
BEGIN
END GDVideoTimeline9090initFields;
PROCEDURE GDVideoTimeline9090init9059090pIIDZD*(this: GDVideoTimeline; l90frames: INTEGER; l90stripSize: INTEGER; l90rate: LONGREAL; l90loop: BOOLEAN; l90volume: LONGREAL);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDVideoTimeline9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        IF (((l90frames < 0) OR (l90stripSize < 1)) OR (~((l90rate > jr90d(0.0D0))))) THEN
            jr90throw(IllegalArgumentException9090new9019090hT(jr90str("Invalid video dimensions")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90frames := l90frames;
        this.f90stripSize := l90stripSize;
        this.f90rate := l90rate;
        this.f90loop := l90loop;
        this.f90volume := Math9090s90max9029090hID(0, Math9090s90min9029090hID(100, l90volume));
        IF jr90exc # NIL THEN RETURN END;
END GDVideoTimeline9090init9059090pIIDZD;
PROCEDURE GDVideoTimeline9090new9059090pIIDZD*(l90frames: INTEGER; l90stripSize: INTEGER; l90rate: LONGREAL; l90loop: BOOLEAN; l90volume: LONGREAL): Object;
  VAR this: GDVideoTimeline;
BEGIN
    GDVideoTimeline9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDVideoTimeline9090init9059090pIIDZD(this, l90frames, l90stripSize, l90rate, l90loop, l90volume);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDVideoTimeline9090new9059090pIIDZD;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90toggleRequested9019090pZ90rZ*(l90down: BOOLEAN): BOOLEAN;
  VAR
    l90edge: BOOLEAN;
BEGIN
        l90edge := ((l90down & (~this.f90toggleHeld)) & (this.f90frames > 0));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF l90edge THEN
            this.f90playingAtToggle := this.f90playing;
        END;
        this.f90toggleHeld := (l90down & (this.f90frames > 0));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN l90edge;
    RETURN FALSE;
END m90toggleRequested9019090pZ90rZ;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90play9009090p90rV*();
BEGIN
        IF (this.f90frames = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90time >= GDVideoTimeline9090u90duration9009090h(this.jself)) THEN
            this.f90time := 0.0D0;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90playing := TRUE;
END m90play9009090p90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90pause9009090p90rV*();
BEGIN
        this.f90playing := FALSE;
END m90pause9009090p90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90playing9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90playing;
    RETURN FALSE;
END m90playing9009090p90rZ;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90wasPlaying9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90playingAtToggle;
    RETURN FALSE;
END m90wasPlaying9009090p90rZ;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90looping9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90loop;
    RETURN FALSE;
END m90looping9009090p90rZ;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90muted9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN this.f90muted;
    RETURN FALSE;
END m90muted9009090p90rZ;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90loop9019090pZ90rV*(l90enabled: BOOLEAN);
BEGIN
        IF (this.f90frames > 0) THEN
            this.f90loop := l90enabled;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90loop9019090pZ90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90mute9019090pZ90rV*(l90enabled: BOOLEAN);
BEGIN
        IF (this.f90frames > 0) THEN
            this.f90muted := l90enabled;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90mute9019090pZ90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90volume9019090pD90rV*(l90value: LONGREAL);
BEGIN
        IF (this.f90frames > 0) THEN
            this.f90volume := Math9090s90max9029090hID(0, Math9090s90min9029090hID(100, l90value));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90volume9019090pD90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90volume9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90volume;
    RETURN 0.0D0;
END m90volume9009090p90rD;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90duration9009090p90rD*(): LONGREAL;
BEGIN
        RETURN (jr90d(jr90d(this.f90frames)) / this.f90rate);
    RETURN 0.0D0;
END m90duration9009090p90rD;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90time9009090p90rD*(): LONGREAL;
BEGIN
        RETURN this.f90time;
    RETURN 0.0D0;
END m90time9009090p90rD;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90seek9019090pD90rV*(l90seconds: LONGREAL);
BEGIN
        IF ((this.f90frames > 0) & (~Double9090s90isNaN9019090hD(l90seconds))) THEN
            this.f90time := Math9090s90max9029090hID(0, Math9090s90min9029090hDD(GDVideoTimeline9090u90duration9009090h(this.jself), l90seconds));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90seek9019090pD90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90advance9019090pJ90rV*(l90milliseconds: LONGINT);
BEGIN
        IF ((~this.f90playing) OR (l90milliseconds <= 0)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        this.f90time := (this.f90time + (jr90d(jr90d(l90milliseconds)) * 0.001D0));
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90time >= GDVideoTimeline9090u90duration9009090h(this.jself)) THEN
            IF this.f90loop THEN
                this.f90time := jr90drem(this.f90time, GDVideoTimeline9090u90duration9009090h(this.jself));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                this.f90time := GDVideoTimeline9090u90duration9009090h(this.jself);
                IF jr90exc # NIL THEN RETURN END;
                this.f90playing := FALSE;
            END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90advance9019090pJ90rV;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90frame9009090p90rI*(): INTEGER;
BEGIN
        RETURN Math9090s90max9029090hII(0, Math9090s90min9029090hII((this.f90frames - 1), jr90d2i(((this.f90time * this.f90rate)))));
    RETURN 0;
END m90frame9009090p90rI;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90strip9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90idiv(GDVideoTimeline9090u90frame9009090h(this.jself), this.f90stripSize);
    RETURN 0;
END m90strip9009090p90rI;
PROCEDURE (VAR this: GDVideoTimelineDesc) m90offset9009090p90rI*(): INTEGER;
BEGIN
        RETURN jr90irem(GDVideoTimeline9090u90frame9009090h(this.jself), this.f90stripSize);
    RETURN 0;
END m90offset9009090p90rI;

