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

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
type GDNativeDirectories struct {
    GDDirectories
    Desktop *File
    Documents *File
}


func (this *GDNativeDirectories) initFields() {
    
    
}


func GDNativeDirectories_InstallConfigured() {
        var root string = System_GetProperty("allbinary.gd.directoryRoot", ""); _ = root
        if (len(root) == 0) {
            return
        }
        if tryControl1 := func() (tryControl1 int) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    invalidRoot := Java_ToError(recovered)
                    _ = invalidRoot
            GDDirectories_Install(NewGDDirectories())
                }
            }()
            GDDirectories_Install(NewGDNativeDirectories(NewFile(root)))
            return
        }(); tryControl1 == 1 {
            return
        }
}


func NewGDNativeDirectories(root *File) *GDNativeDirectories {
javaObject := new(GDNativeDirectories)
 return JavaInit_NewGDNativeDirectories(javaObject, javaObject, root) }
func JavaInit_NewGDNativeDirectories(this *GDNativeDirectories, javaSelf any, root *File) *GDNativeDirectories {
    
    JavaInit_NewGDDirectories(&this.GDDirectories, javaSelf)
    this.initFields()
        var approved *File = GDNativeDirectories_Existing(root); _ = approved
        this.Desktop = GDNativeDirectories_Existing(NewFile(approved, "Desktop"))
        this.Documents = GDNativeDirectories_Existing(NewFile(approved, "Documents"))
    return this
}


// throws IOException
func GDNativeDirectories_Existing(directory *File) *File {
        if !directory.IsAbsolute() || directory.GetParentFile() == nil || !AbFileSystem_GetInstance().IsDirectory(directory.GetPath()) || !Java_Equals(directory, directory.GetCanonicalFile()) {
            panic(errors.New(JavaDesktopString("Expected an existing, canonical directory")))
        }
        return directory
}


func (this *GDNativeDirectories) DesktopPath() string {
        return this.Desktop.GetPath()
}


func (this *GDNativeDirectories) DocumentsPath() string {
        return this.Documents.GetPath()
}


func GDNativeDirectories_ValidLeaf(name string) bool {
        if (len(name) == 0) || len(name) > 255 || !(name == strings.TrimSpace(name)) || strings.HasSuffix(name, ".") {
            return false
        }
        for index := int(0); index < len(name); index++ {
            var c rune = rune(name[index]); _ = c
            if !Character_IsLetterOrDigit(c) && c != ' ' && c != '_' && c != '-' && c != '.' {
                return false
            }
        }
        var dot int = strings.Index(name, string('.')); _ = dot
        var base string = strings.TrimSpace((func() string { if dot < 0 { return name }; return name[0:dot] }())); _ = base
        if (len(base) == 0) || strings.EqualFold(base, "con") || strings.EqualFold(base, "prn") || strings.EqualFold(base, "aux") || strings.EqualFold(base, "nul") {
            return false
        }
        return len(base) != 4 || !unicode.IsDigit(rune(base[3])) || (!String_RegionMatches(base, true, 0, "com", 0, 3) && !String_RegionMatches(base, true, 0, "lpt", 0, 3))
}


func (this *GDNativeDirectories) MakeDirectory(path string) bool {
        if tryControl1, tryResult1 := func() (tryControl1 int, tryResult1 bool) {
            defer func() {
                if recovered := recover(); recovered != nil {
                    invalidDirectory := Java_ToError(recovered)
                    _ = invalidDirectory
            tryControl1, tryResult1 = 1, false; return
                }
            }()
            var parent *File; _ = parent
            if strings.HasPrefix(path, this.DesktopPath() + string(rune(FileSystem_PathDelimiter()))) {
                parent = this.Desktop
            } else if strings.HasPrefix(path, this.DocumentsPath() + string(rune(FileSystem_PathDelimiter()))) {
                parent = this.Documents
            } else {
                tryControl1, tryResult1 = 1, false; return
            }
            var leaf string = path[len(parent.GetPath()) + 1:]; _ = leaf
            if !GDNativeDirectories_ValidLeaf(leaf) {
                tryControl1, tryResult1 = 1, false; return
            }
            var child *File = NewFile(GDNativeDirectories_Existing(parent), leaf); _ = child
            if !Java_Equals(child, child.GetCanonicalFile()) || AbFileSystem_GetInstance().IsDirectoryOrFile(child.GetPath()) {
                tryControl1, tryResult1 = 1, false; return
            }
            tryControl1, tryResult1 = 1, child.Mkdir(); return
            return
        }(); tryControl1 == 1 {
            return tryResult1
        }
        panic("unreachable")
    panic("unreachable")
}

