namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 *)

[<AllowNullLiteral>]
type JSONPersistance =
    inherit BasicPersitance
    [<DefaultValue(false)>] val mutable tsUtil : TsUtil
    static member JSON_ : string = "JSON "
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not JSONPersistance.jclinitDone then
            JSONPersistance.jclinitDone <- true
            JSONPersistance.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    member this.jfields_JSONPersistance() : unit =
        this.tsUtil <- TsUtil.getInstance()
        ()
    
    new (recordId: string) as this =
        { inherit BasicPersitance(recordId) }
        then
            this.jfields_JSONPersistance()
    
    override this.getRecordId(client: AbeClientInformationInterface) : string =
        JSONPersistance.recordName(base.getRecordId(client))
    
    static member recordName(fullName: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if JString.length(fullName) <= 32 then
            jret <- fullName
            jflow <- 1
        if jflow = 0 then
            let mutable suffix : string = Integer.toHexString(JString.hashCode(fullName))
            jret <- JR.nn(JR.nn(JString.substring(fullName, 0, (31 - JString.length(suffix)))) + JR.nn("_")) + JR.nn(suffix)
            jflow <- 1
        jret
    
    abstract loadAll : abeClientInformation: AbeClientInformationInterface -> unit
    default this.loadAll(abeClientInformation: AbeClientInformationInterface) : unit =
        this.loadAll(abeClientInformation, 1)
        ()
    
    abstract loadAll : abeClientInformation: AbeClientInformationInterface * size: int -> unit
    default this.loadAll(abeClientInformation: AbeClientInformationInterface, size: int) : unit =
        let mutable recordStore : RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        let mutable recordEnum : RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, true)
        this.logUtil.putF((new StringMaker()).append(this.persistanceStrings.NUMBER_OF_RECORDS).appendint(recordEnum.numRecords()).ToString(), this, this.persistanceStrings.LOAD_ALL)
        let mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        let mutable stringBuffer : StringMaker = (new StringMaker())
        let mutable byteArrayInputStream : ByteArrayInputStream = null
        let mutable inputStream : DataInputStream = null
        let mutable value : string = null
        let mutable id_ : int = 0
        while recordEnum.hasNextElement() do
            id_ <- recordEnum.nextRecordId()
            ignore (stringBuffer.delete(0, stringBuffer.length()))
            this.logUtil.putF(stringBuffer.append(JSONPersistance.JSON_).append(this.persistanceStrings.LOADING_ID).appendint(id_).ToString(), this, this.persistanceStrings.LOAD_ALL)
            byteArrayInputStream <- (new ByteArrayInputStream(this.tsUtil.getRecord(recordStore, id_)))
            inputStream <- (new DataInputStream(byteArrayInputStream))
            let mutable index : int = 0
            while index < size do
                value <- inputStream.readUTF()
                this.logUtil.putF(value, this, this.persistanceStrings.LOAD_ALL)
                ignore (this.valueList.add(value))
                index <- index + 1
            ignore (this.idList.add(smallIntegerSingletonFactory.getAt(id_)))
        recordStore.closeRecordStore()
        ()
    
    abstract save : abeClientInformation: AbeClientInformationInterface * stringAsJSON: string -> unit
    default this.save(abeClientInformation: AbeClientInformationInterface, stringAsJSON: string) : unit =
        this.logUtil.putF((new StringMaker()).append(JSONPersistance.JSON_).append(this.persistanceStrings.SAVING).append(stringAsJSON).ToString(), this, this.commonStrings.SAVE)
        let mutable recordStore : RecordStore = RecordStore.openRecordStore(this.getRecordId(abeClientInformation), true)
        let mutable byteArrayOutputStream : ByteArrayOutputStream = (new ByteArrayOutputStream())
        let mutable outputStream : DataOutputStream = (new DataOutputStream(byteArrayOutputStream))
        outputStream.writeUTF((box (stringAsJSON) :?> string))
        let mutable savedGameBytes : sbyte[] = byteArrayOutputStream.toByteArray()
        try
            let mutable records : RecordEnumeration = recordStore.enumerateRecords(NullRecordFilter.NULL_RECORD_FILTER, NullRecordComparator.NULL_RECORD_COMPARATOR, false)
            try
                if records.hasNextElement() then
                    recordStore.setRecord(records.nextRecordId(), savedGameBytes, 0, savedGameBytes.Length)
                else
                    ignore (recordStore.addRecord(savedGameBytes, 0, savedGameBytes.Length))
            finally
                records.destroy()
        finally
            recordStore.closeRecordStore()
    
    abstract getJSONAsString : unit -> string
    default this.getJSONAsString() : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        if this.valueList.size() > 0 then
            jret <- (box (this.valueList.get(0)) :?> string)
            jflow <- 1
        if jflow = 0 then
            jret <- StringUtil.getInstance().EMPTY_STRING
            jflow <- 1
        jret


