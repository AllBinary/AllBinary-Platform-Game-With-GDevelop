// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif


typedef struct GDDialogueBox_Line GDDialogueBox_Line;
struct GDDialogueBox_Line {
    const char* speaker;
    const char* body;
    const char* portrait;
};
extern const JavaRefs GDDialogueBox_Line_refs;


GDDialogueBox_Line* GDDialogueBox_Line_new(const char* speaker, const char* body, const char* portrait);
    
void GDDialogueBox_Line_init(GDDialogueBox_Line* this, const char* speaker, const char* body, const char* portrait);
#define GDDialogueBox_Line_new3 GDDialogueBox_Line_new
#define GDDialogueBox_Line_init3 GDDialogueBox_Line_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDialogueBox_Line_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDialogueBox_Line_register(void);

    
GDDialogueBox* GDDialogueBox_EMPTY;
static constexpr int32_t GDDialogueBox_WIDTH = 0;
static constexpr int32_t GDDialogueBox_HEIGHT = 1;
static constexpr int32_t GDDialogueBox_BODY_LEFT = 2;
static constexpr int32_t GDDialogueBox_BODY_TOP = 3;
static constexpr int32_t GDDialogueBox_BODY_WIDTH = 4;
static constexpr int32_t GDDialogueBox_FULL_LEFT = 5;
static constexpr int32_t GDDialogueBox_BUTTON_WIDTH = 6;
static constexpr int32_t GDDialogueBox_BUTTON_HEIGHT = 7;
static constexpr int32_t GDDialogueBox_SIDE_MARGIN = 8;
static constexpr int32_t GDDialogueBox_MINIMUM_WIDTH = 9;
static constexpr int32_t GDDialogueBox_GAP = 10;
JAVA_REFS_OF(GDDialogueBox, nullptr, JAVA_FIELD_OFFSET(GDDialogueBox, lines), JAVA_FIELD_OFFSET(GDDialogueBox, ids), JAVA_FIELD_OFFSET(GDDialogueBox, labels), JAVA_FIELD_OFFSET(GDDialogueBox, starts), JAVA_FIELD_OFFSET(GDDialogueBox, ends), JAVA_FIELD_OFFSET(GDDialogueBox, initialSpeed), JAVA_FIELD_OFFSET(GDDialogueBox, openOnAdd), JAVA_FIELD_OFFSET(GDDialogueBox, anywhere), JAVA_FIELD_OFFSET(GDDialogueBox, initialPause), JAVA_FIELD_OFFSET(GDDialogueBox, escape), JAVA_FIELD_OFFSET(GDDialogueBox, initialPortrait), JAVA_FIELD_OFFSET(GDDialogueBox, closeAtEnd), JAVA_FIELD_OFFSET(GDDialogueBox, controls), JAVA_FIELD_OFFSET(GDDialogueBox, widthMode), JAVA_FIELD_OFFSET(GDDialogueBox, spacing), JAVA_FIELD_OFFSET(GDDialogueBox, style), JAVA_FIELD_OFFSET(GDDialogueBox, bounds), JAVA_FIELD_OFFSET(GDDialogueBox, current), JAVA_FIELD_OFFSET(GDDialogueBox, focused), JAVA_FIELD_OFFSET(GDDialogueBox, speed), JAVA_FIELD_OFFSET(GDDialogueBox, revealed), JAVA_FIELD_OFFSET(GDDialogueBox, priorScale), JAVA_FIELD_OFFSET(GDDialogueBox, open), JAVA_FIELD_OFFSET(GDDialogueBox, pause), JAVA_FIELD_OFFSET(GDDialogueBox, portrait), JAVA_FIELD_OFFSET(GDDialogueBox, pendingClose), JAVA_FIELD_OFFSET(GDDialogueBox, layoutDirty), JAVA_FIELD_OFFSET(GDDialogueBox, picked), JAVA_FIELD_OFFSET(GDDialogueBox, inputFrame), JAVA_FIELD_OFFSET(GDDialogueBox, openedFrame), JAVA_FIELD_OFFSET(GDDialogueBox, pickedFrame), JAVA_FIELD_OFFSET(GDDialogueBox, advancedFrame), JAVA_FIELD_OFFSET(GDDialogueBox, typedFrame), JAVA_FIELD_OFFSET(GDDialogueBox, finishedFrame), -1);












static void GDDialogueBox_loadLine(GDDialogueBox* this);

















static void GDDialogueBox_choiceBounds(GDDialogueBox* this, int32_t originY, int32_t* measured);

static void GDDialogueBox_layoutBodyText(GDDialogueBox* this, const char* text, Font* font, int32_t width);


static void GDDialogueBox_staticInitBody(void) {
    J_S(J_SET(GDDialogueBox_EMPTY, J_X(GDDialogueBox_new(0, false, false, false, false, false, false, false, "", 0, J_X(JAVA_ARRAY_NEW(int32_t, 0))))));
}

void GDDialogueBox_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDialogueBox", GDDialogueBox_staticInitBody);
}

