namespace rec AllBinary

// Generated Code Do Not Modify

[<AllowNullLiteral>]
type GDDialogueTree =
    [<DefaultValue(false)>] val mutable branches : HashMap
    [<DefaultValue(false)>] val mutable visited : HashSet
    [<DefaultValue(false)>] val mutable flags : HashMap
    [<DefaultValue(false)>] val mutable lines : ArrayList
    [<DefaultValue(false)>] val mutable choices : ArrayList
    [<DefaultValue(false)>] val mutable destinations : ArrayList
    [<DefaultValue(false)>] val mutable enabled : ArrayList
    [<DefaultValue(false)>] val mutable offsets : ArrayList
    [<DefaultValue(false)>] val mutable directives : ArrayList
    [<DefaultValue(false)>] val mutable commands : HashMap
    [<DefaultValue(false)>] val mutable nextDirective : int
    [<DefaultValue(false)>] val mutable kind : string
    [<DefaultValue(false)>] val mutable line : string
    [<DefaultValue(false)>] val mutable command_jfield : string
    [<DefaultValue(false)>] val mutable parameters : string
    [<DefaultValue(false)>] val mutable cursor : int
    [<DefaultValue(false)>] val mutable visible : int
    [<DefaultValue(false)>] val mutable selected : int
    [<DefaultValue(false)>] val mutable changed : int64
    [<DefaultValue(false)>] val mutable called : int64
    [<DefaultValue(false)>] val mutable waitUntil : int64
    [<DefaultValue(false)>] static val mutable private jcell_RESOURCES : HashMap
    static member RESOURCES with get() : HashMap = (GDDialogueTree.jclinit(); GDDialogueTree.jcell_RESOURCES) and set (jvalue: HashMap) = (GDDialogueTree.jclinit(); GDDialogueTree.jcell_RESOURCES <- jvalue)
    static member HEX : string = "0123456789abcdef"
    [<DefaultValue(false)>] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GDDialogueTree.jclinitDone then GDDialogueTree.jclinitRun()
    static member private jclinitRun() : unit =
        GDDialogueTree.jclinitDone <- true
        try GDDialogueTree.jclinitBody() with jex -> JR.clinitFailed(jex)
    static member private jclinitBody() : unit =
        GDDialogueTree.jcell_RESOURCES <- (new HashMap())
        ()
    new () as this =
        GDDialogueTree.jclinit()
        {  }
        then
            this.jfields_GDDialogueTree()
    member this.jfields_GDDialogueTree() : unit =
        this.branches <- (new HashMap())
        this.visited <- (new HashSet())
        this.flags <- (new HashMap())
        this.lines <- (new ArrayList())
        this.choices <- (new ArrayList())
        this.destinations <- (new ArrayList())
        this.enabled <- (new ArrayList())
        this.offsets <- (new ArrayList())
        this.directives <- (new ArrayList())
        this.commands <- (new HashMap())
        this.kind <- ""
        this.line <- ""
        this.command_jfield <- ""
        this.parameters <- ""
        this.changed <- int64 (-1)
        this.called <- int64 (-1)
        ()
    
    static member register(name: string, chunks: string[]) : unit =
        GDDialogueTree.jclinit()
        let mutable count : int = 0
        let jarr1 = chunks
        let mutable ji1 = 0
        while ji1 < jarr1.Length do
            let mutable chunk : string = jarr1.[ji1]
            ji1 <- ji1 + 1
            if (JString.length(chunk) &&& 1) <> 0 then
                raise ((new JIOException("Incomplete dialogue data")))
            count <- count + (JString.length(chunk) / 2)
        let mutable bytes : sbyte[] = (Array.zeroCreate<sbyte> (count))
        let mutable index : int = 0
        let jarr2 = chunks
        let mutable ji2 = 0
        while ji2 < jarr2.Length do
            let mutable chunk : string = jarr2.[ji2]
            ji2 <- ji2 + 1
            let mutable i : int = 0
            while i < JString.length(chunk) do
                let mutable high : int = JString.indexOf(GDDialogueTree.HEX, int (JString.charAt(chunk, i)))
                let mutable low : int = JString.indexOf(GDDialogueTree.HEX, int (JString.charAt(chunk, (i + 1))))
                if (high < 0) || (low < 0) then
                    raise ((new JIOException("Invalid dialogue data")))
                bytes.[(let jt = index in index <- index + 1; jt)] <- sbyte (((high <<< 4) ||| low))
                i <- i + 2
        ignore (GDDialogueTree.RESOURCES.put(name, JString.newString(bytes, "UTF-8")))
        ()
    
    member this.load(file: string) : unit =
        if (((JString.isEmpty(file) || JString.contains(file, "..")) || JString.contains(file, ":")) || JString.contains(file, "/")) || JString.contains(file, "\\") then
            raise ((new JIOException("Expected a local dialogue resource")))
        if not (GDDialogueTree.RESOURCES.containsKey(file)) then
            raise ((new JIOException((JR.nn("Missing dialogue file ") + JR.nn(file)))))
        this.read((box (GDDialogueTree.RESOURCES.get(file)) :?> string))
        ()
    
    member this.read(data: string) : unit =
        let mutable tree : JSONArray = (new JSONArray(data))
        ignore (this.branches.clear())
        this.kind <- ""
        let mutable i : int = 0
        while i < tree.length() do
            let mutable node : JSONObject = tree.getJSONObject(i)
            ignore (this.branches.put(JString.trim(node.getString("title")), node.getString("body")))
            i <- i + 1
    
    member this.condition(text: string) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let mutable and_ : int = JString.indexOf(text, " and ")
        if and_ >= 0 then
            jret <- this.condition(JString.substring(text, 0, and_)) && this.condition(JString.substring(text, (and_ + 5)))
            jflow <- 1
        if jflow = 0 then
            let mutable eq : int = JString.indexOf(text, "==")
            let mutable key : string = JString.trim(JString.replace(((if eq < 0 then text else JString.substring(text, 0, eq))), "$", ""))
            let mutable expected : bool = (eq < 0) || JString.equalsIgnoreCase("true", JString.trim(JString.substring(text, (eq + 2))))
            jret <- ((box (this.flags.getOrDefault(key, Boolean.valueOf(false))) :?> Boolean)).booleanValue() = expected
            jflow <- 1
        jret
    
    member this.active() : bool =
        this.enabled.isEmpty() || ((box (this.enabled.get((this.enabled.size() - 1))) :?> Boolean)).booleanValue()
    
    member this.start(title: string, frame: int64) : unit =
        let mutable jflow = 0
        this.kind <- ""
        if not (this.branches.containsKey(title)) then
            jflow <- 1
        if jflow = 0 then
            ignore (this.visited.add(title))
            ignore (this.lines.clear())
            ignore (this.enabled.clear())
            ignore (this.choices.clear())
            ignore (this.destinations.clear())
            this.cursor <- 0
            this.waitUntil <- 0L
            this.line <- ""
            this.visible <- 0
            let mutable body : string = (box (this.branches.get(title)) :?> string)
            let mutable at : int = 0
            while at < JString.length(body) do
                let mutable end_ : int = JString.indexOf(body, int ('\n'), at)
                let mutable line : string = JString.trim(JString.substring(body, at, (if end_ < 0 then JString.length(body) else end_)))
                if not (JString.isEmpty(line)) then
                    ignore (this.lines.add(line))
                at <- (if end_ < 0 then JString.length(body) else end_ + 1)
            this.next(frame)
        ()
    
    member this.command(token: string, frame: int64) : unit =
        let mutable space : int = JString.indexOf(token, int (' '))
        let mutable name : string = (if space < 0 then token else JString.substring(token, 0, space))
        let mutable arguments : string = (if space < 0 then "" else JString.trim(JString.substring(token, (space + 1))))
        if JString.equals("if", name) then
            ignore (this.enabled.add(Boolean.valueOf((this.active() && this.condition(arguments)))))
        elif JString.equals("else", name) && (not (this.enabled.isEmpty())) then
            let mutable prior : bool = ((box (this.enabled.remove((this.enabled.size() - 1))) :?> Boolean)).booleanValue()
            ignore (this.enabled.add(Boolean.valueOf((this.active() && (not (prior))))))
        elif JString.equals("endif", name) && (not (this.enabled.isEmpty())) then
            ignore (this.enabled.remove((this.enabled.size() - 1)))
        elif this.active() then
            let mutable separator : int = JString.indexOf(arguments, " to ")
            if JString.equals("set", name) && (separator > 0) then
                ignore (this.flags.put(JString.trim(JString.replace(JString.substring(arguments, 0, separator), "$", "")), Boolean.valueOf(JString.trim(JString.substring(arguments, (separator + 4))))))
            elif JString.equals("wait", name) then
                this.waitUntil <- JSystem.currentTimeMillis() + (int64 (Integer.parseInt(arguments)))
            else
                if this.called <> frame then
                    ignore (this.commands.clear())
                ignore (this.commands.put(name, arguments))
                this.command_jfield <- name
                this.parameters <- arguments
                this.called <- frame
    
    member this.next(frame: int64) : unit =
        let mutable jflow = 0
        this.kind <- ""
        ignore (this.choices.clear())
        ignore (this.destinations.clear())
        while jflow = 0 && (this.cursor < this.lines.size()) do
            let mutable value : string = (box (this.lines.get((let jt = this.cursor in this.cursor <- this.cursor + 1; jt))) :?> string)
            while JString.startsWith(value, "<<") && JString.contains(value, ">>") do
                let mutable end_ : int = JString.indexOf(value, ">>")
                this.command(JString.trim(JString.substring(value, 2, end_)), frame)
                value <- JString.trim(JString.substring(value, (end_ + 2)))
            if (not (this.active())) || JString.isEmpty(value) then
                jflow <- 200006
            if jflow = 0 then
                let mutable option_ : int = JString.indexOf(value, "[[")
                if option_ > 0 then
                    ignore (this.lines.add(this.cursor, JString.substring(value, option_)))
                    value <- JString.trim(JString.substring(value, 0, option_))
                if JString.startsWith(value, "[[") && JString.contains(value, "]]") then
                    while JString.startsWith(value, "[[") && JString.contains(value, "]]") do
                        let mutable close : int = JString.indexOf(value, "]]")
                        let mutable item : string = JString.trim(JString.substring(value, 2, close))
                        let mutable bar : int = JString.indexOf(item, int ('|'))
                        ignore (this.choices.add((if bar < 0 then item else JString.trim(JString.substring(item, 0, bar)))))
                        ignore (this.destinations.add(JString.trim(JString.substring(item, (bar + 1)))))
                        value <- JString.trim(JString.substring(value, (close + 2)))
                    if (this.cursor < this.lines.size()) && JString.startsWith(((box (this.lines.get(this.cursor)) :?> string)), "[[") then
                        jflow <- 200006
                    if jflow = 0 then
                        this.kind <- "options"
                        this.selected <- 0
                        this.changed <- frame
                        jflow <- 1
                if jflow = 0 then
                    this.kind <- "text"
                    ignore (this.offsets.clear())
                    ignore (this.directives.clear())
                    this.nextDirective <- 0
                    let mutable content : StringBuilder = (new StringBuilder())
                    let mutable start : int = 0
                    while jflow = 0 && (start < JString.length(value)) do
                        let mutable open_ : int = JString.indexOf(value, "<<", start)
                        let mutable close : int = (if open_ < 0 then -1 else JString.indexOf(value, ">>", (open_ + 2)))
                        if close < 0 then
                            ignore (content.append(JString.substring(value, start)))
                            jflow <- 100009
                        if jflow = 0 then
                            ignore (content.append(JString.substring(value, start, open_)))
                            ignore (this.offsets.add(Integer.valueOf(content.length())))
                            ignore (this.directives.add(JString.trim(JString.substring(value, (open_ + 2), close))))
                            start <- close + 2
                        if jflow = 200009 then jflow <- 0
                    if jflow = 100009 then jflow <- 0
                    if jflow = 0 then
                        this.line <- content.ToString()
                        this.visible <- 0
                        jflow <- 1
            if jflow = 200006 then jflow <- 0
        if jflow = 100006 then jflow <- 0
    
    member this.optionCount() : int =
        this.choices.size()
    
    member this.option(index: int) : string =
        (if (index >= 0) && (index < this.choices.size()) then ((box (this.choices.get(index)) :?> string)) else "")
    
    member this.expression(function_: string, argument: string) : string =
        let mutable jflow = 0
        let mutable jret : string = Unchecked.defaultof<string>
        let jsw10 = function_
        let mutable jfall10 = false
        if jflow = 0 && (jfall10 || jsw10 = "LineText") then
            jret <- this.line
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "ClippedLineText") then
            jret <- JString.substring(this.line, 0, this.visible)
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "CommandParameter") then
            if JString.equals("-1", argument) then
                jret <- this.command_jfield
                jflow <- 1
            if jflow = 0 then
                let mutable parts : string[] = JString.split(this.parameters, " ")
                let mutable index : int = Integer.parseInt(argument)
                jret <- (if (index >= 0) && (index < parts.Length) then parts.[index] else "")
                jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || jsw10 = "VerticalOptionsList") then
            let mutable text : StringBuilder = (new StringBuilder())
            let mutable i : int = 0
            while i < this.choices.size() do
                if i > 0 then
                    ignore (text.append('\n'))
                ignore (text.append((if i = this.selected then argument else " ")).append((box (this.choices.get(i)) :?> string)))
                i <- i + 1
            jret <- text.ToString()
            jflow <- 1
            jfall10 <- true
        if jflow = 0 && (jfall10 || not (false || jsw10 = "LineText" || jsw10 = "ClippedLineText" || jsw10 = "CommandParameter" || jsw10 = "VerticalOptionsList")) then
            jret <- ""
            jflow <- 1
            jfall10 <- true
        if jflow = 100010 then jflow <- 0
        jret
    
    member this.select_(index: int, frame: int64) : unit =
        let mutable jflow = 0
        let mutable count : int = this.choices.size()
        if count = 0 then
            jflow <- 1
        if jflow = 0 then
            let mutable next : int = JR.irem(((JR.irem(index, count)) + count), count)
            if this.selected <> next then
                this.selected <- next
                this.changed <- frame
    
    member this.runDirectives(frame: int64) : unit =
        while (this.nextDirective < this.offsets.size()) && (((box (this.offsets.get(this.nextDirective)) :?> Integer)).intValue() <= this.visible) do
            this.command((box (this.directives.get((let jt = this.nextDirective in this.nextDirective <- this.nextDirective + 1; jt))) :?> string), frame)
    
    member this.saveState() : string =
        let mutable data : JSONObject = (new JSONObject())
        let mutable variables : JSONObject = (new JSONObject())
        let mutable seen : JSONObject = (new JSONObject())
        let jarr13 = JR.toArray(this.flags.keySet())
        let mutable ji13 = 0
        while ji13 < jarr13.Length do
            let mutable name : string = (box (jarr13.[ji13]) :?> string)
            ji13 <- ji13 + 1
            ignore (variables.put(name, (box (this.flags.get(name)) :?> Boolean)))
        let jarr14 = JR.toArray(this.visited)
        let mutable ji14 = 0
        while ji14 < jarr14.Length do
            let mutable name : string = (box (jarr14.[ji14]) :?> string)
            ji14 <- ji14 + 1
            ignore (seen.put(name, true))
        ignore (data.put("variables", variables))
        ignore (data.put("visited", seen))
        data.ToString()
    
    member this.loadState(value: string) : unit =
        let mutable jflow = 0
        if JString.isEmpty(value) then
            jflow <- 1
        if jflow = 0 then
            let mutable data : JSONObject = (new JSONObject(value))
            let mutable variables : JSONObject = data.getJSONObject("variables")
            let mutable seen : JSONObject = data.getJSONObject("visited")
            ignore (this.flags.clear())
            ignore (this.visited.clear())
            let jarr15 = variables.keysAsArray()
            let mutable ji15 = 0
            while ji15 < jarr15.Length do
                let mutable key : obj = jarr15.[ji15]
                ji15 <- ji15 + 1
                ignore (this.flags.put(key.ToString(), Boolean.valueOf(variables.get(key.ToString()).ToString())))
            let jarr16 = seen.keysAsArray()
            let mutable ji16 = 0
            while ji16 < jarr16.Length do
                let mutable key : obj = jarr16.[ji16]
                ji16 <- ji16 + 1
                if Boolean.parseBoolean(seen.get(key.ToString()).ToString()) then
                    ignore (this.visited.add(key.ToString()))
    
    member this.execute(instruction: GDInstruction, type_: string, frame: int64) : bool =
        let mutable jflow = 0
        let mutable jret : bool = Unchecked.defaultof<bool>
        let jsw17 = type_
        let mutable jfall17 = false
        if jflow = 0 && (jfall17 || jsw17 = "KeyPressed") then
            jret <- instruction.state.held(instruction.p(1))
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "KeyReleased") then
            jret <- instruction.state.justReleased(instruction.p(1))
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "LoadDialogueFromJsonFile") then
            this.load(instruction.p(1))
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "StartDialogueFromBranch") then
            this.start(instruction.text(instruction.p(0)), frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "IsDialogueRunning") then
            jret <- not (JString.isEmpty(this.kind))
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "IsDialogueLineType") then
            jret <- JString.equals(this.kind, instruction.text(instruction.p(0)))
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "IsCommandCalled") then
            let mutable requested : string = instruction.text(instruction.p(0))
            if (this.called <> frame) || (not (this.commands.containsKey(requested))) then
                jret <- false
                jflow <- 1
            if jflow = 0 then
                this.command_jfield <- requested
                this.parameters <- (box (this.commands.get(requested)) :?> string)
                jret <- true
                jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "GoToNextLine") then
            this.next(frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "HasClippedTextScrollingCompleted") then
            jret <- this.visible >= JString.length(this.line)
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "CompleteClippedTextScrolling") then
            this.visible <- JString.length(this.line)
            this.runDirectives(frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "ScrollClippedText") then
            if (this.visible < JString.length(this.line)) && (JSystem.currentTimeMillis() >= this.waitUntil) then
                let mutable first : char = JString.charAt(this.line, (let jt = this.visible in this.visible <- this.visible + 1; jt))
                if (((int (first)) >= 0xd800) && ((int (first)) <= 0xdbff)) && (this.visible < JString.length(this.line)) then
                    this.visible <- this.visible + 1
                this.runDirectives(frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "SelectPreviousOption") then
            this.select_((this.selected - 1), frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "SelectNextOption") then
            this.select_((this.selected + 1), frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "SelectOption") then
            this.select_(JR.d2i(float (instruction.n(0))), frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "ConfirmSelectOption") then
            if not (this.destinations.isEmpty()) then
                this.start((box (this.destinations.get(this.selected)) :?> string), frame)
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "HasSelectedOptionChanged") then
            jret <- frame = this.changed
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "WasBranchVisited") then
            jret <- this.visited.contains(instruction.text(instruction.p(0)))
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "SetBooleanVariable") then
            ignore (this.flags.put(instruction.text(instruction.p(0)), Boolean.valueOf(instruction.p(1))))
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "CompareDialogueStateBooleanVariable") then
            jret <- ((box (this.flags.getOrDefault(instruction.text(instruction.p(0)), Boolean.valueOf(false))) :?> Boolean)).booleanValue() = Boolean.parseBoolean(instruction.p(1))
            jflow <- 1
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "SaveState") then
            instruction.variables.set(instruction.owner(instruction.p(0)), instruction.p(0), this.saveState())
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "LoadState") then
            let mutable path : string = instruction.p(0)
            let mutable owner : obj = instruction.owner(path)
            if instruction.variables.has(owner, path) then
                this.loadState(instruction.variables.get(owner, path).ToString())
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || jsw17 = "ClearState") then
            ignore (this.flags.clear())
            ignore (this.visited.clear())
            jflow <- 100017
            jfall17 <- true
        if jflow = 0 && (jfall17 || not (false || jsw17 = "KeyPressed" || jsw17 = "KeyReleased" || jsw17 = "LoadDialogueFromJsonFile" || jsw17 = "StartDialogueFromBranch" || jsw17 = "IsDialogueRunning" || jsw17 = "IsDialogueLineType" || jsw17 = "IsCommandCalled" || jsw17 = "GoToNextLine" || jsw17 = "HasClippedTextScrollingCompleted" || jsw17 = "CompleteClippedTextScrolling" || jsw17 = "ScrollClippedText" || jsw17 = "SelectPreviousOption" || jsw17 = "SelectNextOption" || jsw17 = "SelectOption" || jsw17 = "ConfirmSelectOption" || jsw17 = "HasSelectedOptionChanged" || jsw17 = "WasBranchVisited" || jsw17 = "SetBooleanVariable" || jsw17 = "CompareDialogueStateBooleanVariable" || jsw17 = "SaveState" || jsw17 = "LoadState" || jsw17 = "ClearState")) then
            jret <- false
            jflow <- 1
            jfall17 <- true
        if jflow = 100017 then jflow <- 0
        if jflow = 0 then
            jret <- true
            jflow <- 1
        jret


