#ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H
#define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H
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
typedef struct AbeClientInformation AbeClientInformation;
typedef struct CommonSeps CommonSeps;
typedef struct GDGameSoftwareInfo GDGameSoftwareInfo;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/logic/system/security/licensing/AbeClientInformation.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGamePCClientInformation GDGamePCClientInformation;
struct GDGamePCClientInformation {
    AbeClientInformation base;
};
extern const JavaRefs GDGamePCClientInformation_refs;

extern GDGamePCClientInformation* GDGamePCClientInformation_instance;

GDGamePCClientInformation* GDGamePCClientInformation_new(void);

void GDGamePCClientInformation_init(GDGamePCClientInformation* this);
#define GDGamePCClientInformation_new0 GDGamePCClientInformation_new
#define GDGamePCClientInformation_init0 GDGamePCClientInformation_init
#ifndef GDGamePCClientInformation_getOperatingSystemInterface
#define GDGamePCClientInformation_getOperatingSystemInterface ClientInformation_getOperatingSystemInterface
#endif
#ifndef GDGamePCClientInformation_getName
#define GDGamePCClientInformation_getName ClientInformation_getName
#endif
#ifndef GDGamePCClientInformation_getSpecialName
#define GDGamePCClientInformation_getSpecialName ClientInformation_getSpecialName
#endif
#ifndef GDGamePCClientInformation_getVersion
#define GDGamePCClientInformation_getVersion ClientInformation_getVersion
#endif
#ifndef GDGamePCClientInformation_getLicenseId
#define GDGamePCClientInformation_getLicenseId ClientInformation_getLicenseId
#endif
#ifndef GDGamePCClientInformation_getLicenseServers
#define GDGamePCClientInformation_getLicenseServers ClientInformation_getLicenseServers
#endif
#ifndef GDGamePCClientInformation_getLicenseServer
#define GDGamePCClientInformation_getLicenseServer ClientInformation_getLicenseServer
#endif
#ifndef GDGamePCClientInformation_getNumberOfLicenseServers
#define GDGamePCClientInformation_getNumberOfLicenseServers ClientInformation_getNumberOfLicenseServers
#endif
#ifndef GDGamePCClientInformation_toHashtable
#define GDGamePCClientInformation_toHashtable ClientInformation_toHashtable
#endif
#ifndef GDGamePCClientInformation_isSameId
#define GDGamePCClientInformation_isSameId ClientInformation_isSameId
#endif
#ifndef GDGamePCClientInformation_isLargerOrDifferentServerList
#define GDGamePCClientInformation_isLargerOrDifferentServerList ClientInformation_isLargerOrDifferentServerList
#endif
#ifndef GDGamePCClientInformation_setHardSale
#define GDGamePCClientInformation_setHardSale ClientInformation_setHardSale
#endif
#ifndef GDGamePCClientInformation_isHardSale
#define GDGamePCClientInformation_isHardSale ClientInformation_isHardSale
#endif
#ifndef GDGamePCClientInformation_setOperatingSystemInterface
#define GDGamePCClientInformation_setOperatingSystemInterface ClientInformation_setOperatingSystemInterface
#endif
#ifndef GDGamePCClientInformation_setLicenseId
#define GDGamePCClientInformation_setLicenseId ClientInformation_setLicenseId
#endif
#ifndef GDGamePCClientInformation_setLicenseServers
#define GDGamePCClientInformation_setLicenseServers ClientInformation_setLicenseServers
#endif
#ifndef GDGamePCClientInformation_toShortString
#define GDGamePCClientInformation_toShortString ClientInformation_toShortString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGamePCClientInformation_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGamePCClientInformation_register(void);


#endif // ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H_AFTER_STRUCT

#include "org/allbinary/logic/system/security/licensing/AbeClientInformation.h"



#endif // ORG_ALLBINARY_LOGIC_SYSTEM_SECURITY_LICENSING_GDGAMEPCCLIENTINFORMATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
