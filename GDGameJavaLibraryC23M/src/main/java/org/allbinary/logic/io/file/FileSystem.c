// Generated Code Do Not Modify
#include "org/allbinary/logic/io/file/FileSystem.h"
#include "org/allbinary/game/layout/GDScreenshot.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/io/path/AbPathData.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/logic/system/os/SystemProperties.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/string/CommonStrings.h"
#if __has_include("org/allbinary/logic/io/file/AbFileSystem.h")
#include "org/allbinary/logic/io/file/AbFileSystem.h"
#endif
#if __has_include("org/allbinary/logic/io/file/FilePathData.h")
#include "org/allbinary/logic/io/file/FilePathData.h"
#endif
#if __has_include("org/allbinary/logic/io/path/AbPathData.h")
#include "org/allbinary/logic/io/path/AbPathData.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/game/layout/GDScreenshot.h")
#include "org/allbinary/game/layout/GDScreenshot.h"
#endif
#if __has_include("org/allbinary/logic/system/os/SystemProperties.h")
#include "org/allbinary/logic/system/os/SystemProperties.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


JAVA_REFS_OF(FileSystem, nullptr, -1);






static const char* FileSystem_FixPath(const char* path);






static void FileSystem_staticInitBody(void) {
}

void FileSystem_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.logic.io.file.FileSystem", FileSystem_staticInitBody);
}

void FileSystem_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("FileSystem", nullptr);
    java_register_class_name("FileSystem", "org.allbinary.logic.io.file.FileSystem");
    java_register_method("FileSystem", "<new>", (void*) FileSystem_new);
    registered = true;
}

void FileSystem_init(FileSystem* this) {
    FileSystem_register();
    FileSystem_staticInit();
}

FileSystem* FileSystem_new(void) {
    FileSystem* this = JAVA_NEW(FileSystem);
    FileSystem_init(this);
    return this;
}


bool FileSystem_PathExists(const char* path) {
    FileSystem_staticInit();
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(AbFileSystem_getInstance())); ((typeof(&AbFileSystem_isDirectoryOrFile)) java_virtual_method(c23_receiver, "isDirectoryOrFile", "isDirectoryOrFile(String|)", (void*) &AbFileSystem_isDirectoryOrFile))(c23_receiver, path); })));
}


const char* FileSystem_LoadStringFromFileSync(const char* path) {
    FileSystem_staticInit();
        J_VAR(LogUtil*, logUtil, J_X(LogUtil_getInstance()));
        J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
        J_S(({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, path, commonStrings, J_F(commonStrings->PROCESS)); }));
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(AbFileSystem_getInstance())); ((typeof(&AbFileSystem_readAsString2)) java_virtual_method(c23_receiver, "readAsString@2", "readAsString(String|)", (void*) &AbFileSystem_readAsString2))(c23_receiver, path); })));
}


const char* FileSystem_DirectoryName(const char* currentDirPath) {
    FileSystem_staticInit();
        J_VAR(const char*, name, J_X(({ void* c23_receiver = (void*) (J_X(AbPathData_getInstance())); ((typeof(&AbPathData_removeNameFromPath)) java_virtual_method(c23_receiver, "removeNameFromPath", "removeNameFromPath(String|)", (void*) &AbPathData_removeNameFromPath))(c23_receiver, currentDirPath); })));
        return J_X(name);
}


