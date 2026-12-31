(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDDialogueTree extends Object*)
TYPE
  GDDialogueTree* = POINTER TO GDDialogueTreeDesc;
  GDDialogueTreeDesc* = RECORD (ObjectDesc)
    f90branches*: Object;
    f90visited*: Object;
    f90flags*: Object;
    f90lines*: Object;
    f90choices*: Object;
    f90destinations*: Object;
    f90enabled*: Object;
    f90offsets*: Object;
    f90directives*: Object;
    f90commands*: Object;
    f90nextDirective*: INTEGER;
    f90kind*: Object;
    f90line*: Object;
    f90command*: Object;
    f90parameters*: Object;
    f90cursor*: INTEGER;
    f90visible*: INTEGER;
    f90selected*: INTEGER;
    f90changed*: LONGINT;
    f90called*: LONGINT;
    f90waitUntil*: LONGINT;
  END;
VAR
  GDDialogueTree9090sinit: BOOLEAN;
  GDDialogueTree9090sv90RESOURCES*: Object;
  GDDialogueTree9090sv90HEX*: Object;
PROCEDURE GDDialogueTree9090sget90RESOURCES*(): Object; BEGIN GDDialogueTree9090clinit(); RETURN GDDialogueTree9090sv90RESOURCES END GDDialogueTree9090sget90RESOURCES;
PROCEDURE GDDialogueTree9090sset90RESOURCES*(v: Object): Object; BEGIN GDDialogueTree9090clinit(); GDDialogueTree9090sv90RESOURCES := v; RETURN v END GDDialogueTree9090sset90RESOURCES;
PROCEDURE GDDialogueTree9090sget90HEX*(): Object; BEGIN GDDialogueTree9090clinit(); RETURN GDDialogueTree9090sv90HEX END GDDialogueTree9090sget90HEX;
PROCEDURE GDDialogueTree9090sset90HEX*(v: Object): Object; BEGIN GDDialogueTree9090clinit(); GDDialogueTree9090sv90HEX := v; RETURN v END GDDialogueTree9090sset90HEX;
PROCEDURE GDDialogueTree9090clinit*();
BEGIN
    IF GDDialogueTree9090sinit THEN RETURN END;
    GDDialogueTree9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueTree9090sv90RESOURCES := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueTree9090sv90HEX := jr90str("0123456789abcdef");
    IF jr90exc # NIL THEN RETURN END;
