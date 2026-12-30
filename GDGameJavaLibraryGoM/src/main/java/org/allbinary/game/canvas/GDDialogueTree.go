// Generated Code Do Not Modify

package allbinary

import (
    "errors"
    "fmt"
    "math"
    "math/rand"
    "os"
    "reflect"
    "runtime"
    "strconv"
    "strings"
    "time"
    "unicode"
)

var _ = errors.New
var _ = fmt.Sprint
var _ = math.Abs
var _ = rand.Float64
var _ = os.Exit
var _ = reflect.TypeOf
var _ = runtime.GC
var _ = strconv.Itoa
var _ = strings.Contains
var _ = time.Now
var _ = unicode.IsDigit

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
type GDDialogueTree struct {
    Branches *JavaTypedMap[string, string]
    Visited IHashSet
    Flags *JavaTypedMap[string, bool]
    Lines *ArrayList
    Choices *ArrayList
    Destinations *ArrayList
    Enabled *ArrayList
    Offsets *ArrayList
    Directives *ArrayList
    Commands *JavaTypedMap[string, string]
    NextDirective int
    Kind string
    Line string
    CommandField string
    Parameters string
    Cursor int
    Visible int
    Selected int
    Changed int64
    Called int64
    WaitUntil int64
}

var GDDialogueTree_RESOURCES *JavaTypedMap[string, string] 
var GDDialogueTree_HEX string = "0123456789abcdef"

func (this *GDDialogueTree) initFields() {
    this.Branches = NewJavaTypedMap[string, string]()
    this.Visited = NewHashSet()
    this.Flags = NewJavaTypedMap[string, bool]()
    this.Lines = NewArrayList()
    this.Choices = NewArrayList()
    this.Destinations = NewArrayList()
    this.Enabled = NewArrayList()
    this.Offsets = NewArrayList()
    this.Directives = NewArrayList()
    this.Commands = NewJavaTypedMap[string, string]()
    
    this.Kind = ""
    this.Line = ""
    this.CommandField = ""
    this.Parameters = ""
    
    
    
    this.Changed = int64(-1)
    this.Called = int64(-1)
    
}

func NewGDDialogueTree() *GDDialogueTree {
javaObject := new(GDDialogueTree)
 return JavaInit_NewGDDialogueTree(javaObject, javaObject) }
func JavaInit_NewGDDialogueTree(this *GDDialogueTree, javaSelf any) *GDDialogueTree {
GDDialogueTree_EnsureInitialized()

    
    this.initFields()
    return this
}


// throws IOException
func GDDialogueTree_Register(name string, chunks []string) {
GDDialogueTree_EnsureInitialized()

        var count int = 0; _ = count
        for chunk := range Java_DesktopRange[string](chunks) { _ = chunk;
            if (len(chunk) & 1) != 0 {
                panic(errors.New(JavaDesktopString("Incomplete dialogue data")))
            }
            count += len(chunk) / 2
        }
        var bytes []int8 = make([]int8, count); _ = bytes
        var index int = 0; _ = index
        for chunk := range Java_DesktopRange[string](chunks) { _ = chunk;
            for i := int(0); i < len(chunk); i += 2 {
                var high int = strings.Index(GDDialogueTree_HEX, string(rune(chunk[i]))); _ = high
                var low int = strings.Index(GDDialogueTree_HEX, string(rune(chunk[i + 1]))); _ = low
                if high < 0 || low < 0 {
                    panic(errors.New(JavaDesktopString("Invalid dialogue data")))
                }
                bytes[Java_PostIncrement(&index)] = int8(((high << 4) | low))
            }
        }
        (*GDDialogueTree_RESOURCES_Access()).Put(name, NewString(bytes, "UTF-8"))
}


// throws Exception
func (this *GDDialogueTree) Load(file string) {
        if (len(file) == 0) || strings.Contains(file, "..") || strings.Contains(file, ":") || strings.Contains(file, "/") || strings.Contains(file, "\\") {
            panic(errors.New(JavaDesktopString("Expected a local dialogue resource")))
        }
        if !(*GDDialogueTree_RESOURCES_Access()).ContainsKey(file) {
            panic(errors.New(JavaDesktopString("Missing dialogue file " + file)))
        }
        this.Read((*GDDialogueTree_RESOURCES_Access()).Get(file))
}


// throws Exception
func (this *GDDialogueTree) Read(data string) {
        var tree *JSONArray = NewJSONArray(data); _ = tree
        this.Branches.Clear()
        this.Kind = ""
        for i := int(0); i < tree.Length(); i++ {
            var node *JSONObject = tree.GetJSONObject(i); _ = node
            this.Branches.Put(strings.TrimSpace(node.GetString("title")), node.GetString("body"))
        }
}