const char** FileSystem_ReadDirectory(const char* currentDirPath, const char** fileList) {
    FileSystem_staticInit();
    J_PARAM(fileList);
        int32_t PAGE_SIZE = 15;
        J_VAR(LogUtil*, logUtil, J_X(LogUtil_getInstance()));
        J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
        J_VAR(StringUtil*, stringUtil, J_X(StringUtil_getInstance()));
        J_VAR(const char*, path, J_X(FileSystem_FixPath(currentDirPath)));
        J_VAR(const char**, realFilePathAsStringArray, J_X(({ void* c23_receiver = (void*) (J_X(AbFileSystem_getInstance())); ((typeof(&AbFileSystem_getFilesAsStringArrayForPath)) java_virtual_method(c23_receiver, "getFilesAsStringArrayForPath", "getFilesAsStringArrayForPath(String|)", (void*) &AbFileSystem_getFilesAsStringArrayForPath))(c23_receiver, path); })));
        if (realFilePathAsStringArray == nullptr) {
            return J_X(J_X(JAVA_ARRAY_NEW(const char*, PAGE_SIZE)));
        }
        int32_t totalPages = J_X(J_X((J_X(java_int32_divide(J_X(java_array_length(realFilePathAsStringArray)), PAGE_SIZE))) + 1));
        J_S(J_SETV(fileList, J_X(JAVA_ARRAY_NEW(const char*, totalPages * PAGE_SIZE))));
        int32_t size = J_X(J_X(java_array_length(realFilePathAsStringArray)));
        J_S(({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(StringMaker_new())); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, "FileSystem::ReadDirectory - total files: "); }))); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, size); })))), currentDirPath, J_F(commonStrings->PROCESS)); }));
        int32_t remainingPageSize = J_X(J_X(J_X(java_array_length(fileList)) - J_X(java_array_length(realFilePathAsStringArray))));
        for (int32_t index = size; index < remainingPageSize; index++) {
            J_S(J_SET((*JAVA_AT(fileList, index)), J_F(stringUtil->EMPTY_STRING)));
        }
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SET((*JAVA_AT(fileList, index)), J_F((*JAVA_AT(realFilePathAsStringArray, index)))));
        }
        return J_X(fileList);
}


static const char* FileSystem_FixPath(const char* path) {
    FileSystem_staticInit();
        if (J_X(java_string_endsWith(path, J_L(J_X(CommonSeps_getInstance())->COLON)))) {
            return J_X(J_X(java_concat(path, java_string_of_char(J_L(J_X(FilePathData_getInstance())->SEPARATORCHAR)))));
        }
        return J_X(path);
}


const char* FileSystem_DesktopPath(void) {
    FileSystem_staticInit();
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDScreenshot_getInstance())); ((typeof(&GDScreenshot_desktopPath)) java_virtual_method(c23_receiver, "desktopPath", "desktopPath()", (void*) &GDScreenshot_desktopPath))(c23_receiver); })));
}


const char* FileSystem_UserHomePath(void) {
    FileSystem_staticInit();
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(SystemProperties_getInstance())); ((typeof(&SystemProperties_getUserHomePath)) java_virtual_method(c23_receiver, "getUserHomePath", "getUserHomePath()", (void*) &SystemProperties_getUserHomePath))(c23_receiver); })));
}


uint16_t FileSystem_PathDelimiter(void) {
    FileSystem_staticInit();
        uint16_t SEPARATOR = J_X(J_L(J_X(FilePathData_getInstance())->SEPARATORCHAR));
        return SEPARATOR;
}


const char* FileSystem_ExtensionName(const char* fullPath) {
    FileSystem_staticInit();
        J_VAR(AbPathData*, pathData, J_X(AbPathData_getInstance()));
        J_VAR(const char*, name, J_X(({ void* c23_receiver = (void*) (pathData); ((typeof(&AbPathData_getNameFromPath)) java_virtual_method(c23_receiver, "getNameFromPath", "getNameFromPath(String|)", (void*) &AbPathData_getNameFromPath))(c23_receiver, fullPath); })));
        if (J_X(java_string_startsWith(name, J_F(pathData->EXTENSION_SEP)))) {
            return J_X(J_L(J_X(StringUtil_getInstance())->EMPTY_STRING));
        } else {
            return J_X(J_X(({ void* c23_receiver = (void*) (pathData); ((typeof(&AbPathData_getExtensionWithDot)) java_virtual_method(c23_receiver, "getExtensionWithDot", "getExtensionWithDot(String|)", (void*) &AbPathData_getExtensionWithDot))(c23_receiver, name); })));
        }
}


void FileSystem_main(const char** args) {
    FileSystem_staticInit();
}

