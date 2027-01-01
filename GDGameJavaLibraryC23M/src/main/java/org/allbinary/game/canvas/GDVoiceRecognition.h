#ifndef ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// The host decides whether and how to provide speech recognition. 
typedef struct GDVoiceRecognition GDVoiceRecognition;
struct GDVoiceRecognition {
    const char* status;
    const char* error;
    const char* result;
    bool success;
    bool failed;
};
extern const JavaRefs GDVoiceRecognition_refs;


GDVoiceRecognition* GDVoiceRecognition_new(void);
void GDVoiceRecognition_init(GDVoiceRecognition* this);
#define GDVoiceRecognition_new0 GDVoiceRecognition_new
#define GDVoiceRecognition_init0 GDVoiceRecognition_init

void GDVoiceRecognition_listen(GDVoiceRecognition* this, const char* language);

void GDVoiceRecognition_begin(GDVoiceRecognition* this, const char* message);

void GDVoiceRecognition_reject(GDVoiceRecognition* this, const char* message);

void GDVoiceRecognition_recognized(GDVoiceRecognition* this, const char* text);

bool GDVoiceRecognition_success(GDVoiceRecognition* this);

bool GDVoiceRecognition_failed(GDVoiceRecognition* this);

const char* GDVoiceRecognition_status(GDVoiceRecognition* this);

const char* GDVoiceRecognition_error(GDVoiceRecognition* this);

const char* GDVoiceRecognition_result(GDVoiceRecognition* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDVoiceRecognition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDVoiceRecognition_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