void GDDialogueBox_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDialogueBox", nullptr);
    java_register_class_name("GDDialogueBox", "org.allbinary.game.canvas.GDDialogueBox");
    java_register_method("GDDialogueBox", "reset", (void*) GDDialogueBox_reset);
    java_register_method("GDDialogueBox", "reset()", (void*) GDDialogueBox_reset);
    java_register_method("GDDialogueBox", "reset@1", (void*) GDDialogueBox_reset);
    java_register_method("GDDialogueBox", "clear", (void*) GDDialogueBox_clear);
    java_register_method("GDDialogueBox", "clear()", (void*) GDDialogueBox_clear);
    java_register_method("GDDialogueBox", "clear@1", (void*) GDDialogueBox_clear);
    java_register_method("GDDialogueBox", "setPause", (void*) GDDialogueBox_setPause);
    java_register_method("GDDialogueBox", "setPause(GDInstructionState|boolean|)", (void*) GDDialogueBox_setPause);
    java_register_method("GDDialogueBox", "setPause@3", (void*) GDDialogueBox_setPause);
    java_register_method("GDDialogueBox", "setPortrait", (void*) GDDialogueBox_setPortrait);
    java_register_method("GDDialogueBox", "setPortrait(boolean|)", (void*) GDDialogueBox_setPortrait);
    java_register_method("GDDialogueBox", "setPortrait@2", (void*) GDDialogueBox_setPortrait);
    java_register_method("GDDialogueBox", "setSpeed", (void*) GDDialogueBox_setSpeed);
    java_register_method("GDDialogueBox", "setSpeed(double|)", (void*) GDDialogueBox_setSpeed);
    java_register_method("GDDialogueBox", "setSpeed@2", (void*) GDDialogueBox_setSpeed);
    java_register_method("GDDialogueBox", "open", (void*) GDDialogueBox_open);
    java_register_method("GDDialogueBox", "open(GDInstructionState|)", (void*) GDDialogueBox_open);
    java_register_method("GDDialogueBox", "open@2", (void*) GDDialogueBox_open);
    java_register_method("GDDialogueBox", "close", (void*) GDDialogueBox_close);
    java_register_method("GDDialogueBox", "close(GDInstructionState|)", (void*) GDDialogueBox_close);
    java_register_method("GDDialogueBox", "close@2", (void*) GDDialogueBox_close);
    java_register_method("GDDialogueBox", "addLine", (void*) GDDialogueBox_addLine);
    java_register_method("GDDialogueBox", "addLine(GDInstructionState|String|String|String|boolean|)", (void*) GDDialogueBox_addLine);
    java_register_method("GDDialogueBox", "addLine@6", (void*) GDDialogueBox_addLine);
    java_register_method("GDDialogueBox", "addChoice", (void*) GDDialogueBox_addChoice);
    java_register_method("GDDialogueBox", "addChoice(String|String|)", (void*) GDDialogueBox_addChoice);
    java_register_method("GDDialogueBox", "addChoice@3", (void*) GDDialogueBox_addChoice);
    java_register_method("GDDialogueBox", "loadLine", (void*) GDDialogueBox_loadLine);
    java_register_method("GDDialogueBox", "loadLine()", (void*) GDDialogueBox_loadLine);
    java_register_method("GDDialogueBox", "loadLine@1", (void*) GDDialogueBox_loadLine);
    java_register_method("GDDialogueBox", "skip", (void*) GDDialogueBox_skip);
    java_register_method("GDDialogueBox", "skip()", (void*) GDDialogueBox_skip);
    java_register_method("GDDialogueBox", "skip@1", (void*) GDDialogueBox_skip);
    java_register_method("GDDialogueBox", "typing", (void*) GDDialogueBox_typing);
    java_register_method("GDDialogueBox", "typing()", (void*) GDDialogueBox_typing);
    java_register_method("GDDialogueBox", "typing@1", (void*) GDDialogueBox_typing);
    java_register_method("GDDialogueBox", "waiting", (void*) GDDialogueBox_waiting);
    java_register_method("GDDialogueBox", "waiting()", (void*) GDDialogueBox_waiting);
    java_register_method("GDDialogueBox", "waiting@1", (void*) GDDialogueBox_waiting);
    java_register_method("GDDialogueBox", "isOpen", (void*) GDDialogueBox_isOpen);
    java_register_method("GDDialogueBox", "isOpen()", (void*) GDDialogueBox_isOpen);
    java_register_method("GDDialogueBox", "isOpen@1", (void*) GDDialogueBox_isOpen);
    java_register_method("GDDialogueBox", "finished", (void*) GDDialogueBox_finished);
    java_register_method("GDDialogueBox", "finished(long|)", (void*) GDDialogueBox_finished);
    java_register_method("GDDialogueBox", "finished@2", (void*) GDDialogueBox_finished);
    java_register_method("GDDialogueBox", "advanced", (void*) GDDialogueBox_advanced);
    java_register_method("GDDialogueBox", "advanced(long|)", (void*) GDDialogueBox_advanced);
    java_register_method("GDDialogueBox", "advanced@2", (void*) GDDialogueBox_advanced);
    java_register_method("GDDialogueBox", "typed", (void*) GDDialogueBox_typed);
    java_register_method("GDDialogueBox", "typed(long|)", (void*) GDDialogueBox_typed);
    java_register_method("GDDialogueBox", "typed@2", (void*) GDDialogueBox_typed);
    java_register_method("GDDialogueBox", "chose", (void*) GDDialogueBox_chose);
    java_register_method("GDDialogueBox", "chose(long|)", (void*) GDDialogueBox_chose);
    java_register_method("GDDialogueBox", "chose@2", (void*) GDDialogueBox_chose);
    java_register_method("GDDialogueBox", "picked", (void*) GDDialogueBox_picked);
    java_register_method("GDDialogueBox", "picked(long|)", (void*) GDDialogueBox_picked);
    java_register_method("GDDialogueBox", "picked@2", (void*) GDDialogueBox_picked);
    java_register_method("GDDialogueBox", "focusedChoice", (void*) GDDialogueBox_focusedChoice);
    java_register_method("GDDialogueBox", "focusedChoice()", (void*) GDDialogueBox_focusedChoice);
    java_register_method("GDDialogueBox", "focusedChoice@1", (void*) GDDialogueBox_focusedChoice);
    java_register_method("GDDialogueBox", "speaker", (void*) GDDialogueBox_speaker);
    java_register_method("GDDialogueBox", "speaker()", (void*) GDDialogueBox_speaker);
    java_register_method("GDDialogueBox", "speaker@1", (void*) GDDialogueBox_speaker);
    java_register_method("GDDialogueBox", "portrait", (void*) GDDialogueBox_portrait);
    java_register_method("GDDialogueBox", "portrait()", (void*) GDDialogueBox_portrait);
    java_register_method("GDDialogueBox", "portrait@1", (void*) GDDialogueBox_portrait);
    java_register_method("GDDialogueBox", "lineIndex", (void*) GDDialogueBox_lineIndex);
    java_register_method("GDDialogueBox", "lineIndex()", (void*) GDDialogueBox_lineIndex);
    java_register_method("GDDialogueBox", "lineIndex@1", (void*) GDDialogueBox_lineIndex);
    java_register_method("GDDialogueBox", "lineCount", (void*) GDDialogueBox_lineCount);
    java_register_method("GDDialogueBox", "lineCount()", (void*) GDDialogueBox_lineCount);
    java_register_method("GDDialogueBox", "lineCount@1", (void*) GDDialogueBox_lineCount);
    java_register_method("GDDialogueBox", "advance", (void*) GDDialogueBox_advance);
    java_register_method("GDDialogueBox", "advance(GDInstructionState|)", (void*) GDDialogueBox_advance);
    java_register_method("GDDialogueBox", "advance@2", (void*) GDDialogueBox_advance);
    java_register_method("GDDialogueBox", "input", (void*) GDDialogueBox_input);
    java_register_method("GDDialogueBox", "input(GDInstructionState|GDGameLayer|)", (void*) GDDialogueBox_input);
    java_register_method("GDDialogueBox", "input@3", (void*) GDDialogueBox_input);
    java_register_method("GDDialogueBox", "choiceBounds", (void*) GDDialogueBox_choiceBounds);
    java_register_method("GDDialogueBox", "choiceBounds(int|int[]|)", (void*) GDDialogueBox_choiceBounds);
    java_register_method("GDDialogueBox", "choiceBounds@3", (void*) GDDialogueBox_choiceBounds);
    java_register_method("GDDialogueBox", "layoutBodyText", (void*) GDDialogueBox_layoutBodyText);
    java_register_method("GDDialogueBox", "layoutBodyText(String|Font|int|)", (void*) GDDialogueBox_layoutBodyText);
    java_register_method("GDDialogueBox", "layoutBodyText@4", (void*) GDDialogueBox_layoutBodyText);
    java_register_method("GDDialogueBox", "paint", (void*) GDDialogueBox_paint);
    java_register_method("GDDialogueBox", "paint(Graphics|int|int|int|int|)", (void*) GDDialogueBox_paint);
    java_register_method("GDDialogueBox", "paint@6", (void*) GDDialogueBox_paint);
    registered = true;
}

