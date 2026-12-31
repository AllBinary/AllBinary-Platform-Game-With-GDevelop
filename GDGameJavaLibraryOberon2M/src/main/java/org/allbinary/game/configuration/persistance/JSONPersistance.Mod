(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.configuration.persistance*)

(*jclass JSONPersistance extends BasicPersitance*)
TYPE
  JSONPersistance* = POINTER TO JSONPersistanceDesc;
  JSONPersistanceDesc* = RECORD (BasicPersitanceDesc)
    f90tsUtil*: Object;
  END;
VAR
  JSONPersistance9090sinit: BOOLEAN;
  JSONPersistance9090sv90JSON90*: Object;
PROCEDURE JSONPersistance9090sget90JSON90*(): Object; BEGIN JSONPersistance9090clinit(); RETURN JSONPersistance9090sv90JSON90 END JSONPersistance9090sget90JSON90;
PROCEDURE JSONPersistance9090sset90JSON90*(v: Object): Object; BEGIN JSONPersistance9090clinit(); JSONPersistance9090sv90JSON90 := v; RETURN v END JSONPersistance9090sset90JSON90;
PROCEDURE JSONPersistance9090clinit*();
BEGIN
    IF JSONPersistance9090sinit THEN RETURN END;
    JSONPersistance9090sinit := TRUE;
    BasicPersitance9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    JSONPersistance9090sv90JSON90 := jr90str("JSON ");
    IF jr90exc # NIL THEN RETURN END;
END JSONPersistance9090clinit;
PROCEDURE JSONPersistance9090initFields*(this: JSONPersistance);
BEGIN
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END JSONPersistance9090initFields;
PROCEDURE JSONPersistance9090init9019090pT*(this: JSONPersistance; l90recordId: Object);
BEGIN
        BasicPersitance9090init9019090hT(this, l90recordId);
        IF jr90exc # NIL THEN RETURN END;
        JSONPersistance9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END JSONPersistance9090init9019090pT;
PROCEDURE JSONPersistance9090new9019090pT*(l90recordId: Object): Object;
  VAR this: JSONPersistance;
BEGIN
    JSONPersistance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    JSONPersistance9090init9019090pT(this, l90recordId);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END JSONPersistance9090new9019090pT;
(*jparams JSONPersistance__m_getRecordId_1__pO_rT AbeClientInformationInterface*)
PROCEDURE (VAR this: JSONPersistanceDesc) m90getRecordId9019090pO90rT*(l90client: Object): Object;
BEGIN
        RETURN JSONPersistance9090s90recordName9019090hT(JSONPersistance9090super90getRecordId9019090hO(this.jself, l90client));
    RETURN NIL;
END m90getRecordId9019090pO90rT;
(*jparams JSONPersistance__s_recordName_1__pT String*)
PROCEDURE JSONPersistance9090s90recordName9019090pT*(l90fullName: Object): Object;
  VAR
    l90suffix: Object;
BEGIN
    JSONPersistance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (jm90length9009090h9090cString(l90fullName) <= 32) THEN
            RETURN l90fullName;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90suffix := Integer9090s90toHexString9019090hI(jm90hashCode9009090h9090cString(l90fullName));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jr90concat(jr90concat(jm90substring9029090hII9090cString(l90fullName, 0, (31 - jm90length9009090h9090cString(l90suffix))), jr90str("_")), l90suffix);
    RETURN NIL;
END JSONPersistance9090s90recordName9019090pT;
(*jparams JSONPersistance__m_loadAll_1__pO_rV AbeClientInformationInterface*)
PROCEDURE (VAR this: JSONPersistanceDesc) m90loadAll9019090pO90rV*(l90abeClientInformation: Object);
BEGIN
        JSONPersistance9090u90loadAll9029090hOI(this.jself, l90abeClientInformation, 1);
        IF jr90exc # NIL THEN RETURN END;
