namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDInstructionVariables =
    [<DefaultValue(false)>] val mutable dynamic : WeakHashMap
    [<DefaultValue(false)>] val mutable fields : HashMap
    [<DefaultValue(false)>] val mutable removed : obj
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDInstructionVariables.jclinitDone then
            GDInstructionVariables.jclinitDone <- true
            GDInstructionVariables.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    new () as this =
        {  }
        then
            this.jfields_GDInstructionVariables()
    member this.jfields_GDInstructionVariables() : unit =
        this.dynamic <- (new WeakHashMap())
        this.fields <- (new HashMap())
        this.removed <- (new obj())
        ()
    
    member this.reset() : unit =
        this.dynamic.clear()
        ()
    
    member this.field(owner: obj, key: string) : JField =
        let mutable jflow = 0
        let mutable jret : JField = Unchecked.defaultof<JField>
        let mutable type_ : string = JR.getClass(owner)
        if not (this.fields.containsKey(type_)) then
            let mutable names : HashMap = (new HashMap())
            let jarr1 = JR.toArray(JClass.getFields(type_))
            let mutable ji1 = 0
            while ji1 < jarr1.Length do
                let mutable field : JField = (box (jarr1.[ji1]) :?> JField)
                ji1 <- ji1 + 1
                if not (Modifier.isStatic(field.getModifiers())) then
                    let mutable previous : JField = (box (names.get(field.getName())) :?> JField)
                    if ((JR.same(previous, null))) || previous.getDeclaringClass().isAssignableFrom(field.getDeclaringClass()) then
                        ignore (names.put(field.getName(), field))
            ignore (this.fields.put(type_, names))
        if (not (JString.isEmpty(key))) && Character.isDigit(JString.charAt(key, 0)) then
            jret <- this.fields.get(type_).get((JR.nn("_") + JR.nn(key)))
            jflow <- 1
        if jflow = 0 then
            jret <- this.fields.get(type_).get(key)
            jflow <- 1
        jret
    
    member this.get(owner: obj, path: string) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if ((JR.same(owner, null))) || ((JR.same(owner, this.removed))) then
            jret <- box (this.removed)
            jflow <- 1
        if jflow = 0 then
            let mutable dot : int = JString.indexOf(path, int ('.'))
            if dot > 0 then
                jret <- box (this.get(this.get(owner, JString.substring(path, 0, dot)), JString.substring(path, (dot + 1))))
                jflow <- 1
            if jflow = 0 then
                if (JClass.isArray(JR.getClass(owner)) && (not (JString.isEmpty(path)))) && Character.isDigit(JString.charAt(path, 0)) then
                    let mutable index : int = Integer.parseInt(path)
                    if (index >= 0) && (index < Array.getLength(owner)) then
                        jret <- box (Array.get(owner, index))
                        jflow <- 1
                if jflow = 0 then
                    if ((((box (owner) :? ArrayList)) || ((box (owner) :? BasicArrayList))) && (not (JString.isEmpty(path)))) && Character.isDigit(JString.charAt(path, 0)) then
                        let mutable index : int = Integer.parseInt(path)
                        if (box (owner) :? ArrayList) then
                            let mutable list_ : ArrayList = (box (owner) :?> ArrayList)
                            jret <- box ((if index < list_.size() then list_.get(index) else this.removed))
                            jflow <- 1
                        if jflow = 0 then
                            let mutable list_ : BasicArrayList = (box (owner) :?> BasicArrayList)
                            jret <- box ((if index < list_.size() then box (list_.get(index)) else box (this.removed)))
                            jflow <- 1
                    if jflow = 0 then
                        if (box (owner) :? Map) then
                            jret <- box (((box (owner) :?> Map)).get(path))
                            jflow <- 1
                        if jflow = 0 then
                            if this.dynamic.containsKey(owner) && this.dynamic.get(owner).containsKey(path) then
                                jret <- box (this.dynamic.get(owner).get(path))
                                jflow <- 1
                            if jflow = 0 then
                                let mutable field : JField = this.field(owner, path)
                                if (JR.same(field, null)) then
                                    if (box (owner) :? GDVariableNames) then
                                        let mutable value : obj = ((box (owner) :?> GDVariableNames)).getVariableByName(path)
                                        if not (JR.same(value, GDVariableNameUtil.getInstance().NOT_FOUND)) then
                                            jret <- box (value)
                                            jflow <- 1
                                    if jflow = 0 then
                                        jret <- box (this.removed)
                                        jflow <- 1
                                if jflow = 0 then
                                    jret <- box (field.get(owner))
                                    jflow <- 1
        jret
    
    member this.has(owner: obj, path: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        if JString.indexOf(path, int ('.')) > 0 then
            let mutable dot : int = JString.indexOf(path, int ('.'))
            jret <- this.has(owner, JString.substring(path, 0, dot)) && this.has(this.get(owner, JString.substring(path, 0, dot)), JString.substring(path, (dot + 1)))
            jflow <- 1
        if jflow = 0 then
            let mutable value : obj = this.get(owner, path)
            jret <- (not (JR.same(value, this.removed))) && (not (JR.same(value, null)))
            jflow <- 1
        jret
    
    static member convert(type_: string, value: obj) : obj =
        let mutable jflow = 0
        let mutable jret : obj = Unchecked.defaultof<obj>
        if (JR.same(type_, "string")) then
            jret <- box (value.ToString())
            jflow <- 1
        if jflow = 0 then
            if (box (value) :? Number) then
                let mutable number : Number = (box (value) :?> Number)
                if (JR.same(type_, Integer.TYPE)) then
                    jret <- box (number.intValue())
                    jflow <- 1
                if jflow = 0 then
                    if (JR.same(type_, Long.TYPE)) then
                        jret <- box (number.longValue())
                        jflow <- 1
                    if jflow = 0 then
                        if (JR.same(type_, Float.TYPE)) then
                            jret <- box (number.floatValue())
                            jflow <- 1
                        if jflow = 0 then
                            if (JR.same(type_, Double.TYPE)) then
                                jret <- box (number.doubleValue())
                                jflow <- 1
                            if jflow = 0 then
                                if (JR.same(type_, Short.TYPE)) then
                                    jret <- box (number.shortValue())
                                    jflow <- 1
            if jflow = 0 then
                jret <- box (value)
                jflow <- 1
        jret
    
    member this.set(owner: obj, path: string, value: obj) : unit =
        let mutable jflow = 0
        if JString.isEmpty(path) then
            jflow <- 1
        if jflow = 0 then
            let mutable dot : int = JString.indexOf(path, int ('.'))
            if dot > 0 then
                let mutable name : string = JString.substring(path, 0, dot)
                if not (this.has(owner, name)) then
                    this.set(owner, name, (new HashMap()))
                this.set(this.get(owner, name), JString.substring(path, (dot + 1)), value)
                jflow <- 1
            if jflow = 0 then
                if (JClass.isArray(JR.getClass(owner)) && Character.isDigit(JString.charAt(path, 0))) && (not (JR.same(value, this.removed))) then
                    let mutable index : int = Integer.parseInt(path)
                    if (index >= 0) && (index < Array.getLength(owner)) then
                        Array.set(owner, index, GDInstructionVariables.convert(JClass.getComponentType(JR.getClass(owner)), value))
                        jflow <- 1
                if jflow = 0 then
                    if (box (owner) :? Map) then
                        let mutable values : Map = (box (owner) :?> Map)
                        if (JR.same(value, this.removed)) then
                            ignore (values.remove(path))
                        else
                            ignore (values.put(path, value))
                        jflow <- 1
                    if jflow = 0 then
                        let mutable field : JField = this.field(owner, path)
                        if ((((JR.same(field, null))) && (not (JR.same(value, this.removed)))) && ((box (owner) :? GDVariableNames))) && ((box (owner) :?> GDVariableNames)).setVariableByName(path, value) then
                            jflow <- 1
                        if jflow = 0 then
                            if ((((not (JR.same(field, null))) && (not (JR.same(value, this.removed)))) && (not (Modifier.isFinal(field.getModifiers())))) && ((not (field.getType().isPrimitive())) || (not (((box (value) :? string)))))) && ((not (JClass.isArray(JR.getClass(value)))) || field.getType().isAssignableFrom(JR.getClass(value))) then
                                ignore (field.set(owner, GDInstructionVariables.convert(field.getType(), value)))
                                if this.dynamic.containsKey(owner) then
                                    ignore (this.dynamic.get(owner).remove(path))
                            else
                                this.putDynamic(owner, path, value)
    
    member this.putDynamic(owner: obj, path: string, value: obj) : unit =
        if not (this.dynamic.containsKey(owner)) then
            ignore (this.dynamic.put(owner, (new HashMap())))
        ignore (this.dynamic.get(owner).put(path, value))
        ()
    
    member this.appendAll(owner: obj, source: string, name: string) : unit =
        let mutable jflow = 0
        let mutable array_ : obj = this.get(owner, source)
        let mutable target : obj = this.get(owner, name)
        if ((box (array_) :? string[][])) && ((box (target) :? string[][])) then
            let mutable rows : string[][] = (box (array_) :?> string[][])
            let mutable previous : string[][] = (box (target) :?> string[][])
            let mutable joined : string[][] = (Array.zeroCreate<string[]> (previous.Length + rows.Length))
            JSystem.arraycopy(previous, 0, joined, 0, previous.Length)
            let mutable index : int = 0
            while index < rows.Length do
                joined.[previous.Length + index] <- Arrays.copyOf(rows.[index], rows.[index].Length)
                index <- index + 1
            this.set(owner, name, joined)
            jflow <- 1
        if jflow = 0 then
            let mutable start : int = Array.getLength(target)
            let mutable size : int = Array.getLength(array_)
            let mutable result : obj = Array.newInstance(JClass.getComponentType(JR.getClass(target)), (start + size))
            JSystem.arraycopy(target, 0, result, 0, start)
            let mutable i : int = 0
            while i < size do
                let mutable value : obj = Array.get(array_, i)
                if (box (value) :? string[]) then
                    Array.set(result, (start + i), Arrays.copyOf((box (value) :?> string[]), ((box (value) :?> string[])).Length))
                else
                    Array.set(result, (start + i), value)
                i <- i + 1
            this.set(owner, name, result)
        ()
    
    member this.reorder(owner: obj, name: string, shuffle: bool) : unit =
        let mutable array_ : obj = this.get(owner, name)
        let mutable i : int = Array.getLength(array_) - 1
        while i > 0 do
            if shuffle then
                let mutable pick : int = JR.d2i(float ((JMath.random() * float (float ((i + 1))))))
                let mutable value : obj = Array.get(array_, i)
                Array.set(array_, i, Array.get(array_, pick))
                Array.set(array_, pick, value)
            else
                let mutable minimum : int = i
                let mutable j : int = 0
                while j < i do
                    if Double.parseDouble(Array.get(array_, j).ToString()) < Double.parseDouble(Array.get(array_, minimum).ToString()) then
                        minimum <- j
                    j <- j + 1
                let mutable value : obj = Array.get(array_, i)
                Array.set(array_, i, Array.get(array_, minimum))
                Array.set(array_, minimum, value)
            i <- i - 1
    
    member this.pushString(owner: obj, path: string, value: string) : unit =
        let mutable current : obj = this.get(owner, path)
        let mutable size : int = (if (not (JR.same(current, null))) && JClass.isArray(JR.getClass(current)) then Array.getLength(current) else 0)
        let mutable result : string[] = (Array.zeroCreate<string> (size + 1))
        let mutable index : int = 0
        while index < size do
            result.[index] <- JString.valueOf(Array.get(current, index))
            index <- index + 1
        result.[size] <- value
        this.set(owner, path, result)
        ()
    
    member this.removeChild(owner: obj, path: string, child: string) : unit =
        if this.has(owner, path) then
            this.set(this.get(owner, path), child, this.removed)
    
    member this.childKeys(owner: obj, path: string) : string[] =
        let mutable jflow = 0
        let mutable jret : string[] = Unchecked.defaultof<string[]>
        if not (this.has(owner, path)) then
            jret <- (Array.zeroCreate<string> (0))
            jflow <- 1
        if jflow = 0 then
            let mutable value : obj = this.get(owner, path)
            if (box (value) :? Map) then
                let mutable names : ArrayList = (new ArrayList())
                let jarr7 = JR.toArray(((box (value) :?> Map)).keySet())
                let mutable ji7 = 0
                while ji7 < jarr7.Length do
                    let mutable key : obj = (box (jarr7.[ji7]) :?> obj)
                    ji7 <- ji7 + 1
                    ignore (names.add(JString.valueOf(key)))
                jret <- names.toArray((box ((Array.zeroCreate<string> (0))) :?> obj[]))
                jflow <- 1
            if jflow = 0 then
                if (JClass.isArray(JR.getClass(value)) || ((box (value) :? ArrayList))) || ((box (value) :? BasicArrayList)) then
                    let mutable indices : string[] = (Array.zeroCreate<string> (this.count(owner, path)))
                    let mutable index : int = 0
                    while index < indices.Length do
                        indices.[index] <- Integer.toString_jstatic(index)
                        index <- index + 1
                    jret <- indices
                    jflow <- 1
                if jflow = 0 then
                    if (((box (value) :? string)) || ((box (value) :? Boolean))) || ((box (value) :? Number)) then
                        jret <- (Array.zeroCreate<string> (0))
                        jflow <- 1
                    if jflow = 0 then
                        let mutable names : ArrayList = (new ArrayList())
                        let jarr9 = JR.toArray(JClass.getFields(JR.getClass(value)))
                        let mutable ji9 = 0
                        while ji9 < jarr9.Length do
                            let mutable field : JField = (box (jarr9.[ji9]) :?> JField)
                            ji9 <- ji9 + 1
                            if not (Modifier.isStatic(field.getModifiers())) then
                                ignore (names.add(field.getName()))
                        jret <- this.structureKeys(value, names.toArray((box ((Array.zeroCreate<string> (0))) :?> obj[])))
                        jflow <- 1
        jret
    
    member this.structureKeys(structure: obj, declared: string[]) : string[] =
        let mutable names : ArrayList = (new ArrayList())
        let jarr10 = declared
        let mutable ji10 = 0
        while ji10 < jarr10.Length do
            let mutable name : string = jarr10.[ji10]
            ji10 <- ji10 + 1
            if this.has(structure, name) then
                ignore (names.add(name))
        if this.dynamic.containsKey(structure) then
            let jarr11 = JR.toArray(this.dynamic.get(structure).keySet())
            let mutable ji11 = 0
            while ji11 < jarr11.Length do
                let mutable name : string = (box (jarr11.[ji11]) :?> string)
                ji11 <- ji11 + 1
                if (not (names.contains(name))) && this.has(structure, name) then
                    ignore (names.add(name))
        names.toArray((box ((Array.zeroCreate<string> (0))) :?> obj[]))
    
    member this.count(owner: obj, name: string) : int =
        let mutable jflow = 0
        let mutable jret : int = Unchecked.defaultof<int>
        if not (this.has(owner, name)) then
            jret <- 0
            jflow <- 1
        if jflow = 0 then
            let mutable value : obj = this.get(owner, name)
            if JClass.isArray(JR.getClass(value)) then
                jret <- Array.getLength(value)
                jflow <- 1
            if jflow = 0 then
                if (box (value) :? Map) then
                    jret <- ((box (value) :?> Map)).size()
                    jflow <- 1
                if jflow = 0 then
                    if (box (value) :? ArrayList) then
                        jret <- ((box (value) :?> ArrayList)).size()
                        jflow <- 1
                    if jflow = 0 then
                        if (box (value) :? BasicArrayList) then
                            jret <- ((box (value) :?> BasicArrayList)).size()
                            jflow <- 1
                        if jflow = 0 then
                            if (((box (value) :? Number)) || ((box (value) :? string))) || ((box (value) :? Boolean)) then
                                jret <- 0
                                jflow <- 1
                            if jflow = 0 then
                                let mutable count : int = 0
                                let jarr12 = JR.toArray(JClass.getDeclaredFields(JR.getClass(value)))
                                let mutable ji12 = 0
                                while ji12 < jarr12.Length do
                                    let mutable field : JField = (box (jarr12.[ji12]) :?> JField)
                                    ji12 <- ji12 + 1
                                    if (Modifier.isPublic(field.getModifiers()) && (not (Modifier.isStatic(field.getModifiers())))) && this.has(value, field.getName()) then
                                        count <- count + 1
                                jret <- count
                                jflow <- 1
        jret
    
    member this.removeAt(owner: obj, path: string, index: int) : unit =
        let mutable jflow = 0
        if not (this.has(owner, path)) then
            jflow <- 1
        if jflow = 0 then
            let mutable current : obj = this.get(owner, path)
            if ((not (JClass.isArray(JR.getClass(current)))) && (not (((box (current) :? BasicArrayList))))) && (not (((box (current) :? ArrayList)))) then
                jflow <- 1
            if jflow = 0 then
                let mutable size : int = this.count(owner, path)
                let mutable position : int = (if index < 0 then JMath.max(0, (size + index)) else index)
                if position >= size then
                    jflow <- 1
                if jflow = 0 then
                    if (box (current) :? ArrayList) then
                        ignore (((box (current) :?> ArrayList)).remove(position))
                        jflow <- 1
                    if jflow = 0 then
                        this.resize(owner, path, position, 0.0, false)
        ()
    
    member this.resize(owner: obj, name: string, index: int, number: float, push: bool) : unit =
        let mutable jflow = 0
        if not (this.has(owner, name)) then
            if push then
                this.set(owner, name, ([| number |] : float[]))
            jflow <- 1
        if jflow = 0 then
            let mutable array_ : obj = this.get(owner, name)
            let mutable size : int = this.count(owner, name)
            if (not (push)) && ((index < 0) || (index >= size)) then
                jflow <- 1
            if jflow = 0 then
                if (box (array_) :? BasicArrayList) then
                    let mutable list_ : BasicArrayList = (box (array_) :?> BasicArrayList)
                    if push then
                        ignore (list_.add(Double.valueOf(number)))
                    else
                        ignore (list_.remove(index))
                    jflow <- 1
                if jflow = 0 then
                    let mutable type_ : string = JClass.getComponentType(JR.getClass(array_))
                    if (JR.same(type_, null)) then
                        raise ((new JIllegalArgumentException((JR.nn("Expected array ") + JR.nn(name)))))
                    let mutable result : obj = Array.newInstance(type_, (if push then size + 1 else size - 1))
                    if push then
                        JSystem.arraycopy(array_, 0, result, 0, size)
                        Array.set(result, size, GDInstructionVariables.convert(type_, number))
                    else
                        JSystem.arraycopy(array_, 0, result, 0, index)
                        JSystem.arraycopy(array_, (index + 1), result, index, ((size - index) - 1))
                    this.set(owner, name, result)
        ()
    
    member this.collect(owner: obj, anyType: string, layers: ArrayList) : unit =
        let mutable list_ : string = JR.nn(anyType) + JR.nn("GDGameLayerList")
        if this.has(owner, list_) then
            this.collectList((box (this.get(owner, list_)) :?> BasicArrayList), layers)
        elif this.has(owner, (JR.nn(list_) + JR.nn("OfList"))) then
            this.collectList((box (this.get(owner, (JR.nn(list_) + JR.nn("OfList")))) :?> BasicArrayList), layers)
        elif (box (owner) :? GDSceneGlobals) then
            let mutable state : GDInstructionState = ((box (owner) :?> GDSceneGlobals)).instructions
            if state.layerListMap.containsKey(anyType) then
                this.collectList(state.layerListMap.get(anyType), layers)
    
    member this.collectList(list_: BasicArrayList, layers: ArrayList) : unit =
        let mutable index : int = 0
        while index < list_.size() do
            let mutable element : obj = list_.get(index)
            if (box (element) :? GDGameLayer) then
                ignore (layers.add((box (element) :?> GDGameLayer)))
            elif (box (element) :? BasicArrayList) then
                this.collectList((box (element) :?> BasicArrayList), layers)
            index <- index + 1