static void GDDialogueBox_initFields(GDDialogueBox* this) {
    J_S(J_SET(this->lines, J_X(ArrayList_new())));
    J_S(J_SET(this->ids, J_X(ArrayList_new())));
    J_S(J_SET(this->labels, J_X(ArrayList_new())));
    J_S(J_SET(this->starts, J_X(ArrayList_new())));
    J_S(J_SET(this->ends, J_X(ArrayList_new())));
    
    
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    
    J_S(J_SET(this->priorScale, 1.0));
    
    
    
    
    
    J_S(J_SET(this->picked, ""));
    J_S(J_SET(this->inputFrame, ((int64_t) (-1))));
    J_S(J_SET(this->openedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->pickedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->advancedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->typedFrame, ((int64_t) (-1))));
    J_S(J_SET(this->finishedFrame, ((int64_t) (-1))));
}


void GDDialogueBox_init(GDDialogueBox* this, double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, const char* widthMode, int32_t spacing, int32_t* style) {
    GDDialogueBox_register();
    GDDialogueBox_staticInit();
    GDDialogueBox_initFields(this);
        J_S(J_SET(this->initialSpeed, speed));
        J_S(J_SET(this->openOnAdd, openOnAdd));
        J_S(J_SET(this->anywhere, anywhere));
        J_S(J_SET(this->initialPause, pause));
        J_S(J_SET(this->escape, escape));
        J_S(J_SET(this->initialPortrait, portrait));
        J_S(J_SET(this->closeAtEnd, closeAtEnd));
        J_S(J_SET(this->controls, controls));
        J_S(J_SET(this->widthMode, widthMode));
        J_S(J_SET(this->spacing, spacing));
        J_S(J_SET(this->style, style));
        J_S(((typeof(&GDDialogueBox_reset)) java_virtual_method(this, "reset", "reset()", (void*) &GDDialogueBox_reset))(this));
}

GDDialogueBox* GDDialogueBox_new(double speed, bool openOnAdd, bool anywhere, bool pause, bool escape, bool portrait, bool closeAtEnd, bool controls, const char* widthMode, int32_t spacing, int32_t* style) {
    GDDialogueBox* this = JAVA_NEW(GDDialogueBox);
    GDDialogueBox_init(this, speed, openOnAdd, anywhere, pause, escape, portrait, closeAtEnd, controls, widthMode, spacing, style);
    return this;
}


