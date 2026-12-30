/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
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

type FileSystem struct {
}

// The Java class FileSystem has subclasses so its variables are this interface
type IFileSystem interface {
    FileSystem_() *FileSystem
}

func (this *FileSystem) FileSystem_() *FileSystem {
    return this
}


func NewFileSystem() *FileSystem {
javaObject := new(FileSystem)
 return JavaInit_NewFileSystem(javaObject, javaObject) }
func JavaInit_NewFileSystem(this *FileSystem, javaSelf any) *FileSystem {
    
    return this
}


func FileSystem_PathExists(path string) bool {
        return AbFileSystem_GetInstance().IsDirectoryOrFile(path)
}


func FileSystem_LoadStringFromFileSync(path string) string {
        var logUtil *LogUtil = LogUtil_GetInstance(); _ = logUtil
        var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
        logUtil.PutF(path, commonStrings, commonStrings.PROCESS)
        return AbFileSystem_GetInstance().ReadAsString(path)
}


func FileSystem_DirectoryName(currentDirPath string) string {
        var name string = AbPathData_GetInstance().RemoveNameFromPath(currentDirPath); _ = name
        return name
}


func FileSystem_ReadDirectory(currentDirPath string, fileList []string) []string {
        var PAGE_SIZE int = 15; _ = PAGE_SIZE
        var logUtil *LogUtil = LogUtil_GetInstance(); _ = logUtil
        var commonStrings *CommonStrings = CommonStrings_GetInstance(); _ = commonStrings
        var stringUtil *StringUtil = StringUtil_GetInstance(); _ = stringUtil
        var path string = FileSystem_FixPath(currentDirPath); _ = path
        var realFilePathAsStringArray []string = AbFileSystem_GetInstance().GetFilesAsStringArrayForPath(path); _ = realFilePathAsStringArray
        if realFilePathAsStringArray == nil {
            return make([]string, PAGE_SIZE)
        }
        var totalPages int = (len(realFilePathAsStringArray) / PAGE_SIZE) + 1; _ = totalPages
        fileList = make([]string, totalPages * PAGE_SIZE)
        var size int = len(realFilePathAsStringArray); _ = size
        logUtil.PutF(JavaDesktopString(NewStringMaker().Append("FileSystem::ReadDirectory - total files: ").Appendint(size)), currentDirPath, commonStrings.PROCESS)
        var remainingPageSize int = len(fileList) - len(realFilePathAsStringArray); _ = remainingPageSize
        for index := int(size); index < remainingPageSize; index++ {
            fileList[index] = stringUtil.EMPTY_STRING
        }
        for index := int(0); index < size; index++ {
            fileList[index] = realFilePathAsStringArray[index]
        }
        return fileList
}


func FileSystem_FixPath(path string) string {
        if strings.HasSuffix(path, CommonSeps_GetInstance().COLON) {
            return path + string(rune(FilePathData_GetInstance().SEPARATORCHAR))
        }
        return path
}


func FileSystem_DesktopPath() string {
        return GDScreenshot_GetInstance().DesktopPath()
}


func FileSystem_UserHomePath() string {
        return SystemProperties_GetInstance().GetUserHomePath()
}


func FileSystem_PathDelimiter() rune {
        var SEPARATOR rune = FilePathData_GetInstance().SEPARATORCHAR; _ = SEPARATOR
        return SEPARATOR
}


func FileSystem_ExtensionName(fullPath string) string {
        var pathData *AbPathData = AbPathData_GetInstance(); _ = pathData
        var name string = pathData.GetNameFromPath(fullPath); _ = name
        if strings.HasPrefix(name, pathData.EXTENSION_SEP) {
            return StringUtil_GetInstance().EMPTY_STRING
        } else {
            return pathData.GetExtensionWithDot(name)
        }
    panic("unreachable")
}


func FileSystem_Main(args []string) {
}

