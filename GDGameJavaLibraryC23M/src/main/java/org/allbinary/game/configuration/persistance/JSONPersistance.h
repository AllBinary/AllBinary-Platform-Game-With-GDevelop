#ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H
#define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.configuration.persistance

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct BasicPersitance BasicPersitance;
typedef struct NullRecordFilter NullRecordFilter;
typedef struct NullRecordComparator NullRecordComparator;
typedef struct RecordEnumeration RecordEnumeration;
typedef struct RecordStore RecordStore;
typedef struct TsUtil TsUtil;
typedef struct StringMaker StringMaker;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct StringUtil StringUtil;
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/io/ByteArrayInputStream.h"
#include "java/io/ByteArrayOutputStream.h"
#include "java/io/DataInputStream.h"
#include "java/io/DataOutputStream.h"
#include "java/lang/Integer.h"
#include "org/allbinary/game/configuration/persistance/BasicPersitance.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct JSONPersistance JSONPersistance;
struct JSONPersistance {
    BasicPersitance base;
    TsUtil* tsUtil;
};
extern const JavaRefs JSONPersistance_refs;


JSONPersistance* JSONPersistance_new(const char* recordId);

void JSONPersistance_init(JSONPersistance* this, const char* recordId);

const char* JSONPersistance_getRecordId(JSONPersistance* this, AbeClientInformationInterface* client);

const char* JSONPersistance_recordName(const char* fullName);

void JSONPersistance_loadAll2(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation);

void JSONPersistance_loadAll3(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation, int32_t size);

void JSONPersistance_save(JSONPersistance* this, AbeClientInformationInterface* abeClientInformation, const char* stringAsJSON);

const char* JSONPersistance_getJSONAsString(JSONPersistance* this);
#define JSONPersistance_loadAll(...) JAVA_OVERLOADED(JSONPersistance_loadAll, __VA_ARGS__)
#define JSONPersistance_new1 JSONPersistance_new
#define JSONPersistance_init1 JSONPersistance_init
#ifndef JSONPersistance_deleteRecoreStore
#define JSONPersistance_deleteRecoreStore BasicPersitance_deleteRecoreStore
#endif
#ifndef JSONPersistance_deleteAll
#define JSONPersistance_deleteAll BasicPersitance_deleteAll
#endif
#ifndef JSONPersistance_delete
#define JSONPersistance_delete BasicPersitance_delete
#endif
#ifndef JSONPersistance_getList
#define JSONPersistance_getList BasicPersitance_getList
#endif
#ifndef JSONPersistance_getIds
#define JSONPersistance_getIds BasicPersitance_getIds
#endif
#ifndef JSONPersistance_clear
#define JSONPersistance_clear BasicPersitance_clear
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void JSONPersistance_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void JSONPersistance_register(void);


#endif // ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H_AFTER_STRUCT

#include "java/io/ByteArrayInputStream.h"
#include "java/io/ByteArrayOutputStream.h"
#include "java/io/DataInputStream.h"
#include "java/io/DataOutputStream.h"
#include "java/lang/Integer.h"
#include "org/allbinary/game/configuration/persistance/BasicPersitance.h"

#if __has_include("org/allbinary/TsUtil.h")
#include "org/allbinary/TsUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_CONFIGURATION_PERSISTANCE_JSONPERSISTANCE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