void GDDialogueBox_reset(GDDialogueBox* this) {
        J_S(((typeof(&GDDialogueBox_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDDialogueBox_clear))(this));
        J_S(J_SET(this->open, false));
        J_S(J_SET(this->pause, J_F(this->initialPause)));
        J_S(J_SET(this->portrait, J_F(this->initialPortrait)));
        J_S(J_SET(this->speed, J_F(this->initialSpeed)));
        J_S(J_SET(this->inputFrame, ((int64_t) (-1))));
        J_S(J_SET(this->openedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->pickedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->finishedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->advancedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->typedFrame, ((int64_t) (-1))));
        J_S(J_SET(this->picked, ""));
}


void GDDialogueBox_clear(GDDialogueBox* this) {
        J_S(ArrayList_clear(J_F(this->lines)));
        J_S(ArrayList_clear(J_F(this->ids)));
        J_S(ArrayList_clear(J_F(this->labels)));
        J_S(J_SET(this->current, 0));
        J_S(J_SET(this->focused, 0));
        J_S(J_SET(this->revealed, 0.0));
        J_S(J_SET(this->layoutDirty, true));
        J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDDialogueBox_setPause(GDDialogueBox* this, GDInstructionState* state, bool pause) {
        if (J_X(J_F(this->open) && J_X(J_F(this->pause) != pause))) {
            if (pause) {
                J_S(J_SET(this->priorScale, J_F(state->timeScale)));
                J_S(J_SET(state->timeScale, 0.0));
            } else {
                J_S(J_SET(state->timeScale, J_F(this->priorScale)));
            }
        }
        J_S(J_SET(this->pause, pause));
}


void GDDialogueBox_setPortrait(GDDialogueBox* this, bool portrait) {
        J_S(J_SET(this->portrait, portrait));
        J_S(J_SET(this->layoutDirty, true));
}


void GDDialogueBox_setSpeed(GDDialogueBox* this, double speed) {
        J_S(J_SET(this->speed, speed));
        if (speed <= 0.0) {
            J_S(((typeof(&GDDialogueBox_skip)) java_virtual_method(this, "skip", "skip()", (void*) &GDDialogueBox_skip))(this));
        }
}


void GDDialogueBox_open(GDDialogueBox* this, GDInstructionState* state) {
        if (J_X(J_X(!J_F(this->open)) && J_F(this->pause))) {
            J_S(J_SET(this->priorScale, J_F(state->timeScale)));
            J_S(J_SET(state->timeScale, 0.0));
        }
        J_S(J_SET(this->open, true));
        J_S(J_SET(this->openedFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        J_S(J_SET(this->inputFrame, J_F(this->openedFrame)));
        J_S(J_SET(this->pendingClose, false));
        J_S(J_SET(this->current, 0));
        J_S(GDDialogueBox_loadLine(this));
}


void GDDialogueBox_close(GDDialogueBox* this, GDInstructionState* state) {
        if (J_X(J_F(this->open) && J_F(this->pause))) {
            J_S(J_SET(state->timeScale, J_F(this->priorScale)));
        }
        J_S(J_SET(this->open, false));
        J_S(J_SET(this->pendingClose, false));
}


void GDDialogueBox_addLine(GDDialogueBox* this, GDInstructionState* state, const char* speaker, const char* body, const char* portrait, bool replace) {
        if (replace) {
            J_S(((typeof(&GDDialogueBox_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDDialogueBox_clear))(this));
        }
        J_S(ArrayList_add(J_F(this->lines), J_X(GDDialogueBox_Line_new(speaker, body, portrait))));
        J_S(J_SET(this->pendingClose, false));
        if (J_X(J_X(!J_F(this->open)) && (J_X(J_F(this->openOnAdd) || replace)))) {
            J_S(((typeof(&GDDialogueBox_open)) java_virtual_method(this, "open", "open(GDInstructionState|)", (void*) &GDDialogueBox_open))(this, state));
        } else if (J_X(J_X(ArrayList_size(J_F(this->lines))) == 1)) {
            J_S(GDDialogueBox_loadLine(this));
        }
}


void GDDialogueBox_addChoice(GDDialogueBox* this, const char* id, const char* label) {
        J_S(ArrayList_add(J_F(this->ids), id));
        J_S(ArrayList_add(J_F(this->labels), label));
        J_S(J_SET(this->layoutDirty, true));
}


static void GDDialogueBox_loadLine(GDDialogueBox* this) {
        J_S(J_SET(this->focused, 0));
        J_S(J_SET(this->revealed, 0.0));
        J_S(J_SET(this->layoutDirty, true));
        if (J_X(J_F(this->speed) <= 0.0)) {
            J_S(((typeof(&GDDialogueBox_skip)) java_virtual_method(this, "skip", "skip()", (void*) &GDDialogueBox_skip))(this));
        }
}


void GDDialogueBox_skip(GDDialogueBox* this) {
        if (J_X(({ auto jo1 = J_X(J_F(this->current)); (bool) (jo1 < J_X(ArrayList_size(J_F(this->lines)))); }))) {
            J_S(J_SET(this->revealed, ((double) J_X(((int32_t) strlen(J_L((J_X(((GDDialogueBox_Line*) J_X(ArrayList_get(J_F(this->lines), J_F(this->current))))))->body)))))));
        }
}


bool GDDialogueBox_typing(GDDialogueBox* this) {
        return J_X(J_X(J_X(J_F(this->open) && J_X(({ auto jo1 = J_X(J_F(this->current)); (bool) (jo1 < J_X(ArrayList_size(J_F(this->lines)))); }))) && J_X(({ auto jo2 = J_X(J_F(this->revealed)); (bool) (jo2 < ((double) J_X(((int32_t) strlen(J_L((J_X(((GDDialogueBox_Line*) J_X(ArrayList_get(J_F(this->lines), J_F(this->current))))))->body)))))); }))));
}


bool GDDialogueBox_waiting(GDDialogueBox* this) {
        return J_X(J_X(J_X(J_X(J_F(this->open) && J_X(!J_X(((typeof(&GDDialogueBox_typing)) java_virtual_method(this, "typing", "typing()", (void*) &GDDialogueBox_typing))(this)))) && J_X(({ auto jo1 = J_X(J_X(J_F(this->current) + 1)); (bool) (jo1 == J_X(ArrayList_size(J_F(this->lines)))); }))) && J_X(!J_X(ArrayList_isEmpty(J_F(this->ids))))));
}


bool GDDialogueBox_isOpen(GDDialogueBox* this) {
        return J_X(J_F(this->open));
}


bool GDDialogueBox_finished(GDDialogueBox* this, int64_t frame) {
        return J_X(J_X(J_F(this->finishedFrame) == frame));
}


bool GDDialogueBox_advanced(GDDialogueBox* this, int64_t frame) {
        return J_X(J_X(J_F(this->advancedFrame) == frame));
}


bool GDDialogueBox_typed(GDDialogueBox* this, int64_t frame) {
        return J_X(J_X(J_F(this->typedFrame) == frame));
}


bool GDDialogueBox_chose(GDDialogueBox* this, int64_t frame) {
        return J_X(J_X(J_F(this->pickedFrame) == frame));
}


const char* GDDialogueBox_picked(GDDialogueBox* this, int64_t frame) {
        return J_X(J_X((J_X(((typeof(&GDDialogueBox_chose)) java_virtual_method(this, "chose", "chose(long|)", (void*) &GDDialogueBox_chose))(this, frame)) ? J_F(this->picked) : "")));
}


const char* GDDialogueBox_focusedChoice(GDDialogueBox* this) {
        return J_X(J_X((J_X(((typeof(&GDDialogueBox_waiting)) java_virtual_method(this, "waiting", "waiting()", (void*) &GDDialogueBox_waiting))(this)) ? J_X(ArrayList_get(J_F(this->ids), J_F(this->focused))) : "")));
}


const char* GDDialogueBox_speaker(GDDialogueBox* this) {
        return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->lines))) ? "" : J_L((J_X(((GDDialogueBox_Line*) J_X(ArrayList_get(J_F(this->lines), J_F(this->current))))))->speaker))));
}


