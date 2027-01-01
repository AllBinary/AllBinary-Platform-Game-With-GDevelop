#ifndef ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H
#define ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H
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
// package org.allbinary.logic.io.file

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct AbFileSystem AbFileSystem;
typedef struct FilePathData FilePathData;
typedef struct GDScreenshot GDScreenshot;
typedef struct LogUtil LogUtil;
typedef struct AbPathData AbPathData;
typedef struct StringMaker StringMaker;
typedef struct StringUtil StringUtil;
typedef struct SystemProperties SystemProperties;
typedef struct CommonSeps CommonSeps;
typedef struct CommonStrings CommonStrings;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct FileSystem FileSystem;
struct FileSystem {
    char unused;
};
extern const JavaRefs FileSystem_refs;


FileSystem* FileSystem_new(void);
void FileSystem_init(FileSystem* this);
#define FileSystem_new0 FileSystem_new
#define FileSystem_init0 FileSystem_init

bool FileSystem_PathExists(const char* path);

const char* FileSystem_LoadStringFromFileSync(const char* path);

const char* FileSystem_DirectoryName(const char* currentDirPath);

const char** FileSystem_ReadDirectory(const char* currentDirPath, const char** fileList);


const char* FileSystem_DesktopPath(void);

const char* FileSystem_UserHomePath(void);

uint16_t FileSystem_PathDelimiter(void);

const char* FileSystem_ExtensionName(const char* fullPath);

void FileSystem_main(const char** args);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void FileSystem_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void FileSystem_register(void);


#endif // ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H_AFTER_STRUCT
#define ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_LOGIC_IO_FILE_FILESYSTEM_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
