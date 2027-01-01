#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H
#define ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDInstructionVariables GDInstructionVariables;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDGlobals GDGlobals;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Boolean.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Local save slots for primitive scene variables and sprite placements. 
typedef struct GDSceneSave_Profiles GDSceneSave_Profiles;
typedef struct GDSceneSave_Definition GDSceneSave_Definition;
typedef struct GDSceneSave GDSceneSave;
struct GDSceneSave {
    HashMap* settings;
    int64_t saveFrame;
    int64_t loadFrame;
    int64_t lastSave;
    int64_t lastLoad;
    bool saved;
    bool loaded;
};
extern const JavaRefs GDSceneSave_refs;


GDSceneSave* GDSceneSave_new(void);
void GDSceneSave_init(GDSceneSave* this);
#define GDSceneSave_new0 GDSceneSave_new
#define GDSceneSave_init0 GDSceneSave_init

void GDSceneSave_clear(GDSceneSave* this);

void GDSceneSave_configure(GDSceneSave* this, const char* name, bool standard, const char* profiles);

bool GDSceneSave_completed(GDSceneSave* this, bool save, bool success, int64_t frame);

double GDSceneSave_elapsed(GDSceneSave* this, bool save, int64_t now);





bool GDSceneSave_run(GDSceneSave* this, GDInstructionState* state, GDSceneGlobals* scene, GDGlobals* globals, GDSceneSave_Definition* definition, const char* slot, const char* profile, bool save, AbeClientInformationInterface* client);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSceneSave_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSceneSave_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSceneSave_Definition GDSceneSave_Definition;
struct GDSceneSave_Definition {
    HashMap* profiles;
    HashMap* types;
    ArrayList* globals;
    ArrayList* locals;
};
extern const JavaRefs GDSceneSave_Definition_refs;


GDSceneSave_Definition* GDSceneSave_Definition_new(void);
void GDSceneSave_Definition_init(GDSceneSave_Definition* this);
#define GDSceneSave_Definition_new0 GDSceneSave_Definition_new
#define GDSceneSave_Definition_init0 GDSceneSave_Definition_init
    
void GDSceneSave_Definition_variable(GDSceneSave_Definition* this, const char* name, bool global);
    
void GDSceneSave_Definition_anyType(GDSceneSave_Definition* this, const char* name, GDExtensionObjectList* factory, bool standard, const char* profiles);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSceneSave_Definition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSceneSave_Definition_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Boolean.h"
#include "java/lang/Number.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDSCENESAVE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