func (this *GDDialogueTree) Condition(text string) bool {
        var and int = strings.Index(text, string(" and ")); _ = and
        if and >= 0 {
            return this.Condition(text[0:and]) && this.Condition(text[and + 5:])
        }
        var eq int = strings.Index(text, string("==")); _ = eq
        var key string = strings.TrimSpace(strings.ReplaceAll((func() string { if eq < 0 { return text }; return text[0:eq] }()), "$", "")); _ = key
        var expected bool = eq < 0 || strings.EqualFold("true", strings.TrimSpace(text[eq + 2:])); _ = expected
        return this.Flags.GetOrDefault(key, false) == expected
}


func (this *GDDialogueTree) Active() bool {
        return this.Enabled.IsEmpty() || Java_CollectionValue[bool](this.Enabled.Get(this.Enabled.Size() - 1))
}


func (this *GDDialogueTree) Start(title string, frame int64) {
        this.Kind = ""
        if !this.Branches.ContainsKey(title) {
            return
        }
        this.Visited.Add(title)
        this.Lines.Clear()
        this.Enabled.Clear()
        this.Choices.Clear()
        this.Destinations.Clear()
        this.Cursor = 0
        this.WaitUntil = 0
        this.Line = ""
        this.Visible = 0
        var body string = Java_CollectionValue[string](this.Branches.Get(title)); _ = body
        for at := int(0); at < len(body);  {
            var end int = Java_StringIndexOf(body, string('\n'), at); _ = end
            var line string = strings.TrimSpace(body[at:func() int { if end < 0 { return len(body) }; return end }()]); _ = line
            if !(len(line) == 0) {
                this.Lines.Add(line)
            }
            at = func() int { if end < 0 { return len(body) }; return end + 1 }()
        }
        this.Next(frame)
}


func (this *GDDialogueTree) Command(token string, frame int64) {
        var space int = strings.Index(token, string(' ')); _ = space
        var name string = func() string { if space < 0 { return token }; return token[0:space] }(); _ = name
        var arguments string = func() string { if space < 0 { return "" }; return strings.TrimSpace(token[space + 1:]) }(); _ = arguments
        if ("if" == name) {
            this.Enabled.Add(this.Active() && this.Condition(arguments))
        } else if ("else" == name) && !this.Enabled.IsEmpty() {
            var prior bool = Java_CollectionValue[bool](this.Enabled.Remove(this.Enabled.Size() - 1)); _ = prior
            this.Enabled.Add(this.Active() && !prior)
        } else if ("endif" == name) && !this.Enabled.IsEmpty() {
            this.Enabled.Remove(this.Enabled.Size() - 1)
        } else if this.Active() {
            var separator int = strings.Index(arguments, string(" to ")); _ = separator
            if ("set" == name) && separator > 0 {
                this.Flags.Put(strings.TrimSpace(strings.ReplaceAll(arguments[0:separator], "$", "")), strings.EqualFold(strings.TrimSpace(arguments[separator + 4:]), "true"))
            } else if ("wait" == name) {
                this.WaitUntil = time.Now().UnixMilli() + int64(Java_ParseInt(arguments))
            } else {
                if this.Called != frame {
                    this.Commands.Clear()
                }
                this.Commands.Put(name, arguments)
                this.CommandField = name
                this.Parameters = arguments
                this.Called = frame
            }
        }
}


