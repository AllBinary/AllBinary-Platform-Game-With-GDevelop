(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDNativeDirectories extends GDDirectories*)
TYPE
  GDNativeDirectories* = POINTER TO GDNativeDirectoriesDesc;
  GDNativeDirectoriesDesc* = RECORD (GDDirectoriesDesc)
    f90desktop*: Object;
    f90documents*: Object;
  END;
VAR
  GDNativeDirectories9090sinit: BOOLEAN;
PROCEDURE GDNativeDirectories9090clinit*();
BEGIN
    IF GDNativeDirectories9090sinit THEN RETURN END;
    GDNativeDirectories9090sinit := TRUE;
    GDDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDNativeDirectories9090clinit;
PROCEDURE GDNativeDirectories9090initFields*(this: GDNativeDirectories);
BEGIN
END GDNativeDirectories9090initFields;
PROCEDURE GDNativeDirectories9090s90installConfigured9009090p*();
  VAR
    l90root: Object;
    l90invalidRoot: Object;
    jres90N67664: Object;
    jexc90N67664: Object;
    jtbrk90N67664: BOOLEAN;
    jtcont90N67664: BOOLEAN;
  PROCEDURE jtry90N67664();
  BEGIN
            GDDirectories9090s90install9019090hO(GDNativeDirectories9090new9019090hO(File9090new9019090hT(l90root)));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N67664;
BEGIN
    GDNativeDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        l90root := System9090s90getProperty9029090hTT(jr90str("allbinary.gd.directoryRoot"), jr90str(""));
        IF jr90exc # NIL THEN RETURN END;
        IF jm90isEmpty9009090h9090cString(l90root) THEN
            RETURN;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N67664 := FALSE; jtcont90N67664 := FALSE; jres90N67664 := NIL;
        jtry90N67664(); jres90N67664 := jr90takeExc();
        IF jres90N67664 # NIL THEN
            jexc90N67664 := jr90excObj(jres90N67664);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90IOException(jexc90N67664) OR jisa90SecurityException(jexc90N67664) THEN
                l90invalidRoot := jexc90N67664;
            GDDirectories9090s90install9019090hO(GDDirectories9090new9009090h());
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N67664);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GDNativeDirectories9090s90installConfigured9009090p;
PROCEDURE GDNativeDirectories9090init9019090pO*(this: GDNativeDirectories; l90root90j1: Object);
  VAR
    l90approved: Object;
BEGIN
    GDDirectories9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDNativeDirectories9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        l90approved := GDNativeDirectories9090s90existing9019090hO(l90root90j1);
        IF jr90exc # NIL THEN RETURN END;
        this.f90desktop := GDNativeDirectories9090s90existing9019090hO(File9090new9029090hOT(l90approved, jr90str("Desktop")));
        IF jr90exc # NIL THEN RETURN END;
        this.f90documents := GDNativeDirectories9090s90existing9019090hO(File9090new9029090hOT(l90approved, jr90str("Documents")));
        IF jr90exc # NIL THEN RETURN END;
END GDNativeDirectories9090init9019090pO;
PROCEDURE GDNativeDirectories9090new9019090pO*(l90root90j1: Object): Object;
  VAR this: GDNativeDirectories;
BEGIN
    GDNativeDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDNativeDirectories9090init9019090pO(this, l90root90j1);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDNativeDirectories9090new9019090pO;
(*jparams GDNativeDirectories__s_existing_1__pO File*)
PROCEDURE GDNativeDirectories9090s90existing9019090pO*(l90directory: Object): Object;
BEGIN
    GDNativeDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF ((((~jm90isAbsolute9009090h9090cFile(l90directory)) OR (jm90getParentFile9009090h9090cFile(l90directory) = NIL)) OR (~jm90isDirectory9019090hT9090cAbFileSystem(AbFileSystem9090s90getInstance9009090h(), jm90getPath9009090h9090cFile(l90directory)))) OR (~jm90equals9019090hU9090cFile(l90directory, jm90getCanonicalFile9009090h9090cFile(l90directory)))) THEN
            jr90throw(IOException9090new9019090hT(jr90str("Expected an existing, canonical directory")));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90directory;
    RETURN NIL;
END GDNativeDirectories9090s90existing9019090pO;
PROCEDURE (VAR this: GDNativeDirectoriesDesc) m90desktopPath9009090p90rT*(): Object;
BEGIN
        RETURN jm90getPath9009090h9090cFile(this.f90desktop);
    RETURN NIL;
END m90desktopPath9009090p90rT;
PROCEDURE (VAR this: GDNativeDirectoriesDesc) m90documentsPath9009090p90rT*(): Object;
BEGIN
        RETURN jm90getPath9009090h9090cFile(this.f90documents);
    RETURN NIL;
END m90documentsPath9009090p90rT;
(*jparams GDNativeDirectories__s_validLeaf_1__pT String*)
PROCEDURE GDNativeDirectories9090s90validLeaf9019090pT*(l90name: Object): BOOLEAN;
  VAR
    l90c: INTEGER;
    l90index: INTEGER;
    l90dot: INTEGER;
    l90base: Object;
  PROCEDURE jif90N6899997(): Object;
  BEGIN
    IF (l90dot < 0) THEN RETURN l90name ELSE RETURN jm90substring9029090hII9090cString(l90name, 0, l90dot) END;
  END jif90N6899997;