END m90loadAll9019090pO90rV;
(*jparams JSONPersistance__m_loadAll_2__pOI_rV AbeClientInformationInterface,_*)
PROCEDURE (VAR this: JSONPersistanceDesc) m90loadAll9029090pOI90rV*(l90abeClientInformation: Object; l90size: INTEGER);
  VAR
    l90recordStore: Object;
    l90recordEnum: Object;
    l90smallIntegerSingletonFactory: Object;
    l90stringBuffer: Object;
    l90byteArrayInputStream: Object;
    l90inputStream: Object;
    l90value: Object;
    l90id: INTEGER;
    l90index: INTEGER;
BEGIN
        l90recordStore := RecordStore9090s90openRecordStore9029090hOZ(JSONPersistance9090u90getRecordId9019090hO(this.jself, l90abeClientInformation), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        l90recordEnum := jm90enumerateRecords9039090hOOZ9090cRecordStore(l90recordStore, NullRecordFilter9090sget90NULL90RECORD90FILTER(), NullRecordComparator9090sget90NULL90RECORD90COMPARATOR(), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), jgetf90NUMBER90OF90RECORDS9090cPersistanceStrings(this.f90persistanceStrings)), jm90numRecords9009090h9090cRecordEnumeration(l90recordEnum))), this.jself, jgetf90LOAD90ALL9090cPersistanceStrings(this.f90persistanceStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90smallIntegerSingletonFactory := SmallIntegerSingletonFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90stringBuffer := StringMaker9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        
        
        
        
        WHILE jm90hasNextElement9009090h9090cRecordEnumeration(l90recordEnum) DO
            IF jr90exc # NIL THEN RETURN END;
            l90id := jm90nextRecordId9009090h9090cRecordEnumeration(l90recordEnum);
            IF jr90exc # NIL THEN RETURN END;
            jm90delete9029090hII9090cStringMaker(l90stringBuffer, 0, jm90length9009090h9090cStringMaker(l90stringBuffer));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuffer, JSONPersistance9090sget90JSON90()), jgetf90LOADING90ID9090cPersistanceStrings(this.f90persistanceStrings)), l90id)), this.jself, jgetf90LOAD90ALL9090cPersistanceStrings(this.f90persistanceStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90byteArrayInputStream := ByteArrayInputStream9090new9019090hAB(jm90getRecord9029090hOI9090cTsUtil(this.f90tsUtil, l90recordStore, l90id));
            IF jr90exc # NIL THEN RETURN END;
            l90inputStream := DataInputStream9090new9019090hO(l90byteArrayInputStream);
            IF jr90exc # NIL THEN RETURN END;
            l90index := 0;
            WHILE (l90index < l90size) DO
                IF jr90exc # NIL THEN RETURN END;
                l90value := jm90readUTF9009090h9090cDataInputStream(l90inputStream);
                IF jr90exc # NIL THEN RETURN END;
                jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, l90value, this.jself, jgetf90LOAD90ALL9090cPersistanceStrings(this.f90persistanceStrings));
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hT9090cBasicArrayList(this.f90valueList, l90value);
                IF jr90exc # NIL THEN RETURN END;
                l90index := l90index + 1;
            END;
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90idList, jm90getAt9019090hI9090cSmallIntegerSingletonFactory(l90smallIntegerSingletonFactory, l90id));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        jm90closeRecordStore9009090h9090cRecordStore(l90recordStore);
        IF jr90exc # NIL THEN RETURN END;
