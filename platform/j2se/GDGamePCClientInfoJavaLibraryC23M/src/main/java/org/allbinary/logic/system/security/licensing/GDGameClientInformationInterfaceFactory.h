#ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H
#define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H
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
// package org.allbinary.logic.system.security.licensing

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct ClientInformationFactory ClientInformationFactory;
typedef struct GDGamePCClientInformation GDGamePCClientInformation;
typedef struct ClientInformation ClientInformation;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameClientInformationInterfaceFactory GDGameClientInformationInterfaceFactory;
struct GDGameClientInformationInterfaceFactory {
    ClientInformationFactory base;
};
extern const JavaRefs GDGameClientInformationInterfaceFactory_refs;


GDGameClientInformationInterfaceFactory* GDGameClientInformationInterfaceFactory_new(void);
void GDGameClientInformationInterfaceFactory_init(GDGameClientInformationInterfaceFactory* this);
#define GDGameClientInformationInterfaceFactory_new0 GDGameClientInformationInterfaceFactory_new
#define GDGameClientInformationInterfaceFactory_init0 GDGameClientInformationInterfaceFactory_init

ClientInformationFactory* GDGameClientInformationInterfaceFactory_getFactoryInstance(void);

ClientInformation* GDGameClientInformationInterfaceFactory_getInstance(GDGameClientInformationInterfaceFactory* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameClientInformationInterfaceFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameClientInformationInterfaceFactory_register(void);


#endif // ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H_AFTER_STRUCT

#include "org/allbinary/logic/system/security/licensing/ClientInformationFactory.h"



#endif // ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMECLIENTINFORMATIONINTERFACEFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