const char* GDDialogueBox_portrait(GDDialogueBox* this) {
        return J_X(J_X((J_X(ArrayList_isEmpty(J_F(this->lines))) ? "" : J_L((J_X(((GDDialogueBox_Line*) J_X(ArrayList_get(J_F(this->lines), J_F(this->current))))))->portrait))));
}


int32_t GDDialogueBox_lineIndex(GDDialogueBox* this) {
        return J_X(J_F(this->current));
}


int32_t GDDialogueBox_lineCount(GDDialogueBox* this) {
        return J_X(J_X(ArrayList_size(J_F(this->lines))));
}


void GDDialogueBox_advance(GDDialogueBox* this, GDInstructionState* state) {
        if (J_X(J_X(!J_F(this->open)) || J_X(ArrayList_isEmpty(J_F(this->lines))))) {
            return;
        }
        if (J_X(((typeof(&GDDialogueBox_typing)) java_virtual_method(this, "typing", "typing()", (void*) &GDDialogueBox_typing))(this))) {
            J_S(((typeof(&GDDialogueBox_skip)) java_virtual_method(this, "skip", "skip()", (void*) &GDDialogueBox_skip))(this));
        } else if (J_X(((typeof(&GDDialogueBox_waiting)) java_virtual_method(this, "waiting", "waiting()", (void*) &GDDialogueBox_waiting))(this))) {
            J_S(J_SET(this->picked, J_X(ArrayList_get(J_F(this->ids), J_F(this->focused)))));
            J_S(J_SET(this->pickedFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
            J_S(((typeof(&GDDialogueBox_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDDialogueBox_clear))(this));
            J_S(J_SET(this->pendingClose, J_F(this->closeAtEnd)));
        } else if (J_X(({ auto jo1 = J_X(J_X(J_F(this->current) + 1)); (bool) (jo1 < J_X(ArrayList_size(J_F(this->lines)))); }))) {
            this->current++;
            J_S(J_SET(this->advancedFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
            J_S(GDDialogueBox_loadLine(this));
        } else {
            J_S(J_SET(this->finishedFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
            J_S(((typeof(&GDDialogueBox_clear)) java_virtual_method(this, "clear", "clear()", (void*) &GDDialogueBox_clear))(this));
            if (J_F(this->closeAtEnd)) {
                J_S(((typeof(&GDDialogueBox_close)) java_virtual_method(this, "close", "close(GDInstructionState|)", (void*) &GDDialogueBox_close))(this, state));
            }
        }
}


void GDDialogueBox_input(GDDialogueBox* this, GDInstructionState* state, GDGameLayer* layer) {
        int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
        if (J_X(J_X(!J_F(this->open)) || J_X(J_F(this->inputFrame) == frame))) {
            return;
        }
        J_S(J_SET(this->inputFrame, frame));
        if (J_F(this->pendingClose)) {
            J_S(((typeof(&GDDialogueBox_close)) java_virtual_method(this, "close", "close(GDInstructionState|)", (void*) &GDDialogueBox_close))(this, state));
            return;
        }
        if (J_X(((typeof(&GDDialogueBox_typing)) java_virtual_method(this, "typing", "typing()", (void*) &GDDialogueBox_typing))(this))) {
            int32_t before = J_X(J_X(java_double_to_int32(J_F(this->revealed))));
            J_S(J_SET(this->revealed, J_X(({ auto jo1 = J_X(J_X(((int32_t) strlen(J_L((J_X(((GDDialogueBox_Line*) J_X(ArrayList_get(J_F(this->lines), J_F(this->current))))))->body))))); JAVA_MIN(jo1, J_X(J_F(this->revealed) + J_X(J_F(this->speed) * J_F(state->dialogueDelta)))); }))));
            if (J_X(J_X(java_double_to_int32(J_F(this->revealed))) > before)) {
                J_S(J_SET(this->typedFrame, frame));
            }
        }
        if (J_X(J_X(J_X(J_X(!J_F(this->controls)) || J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })))) || J_X(!J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_layerVisible)) java_virtual_method(c23_receiver, "layerVisible", "layerVisible(String|)", (void*) &GDInstructionState_layerVisible))(c23_receiver, J_L(J_F(layer->gdObject)->gdLayerName)); })))) || J_X(J_X(frame - J_F(this->openedFrame)) < 2LL))) {
            return;
        }
        if (J_X(J_F(this->escape) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Escape"); })))) {
            J_S(((typeof(&GDDialogueBox_close)) java_virtual_method(this, "close", "close(GDInstructionState|)", (void*) &GDDialogueBox_close))(this, state));
            return;
        }
        if (J_X(((typeof(&GDDialogueBox_waiting)) java_virtual_method(this, "waiting", "waiting()", (void*) &GDDialogueBox_waiting))(this))) {
            if (J_X(({ auto jo2 = J_X(J_X(java_array_length(J_F(this->bounds)))); (bool) (jo2 != J_X(2 + J_X(4 * J_X(ArrayList_size(J_F(this->ids)))))); }))) {
                J_S(GDDialogueBox_choiceBounds(this, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })), J_X(JAVA_ARRAY_NEW(int32_t, 0))));
            }
            int32_t hit = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_F(this->bounds)); })));
            if (hit >= 0) {
                J_S(J_SET(this->focused, hit));
                J_S(((typeof(&GDDialogueBox_advance)) java_virtual_method(this, "advance", "advance(GDInstructionState|)", (void*) &GDDialogueBox_advance))(this, state));
                return;
            }
            if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Up"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "w"); })))) {
                J_S(J_SET(this->focused, J_X(({ auto jo4 = J_X((J_X(J_X(({ auto jo5 = J_X(J_F(this->focused)); jo5 + J_X(ArrayList_size(J_F(this->ids))); })) - 1))); java_int32_remainder(jo4, J_X(ArrayList_size(J_F(this->ids)))); }))));
            } else if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Down"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "s"); })))) {
                J_S(J_SET(this->focused, J_X(({ auto jo3 = J_X((J_X(J_F(this->focused) + 1))); java_int32_remainder(jo3, J_X(ArrayList_size(J_F(this->ids)))); }))));
            }
        } else if (J_X(((bool) (J_F(this->anywhere) ? J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_hasDialogueClick)) java_virtual_method(c23_receiver, "hasDialogueClick", "hasDialogueClick()", (void*) &GDInstructionState_hasDialogueClick))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_clicked)) java_virtual_method(c23_receiver, "clicked", "clicked(GDGameLayer|)", (void*) &GDInstructionState_clicked))(c23_receiver, layer); })))))) {
            J_S(((typeof(&GDDialogueBox_advance)) java_virtual_method(this, "advance", "advance(GDInstructionState|)", (void*) &GDDialogueBox_advance))(this, state));
            return;
        }
        if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Space"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Return"); })))) {
            J_S(((typeof(&GDDialogueBox_advance)) java_virtual_method(this, "advance", "advance(GDInstructionState|)", (void*) &GDDialogueBox_advance))(this, state));
        }
}


