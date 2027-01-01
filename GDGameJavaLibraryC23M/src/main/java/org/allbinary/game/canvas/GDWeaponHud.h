#ifndef ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H
#define ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H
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
typedef struct GDInstructionState GDInstructionState;
typedef struct GDSettingsDialog GDSettingsDialog;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Local weapon HUD. The firing behavior remains the source of ammunition counts. 
typedef struct GDWeaponHud_Slot GDWeaponHud_Slot;
typedef struct GDWeaponHud GDWeaponHud;
struct GDWeaponHud {
    ArrayList* slots;
    bool hotkeys;
    int32_t width;
    int32_t height;
    int32_t* bounds;
    int32_t selected;
    int64_t changedFrame;
    int64_t lastInput;
    int64_t flashUntil;
    int32_t flashColor;
    double remaining;
    double duration;
};
extern const JavaRefs GDWeaponHud_refs;

extern GDWeaponHud* GDWeaponHud_EMPTY;

GDWeaponHud* GDWeaponHud_new(int32_t width, int32_t height, bool hotkeys);

void GDWeaponHud_init(GDWeaponHud* this, int32_t width, int32_t height, bool hotkeys);

void GDWeaponHud_setSlot(GDWeaponHud* this, int32_t index, const char* name, int32_t magazine, int32_t capacity, int32_t reserve, bool locked);

void GDWeaponHud_ammo4_1(GDWeaponHud_Slot* slot, int32_t magazine, int32_t capacity, int32_t reserve);

void GDWeaponHud_select(GDWeaponHud* this, int32_t index, int64_t frame);

int32_t GDWeaponHud_selected(GDWeaponHud* this);

bool GDWeaponHud_changed(GDWeaponHud* this, GDInstructionState* state, GDGameLayer* layer);

void GDWeaponHud_ammo4_2(GDWeaponHud* this, int32_t magazine, int32_t capacity, int32_t reserve);

void GDWeaponHud_reload(GDWeaponHud* this, double remaining, double duration);

void GDWeaponHud_flash(GDWeaponHud* this, int64_t now, bool empty);

void GDWeaponHud_paint(GDWeaponHud* this, Graphics* graphics, int32_t x, int32_t y, int64_t now);
#define GDWeaponHud_ammo(...) JAVA_OVERLOADED(GDWeaponHud_ammo, __VA_ARGS__)
#define GDWeaponHud_ammo4(a1, a2, a3, a4) _Generic((a1), GDWeaponHud_Slot*: GDWeaponHud_ammo4_1, nullptr_t: GDWeaponHud_ammo4_1, GDWeaponHud*: GDWeaponHud_ammo4_2, default: GDWeaponHud_ammo4_2)(a1, a2, a3, a4)
#define GDWeaponHud_new3 GDWeaponHud_new
#define GDWeaponHud_init3 GDWeaponHud_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWeaponHud_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWeaponHud_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDWEAPONHUD_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
