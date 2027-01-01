// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDRoomCamera.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


JAVA_REFS_OF(GDRoomCamera, nullptr, JAVA_FIELD_OFFSET(GDRoomCamera, active), JAVA_FIELD_OFFSET(GDRoomCamera, centerX), JAVA_FIELD_OFFSET(GDRoomCamera, centerY), JAVA_FIELD_OFFSET(GDRoomCamera, changed), JAVA_FIELD_OFFSET(GDRoomCamera, moving), JAVA_FIELD_OFFSET(GDRoomCamera, zooming), -1);



static double GDRoomCamera_target(double position, int32_t start, int32_t size, int32_t view, double margin);


static void GDRoomCamera_staticInitBody(void) {
}

void GDRoomCamera_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDRoomCamera", GDRoomCamera_staticInitBody);
}

void GDRoomCamera_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRoomCamera", nullptr);
    java_register_class_name("GDRoomCamera", "org.allbinary.game.canvas.GDRoomCamera");
    java_register_method("GDRoomCamera", "<new>", (void*) GDRoomCamera_new);
    java_register_method("GDRoomCamera", "reset", (void*) GDRoomCamera_reset);
    java_register_method("GDRoomCamera", "reset()", (void*) GDRoomCamera_reset);
    java_register_method("GDRoomCamera", "reset@1", (void*) GDRoomCamera_reset);
    java_register_method("GDRoomCamera", "follow", (void*) GDRoomCamera_follow);
    java_register_method("GDRoomCamera", "follow(GDInstructionState|ArrayList|GDObject|String|double|double|double|double|int|int|)", (void*) GDRoomCamera_follow);
    java_register_method("GDRoomCamera", "follow@11", (void*) GDRoomCamera_follow);
    registered = true;
}

static void GDRoomCamera_initFields(GDRoomCamera* this) {
    J_S(J_SET(this->active, J_X(ArrayList_new())));
    
    
    
    
    
}

void GDRoomCamera_init(GDRoomCamera* this) {
    GDRoomCamera_register();
    GDRoomCamera_staticInit();
    GDRoomCamera_initFields(this);
}

GDRoomCamera* GDRoomCamera_new(void) {
    GDRoomCamera* this = JAVA_NEW(GDRoomCamera);
    GDRoomCamera_init(this);
    return this;
}


void GDRoomCamera_reset(GDRoomCamera* this) {
        J_S(ArrayList_clear(J_F(this->active)));
        J_S(J_SET(this->changed, false));
        J_S(J_SET(this->moving, false));
        J_S(J_SET(this->zooming, false));
}


static double GDRoomCamera_target(double position, int32_t start, int32_t size, int32_t view, double margin) {
    GDRoomCamera_staticInit();
        if (((double) size) + 2.0 * margin <= ((double) view)) {
            return ((double) start) + ((double) size) * 0.5;
        }
        return J_X(J_X(JAVA_MAX(((double) start) - margin + ((double) view) * 0.5, J_X(JAVA_MIN(position, ((double) (start + size)) + margin - ((double) view) * 0.5)))));
}


// throws Exception
void GDRoomCamera_follow(GDRoomCamera* this, GDInstructionState* state, ArrayList* rooms, GDObject* trigger, const char* camera, double speed, double maxZoom, double minZoom, double margin, int32_t width, int32_t height) {
        J_S(J_SET(this->changed, false));
        J_S(J_SET(this->moving, false));
        J_S(J_SET(this->zooming, false));
        int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (trigger); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })));
        int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (trigger); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })));
        {
            J_VAR(void*, java_iterable_7, (void*) (rooms));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_VAR(GDObject*, room, J_F(layer->gdObject));
            if (J_X(J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(x < J_X(({ void* c23_receiver = (void*) (room); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })))) || J_X(x >= J_X(J_X(({ void* c23_receiver = (void*) (room); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_F(room->width)))) || J_X(y < J_X(({ void* c23_receiver = (void*) (room); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))) || J_X(y >= J_X(J_X(({ void* c23_receiver = (void*) (room); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_F(room->height))))) {
                continue;
            }
            if (J_X(ArrayList_isEmpty(J_F(this->active)))) {
                J_S(J_SET(this->centerX, J_X(((double) J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, camera); }))) + ((double) width) * 0.5)));
                J_S(J_SET(this->centerY, J_X(((double) J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, camera); }))) + ((double) height) * 0.5)));
            } else if (J_X(J_X(ArrayList_get(J_F(this->active), 0)) != layer)) {
                J_S(J_SET(this->changed, true));
            }
            J_S(ArrayList_clear(J_F(this->active)));
            J_S(ArrayList_add(J_F(this->active), layer));
            double goalX = J_X(J_X(GDRoomCamera_target(x, J_X(({ void* c23_receiver = (void*) (room); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })), J_F(room->width), width, margin)));
            double goalY = J_X(J_X(GDRoomCamera_target(y, J_X(({ void* c23_receiver = (void*) (room); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })), J_F(room->height), height, margin)));
            double fit = J_X(J_X(JAVA_MIN(J_X(((double) width) / (J_X(((double) J_F(room->width)) + 2.0 * margin))), J_X(((double) height) / (J_X(((double) J_F(room->height)) + 2.0 * margin))))));
            double goalZoom = J_X(J_X(JAVA_MAX(minZoom, J_X(JAVA_MIN((maxZoom > 0.0 ? maxZoom : 1), fit)))));
            double ratio = (speed > 0.0 ? speed : 0.1);
            double zoom = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, camera); })));
            double nextZoom = J_X(J_X(J_X(ceil((zoom + (goalZoom - zoom) * ratio) * 1000.0)) / 1000.0));
            double nextX = J_X(J_X(J_X(ceil(J_X((J_X(J_F(this->centerX) + J_X((J_X(goalX - J_F(this->centerX))) * ratio))) * 100.0))) / 100.0));
            double nextY = J_X(J_X(J_X(ceil(J_X((J_X(J_F(this->centerY) + J_X((J_X(goalY - J_F(this->centerY))) * ratio))) * 100.0))) / 100.0));
            J_S(J_SET(this->moving, J_X(J_X(nextX != J_F(this->centerX)) || J_X(nextY != J_F(this->centerY)))));
            J_S(J_SET(this->zooming, nextZoom != zoom));
            J_S(J_SET(this->centerX, nextX));
            J_S(J_SET(this->centerY, nextY));
            J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_easeView)) java_virtual_method(c23_receiver, "easeView", "easeView(String|double|double|double|double|)", (void*) &GDInstructionState_easeView))(c23_receiver, camera, nextX - ((double) width) * 0.5, nextY - ((double) height) * 0.5, nextZoom, 1); }));
            return;
            }
        }
}