static void GDDialogueBox_choiceBounds(GDDialogueBox* this, int32_t originY, int32_t* measured) {
        int32_t width = J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_WIDTH)))));
        int32_t height = J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_HEIGHT)))));
        int32_t margin = J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_SIDE_MARGIN)))));
        int32_t h = J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BUTTON_HEIGHT)))));
        int32_t stack = J_X(J_X(J_X(J_X(ArrayList_size(J_F(this->ids))) * (J_X(h + J_F(this->spacing)))) - J_F(this->spacing)));
        int32_t gap = J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_GAP)))));
        int32_t top = (originY >= stack + gap + 8 ? -stack - gap : height + gap);
        J_VAR(int32_t*, shape, J_X(JAVA_ARRAY_NEW(int32_t, J_X(2 + J_X(4 * J_X(ArrayList_size(J_F(this->ids))))))));
        J_S(J_SET((*JAVA_AT(shape, 0)), width));
        J_S(J_SET((*JAVA_AT(shape, 1)), height));
        int32_t widest = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (measured));
            const int32_t java_length_7 = java_array_length(java_iterable_7);
            for (int32_t java_index_7 = 0; java_index_7 < java_length_7; java_index_7++) {
                int32_t label = ((int32_t*) java_iterable_7)[java_index_7];
            J_S(widest = J_X(JAVA_MAX(widest, label)));
            }
        }
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->ids)))); i++) {
            int32_t w = J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BUTTON_WIDTH)))));
            if (J_X(J_X(i < J_X(java_array_length(measured))) && J_X(java_string_startsWith(J_F(this->widthMode), "Fit to")))) {
                int32_t text = J_X(J_X((J_X(java_string_equals(J_F(this->widthMode), "Fit to each label")) ? J_F((*JAVA_AT(measured, i))) : widest)));
                J_S(w = J_X(JAVA_MIN(width - 2 * margin, J_X(JAVA_MAX(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_MINIMUM_WIDTH)))), text + h)))));
            }
            int32_t start = 2 + i * 4;
            J_S(J_SET((*JAVA_AT(shape, start)), width - margin - w));
            J_S(J_SET((*JAVA_AT(shape, start + 1)), J_X(top + J_X(i * (J_X(h + J_F(this->spacing)))))));
            J_S(J_SET((*JAVA_AT(shape, start + 2)), w));
            J_S(J_SET((*JAVA_AT(shape, start + 3)), h));
        }
        J_S(J_SET(this->bounds, shape));
}


