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
    var jcN87486 = AbFileSystem.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return false
    return jcN87486.isDirectoryOrFile_1(path)

static func LoadStringFromFileSync_1(path):
    var logUtil = LogUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var commonStrings = CommonStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    logUtil.putF_3(path, commonStrings, commonStrings.PROCESS)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN87737 = AbFileSystem.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN87737.readAsString_1(path)

static func DirectoryName_1(currentDirPath):
    var jcN87852 = AbPathData.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var name = jcN87852.removeNameFromPath_1(currentDirPath)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return name

static func ReadDirectory_2(currentDirPath, fileList):
    var PAGE_SIZE = 15
    var logUtil = LogUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var commonStrings = CommonStrings.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var path = FileSystem.FixPath_1(currentDirPath)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN88251 = AbFileSystem.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var realFilePathAsStringArray = jcN88251.getFilesAsStringArrayForPath_1(path)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (realFilePathAsStringArray == null):
        return J.jnewarray(PAGE_SIZE, null)
    var totalPages = (((int((J.jdiv(J.jlen(realFilePathAsStringArray), PAGE_SIZE)) + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    fileList = J.jnewarray((((int(totalPages * PAGE_SIZE) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    var size = J.jlen(realFilePathAsStringArray)
    var jcN88578 = StringMaker.new().jinit_StringMaker_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN88564 = jcN88578.append_1("FileSystem::ReadDirectory - total files: ").appendint_1(size)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var jcN88557 = J.d_toString_0(jcN88564)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    logUtil.putF_3(jcN88557, currentDirPath, commonStrings.PROCESS)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var remainingPageSize = (((int(J.jlen(fileList) - J.jlen(realFilePathAsStringArray)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = size
        while ((index < remainingPageSize)):
            fileList[index] = stringUtil.EMPTY_STRING
            index = J.jint(index + 1)
    if true:
        var index = 0
        while ((index < size)):
            fileList[index] = realFilePathAsStringArray[index]
            index = J.jint(index + 1)
    return fileList

static func FixPath_1(path):
    var jcN89082 = CommonSeps.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if (J.s_endsWith_1(path, jcN89082.COLON)) and not (jexc_pending[0] and JThrowable.pending != null):
        return (J.jstrs(path) + J.jcharstr(FilePathData.getInstance_0().SEPARATORCHAR))
    elif jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return path

static func DesktopPath_0():
    var jcN89226 = GDScreenshot.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN89226.desktopPath_0()

static func UserHomePath_0():
    var jcN89288 = SystemProperties.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    return jcN89288.getUserHomePath_0()

static func PathDelimiter_0():
    var SEPARATOR = FilePathData.getInstance_0().SEPARATORCHAR
    if jexc_pending[0] and JThrowable.pending != null: return 0
    return SEPARATOR

static func ExtensionName_1(fullPath):
    var pathData = AbPathData.getInstance_0()
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    var name = pathData.getNameFromPath_1(fullPath)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()
    if J.s_startsWith_1(name, pathData.EXTENSION_SEP):
        return StringUtil.getInstance_0().EMPTY_STRING
    else:
        return pathData.getExtensionWithDot_1(name)
    if jexc_pending[0] and JThrowable.pending != null: return J.jnil()

static func main_1(args):
    pass