END GDDialogueTree9090clinit;
PROCEDURE GDDialogueTree9090initFields*(this: GDDialogueTree);
BEGIN
    this.f90branches := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90visited := HashSet9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90flags := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90lines := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90choices := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90destinations := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90enabled := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90offsets := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90directives := ArrayList9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commands := HashMap9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90kind := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90line := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90command := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90parameters := jr90str("");
    IF jr90exc # NIL THEN RETURN END;
    this.f90changed := (-1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90called := (-1);
    IF jr90exc # NIL THEN RETURN END;
END GDDialogueTree9090initFields;
PROCEDURE GDDialogueTree9090init9009090p*(this: GDDialogueTree);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDDialogueTree9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDDialogueTree9090init9009090p;
PROCEDURE GDDialogueTree9090new9009090p*(): Object;
  VAR this: GDDialogueTree;
BEGIN
    GDDialogueTree9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDDialogueTree9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDDialogueTree9090new9009090p;
(*jparams GDDialogueTree__s_register_2__pTAT String,_*)
PROCEDURE GDDialogueTree9090s90register9029090pTAT*(l90name: Object; l90chunks: JObjArray);
  VAR
    l90count: INTEGER;
    l90chunk: Object;
    l90bytes: JIntArray;
    l90index: INTEGER;
    l90high: INTEGER;
    l90low: INTEGER;
    l90i: INTEGER;
    jfi90N82555: INTEGER;
    jfit90N82555: JObjArray;
    jfi90N82803: INTEGER;
    jfit90N82803: JObjArray;
BEGIN
    GDDialogueTree9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90count := 0;
        jfit90N82555 := l90chunks;
        jfi90N82555 := 0;
        LOOP
            IF jfi90N82555 >= jfit90N82555.jlen THEN EXIT END;
            l90chunk := jfit90N82555.a[jfi90N82555]; jfi90N82555 := jfi90N82555 + 1;
            IF ((jr90bandI(jm90length9009090h9090cString(l90chunk), 1)) # 0) THEN
                jr90throw(IOException9090new9019090hT(jr90str("Incomplete dialogue data")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90count := (l90count + jr90idiv(jm90length9009090h9090cString(l90chunk), 2));
            IF jr90exc # NIL THEN RETURN END;
        END;
        l90bytes := jr90newIntArray(l90count);
        IF jr90exc # NIL THEN RETURN END;
        l90index := 0;
        jfit90N82803 := l90chunks;
        jfi90N82803 := 0;
        LOOP
            IF jfi90N82803 >= jfit90N82803.jlen THEN EXIT END;
            l90chunk := jfit90N82803.a[jfi90N82803]; jfi90N82803 := jfi90N82803 + 1;
            l90i := 0;
            WHILE (l90i < jm90length9009090h9090cString(l90chunk)) DO
                IF jr90exc # NIL THEN RETURN END;
                l90high := jm90indexOf9019090hC9090cString(GDDialogueTree9090sget90HEX(), jm90charAt9019090hI9090cString(l90chunk, l90i));
                IF jr90exc # NIL THEN RETURN END;
                l90low := jm90indexOf9019090hC9090cString(GDDialogueTree9090sget90HEX(), jm90charAt9019090hI9090cString(l90chunk, (l90i + 1)));
                IF jr90exc # NIL THEN RETURN END;
                IF ((l90high < 0) OR (l90low < 0)) THEN
                    jr90throw(IOException9090new9019090hT(jr90str("Invalid dialogue data")));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90bytes.a[jr90postincI(l90index)] := jr90i8((jr90borI((jr90ishl(l90high, 4)), l90low)));
                IF jr90exc # NIL THEN RETURN END;
                l90i := (l90i + 2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        jm90put9029090hTT9090cHashMap(GDDialogueTree9090sget90RESOURCES(), l90name, String9090new9029090hABT(l90bytes, jr90str("UTF-8")));
        IF jr90exc # NIL THEN RETURN END;
END GDDialogueTree9090s90register9029090pTAT;
(*jparams GDDialogueTree__m_load_1__pT_rV String*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90load9019090pT90rV*(l90file: Object);
BEGIN
        IF ((((jm90isEmpty9009090h9090cString(l90file) OR jm90contains9019090hT9090cString(l90file, jr90str(".."))) OR jm90contains9019090hT9090cString(l90file, jr90str(":"))) OR jm90contains9019090hT9090cString(l90file, jr90str("/"))) OR jm90contains9019090hT9090cString(l90file, jr90strx("\\"))) THEN
            jr90throw(IOException9090new9019090hT(jr90str("Expected a local dialogue resource")));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hT9090cHashMap(GDDialogueTree9090sget90RESOURCES(), l90file)) THEN
            jr90throw(IOException9090new9019090hT(jr90concat(jr90str("Missing dialogue file "), l90file)));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDDialogueTree9090u90read9019090hO(this.jself, jm90get9019090hT9090cHashMap(GDDialogueTree9090sget90RESOURCES(), l90file));
        IF jr90exc # NIL THEN RETURN END;
END m90load9019090pT90rV;
(*jparams GDDialogueTree__m_read_1__pT_rV String*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90read9019090pT90rV*(l90data: Object);
  VAR
    l90tree: Object;
    l90node: Object;
    l90i: INTEGER;
BEGIN
        l90tree := JSONArray9090new9019090hT(l90data);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90branches);
        IF jr90exc # NIL THEN RETURN END;
        this.f90kind := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        l90i := 0;
        WHILE (l90i < jm90length9009090h9090cJSONArray(l90tree)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90node := jm90getJSONObject9019090hI9090cJSONArray(l90tree, l90i);
            IF jr90exc # NIL THEN RETURN END;
            jm90put9029090hTT9090cHashMap(this.f90branches, jm90trim9009090h9090cString(jm90getString9019090hT9090cJSONObject(l90node, jr90str("title"))), jm90getString9019090hT9090cJSONObject(l90node, jr90str("body")));
            IF jr90exc # NIL THEN RETURN END;
            l90i := l90i + 1;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90read9019090pT90rV;
(*jparams GDDialogueTree__m_condition_1__pT_rZ String*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90condition9019090pT90rZ*(l90text: Object): BOOLEAN;
  VAR
    l90and: INTEGER;
    l90eq: INTEGER;
    l90key: Object;
    l90expected: BOOLEAN;
  PROCEDURE jif90N85508(): Object;
  BEGIN
    IF (l90eq < 0) THEN RETURN l90text ELSE RETURN jm90substring9029090hII9090cString(l90text, 0, l90eq) END;
  END jif90N85508;
BEGIN
        l90and := jm90indexOf9019090hT9090cString(l90text, jr90str(" and "));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF (l90and >= 0) THEN
            RETURN (GDDialogueTree9090u90condition9019090hT(this.jself, jm90substring9029090hII9090cString(l90text, 0, l90and)) & GDDialogueTree9090u90condition9019090hT(this.jself, jm90substring9019090hI9090cString(l90text, (l90and + 5))));
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90eq := jm90indexOf9019090hT9090cString(l90text, jr90str("=="));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90key := jm90trim9009090h9090cString(jm90replace9029090hTT((jif90N85508()), jr90str("$"), jr90str("")));
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90expected := ((l90eq < 0) OR jm90equalsIgnoreCase9019090hT9090cString(jr90str("true"), jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90text, (l90eq + 2)))));
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (jm90booleanValue9009090h9090cBoolean(jm90getOrDefault9029090hTZ9090cHashMap(this.f90flags, l90key, FALSE)) = l90expected);
    RETURN FALSE;
END m90condition9019090pT90rZ;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90active9009090p90rZ*(): BOOLEAN;
BEGIN
        RETURN (jm90isEmpty9009090h9090cArrayList(this.f90enabled) OR jm90booleanValue9009090h9090cBoolean(jm90get9019090hI9090cArrayList(this.f90enabled, (jm90size9009090h9090cArrayList(this.f90enabled) - 1))));
    RETURN FALSE;
END m90active9009090p90rZ;
(*jparams GDDialogueTree__m_start_2__pTJ_rV String,_*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90start9029090pTJ90rV*(l90title: Object; l90frame: LONGINT);
  VAR
    l90body: Object;
    l90end: INTEGER;
    l90line: Object;
    l90at: INTEGER;
  PROCEDURE ^ jif90N863995(): INTEGER;
  PROCEDURE ^ jif90N86540(): INTEGER;
  PROCEDURE jif90N863995(): INTEGER;
  BEGIN
    IF (l90end < 0) THEN RETURN jm90length9009090h9090cString(l90body) ELSE RETURN l90end END;
  END jif90N863995;
  PROCEDURE jif90N86540(): INTEGER;
  BEGIN
    IF (l90end < 0) THEN RETURN jm90length9009090h9090cString(l90body) ELSE RETURN (l90end + 1) END;
  END jif90N86540;
BEGIN
        this.f90kind := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        IF (~jm90containsKey9019090hT9090cHashMap(this.f90branches, l90title)) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90add9019090hT9090cHashSet(this.f90visited, l90title);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90lines);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90enabled);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90choices);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90destinations);
        IF jr90exc # NIL THEN RETURN END;
        this.f90cursor := 0;
        this.f90waitUntil := 0;
        this.f90line := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        this.f90visible := 0;
        l90body := jm90get9019090hT9090cHashMap(this.f90branches, l90title);
        IF jr90exc # NIL THEN RETURN END;
        l90at := 0;
        WHILE (l90at < jm90length9009090h9090cString(l90body)) DO
            IF jr90exc # NIL THEN RETURN END;
            l90end := jm90indexOf9029090hCI9090cString(l90body, 10, l90at);
            IF jr90exc # NIL THEN RETURN END;
            l90line := jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90body, l90at, jif90N863995()));
            IF jr90exc # NIL THEN RETURN END;
            IF (~jm90isEmpty9009090h9090cString(l90line)) THEN
                jm90add9019090hT9090cArrayList(this.f90lines, l90line);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90at := jif90N86540();
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        GDDialogueTree9090u90next9019090hJ(this.jself, l90frame);
        IF jr90exc # NIL THEN RETURN END;
