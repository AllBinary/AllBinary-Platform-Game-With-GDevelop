#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDGAMELAYERITEMSTATELISTENER_H
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDGAMELAYERITEMSTATELISTENER_H
// Generated Code Do Not Modify
// package org.allbinary.game.layer.form

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameLayerItemStateListener GDGameLayerItemStateListener;
struct GDGameLayerItemStateListener {
    void (*itemStateChanged)(void* this, GDGameLayer* gameLayerAsItem);
};

// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameLayerItemStateListener_staticInit(void);

static inline void GDGameLayerItemStateListener_itemStateChanged(void* this, GDGameLayer* gameLayerAsItem) {
    ((__typeof__(((GDGameLayerItemStateListener*) nullptr)->itemStateChanged)) java_method_of(this, "itemStateChanged"))(this, gameLayerAsItem);
}


#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDGAMELAYERITEMSTATELISTENER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDGAMELAYERITEMSTATELISTENER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_FORM_GDGAMELAYERITEMSTATELISTENER_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYER_FORM_GDGAMELAYERITEMSTATELISTENER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
