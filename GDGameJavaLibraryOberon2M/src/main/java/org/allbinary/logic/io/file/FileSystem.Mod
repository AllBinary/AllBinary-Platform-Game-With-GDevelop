(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.logic.io.file*)

(*jclass FileSystem extends Object*)
TYPE
  FileSystem* = POINTER TO FileSystemDesc;
  FileSystemDesc* = RECORD (ObjectDesc)
  END;
VAR
  FileSystem9090sinit: BOOLEAN;
PROCEDURE FileSystem9090clinit*();
BEGIN
    IF FileSystem9090sinit THEN RETURN END;
    FileSystem9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END FileSystem9090clinit;
PROCEDURE FileSystem9090initFields*(this: FileSystem);
BEGIN
END FileSystem9090initFields;
PROCEDURE FileSystem9090init9009090p*(this: FileSystem);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    FileSystem9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END FileSystem9090init9009090p;
PROCEDURE FileSystem9090new9009090p*(): Object;
  VAR this: FileSystem;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    FileSystem9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END FileSystem9090new9009090p;
(*jparams FileSystem__s_PathExists_1__pT String*)
PROCEDURE FileSystem9090s90PathExists9019090pT*(l90path: Object): BOOLEAN;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN FALSE END;
        RETURN jm90isDirectoryOrFile9019090hT9090cAbFileSystem(AbFileSystem9090s90getInstance9009090h(), l90path);
    RETURN FALSE;
END FileSystem9090s90PathExists9019090pT;
(*jparams FileSystem__s_LoadStringFromFileSync_1__pT String*)
PROCEDURE FileSystem9090s90LoadStringFromFileSync9019090pT*(l90path: Object): Object;
  VAR
    l90logUtil: Object;
    l90commonStrings: Object;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90logUtil := LogUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90commonStrings := CommonStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90putF9039090hTOT9090cLogUtil(l90logUtil, l90path, l90commonStrings, jgetf90PROCESS9090cCommonStrings(l90commonStrings));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90readAsString9019090hT9090cAbFileSystem(AbFileSystem9090s90getInstance9009090h(), l90path);
    RETURN NIL;
END FileSystem9090s90LoadStringFromFileSync9019090pT;
(*jparams FileSystem__s_DirectoryName_1__pT String*)
PROCEDURE FileSystem9090s90DirectoryName9019090pT*(l90currentDirPath: Object): Object;
  VAR
    l90name: Object;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90name := jm90removeNameFromPath9019090hT9090cAbPathData(AbPathData9090s90getInstance9009090h(), l90currentDirPath);
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90name;
    RETURN NIL;
END FileSystem9090s90DirectoryName9019090pT;
(*jparams FileSystem__s_ReadDirectory_2__pTAT String,_*)
PROCEDURE FileSystem9090s90ReadDirectory9029090pTAT*(l90currentDirPath: Object; l90fileList: JObjArray): JObjArray;
  VAR
    l90PAGE90SIZE: INTEGER;
    l90logUtil: Object;
    l90commonStrings: Object;
    l90stringUtil: Object;
    l90path: Object;
    l90realFilePathAsStringArray: JObjArray;
    l90totalPages: INTEGER;
    l90size: INTEGER;
    l90remainingPageSize: INTEGER;
    l90index: INTEGER;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90PAGE90SIZE := 15;
        l90logUtil := LogUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90commonStrings := CommonStrings9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90stringUtil := StringUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90path := FileSystem9090s90FixPath9019090hT(l90currentDirPath);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90realFilePathAsStringArray := jm90getFilesAsStringArrayForPath9019090hT9090cAbFileSystem(AbFileSystem9090s90getInstance9009090h(), l90path);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (l90realFilePathAsStringArray = NIL) THEN
            RETURN jr90newObjArray(l90PAGE90SIZE);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90totalPages := ((jr90idiv(jr90alen(l90realFilePathAsStringArray), l90PAGE90SIZE)) + 1);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90fileList := jr90newObjArray((l90totalPages * l90PAGE90SIZE));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90size := jr90alen(l90realFilePathAsStringArray);
        IF jr90exc # NIL THEN RETURN NIL END;
        jm90putF9039090hTTT9090cLogUtil(l90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), jr90str("FileSystem::ReadDirectory - total files: ")), l90size)), l90currentDirPath, jgetf90PROCESS9090cCommonStrings(l90commonStrings));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90remainingPageSize := (jr90alen(l90fileList) - jr90alen(l90realFilePathAsStringArray));
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := l90size;
        WHILE (l90index < l90remainingPageSize) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90fileList.a[l90index] := jgetf90EMPTY90STRING9090cStringUtil(l90stringUtil);
            IF jr90exc # NIL THEN RETURN NIL END;
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90index := 0;
        WHILE (l90index < l90size) DO
            IF jr90exc # NIL THEN RETURN NIL END;
            l90fileList.a[l90index] := l90realFilePathAsStringArray.a[l90index];
            l90index := l90index + 1;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90fileList;
    RETURN NIL;
END FileSystem9090s90ReadDirectory9029090pTAT;
(*jparams FileSystem__s_FixPath_1__pT String*)
PROCEDURE FileSystem9090s90FixPath9019090pT*(l90path: Object): Object;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90endsWith9019090hT9090cString(l90path, jgetf90COLON9090cCommonSeps(CommonSeps9090s90getInstance9009090h())) THEN
            RETURN jr90concat(l90path, jr90strC(jgetf90SEPARATORCHAR9090cFilePathData(FilePathData9090s90getInstance9009090h())));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90path;
    RETURN NIL;
END FileSystem9090s90FixPath9019090pT;
PROCEDURE FileSystem9090s90DesktopPath9009090p*(): Object;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90desktopPath9009090h9090cGDScreenshot(GDScreenshot9090s90getInstance9009090h());
    RETURN NIL;
END FileSystem9090s90DesktopPath9009090p;
PROCEDURE FileSystem9090s90UserHomePath9009090p*(): Object;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jm90getUserHomePath9009090h9090cSystemProperties(SystemProperties9090s90getInstance9009090h());
    RETURN NIL;
END FileSystem9090s90UserHomePath9009090p;
PROCEDURE FileSystem9090s90PathDelimiter9009090p*(): INTEGER;
  VAR
    l90SEPARATOR: INTEGER;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN 0 END;
        l90SEPARATOR := jgetf90SEPARATORCHAR9090cFilePathData(FilePathData9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN 0 END;
        RETURN l90SEPARATOR;
    RETURN 0;
END FileSystem9090s90PathDelimiter9009090p;
(*jparams FileSystem__s_ExtensionName_1__pT String*)
PROCEDURE FileSystem9090s90ExtensionName9019090pT*(l90fullPath: Object): Object;
  VAR
    l90pathData: Object;
    l90name: Object;
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        l90pathData := AbPathData9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN NIL END;
        l90name := jm90getNameFromPath9019090hT9090cAbPathData(l90pathData, l90fullPath);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90startsWith9019090hT9090cString(l90name, jgetf90EXTENSION90SEP9090cAbPathData(l90pathData)) THEN
            RETURN jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
        ELSE
            RETURN jm90getExtensionWithDot9019090hT9090cAbPathData(l90pathData, l90name);
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
    RETURN NIL;
END FileSystem9090s90ExtensionName9019090pT;
PROCEDURE FileSystem9090s90main9019090pAT*(l90args: JObjArray);
BEGIN
    FileSystem9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END FileSystem9090s90main9019090pAT;

