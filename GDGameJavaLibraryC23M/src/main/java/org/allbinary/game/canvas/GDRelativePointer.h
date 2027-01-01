#ifndef ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H
#define ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H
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
typedef struct GPoint GPoint;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Relative movement from the input already delivered to a scene. Never captures or warps the system cursor. 
typedef struct GDRelativePointer GDRelativePointer;
struct GDRelativePointer {
    bool active;
    bool contact;
    bool releaseWithContact;
    int32_t contactId;
    int32_t x;
    int32_t y;
    bool sampled;
    double dx;
    double dy;
    double touchSpeed;
};
extern const JavaRefs GDRelativePointer_refs;


GDRelativePointer* GDRelativePointer_new(void);
void GDRelativePointer_init(GDRelativePointer* this);
#define GDRelativePointer_new0 GDRelativePointer_new
#define GDRelativePointer_init0 GDRelativePointer_init

bool GDRelativePointer_active(GDRelativePointer* this);

void GDRelativePointer_request(GDRelativePointer* this, int32_t mouseX, int32_t mouseY);

void GDRelativePointer_exit(GDRelativePointer* this);

void GDRelativePointer_reset(GDRelativePointer* this);

void GDRelativePointer_pressed(GDRelativePointer* this, int32_t id, GPoint* point);

void GDRelativePointer_moved(GDRelativePointer* this, int32_t id, GPoint* point, bool ended);

void GDRelativePointer_hover(GDRelativePointer* this, int32_t mouseX, int32_t mouseY);

void GDRelativePointer_finishFrame(GDRelativePointer* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRelativePointer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRelativePointer_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDRELATIVEPOINTER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