END m90loadAll9029090pOI90rV;
(*jparams JSONPersistance__m_save_2__pOT_rV AbeClientInformationInterface,String*)
PROCEDURE (VAR this: JSONPersistanceDesc) m90save9029090pOT90rV*(l90abeClientInformation: Object; l90stringAsJSON: Object);
  VAR
    l90recordStore: Object;
    l90byteArrayOutputStream: Object;
    l90outputStream: Object;
    l90savedGameBytes: JIntArray;
    l90records: Object;
    jres90N72320: Object;
    jexc90N72320: Object;
    jtbrk90N72320: BOOLEAN;
    jtcont90N72320: BOOLEAN;
    jres90N72444: Object;
    jexc90N72444: Object;
    jtbrk90N72444: BOOLEAN;
    jtcont90N72444: BOOLEAN;
  PROCEDURE ^ jtry90N72320();
  PROCEDURE ^ jtry90N72444();
  PROCEDURE jtry90N72320();
  BEGIN
            l90records := jm90enumerateRecords9039090hOOZ9090cRecordStore(l90recordStore, NullRecordFilter9090sget90NULL90RECORD90FILTER(), NullRecordComparator9090sget90NULL90RECORD90COMPARATOR(), FALSE);
            IF jr90exc # NIL THEN RETURN END;
            jtbrk90N72444 := FALSE; jtcont90N72444 := FALSE; jres90N72444 := NIL;
            jtry90N72444(); jres90N72444 := jr90takeExc();
            IF jres90N72444 # NIL THEN
                jexc90N72444 := jr90excObj(jres90N72444);
                IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                jm90destroy9009090h9090cRecordEnumeration(l90records);
                IF jr90exc # NIL THEN RETURN END;
                    jr90throw(jres90N72444);
                    IF jr90exc # NIL THEN RETURN END;
                END;
            END;
                jm90destroy9009090h9090cRecordEnumeration(l90records);
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N72320;
  PROCEDURE jtry90N72444();
  BEGIN
                IF jm90hasNextElement9009090h9090cRecordEnumeration(l90records) THEN
                    jm90setRecord9049090hIABII9090cRecordStore(l90recordStore, jm90nextRecordId9009090h9090cRecordEnumeration(l90records), l90savedGameBytes, 0, jr90alen(l90savedGameBytes));
                    IF jr90exc # NIL THEN RETURN END;
                ELSE
                    jm90addRecord9039090hABII9090cRecordStore(l90recordStore, l90savedGameBytes, 0, jr90alen(l90savedGameBytes));
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
  END jtry90N72444;
BEGIN
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), JSONPersistance9090sget90JSON90()), jgetf90SAVING9090cPersistanceStrings(this.f90persistanceStrings)), l90stringAsJSON)), this.jself, jgetf90SAVE9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
        l90recordStore := RecordStore9090s90openRecordStore9029090hOZ(JSONPersistance9090u90getRecordId9019090hO(this.jself, l90abeClientInformation), TRUE);
        IF jr90exc # NIL THEN RETURN END;
        l90byteArrayOutputStream := ByteArrayOutputStream9090new9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90outputStream := DataOutputStream9090new9019090hO(l90byteArrayOutputStream);
        IF jr90exc # NIL THEN RETURN END;
        jm90writeUTF9019090hT9090cDataOutputStream(l90outputStream, jcast90String(l90stringAsJSON));
        IF jr90exc # NIL THEN RETURN END;
        l90savedGameBytes := jm90toByteArray9009090h9090cByteArrayOutputStream(l90byteArrayOutputStream);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N72320 := FALSE; jtcont90N72320 := FALSE; jres90N72320 := NIL;
        jtry90N72320(); jres90N72320 := jr90takeExc();
        IF jres90N72320 # NIL THEN
            jexc90N72320 := jr90excObj(jres90N72320);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
            jm90closeRecordStore9009090h9090cRecordStore(l90recordStore);
            IF jr90exc # NIL THEN RETURN END;
                jr90throw(jres90N72320);
                IF jr90exc # NIL THEN RETURN END;
            END;
        END;
            jm90closeRecordStore9009090h9090cRecordStore(l90recordStore);
            IF jr90exc # NIL THEN RETURN END;
END m90save9029090pOT90rV;
PROCEDURE (VAR this: JSONPersistanceDesc) m90getJSONAsString9009090p90rT*(): Object;
BEGIN
        IF (jm90size9009090h9090cBasicArrayList(this.f90valueList) > 0) THEN
            RETURN jcast90String(jm90get9019090hI9090cBasicArrayList(this.f90valueList, 0));
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h());
    RETURN NIL;
END m90getJSONAsString9009090p90rT;

