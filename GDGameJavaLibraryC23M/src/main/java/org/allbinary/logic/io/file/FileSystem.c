// Generated Code Do Not Modify
#include "org/allbinary/logic/io/file/FileSystem.h"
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
#if __has_include("org/allbinary/logic/system/os/SystemProperties.h")
#include "org/allbinary/logic/system/os/SystemProperties.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif







static const char* FileSystem_FixPath(const char* path);





void FileSystem_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void FileSystem_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("FileSystem", nullptr);
    java_register_method("FileSystem", "<new>", (void*) FileSystem_new);
}

void FileSystem_init(FileSystem* this) {
    FileSystem_register();
    FileSystem_staticInit();
}

FileSystem* FileSystem_new(void) {
    FileSystem* this = java_object_alloc(sizeof(FileSystem), "FileSystem");
    FileSystem_init(this);
    return this;
}


bool FileSystem_PathExists(const char* path) {
    FileSystem_staticInit();
        return ({ void* c23_receiver = (void*) (AbFileSystem_getInstance()); ((typeof(&AbFileSystem_isDirectoryOrFile)) java_virtual_method(c23_receiver, "isDirectoryOrFile", "isDirectoryOrFile(String|)", (void*) &AbFileSystem_isDirectoryOrFile))(c23_receiver, path); });
}


const char* FileSystem_LoadStringFromFileSync(const char* path) {
    FileSystem_staticInit();
        LogUtil* logUtil = LogUtil_getInstance();
        CommonStrings* commonStrings = CommonStrings_getInstance();
        ({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, path, commonStrings, commonStrings->PROCESS); });
        return ({ void* c23_receiver = (void*) (AbFileSystem_getInstance()); ((typeof(&AbFileSystem_readAsString2)) java_virtual_method(c23_receiver, "readAsString@2", "readAsString(String|)", (void*) &AbFileSystem_readAsString2))(c23_receiver, path); });
}


const char* FileSystem_DirectoryName(const char* currentDirPath) {
    FileSystem_staticInit();
        const char* name = ({ void* c23_receiver = (void*) (AbPathData_getInstance()); ((typeof(&AbPathData_removeNameFromPath)) java_virtual_method(c23_receiver, "removeNameFromPath", "removeNameFromPath(String|)", (void*) &AbPathData_removeNameFromPath))(c23_receiver, currentDirPath); });
        return name;
}


const char** FileSystem_ReadDirectory(const char* currentDirPath, const char** fileList) {
    FileSystem_staticInit();
        int32_t PAGE_SIZE = 15;
        LogUtil* logUtil = LogUtil_getInstance();
        CommonStrings* commonStrings = CommonStrings_getInstance();
        StringUtil* stringUtil = StringUtil_getInstance();
        const char* path = FileSystem_FixPath(currentDirPath);
        const char** realFilePathAsStringArray = ({ void* c23_receiver = (void*) (AbFileSystem_getInstance()); ((typeof(&AbFileSystem_getFilesAsStringArrayForPath)) java_virtual_method(c23_receiver, "getFilesAsStringArrayForPath", "getFilesAsStringArrayForPath(String|)", (void*) &AbFileSystem_getFilesAsStringArrayForPath))(c23_receiver, path); });
        if (realFilePathAsStringArray == nullptr) {
            return ((const char**) java_array_new(sizeof(const char*), PAGE_SIZE));
        }
        int32_t totalPages = (java_array_length(realFilePathAsStringArray) / PAGE_SIZE) + 1;
        fileList = ((const char**) java_array_new(sizeof(const char*), totalPages * PAGE_SIZE));
        int32_t size = java_array_length(realFilePathAsStringArray);
        ({ void* c23_receiver = (void*) (logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (StringMaker_new()); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, "FileSystem::ReadDirectory - total files: "); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, size); })), currentDirPath, commonStrings->PROCESS); });
        int32_t remainingPageSize = java_array_length(fileList) - java_array_length(realFilePathAsStringArray);
        for (int32_t index = size; index < remainingPageSize; index++) {
            fileList[index] = stringUtil->EMPTY_STRING;
        }
        for (int32_t index = 0; index < size; index++) {
            fileList[index] = realFilePathAsStringArray[index];
        }
        return fileList;
}


static const char* FileSystem_FixPath(const char* path) {
    FileSystem_staticInit();
        if (java_string_endsWith(path, CommonSeps_getInstance()->COLON)) {
            return java_concat(path, java_string_of(FilePathData_getInstance()->SEPARATORCHAR));
        }
        return path;
}


const char* FileSystem_UserHomePath(void) {
    FileSystem_staticInit();
        return ({ void* c23_receiver = (void*) (SystemProperties_getInstance()); ((typeof(&SystemProperties_getUserHomePath)) java_virtual_method(c23_receiver, "getUserHomePath", "getUserHomePath()", (void*) &SystemProperties_getUserHomePath))(c23_receiver); });
}


uint16_t FileSystem_PathDelimiter(void) {
    FileSystem_staticInit();
        uint16_t SEPARATOR = FilePathData_getInstance()->SEPARATORCHAR;
        return SEPARATOR;
}


const char* FileSystem_ExtensionName(const char* fullPath) {
    FileSystem_staticInit();
        AbPathData* pathData = AbPathData_getInstance();
        const char* name = ({ void* c23_receiver = (void*) (pathData); ((typeof(&AbPathData_getNameFromPath)) java_virtual_method(c23_receiver, "getNameFromPath", "getNameFromPath(String|)", (void*) &AbPathData_getNameFromPath))(c23_receiver, fullPath); });
        if ((strncmp(name, pathData->EXTENSION_SEP, strlen(pathData->EXTENSION_SEP)) == 0)) {
            return StringUtil_getInstance()->EMPTY_STRING;
        } else {
            return ({ void* c23_receiver = (void*) (pathData); ((typeof(&AbPathData_getExtensionWithDot)) java_virtual_method(c23_receiver, "getExtensionWithDot", "getExtensionWithDot(String|)", (void*) &AbPathData_getExtensionWithDot))(c23_receiver, name); });
        }
}


void FileSystem_main(const char** args) {
    FileSystem_staticInit();
}

