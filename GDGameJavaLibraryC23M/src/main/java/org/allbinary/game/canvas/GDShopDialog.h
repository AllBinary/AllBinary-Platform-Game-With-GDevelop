#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H
#define ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H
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
typedef struct Font Font;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDWorldImage GDWorldImage;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// An in-memory inventory and dialog for game tokens, with no payment or network API. 
typedef struct GDShopDialog_Item GDShopDialog_Item;
typedef struct GDShopDialog GDShopDialog;
struct GDShopDialog {
    ArrayList* items;
    ArrayList* groups;
    HashMap* byId;
    HashMap* equipped;
    HashMap* balances;
    HashMap* icons;
    int32_t* bounds;
    const char* title;
    bool counter;
    bool autoEquip;
    int32_t page;
    int32_t offset;
    int32_t amount;
    int64_t last;
    int64_t closed;
    const char* bought;
    const char* failure;
};
extern const JavaRefs GDShopDialog_refs;

extern GDShopDialog* GDShopDialog_EMPTY;

GDShopDialog* GDShopDialog_new(const char* title, bool counter, bool autoEquip, int32_t* bounds);

void GDShopDialog_init(GDShopDialog* this, const char* title, bool counter, bool autoEquip, int32_t* bounds);

void GDShopDialog_icon(GDShopDialog* this, const char* key, GDWorldImage** texture);

int32_t GDShopDialog_money2(GDShopDialog* this, const char* currency);

int32_t GDShopDialog_amount1(GDShopDialog* this);

int32_t GDShopDialog_count(GDShopDialog* this);

int32_t GDShopDialog_level(GDShopDialog* this, const char* id);

const char* GDShopDialog_image(GDShopDialog* this, const char* id);

const char* GDShopDialog_equipped(GDShopDialog* this, const char* group);

const char* GDShopDialog_failure(GDShopDialog* this);

const char* GDShopDialog_bought(GDShopDialog* this);

bool GDShopDialog_closed(GDShopDialog* this, int64_t frame);

bool GDShopDialog_known(GDShopDialog* this, const char* id);

GDShopDialog_Item* GDShopDialog_item(GDShopDialog* this, const char* id);

void GDShopDialog_money3(GDShopDialog* this, const char* currency, int32_t total);

void GDShopDialog_amount2(GDShopDialog* this, int32_t total);

void GDShopDialog_reset(GDShopDialog* this, GDGameLayer* layer);

void GDShopDialog_add(GDShopDialog* this, const char* id, const char* title, const char* description, int32_t price, const char* icon, const char* category);

void GDShopDialog_equip(GDShopDialog* this, GDShopDialog_Item* item);

const char* GDShopDialog_save(GDShopDialog* this);

void GDShopDialog_load(GDShopDialog* this, const char* saved);

void GDShopDialog_open(GDShopDialog* this, GDGameLayer* layer, int64_t frame);









void GDShopDialog_input(GDShopDialog* this, GDInstructionState* state, GDGameLayer* layer);



void GDShopDialog_paintNotice(Graphics* g, int32_t x, int32_t y, const char* message);

void GDShopDialog_paint(GDShopDialog* this, Graphics* g, int32_t x, int32_t y);
#define GDShopDialog_money(...) JAVA_OVERLOADED(GDShopDialog_money, __VA_ARGS__)
#define GDShopDialog_amount(...) JAVA_OVERLOADED(GDShopDialog_amount, __VA_ARGS__)
#define GDShopDialog_new4 GDShopDialog_new
#define GDShopDialog_init4 GDShopDialog_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDShopDialog_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDShopDialog_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDShopDialog_Item GDShopDialog_Item;
struct GDShopDialog_Item {
    const char* id;
    const char* title;
    const char* description;
    const char* icon;
    const char* category;
    int32_t base;
    const char* currency;
    const char* lockReason;
    double multiplier;
    int32_t level;
    int32_t max;
    bool equip;
    bool locked;
};
extern const JavaRefs GDShopDialog_Item_refs;


GDShopDialog_Item* GDShopDialog_Item_new(const char* id, const char* title, const char* description, int32_t price, const char* icon, const char* category);
    
void GDShopDialog_Item_init(GDShopDialog_Item* this, const char* id, const char* title, const char* description, int32_t price, const char* icon, const char* category);
    
int32_t GDShopDialog_Item_price(GDShopDialog_Item* this);
    
bool GDShopDialog_Item_maxed(GDShopDialog_Item* this);
#define GDShopDialog_Item_new6 GDShopDialog_Item_new
#define GDShopDialog_Item_init6 GDShopDialog_Item_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDShopDialog_Item_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDShopDialog_Item_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Integer.h"

#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDSHOPDIALOG_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