func (this *GDDialogueTree) Next(frame int64) {
        this.Kind = ""
        this.Choices.Clear()
        this.Destinations.Clear()
        for this.Cursor < this.Lines.Size() {
            var value string = func() string { value := any(this.Lines.Get(Java_PostIncrement(&this.Cursor))); if value == nil { var zero string; return zero }; return value.(string) }(); _ = value
            for strings.HasPrefix(value, "<<") && strings.Contains(value, ">>") {
                var end int = strings.Index(value, string(">>")); _ = end
                this.Command(strings.TrimSpace(value[2:end]), frame)
                value = strings.TrimSpace(value[end + 2:])
            }
            if !this.Active() || (len(value) == 0) {
                continue
            }
            var option int = strings.Index(value, string("[[")); _ = option
            if option > 0 {
                Java_ListAddAt(this.Lines, this.Cursor, value[option:])
                value = strings.TrimSpace(value[0:option])
            }
            if strings.HasPrefix(value, "[[") && strings.Contains(value, "]]") {
                for strings.HasPrefix(value, "[[") && strings.Contains(value, "]]") {
                    var close_ int = strings.Index(value, string("]]")); _ = close_
                    var item string = strings.TrimSpace(value[2:close_]); _ = item
                    var bar int = strings.Index(item, string('|')); _ = bar
                    this.Choices.Add(func() string { if bar < 0 { return item }; return strings.TrimSpace(item[0:bar]) }())
                    this.Destinations.Add(strings.TrimSpace(item[bar + 1:]))
                    value = strings.TrimSpace(value[close_ + 2:])
                }
                if this.Cursor < this.Lines.Size() && strings.HasPrefix(Java_CollectionValue[string](this.Lines.Get(this.Cursor)), "[[") {
                    continue
                }
                this.Kind = "options"
                this.Selected = 0
                this.Changed = frame
                return
            }
            this.Kind = "text"
            this.Offsets.Clear()
            this.Directives.Clear()
            this.NextDirective = 0
            var content *strings.Builder = &strings.Builder{}; _ = content
            var start int = 0; _ = start
            for start < len(value) {
                var open int = Java_StringIndexOf(value, string("<<"), start); _ = open
                var close_ int = func() int { if open < 0 { return -1 }; return Java_StringIndexOf(value, string(">>"), open + 2) }(); _ = close_
                if close_ < 0 {
                    Java_StringBuilderAppend(content, value[start:])
                    break
                }
                Java_StringBuilderAppend(content, value[start:open])
                this.Offsets.Add(Java_StringBuilderLength(content))
                this.Directives.Add(strings.TrimSpace(value[open + 2:close_]))
                start = close_ + 2
            }
            this.Line = content.String()
            this.Visible = 0
            return
        }
}


func (this *GDDialogueTree) OptionCount() int {
        return this.Choices.Size()
}


func (this *GDDialogueTree) Option(index int) string {
        return func() string { if index >= 0 && index < this.Choices.Size() { return Java_CollectionValue[string](this.Choices.Get(index)) }; return "" }()
}


func (this *GDDialogueTree) Expression(function string, argument string) string {
        switch function {
            case "LineText":
                return this.Line
            case "ClippedLineText":
                return this.Line[0:this.Visible]
            case "CommandParameter":
                if ("-1" == argument) {
                    return this.CommandField
                }
                var parts []string = strings.Split(this.Parameters, " "); _ = parts
                var index int = Java_ParseInt(argument); _ = index
                return func() string { if index >= 0 && index < len(parts) { return parts[index] }; return "" }()
            case "VerticalOptionsList":
                var text *strings.Builder = &strings.Builder{}; _ = text
                for i := int(0); i < this.Choices.Size(); i++ {
                    if i > 0 {
                        Java_StringBuilderAppend(text, '\n')
                    }
                    Java_StringBuilderAppend(Java_StringBuilderAppend(text, func() string { if i == this.Selected { return argument }; return " " }()), Java_CollectionValue[string](this.Choices.Get(i)))
                }
                return text.String()
            default:
                return ""
        }
    panic("unreachable")
}


func (this *GDDialogueTree) Select(index int, frame int64) {
        var count int = this.Choices.Size(); _ = count
        if count == 0 {
            return
        }
        var next int = ((index % count) + count) % count; _ = next
        if this.Selected != next {
            this.Selected = next
            this.Changed = frame
        }
}


func (this *GDDialogueTree) RunDirectives(frame int64) {
        for this.NextDirective < this.Offsets.Size() && Java_CollectionValue[int](this.Offsets.Get(this.NextDirective)) <= this.Visible {
            this.Command(Java_CollectionValue[string](this.Directives.Get(Java_PostIncrement(&this.NextDirective))), frame)
        }
}


// throws Exception
func (this *GDDialogueTree) SaveState() string {
        var data *JSONObject = NewJSONObject(); _ = data
        var variables *JSONObject = NewJSONObject(); _ = variables
        var seen *JSONObject = NewJSONObject(); _ = seen
        for name := range Java_DesktopRange[string](this.Flags.KeySet()) { _ = name;
            variables.Put(name, this.Flags.Get(name))
        }
        for name := range Java_DesktopRange[string](this.Visited) { _ = name;
            seen.Put(name, true)
        }
        data.Put("variables", variables)
        data.Put("visited", seen)
        return JavaDesktopString(data)
}