END m90start9029090pTJ90rV;
(*jparams GDDialogueTree__m_command_2__pTJ_rV String,_*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90command9029090pTJ90rV*(l90token: Object; l90frame: LONGINT);
  VAR
    l90space: INTEGER;
    l90name: Object;
    l90arguments: Object;
    l90separator: INTEGER;
    l90prior: BOOLEAN;
  PROCEDURE ^ jif90N86816(): Object;
  PROCEDURE ^ jif90N869910(): Object;
  PROCEDURE jif90N86816(): Object;
  BEGIN
    IF (l90space < 0) THEN RETURN l90token ELSE RETURN jm90substring9029090hII9090cString(l90token, 0, l90space) END;
  END jif90N86816;
  PROCEDURE jif90N869910(): Object;
  BEGIN
    IF (l90space < 0) THEN RETURN jr90str("") ELSE RETURN jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90token, (l90space + 1))) END;
  END jif90N869910;
BEGIN
        l90space := jm90indexOf9019090hC9090cString(l90token, 32);
        IF jr90exc # NIL THEN RETURN END;
        l90name := jif90N86816();
        IF jr90exc # NIL THEN RETURN END;
        l90arguments := jif90N869910();
        IF jr90exc # NIL THEN RETURN END;
        IF jm90equals9019090hT9090cString(jr90str("if"), l90name) THEN
            jm90add9019090hZ9090cArrayList(this.f90enabled, (GDDialogueTree9090u90active9009090h(this.jself) & GDDialogueTree9090u90condition9019090hT(this.jself, l90arguments)));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jm90equals9019090hT9090cString(jr90str("else"), l90name) & (~jm90isEmpty9009090h9090cArrayList(this.f90enabled))) THEN
            l90prior := jm90booleanValue9009090h9090cBoolean(jm90remove9019090hI9090cArrayList(this.f90enabled, (jm90size9009090h9090cArrayList(this.f90enabled) - 1)));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hZ9090cArrayList(this.f90enabled, (GDDialogueTree9090u90active9009090h(this.jself) & (~l90prior)));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF (jm90equals9019090hT9090cString(jr90str("endif"), l90name) & (~jm90isEmpty9009090h9090cArrayList(this.f90enabled))) THEN
            jm90remove9019090hI9090cArrayList(this.f90enabled, (jm90size9009090h9090cArrayList(this.f90enabled) - 1));
            IF jr90exc # NIL THEN RETURN END;
        ELSIF GDDialogueTree9090u90active9009090h(this.jself) THEN
            l90separator := jm90indexOf9019090hT9090cString(l90arguments, jr90str(" to "));
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90equals9019090hT9090cString(jr90str("set"), l90name) & (l90separator > 0)) THEN
                jm90put9029090hTO9090cHashMap(this.f90flags, jm90trim9009090h9090cString(jm90replace9029090hTT9090cString(jm90substring9029090hII9090cString(l90arguments, 0, l90separator), jr90str("$"), jr90str(""))), Boolean9090s90valueOf9019090hT(jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90arguments, (l90separator + 4)))));
                IF jr90exc # NIL THEN RETURN END;
            ELSIF jm90equals9019090hT9090cString(jr90str("wait"), l90name) THEN
                this.f90waitUntil := (System9090s90currentTimeMillis9009090h() + Integer9090s90parseInt9019090hT(l90arguments));
                IF jr90exc # NIL THEN RETURN END;
            ELSE
                IF (this.f90called # l90frame) THEN
                    jm90clear9009090h9090cHashMap(this.f90commands);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90put9029090hTT9090cHashMap(this.f90commands, l90name, l90arguments);
                IF jr90exc # NIL THEN RETURN END;
                this.f90command := l90name;
                this.f90parameters := l90arguments;
                this.f90called := l90frame;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90command9029090pTJ90rV;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90next9019090pJ90rV*(l90frame: LONGINT);
  VAR
    l90value: Object;
    l90end: INTEGER;
    l90option: INTEGER;
    l90close: INTEGER;
    l90item: Object;
    l90bar: INTEGER;
    l90content: Object;
    l90start: INTEGER;
    l90open: INTEGER;
  PROCEDURE ^ jif90N889956(): Object;
  PROCEDURE ^ jif90N899654(): INTEGER;
  PROCEDURE jif90N889956(): Object;
  BEGIN
    IF (l90bar < 0) THEN RETURN l90item ELSE RETURN jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90item, 0, l90bar)) END;
  END jif90N889956;
  PROCEDURE jif90N899654(): INTEGER;
  BEGIN
    IF (l90open < 0) THEN RETURN (-1) ELSE RETURN jm90indexOf9029090hTI9090cString(l90value, jr90str(">>"), (l90open + 2)) END;
  END jif90N899654;