static void GDDialogueBox_layoutBodyText(GDDialogueBox* this, const char* text, Font* font, int32_t width) {
        J_S(ArrayList_clear(J_F(this->starts)));
        J_S(ArrayList_clear(J_F(this->ends)));
        int32_t first = 0;
        while (J_X(first < J_X(((int32_t) strlen(text))))) {
            int32_t end = first;
            int32_t space = -1;
            while (J_X(J_X(end < J_X(((int32_t) strlen(text)))) && J_X(J_X(java_string_charAt(text, end)) != u'\n'))) {
                if (J_X(end > first && J_X(J_X(({ void* c23_receiver = (void*) (font); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, J_X(java_substring(text, first, end + 1))); })) > width))) {
                    break;
                }
                if (J_X(J_X(java_string_charAt(text, end)) == u' ')) {
                    space = end;
                }
                end++;
            }
            if (J_X(J_X(J_X(end < J_X(((int32_t) strlen(text)))) && J_X(J_X(java_string_charAt(text, end)) != u'\n')) && space > first)) {
                end = space;
            }
            J_S(ArrayList_add(J_F(this->starts), first));
            J_S(ArrayList_add(J_F(this->ends), end));
            first = end;
            while (J_X(J_X(first < J_X(((int32_t) strlen(text)))) && J_X(J_X(java_string_charAt(text, first)) == u' '))) {
                first++;
            }
            if (J_X(J_X(first < J_X(((int32_t) strlen(text)))) && J_X(J_X(java_string_charAt(text, first)) == u'\n'))) {
                first++;
            }
        }
}