// throws Exception
func (this *GDDialogueTree) LoadState(value string) {
        if (len(value) == 0) {
            return
        }
        var data *JSONObject = NewJSONObject(value); _ = data
        var variables *JSONObject = data.GetJSONObject("variables"); _ = variables
        var seen *JSONObject = data.GetJSONObject("visited"); _ = seen
        this.Flags.Clear()
        this.Visited.Clear()
        for key := range Java_DesktopRange[any](Java_JSONObjectKeys(variables)) { _ = key;
            this.Flags.Put(JavaDesktopString(key), strings.EqualFold(JavaDesktopString(variables.Get(JavaDesktopString(key))), "true"))
        }
        for key := range Java_DesktopRange[any](Java_JSONObjectKeys(seen)) { _ = key;
            if strings.EqualFold(JavaDesktopString(seen.Get(JavaDesktopString(key))), "true") {
                this.Visited.Add(JavaDesktopString(key))
            }
        }
}


// throws Exception
func (this *GDDialogueTree) Execute(instruction *GDInstruction, type_ string, frame int64) bool {
        switch type_ {
            case "KeyPressed":
                return instruction.State.Held(instruction.P(1))
            case "KeyReleased":
                return instruction.State.JustReleased(instruction.P(1))
            case "LoadDialogueFromJsonFile":
                this.Load(instruction.P(1))
                break
            case "StartDialogueFromBranch":
                this.Start(instruction.Text(instruction.P(0)), frame)
                break
            case "IsDialogueRunning":
                return !(len(this.Kind) == 0)
            case "IsDialogueLineType":
                return (this.Kind == instruction.Text(instruction.P(0)))
            case "IsCommandCalled":
                var requested string = instruction.Text(instruction.P(0)); _ = requested
                if this.Called != frame || !this.Commands.ContainsKey(requested) {
                    return false
                }
                this.CommandField = requested
                this.Parameters = this.Commands.Get(requested)
                return true
            case "GoToNextLine":
                this.Next(frame)
                break
            case "HasClippedTextScrollingCompleted":
                return this.Visible >= len(this.Line)
            case "CompleteClippedTextScrolling":
                this.Visible = len(this.Line)
                this.RunDirectives(frame)
                break
            case "ScrollClippedText":
                if this.Visible < len(this.Line) && time.Now().UnixMilli() >= this.WaitUntil {
                    var first rune = rune(this.Line[Java_PostIncrement(&this.Visible)]); _ = first
                    if int(first) >= 0xd800 && int(first) <= 0xdbff && this.Visible < len(this.Line) {
                        this.Visible++
                    }
                    this.RunDirectives(frame)
                }
                break
            case "SelectPreviousOption":
                this.Select(this.Selected - 1, frame)
                break
            case "SelectNextOption":
                this.Select(this.Selected + 1, frame)
                break
            case "SelectOption":
                this.Select(int(instruction.N(0)), frame)
                break
            case "ConfirmSelectOption":
                if !this.Destinations.IsEmpty() {
                    this.Start(Java_CollectionValue[string](this.Destinations.Get(this.Selected)), frame)
                }
                break
            case "HasSelectedOptionChanged":
                return frame == this.Changed
            case "WasBranchVisited":
                return this.Visited.Contains(instruction.Text(instruction.P(0)))
            case "SetBooleanVariable":
                this.Flags.Put(instruction.Text(instruction.P(0)), strings.EqualFold(instruction.P(1), "true"))
                break
            case "CompareDialogueStateBooleanVariable":
                return this.Flags.GetOrDefault(instruction.Text(instruction.P(0)), false) == strings.EqualFold(instruction.P(1), "true")
            case "SaveState":
                instruction.Variables.Set(instruction.Owner(instruction.P(0)), instruction.P(0), this.SaveState())
                break
            case "LoadState":
                var path string = instruction.P(0); _ = path
                var owner any = instruction.Owner(path); _ = owner
                if instruction.Variables.Has(owner, path) {
                    this.LoadState(JavaDesktopString(instruction.Variables.Get(owner, path)))
                }
                break
            case "ClearState":
                this.Flags.Clear()
                this.Visited.Clear()
                break
            default:
                return false
        }
        return true
}


var GDDialogueTree_classInit JavaClassInit
func GDDialogueTree_EnsureInitialized() {
GDDialogueTree_classInit.Ensure(func() {
GDDialogueTree_RESOURCES = NewJavaTypedMap[string, string]()
})
}
func GDDialogueTree_RESOURCES_Access() **JavaTypedMap[string, string] { GDDialogueTree_EnsureInitialized(); return &GDDialogueTree_RESOURCES }