BEGIN
        this.f90kind := jr90str("");
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90choices);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cArrayList(this.f90destinations);
        IF jr90exc # NIL THEN RETURN END;
        LOOP
            IF ~((this.f90cursor < jm90size9009090h9090cArrayList(this.f90lines))) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN END;
            LOOP
            l90value := jm90get9019090hI9090cArrayList(this.f90lines, jr90postincI(this.f90cursor));
            IF jr90exc # NIL THEN RETURN END;
            WHILE (jm90startsWith9019090hT9090cString(l90value, jr90str("<<")) & jm90contains9019090hT9090cString(l90value, jr90str(">>"))) DO
                IF jr90exc # NIL THEN RETURN END;
                l90end := jm90indexOf9019090hT9090cString(l90value, jr90str(">>"));
                IF jr90exc # NIL THEN RETURN END;
                GDDialogueTree9090u90command9029090hTJ(this.jself, jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90value, 2, l90end)), l90frame);
                IF jr90exc # NIL THEN RETURN END;
                l90value := jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90value, (l90end + 2)));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF ((~GDDialogueTree9090u90active9009090h(this.jself)) OR jm90isEmpty9009090h9090cString(l90value)) THEN
                EXIT;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90option := jm90indexOf9019090hT9090cString(l90value, jr90str("[["));
            IF jr90exc # NIL THEN RETURN END;
            IF (l90option > 0) THEN
                jm90add9029090hIT9090cArrayList(this.f90lines, this.f90cursor, jm90substring9019090hI9090cString(l90value, l90option));
                IF jr90exc # NIL THEN RETURN END;
                l90value := jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90value, 0, l90option));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            IF (jm90startsWith9019090hT9090cString(l90value, jr90str("[[")) & jm90contains9019090hT9090cString(l90value, jr90str("]]"))) THEN
                WHILE (jm90startsWith9019090hT9090cString(l90value, jr90str("[[")) & jm90contains9019090hT9090cString(l90value, jr90str("]]"))) DO
                    IF jr90exc # NIL THEN RETURN END;
                    l90close := jm90indexOf9019090hT9090cString(l90value, jr90str("]]"));
                    IF jr90exc # NIL THEN RETURN END;
                    l90item := jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90value, 2, l90close));
                    IF jr90exc # NIL THEN RETURN END;
                    l90bar := jm90indexOf9019090hC9090cString(l90item, 124);
                    IF jr90exc # NIL THEN RETURN END;
                    jm90add9019090hT9090cArrayList(this.f90choices, jif90N889956());
                    IF jr90exc # NIL THEN RETURN END;
                    jm90add9019090hT9090cArrayList(this.f90destinations, jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90item, (l90bar + 1))));
                    IF jr90exc # NIL THEN RETURN END;
                    l90value := jm90trim9009090h9090cString(jm90substring9019090hI9090cString(l90value, (l90close + 2)));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                IF ((this.f90cursor < jm90size9009090h9090cArrayList(this.f90lines)) & jm90startsWith9019090hT9090cString(jm90get9019090hI9090cArrayList(this.f90lines, this.f90cursor), jr90str("[["))) THEN
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                this.f90kind := jr90str("options");
                IF jr90exc # NIL THEN RETURN END;
                this.f90selected := 0;
                this.f90changed := l90frame;
                RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            this.f90kind := jr90str("text");
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cArrayList(this.f90offsets);
            IF jr90exc # NIL THEN RETURN END;
            jm90clear9009090h9090cArrayList(this.f90directives);
            IF jr90exc # NIL THEN RETURN END;
            this.f90nextDirective := 0;
            l90content := StringBuilder9090new9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90start := 0;
            LOOP
                IF ~((l90start < jm90length9009090h9090cString(l90value))) THEN EXIT END;
                IF jr90exc # NIL THEN RETURN END;
                l90open := jm90indexOf9029090hTI9090cString(l90value, jr90str("<<"), l90start);
                IF jr90exc # NIL THEN RETURN END;
                l90close := jif90N899654();
                IF jr90exc # NIL THEN RETURN END;
                IF (l90close < 0) THEN
                    jm90append9019090hT9090cStringBuilder(l90content, jm90substring9019090hI9090cString(l90value, l90start));
                    IF jr90exc # NIL THEN RETURN END;
                    EXIT;
                END;
                IF jr90exc # NIL THEN RETURN END;
                jm90append9019090hT9090cStringBuilder(l90content, jm90substring9029090hII9090cString(l90value, l90start, l90open));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hI9090cArrayList(this.f90offsets, jm90length9009090h9090cStringBuilder(l90content));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hT9090cArrayList(this.f90directives, jm90trim9009090h9090cString(jm90substring9029090hII9090cString(l90value, (l90open + 2), l90close)));
                IF jr90exc # NIL THEN RETURN END;
                l90start := (l90close + 2);
                IF jr90exc # NIL THEN RETURN END;
            END;
            this.f90line := jm90toString9009090h9090cStringBuilder(l90content);
            IF jr90exc # NIL THEN RETURN END;
            this.f90visible := 0;
            RETURN;
                EXIT;
            END;
        END;
