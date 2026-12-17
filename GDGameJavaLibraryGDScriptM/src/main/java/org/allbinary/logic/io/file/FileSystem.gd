# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileSystem
extends JObject

const jinterfaces_FileSystem = " "
const jclassname_FileSystem = "org.allbinary.logic.io.file.FileSystem"

func jfields_FileSystem():
    return self

func jinit_FileSystem_0():
    super.jinit_JObject_0()
    self.jfields_FileSystem()
    return self

static func PathExists_1(path):
    return AbFileSystem.getInstance_0().isDirectoryOrFile_1(path)

static func LoadStringFromFileSync_1(path):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    logUtil.putF_3(path, commonStrings, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AbFileSystem.getInstance_0().readAsString_1(path)

static func DirectoryName_1(currentDirPath):
    var name = AbPathData.getInstance_0().removeNameFromPath_1(currentDirPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return name

static func ReadDirectory_2(currentDirPath, fileList):
    var PAGE_SIZE = 15
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var path = FileSystem.FixPath_1(currentDirPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var realFilePathAsStringArray = AbFileSystem.getInstance_0().getFilesAsStringArrayForPath_1(path)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (realFilePathAsStringArray == null):
        return J.jnewarray(PAGE_SIZE, null)
    var totalPages = (((int((J.jdiv(J.jlen(realFilePathAsStringArray), PAGE_SIZE)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    fileList = J.jnewarray((((int(totalPages * PAGE_SIZE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    var size = J.jlen(realFilePathAsStringArray)
    logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("FileSystem::ReadDirectory - total files: ").appendint_1(size)), currentDirPath, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var remainingPageSize = (((int(J.jlen(fileList) - J.jlen(realFilePathAsStringArray)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = size
        while (index < remainingPageSize):
            fileList[index] = stringUtil.EMPTY_STRING
            index = J.jint(index + 1)
    if true:
        var index = 0
        while (index < size):
            fileList[index] = realFilePathAsStringArray[index]
            index = J.jint(index + 1)
    return fileList

static func FixPath_1(path):
    if J.s_endsWith_1(path, CommonSeps.getInstance_0().COLON):
        return (J.jstrs(path) + J.jcharstr(FilePathData.getInstance_0().SEPARATORCHAR))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return path

static func UserHomePath_0():
    return SystemProperties.getInstance_0().getUserHomePath_0()

static func PathDelimiter_0():
    var SEPARATOR = FilePathData.getInstance_0().SEPARATORCHAR
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return SEPARATOR

static func ExtensionName_1(fullPath):
    var pathData = AbPathData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var name = pathData.getNameFromPath_1(fullPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, pathData.EXTENSION_SEP):
        return StringUtil.getInstance_0().EMPTY_STRING
    else:
        return pathData.getExtensionWithDot_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func main_1(args):
    pass