void GDDialogueBox_paint(GDDialogueBox* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) {
        if (J_X(J_X(J_X(J_X(!J_F(this->open)) || J_X(ArrayList_isEmpty(J_F(this->lines)))) || width <= 0) || height <= 0)) {
            return;
        }
        J_VAR(GDDialogueBox_Line*, line, J_X(ArrayList_get(J_F(this->lines), J_F(this->current))));
        J_VAR(Font*, previous, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        double sx = J_X(J_X(((double) width) / ((double) J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_WIDTH)))))));
        double sy = J_X(J_X(((double) height) / ((double) J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_HEIGHT)))))));
        bool hasPortrait = J_X(J_X(J_X(J_F(this->portrait) && J_X(!J_X(JAVA_CALL_AS(bool, J_F(line->portrait), "isEmpty")))) && J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_FULL_LEFT)))) < J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BODY_LEFT)))))));
        int32_t left = J_X(J_X((hasPortrait ? J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BODY_LEFT)))) : J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_FULL_LEFT)))))));
        int32_t textWidth = J_X(J_X(JAVA_MAX(1, J_X(java_double_to_int32((J_X(((double) (J_X(J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BODY_WIDTH)))) + J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BODY_LEFT))))) - left))) * sx)))))));
        int32_t top = J_X(J_X(y + J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_BODY_TOP))))) * sy))))));
        int32_t accent = J_X(J_X((J_X(J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_WIDTH)))) > 800) ? 0x296451 : 0x246181)));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_VAR(Font*, normal, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_PLAIN), J_X(JAVA_MAX(10, height / 11)))));
            J_VAR(Font*, bold, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), J_X(JAVA_MAX(10, height / 11)))));
            if (J_F(this->layoutDirty)) {
                J_S(GDDialogueBox_layoutBodyText(this, J_F(line->body), normal, textWidth));
                J_VAR(int32_t*, widths, J_X(JAVA_ARRAY_NEW(int32_t, J_X(ArrayList_size(J_F(this->labels))))));
                for (int32_t i = 0; J_X(i < J_X(java_array_length(widths))); i++) {
                    J_S(J_SET((*JAVA_AT(widths, i)), J_X(java_double_to_int32(J_X(ceil(J_X(((double) J_X(({ void* c23_receiver = (void*) (bold); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, J_X(ArrayList_get(J_F(this->labels), i))); }))) / sx)))))));
                }
                J_S(GDDialogueBox_choiceBounds(this, J_X(java_double_to_int32((((double) y) / sy))), widths));
                J_S(J_SET(this->layoutDirty, false));
            }
            J_S(GDSettingsDialog_box(graphics, x, y + height / 8, width, height * 7 / 8, accent));
            J_S(GDSettingsDialog_box(graphics, x + 4, y + height / 8 + 4, width - 8, height * 7 / 8 - 8, 0x162338));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, bold); }));
            if (J_X(!J_X(((J_F(line->speaker))[0] == '\0')))) {
                int32_t plate = J_X(J_X(JAVA_MIN(width * 4 / 5, J_X(JAVA_MAX(width / 4, J_X(J_X(({ void* c23_receiver = (void*) (bold); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, J_F(line->speaker)); })) + 40))))));
                J_S(GDSettingsDialog_box(graphics, x + width / 16, y, plate, height / 4, accent));
                J_S(GDSettingsDialog_center(graphics, J_F(line->speaker), x + width / 16 + plate / 2, y + height / 8));
            }
            if (hasPortrait) {
                int32_t inset = J_X(J_X(x + J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_FULL_LEFT))))) * sx))))));
                int32_t size = J_X(J_X(J_X(java_double_to_int32((J_X(((double) (J_X(left - J_L((*JAVA_AT(J_F(this->style), J_F(GDDialogueBox_FULL_LEFT))))))) * sx)))) - 14));
                J_S(GDSettingsDialog_box(graphics, inset, top, size, size, accent));
                J_S(GDSettingsDialog_center(graphics, J_F(line->portrait), inset + size / 2, top + size / 2));
            }
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, normal); }));
            for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->starts)))); i++) {
                int32_t start = J_X(J_X(((int32_t) java_unbox_int64(J_X(ArrayList_get(J_F(this->starts), i))))));
                int32_t end = J_X(J_X(({ auto jo1 = J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(ArrayList_get(J_F(this->ends), i)))))); JAVA_MIN(jo1, J_X(java_double_to_int32(J_F(this->revealed)))); })));
                if (end <= start) {
                    continue;
                }
                J_S(({ auto jo2 = J_X(J_X(java_substring(J_F(line->body), start, end))); GDSettingsDialog_text(graphics, jo2, J_X(x + J_X(java_double_to_int32((((double) left) * sx)))), J_X(({ auto jo3 = J_X(J_X(top + J_X(i * J_X(({ void* c23_receiver = (void*) (normal); ((typeof(&Font_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Font_getHeight))(c23_receiver); }))))); jo3 + J_X(J_X(({ void* c23_receiver = (void*) (normal); ((typeof(&Font_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Font_getHeight))(c23_receiver); })) / 2); })), 0xffffff); }));
            }
            if (J_X(((typeof(&GDDialogueBox_waiting)) java_virtual_method(this, "waiting", "waiting()", (void*) &GDDialogueBox_waiting))(this))) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, bold); }));
                for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->ids)))); i++) {
                    int32_t start = 2 + 4 * i;
                    int32_t bx = J_X(J_X(x + J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->bounds), start)))) * sx))))));
                    int32_t by = J_X(J_X(y + J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->bounds), start + 1)))) * sy))))));
                    int32_t w = J_X(J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->bounds), start + 2)))) * sx)))));
                    int32_t h = J_X(J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->bounds), start + 3)))) * sy)))));
                    J_S(GDSettingsDialog_box(graphics, bx, by, w, h, J_X((J_X(i == J_F(this->focused)) ? 0x8c5b26 : accent))));
                    J_S(GDSettingsDialog_center(graphics, J_X(ArrayList_get(J_F(this->labels), i)), bx + w / 2, by + h / 2));
                }
            } else if (J_X(!J_X(((typeof(&GDDialogueBox_typing)) java_virtual_method(this, "typing", "typing()", (void*) &GDDialogueBox_typing))(this)))) {
                J_S(GDSettingsDialog_text(graphics, ">", x + width - 46, y + height - 34, 0xffdc84));
            }
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, previous); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry1);
        }
}


JAVA_REFS_OF(GDDialogueBox_Line, nullptr, JAVA_FIELD_OFFSET(GDDialogueBox_Line, speaker), JAVA_FIELD_OFFSET(GDDialogueBox_Line, body), JAVA_FIELD_OFFSET(GDDialogueBox_Line, portrait), -1);

    

static void GDDialogueBox_Line_staticInitBody(void) {
}

void GDDialogueBox_Line_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDialogueBox$Line", GDDialogueBox_Line_staticInitBody);
}

void GDDialogueBox_Line_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDialogueBox_Line", nullptr);
    java_register_class_name("GDDialogueBox_Line", "org.allbinary.game.canvas.GDDialogueBox$Line");
    registered = true;
}

static void GDDialogueBox_Line_initFields(GDDialogueBox_Line* this) {
        
        
        
}
    

    void GDDialogueBox_Line_init(GDDialogueBox_Line* this, const char* speaker, const char* body, const char* portrait) {
    GDDialogueBox_Line_register();
    GDDialogueBox_Line_staticInit();
        GDDialogueBox_Line_initFields(this);
            J_S(J_SET(this->speaker, speaker));
            J_S(J_SET(this->body, body));
            J_S(J_SET(this->portrait, portrait));
    }

    GDDialogueBox_Line* GDDialogueBox_Line_new(const char* speaker, const char* body, const char* portrait) {
        GDDialogueBox_Line* this = JAVA_NEW(GDDialogueBox_Line);
        GDDialogueBox_Line_init(this, speaker, body, portrait);
        return this;
    }