END m90next9019090pJ90rV;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90optionCount9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90size9009090h9090cArrayList(this.f90choices);
    RETURN 0;
END m90optionCount9009090p90rI;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90option9019090pI90rT*(l90index: INTEGER): Object;
  PROCEDURE jif90N990248(): Object;
  BEGIN
    IF ((l90index >= 0) & (l90index < jm90size9009090h9090cArrayList(this.f90choices))) THEN RETURN jm90get9019090hI9090cArrayList(this.f90choices, l90index) ELSE RETURN jr90str("") END;
  END jif90N990248;
BEGIN
        RETURN jif90N990248();
    RETURN NIL;
END m90option9019090pI90rT;
(*jparams GDDialogueTree__m_expression_2__pTT_rT String,String*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90expression9029090pTT90rT*(l90function: Object; l90argument: Object): Object;
  VAR
    l90parts: JObjArray;
    l90index: INTEGER;
    l90text90j1: Object;
    l90i: INTEGER;
    jsw90N990387: Object;
    jswcont90N990387: BOOLEAN;
  PROCEDURE ^ jif90N990676(): Object;
  PROCEDURE ^ jif90N9909908(): Object;
  PROCEDURE jif90N990676(): Object;
  BEGIN
    IF ((l90index >= 0) & (l90index < jr90alen(l90parts))) THEN RETURN l90parts.a[l90index] ELSE RETURN jr90str("") END;
  END jif90N990676;
  PROCEDURE jif90N9909908(): Object;
  BEGIN
    IF (l90i = this.f90selected) THEN RETURN l90argument ELSE RETURN jr90str(" ") END;
  END jif90N9909908;
BEGIN
        jswcont90N990387 := FALSE;
        jsw90N990387 := l90function;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N990387 = jr90str("LineText")) THEN
                RETURN this.f90line;
            ELSIF (jsw90N990387 = jr90str("ClippedLineText")) THEN
                RETURN jm90substring9029090hII9090cString(this.f90line, 0, this.f90visible);
            ELSIF (jsw90N990387 = jr90str("CommandParameter")) THEN
                IF jm90equals9019090hT9090cString(jr90str("-1"), l90argument) THEN
                    RETURN this.f90command;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                l90parts := jr90toObjArray(jm90split9019090hT9090cString(this.f90parameters, jr90str(" ")));
                IF jr90exc # NIL THEN RETURN NIL END;
                l90index := Integer9090s90parseInt9019090hT(l90argument);
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jif90N990676();
            ELSIF (jsw90N990387 = jr90str("VerticalOptionsList")) THEN
                l90text90j1 := StringBuilder9090new9009090h();
                IF jr90exc # NIL THEN RETURN NIL END;
                l90i := 0;
                WHILE (l90i < jm90size9009090h9090cArrayList(this.f90choices)) DO
                    IF jr90exc # NIL THEN RETURN NIL END;
                    IF (l90i > 0) THEN
                        jm90append9019090hC9090cStringBuilder(l90text90j1, 10);
                        IF jr90exc # NIL THEN RETURN NIL END;
                    END;
                    IF jr90exc # NIL THEN RETURN NIL END;
                    jm90append9019090hO9090cStringBuilder(jm90append9019090hT9090cStringBuilder(l90text90j1, jif90N9909908()), jm90get9019090hI9090cArrayList(this.f90choices, l90i));
                    IF jr90exc # NIL THEN RETURN NIL END;
                    l90i := l90i + 1;
                END;
                IF jr90exc # NIL THEN RETURN NIL END;
                RETURN jm90toString9009090h9090cStringBuilder(l90text90j1);
            ELSE
                RETURN jr90str("");
            END;
            IF jr90exc # NIL THEN RETURN NIL END;
            EXIT;
        END;
    RETURN NIL;
