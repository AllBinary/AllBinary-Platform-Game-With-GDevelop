#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H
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
typedef struct Body Body;
typedef struct ContactEdge ContactEdge;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/IdentityHashMap.h"
#include "java/lang/Boolean.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Preserve contacts that begin and end between two GDevelop event passes. 
typedef struct GDPhysicsContacts GDPhysicsContacts;
struct GDPhysicsContacts {
    IdentityHashMap* previous;
    IdentityHashMap* current;
};
extern const JavaRefs GDPhysicsContacts_refs;


GDPhysicsContacts* GDPhysicsContacts_new(void);
void GDPhysicsContacts_init(GDPhysicsContacts* this);
#define GDPhysicsContacts_new0 GDPhysicsContacts_new
#define GDPhysicsContacts_init0 GDPhysicsContacts_init

void GDPhysicsContacts_begin(GDPhysicsContacts* this, Body* body);

void GDPhysicsContacts_sample(GDPhysicsContacts* this, Body* body);

bool GDPhysicsContacts_touching(GDPhysicsContacts* this, Body* other, bool started);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsContacts_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsContacts_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H_AFTER_STRUCT

#include "java/util/IdentityHashMap.h"
#include "java/lang/Boolean.h"

#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