BEGIN
    GDNativeDirectories9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        IF (((jm90isEmpty9009090h9090cString(l90name) OR (jm90length9009090h9090cString(l90name) > 255)) OR (~jm90equals9019090hT9090cString(l90name, jm90trim9009090h9090cString(l90name)))) OR jm90endsWith9019090hT9090cString(l90name, jr90str("."))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90index := 0;
        WHILE (l90index < jm90length9009090h9090cString(l90name)) DO
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90c := jm90charAt9019090hI9090cString(l90name, l90index);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF (((((~Character9090s90isLetterOrDigit9019090hC(l90c)) & (l90c # 32)) & (l90c # 95)) & (l90c # 45)) & (l90c # 46)) THEN
                RETURN FALSE;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90dot := jm90indexOf9019090hC9090cString(l90name, 46);
        IF jr90exc # NIL THEN RETURN FALSE END;
        l90base := jm90trim9009090h((jif90N6899997()));
        IF jr90exc # NIL THEN RETURN FALSE END;
        IF ((((jm90isEmpty9009090h9090cString(l90base) OR jm90equalsIgnoreCase9019090hT9090cString(l90base, jr90str("con"))) OR jm90equalsIgnoreCase9019090hT9090cString(l90base, jr90str("prn"))) OR jm90equalsIgnoreCase9019090hT9090cString(l90base, jr90str("aux"))) OR jm90equalsIgnoreCase9019090hT9090cString(l90base, jr90str("nul"))) THEN
            RETURN FALSE;
        END;
        IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN (((jm90length9009090h9090cString(l90base) # 4) OR (~Character9090s90isDigit9019090hU(jm90charAt9019090hI9090cString(l90base, 3)))) OR (((~DesktopStringSupport9090s90region9069090hTZITII(l90base, TRUE, 0, jr90str("com"), 0, 3)) & (~DesktopStringSupport9090s90region9069090hTZITII(l90base, TRUE, 0, jr90str("lpt"), 0, 3)))));
    RETURN FALSE;
END GDNativeDirectories9090s90validLeaf9019090pT;
(*jparams GDNativeDirectories__m_makeDirectory_1__pT_rZ String*)
PROCEDURE (VAR this: GDNativeDirectoriesDesc) m90makeDirectory9019090pT90rZ*(l90path: Object): BOOLEAN;
  VAR
    l90parent: Object;
    l90leaf: Object;
    l90child: Object;
    l90invalidDirectory: Object;
    jres90N699462: Object;
    jexc90N699462: Object;
    jtbrk90N699462: BOOLEAN;
    jtcont90N699462: BOOLEAN;
    jret: BOOLEAN;
    jretv: BOOLEAN;
  PROCEDURE jtry90N699462();
  BEGIN
            
            IF jm90startsWith9019090hT9090cString(l90path, jr90concat(GDNativeDirectories9090u90desktopPath9009090h(this.jself), jr90strC(FileSystem9090s90PathDelimiter9009090h()))) THEN
                l90parent := this.f90desktop;
            ELSIF jm90startsWith9019090hT9090cString(l90path, jr90concat(GDNativeDirectories9090u90documentsPath9009090h(this.jself), jr90strC(FileSystem9090s90PathDelimiter9009090h()))) THEN
                l90parent := this.f90documents;
            ELSE
                jretv := FALSE; jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90leaf := jm90substring9019090hI9090cString(l90path, (jm90length9009090h9090cString(jm90getPath9009090h9090cFile(l90parent)) + 1));
            IF jr90exc # NIL THEN RETURN END;
            IF (~GDNativeDirectories9090s90validLeaf9019090hT(l90leaf)) THEN
                jretv := FALSE; jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90child := File9090new9029090hOT(GDNativeDirectories9090s90existing9019090hO(l90parent), l90leaf);
            IF jr90exc # NIL THEN RETURN END;
            IF ((~jm90equals9019090hU9090cFile(l90child, jm90getCanonicalFile9009090h9090cFile(l90child))) OR jm90isDirectoryOrFile9019090hT9090cAbFileSystem(AbFileSystem9090s90getInstance9009090h(), jm90getPath9009090h9090cFile(l90child))) THEN
                jretv := FALSE; jret := TRUE; RETURN;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jretv := jm90mkdir9009090h9090cFile(l90child); jret := TRUE; RETURN;
  END jtry90N699462;
BEGIN
        jtbrk90N699462 := FALSE; jtcont90N699462 := FALSE; jres90N699462 := NIL;
        jtry90N699462(); jres90N699462 := jr90takeExc();
        IF jres90N699462 # NIL THEN
            jexc90N699462 := jr90excObj(jres90N699462);
            IF jr90exc # NIL THEN RETURN FALSE END;
            IF jisa90IOException(jexc90N699462) OR jisa90SecurityException(jexc90N699462) THEN
                l90invalidDirectory := jexc90N699462;
            RETURN FALSE;
            ELSE
                jr90throw(jres90N699462);
                IF jr90exc # NIL THEN RETURN FALSE END;
            END;
            IF jr90exc # NIL THEN RETURN FALSE END;
        END;
        IF jret THEN RETURN jretv END;
    RETURN FALSE;
END m90makeDirectory9019090pT90rZ;