END m90expression9029090pTT90rT;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90select9029090pIJ90rV*(l90index: INTEGER; l90frame: LONGINT);
  VAR
    l90count: INTEGER;
    l90next: INTEGER;
BEGIN
        l90count := jm90size9009090h9090cArrayList(this.f90choices);
        IF jr90exc # NIL THEN RETURN END;
        IF (l90count = 0) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90next := jr90irem((((jr90irem(l90index, l90count)) + l90count)), l90count);
        IF jr90exc # NIL THEN RETURN END;
        IF (this.f90selected # l90next) THEN
            this.f90selected := l90next;
            this.f90changed := l90frame;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90select9029090pIJ90rV;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90runDirectives9019090pJ90rV*(l90frame: LONGINT);
BEGIN
        WHILE ((this.f90nextDirective < jm90size9009090h9090cArrayList(this.f90offsets)) & (jm90intValue9009090h9090cNumber(jm90get9019090hI9090cArrayList(this.f90offsets, this.f90nextDirective)) <= this.f90visible)) DO
            IF jr90exc # NIL THEN RETURN END;
            GDDialogueTree9090u90command9029090hOJ(this.jself, jm90get9019090hI9090cArrayList(this.f90directives, jr90postincI(this.f90nextDirective)), l90frame);
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END m90runDirectives9019090pJ90rV;
PROCEDURE (VAR this: GDDialogueTreeDesc) m90saveState9009090p90rT*(): Object;
  VAR
    l90data90j1: Object;
    l90variables: Object;
    l90seen: Object;
    l90name: Object;
    jfi90N991851: INTEGER;
    jfit90N991851: Object;
    jfi90N9919972: INTEGER;
    jfit90N9919972: Object;
BEGIN
        l90data90j1 := JSONObject9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90variables := JSONObject9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90seen := JSONObject9090new9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jfit90N991851 := jm90iterator9009090h(jm90keySet9009090h9090cHashMap(this.f90flags));
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N991851 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N991851) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90name := jm90next9009090h9090cIterator(jfit90N991851);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTO9090cJSONObject(l90variables, l90name, jm90get9019090hT9090cHashMap(this.f90flags, l90name));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        jfit90N9919972 := jm90iterator9009090h(this.f90visited);
        IF jr90exc # NIL THEN RETURN NIL END;
        jfi90N9919972 := 0;
        LOOP
            IF ~jm90hasNext9009090h9090cIterator(jfit90N9919972) THEN EXIT END;
            IF jr90exc # NIL THEN RETURN NIL END;
            l90name := jm90next9009090h9090cIterator(jfit90N9919972);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9029090hTZ9090cJSONObject(l90seen, l90name, TRUE);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        jm90put9029090hTO9090cJSONObject(l90data90j1, jr90str("variables"), l90variables);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90put9029090hTO9090cJSONObject(l90data90j1, jr90str("visited"), l90seen);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90toString9009090h9090cJSONObject(l90data90j1);
    RETURN NIL;
END m90saveState9009090p90rT;
(*jparams GDDialogueTree__m_loadState_1__pT_rV String*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90loadState9019090pT90rV*(l90value: Object);
  VAR
    l90data90j1: Object;
    l90variables: Object;
    l90seen: Object;
    l90key90j1: Object;
    jfi90N992437: INTEGER;
    jfit90N992437: JObjArray;
    jfi90N9925998: INTEGER;
    jfit90N9925998: JObjArray;
BEGIN
        IF jm90isEmpty9009090h9090cString(l90value) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        l90data90j1 := JSONObject9090new9019090hT(l90value);
        IF jr90exc # NIL THEN RETURN END;
        l90variables := jm90getJSONObject9019090hT9090cJSONObject(l90data90j1, jr90str("variables"));
        IF jr90exc # NIL THEN RETURN END;
        l90seen := jm90getJSONObject9019090hT9090cJSONObject(l90data90j1, jr90str("visited"));
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashMap(this.f90flags);
        IF jr90exc # NIL THEN RETURN END;
        jm90clear9009090h9090cHashSet(this.f90visited);
        IF jr90exc # NIL THEN RETURN END;
        jfit90N992437 := jm90keysAsArray9009090h9090cJSONObject(l90variables);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N992437 := 0;
        LOOP
            IF jfi90N992437 >= jfit90N992437.jlen THEN EXIT END;
            l90key90j1 := jfit90N992437.a[jfi90N992437]; jfi90N992437 := jfi90N992437 + 1;
            jm90put9029090hTO9090cHashMap(this.f90flags, jm90toString9009090h9090cObject(l90key90j1), Boolean9090s90valueOf9019090hT(jm90toString9009090h9090cObject(jm90get9019090hT9090cJSONObject(l90variables, jm90toString9009090h9090cObject(l90key90j1)))));
            IF jr90exc # NIL THEN RETURN END;
        END;
        jfit90N9925998 := jm90keysAsArray9009090h9090cJSONObject(l90seen);
        IF jr90exc # NIL THEN RETURN END;
        jfi90N9925998 := 0;
        LOOP
            IF jfi90N9925998 >= jfit90N9925998.jlen THEN EXIT END;
            l90key90j1 := jfit90N9925998.a[jfi90N9925998]; jfi90N9925998 := jfi90N9925998 + 1;
            IF Boolean9090s90parseBoolean9019090hT(jm90toString9009090h9090cObject(jm90get9019090hT9090cJSONObject(l90seen, jm90toString9009090h9090cObject(l90key90j1)))) THEN
                jm90add9019090hT9090cHashSet(this.f90visited, jm90toString9009090h9090cObject(l90key90j1));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90loadState9019090pT90rV;
(*jparams GDDialogueTree__m_execute_3__pOTJ_rZ GDInstruction,String,_*)
PROCEDURE (VAR this: GDDialogueTreeDesc) m90execute9039090pOTJ90rZ*(l90instruction: Object; l90type: Object; l90frame: LONGINT): BOOLEAN;
  VAR
    l90requested: Object;
    l90first: INTEGER;
    l90path: Object;
    l90owner: Object;
    jsw90N992833: Object;
    jswcont90N992833: BOOLEAN;
BEGIN
        jswcont90N992833 := FALSE;
        jsw90N992833 := l90type;
        LOOP
            IF FALSE THEN
            ELSIF (jsw90N992833 = jr90str("KeyPressed")) THEN
                RETURN jm90held9019090hT9090cGDInstructionState(jgetf90state9090cGDInstruction(l90instruction), jm90p9019090hI9090cGDInstruction(l90instruction, 1));
            ELSIF (jsw90N992833 = jr90str("KeyReleased")) THEN
                RETURN jm90justReleased9019090hT9090cGDInstructionState(jgetf90state9090cGDInstruction(l90instruction), jm90p9019090hI9090cGDInstruction(l90instruction, 1));
            ELSIF (jsw90N992833 = jr90str("LoadDialogueFromJsonFile")) THEN
                GDDialogueTree9090u90load9019090hT(this.jself, jm90p9019090hI9090cGDInstruction(l90instruction, 1));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("StartDialogueFromBranch")) THEN
                GDDialogueTree9090u90start9029090hTJ(this.jself, jm90text9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0)), l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("IsDialogueRunning")) THEN
                RETURN (~jm90isEmpty9009090h9090cString(this.f90kind));
            ELSIF (jsw90N992833 = jr90str("IsDialogueLineType")) THEN
                RETURN jm90equals9019090hT9090cString(this.f90kind, jm90text9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0)));
            ELSIF (jsw90N992833 = jr90str("IsCommandCalled")) THEN
                l90requested := jm90text9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0));
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF ((this.f90called # l90frame) OR (~jm90containsKey9019090hT9090cHashMap(this.f90commands, l90requested))) THEN
                    RETURN FALSE;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                this.f90command := l90requested;
                this.f90parameters := jm90get9019090hT9090cHashMap(this.f90commands, l90requested);
                IF jr90exc # NIL THEN RETURN FALSE END;
                RETURN TRUE;
            ELSIF (jsw90N992833 = jr90str("GoToNextLine")) THEN
                GDDialogueTree9090u90next9019090hJ(this.jself, l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("HasClippedTextScrollingCompleted")) THEN
                RETURN (this.f90visible >= jm90length9009090h9090cString(this.f90line));
            ELSIF (jsw90N992833 = jr90str("CompleteClippedTextScrolling")) THEN
                this.f90visible := jm90length9009090h9090cString(this.f90line);
                IF jr90exc # NIL THEN RETURN FALSE END;
                GDDialogueTree9090u90runDirectives9019090hJ(this.jself, l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("ScrollClippedText")) THEN
                IF ((this.f90visible < jm90length9009090h9090cString(this.f90line)) & (System9090s90currentTimeMillis9009090h() >= this.f90waitUntil)) THEN
                    l90first := jm90charAt9019090hI9090cString(this.f90line, jr90postincI(this.f90visible));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    IF (((l90first >= 55296) & (l90first <= 56319)) & (this.f90visible < jm90length9009090h9090cString(this.f90line))) THEN
                        this.f90visible := this.f90visible + 1;
                    END;
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    GDDialogueTree9090u90runDirectives9019090hJ(this.jself, l90frame);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("SelectPreviousOption")) THEN
                GDDialogueTree9090u90select9029090hIJ(this.jself, (this.f90selected - 1), l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("SelectNextOption")) THEN
                GDDialogueTree9090u90select9029090hIJ(this.jself, (this.f90selected + 1), l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("SelectOption")) THEN
                GDDialogueTree9090u90select9029090hIJ(this.jself, jr90d2i(jm90n9019090hI9090cGDInstruction(l90instruction, 0)), l90frame);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("ConfirmSelectOption")) THEN
                IF (~jm90isEmpty9009090h9090cArrayList(this.f90destinations)) THEN
                    GDDialogueTree9090u90start9029090hOJ(this.jself, jm90get9019090hI9090cArrayList(this.f90destinations, this.f90selected), l90frame);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("HasSelectedOptionChanged")) THEN
                RETURN (l90frame = this.f90changed);
            ELSIF (jsw90N992833 = jr90str("WasBranchVisited")) THEN
                RETURN jm90contains9019090hT9090cHashSet(this.f90visited, jm90text9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0)));
            ELSIF (jsw90N992833 = jr90str("SetBooleanVariable")) THEN
                jm90put9029090hTO9090cHashMap(this.f90flags, jm90text9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0)), Boolean9090s90valueOf9019090hT(jm90p9019090hI9090cGDInstruction(l90instruction, 1)));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("CompareDialogueStateBooleanVariable")) THEN
                RETURN (jm90booleanValue9009090h9090cBoolean(jm90getOrDefault9029090hTZ9090cHashMap(this.f90flags, jm90text9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0)), FALSE)) = Boolean9090s90parseBoolean9019090hT(jm90p9019090hI9090cGDInstruction(l90instruction, 1)));
            ELSIF (jsw90N992833 = jr90str("SaveState")) THEN
                jm90set9039090hOTO9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90instruction), jm90owner9019090hT9090cGDInstruction(l90instruction, jm90p9019090hI9090cGDInstruction(l90instruction, 0)), jm90p9019090hI9090cGDInstruction(l90instruction, 0), GDDialogueTree9090u90saveState9009090h(this.jself));
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("LoadState")) THEN
                l90path := jm90p9019090hI9090cGDInstruction(l90instruction, 0);
                IF jr90exc # NIL THEN RETURN FALSE END;
                l90owner := jm90owner9019090hT9090cGDInstruction(l90instruction, l90path);
                IF jr90exc # NIL THEN RETURN FALSE END;
                IF jm90has9029090hOT9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90instruction), l90owner, l90path) THEN
                    GDDialogueTree9090u90loadState9019090hT(this.jself, jm90toString9009090h9090cObject(jm90get9029090hOT9090cGDInstructionVariables(jgetf90variables9090cGDInstruction(l90instruction), l90owner, l90path)));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                END;
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSIF (jsw90N992833 = jr90str("ClearState")) THEN
                jm90clear9009090h9090cHashMap(this.f90flags);
                IF jr90exc # NIL THEN RETURN FALSE END;
                jm90clear9009090h9090cHashSet(this.f90visited);
                IF jr90exc # NIL THEN RETURN FALSE END;
                EXIT;
            ELSE
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            EXIT;
        END;
        RETURN TRUE;
    RETURN FALSE;
END m90execute9039090pOTJ90rZ;

