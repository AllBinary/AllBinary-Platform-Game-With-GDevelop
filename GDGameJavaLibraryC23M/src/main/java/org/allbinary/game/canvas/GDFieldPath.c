// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDFieldPath.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDMarchingField.h"
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"


JAVA_REFS_OF(GDFieldPath, nullptr, JAVA_FIELD_OFFSET(GDFieldPath, width), JAVA_FIELD_OFFSET(GDFieldPath, height), JAVA_FIELD_OFFSET(GDFieldPath, minimumLength), JAVA_FIELD_OFFSET(GDFieldPath, x), JAVA_FIELD_OFFSET(GDFieldPath, y), JAVA_FIELD_OFFSET(GDFieldPath, count), JAVA_FIELD_OFFSET(GDFieldPath, frame), JAVA_FIELD_OFFSET(GDFieldPath, length), JAVA_FIELD_OFFSET(GDFieldPath, start), JAVA_FIELD_OFFSET(GDFieldPath, vertex), JAVA_FIELD_OFFSET(GDFieldPath, done), JAVA_FIELD_OFFSET(GDFieldPath, drawing), JAVA_FIELD_OFFSET(GDFieldPath, hitX), JAVA_FIELD_OFFSET(GDFieldPath, hitY), -1);



static void GDFieldPath_append(GDFieldPath* this, double x, double y);




static bool GDFieldPath_crossed(GDFieldPath* this);




static void GDFieldPath_staticInitBody(void) {
}

void GDFieldPath_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDFieldPath", GDFieldPath_staticInitBody);
}

void GDFieldPath_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFieldPath", nullptr);
    java_register_class_name("GDFieldPath", "org.allbinary.game.canvas.GDFieldPath");
    java_register_method("GDFieldPath", "append", (void*) GDFieldPath_append);
    java_register_method("GDFieldPath", "append(double|double|)", (void*) GDFieldPath_append);
    java_register_method("GDFieldPath", "append@3", (void*) GDFieldPath_append);
    java_register_method("GDFieldPath", "reset", (void*) GDFieldPath_reset);
    java_register_method("GDFieldPath", "reset(boolean|double|double|)", (void*) GDFieldPath_reset);
    java_register_method("GDFieldPath", "reset@4", (void*) GDFieldPath_reset);
    java_register_method("GDFieldPath", "step", (void*) GDFieldPath_step);
    java_register_method("GDFieldPath", "step(long|boolean|double|double|)", (void*) GDFieldPath_step);
    java_register_method("GDFieldPath", "step@5", (void*) GDFieldPath_step);
    java_register_method("GDFieldPath", "condition", (void*) GDFieldPath_condition);
    java_register_method("GDFieldPath", "condition(String|)", (void*) GDFieldPath_condition);
    java_register_method("GDFieldPath", "condition@2", (void*) GDFieldPath_condition);
    java_register_method("GDFieldPath", "crossed", (void*) GDFieldPath_crossed);
    java_register_method("GDFieldPath", "crossed()", (void*) GDFieldPath_crossed);
    java_register_method("GDFieldPath", "crossed@1", (void*) GDFieldPath_crossed);
    java_register_method("GDFieldPath", "intersects", (void*) GDFieldPath_intersects);
    java_register_method("GDFieldPath", "intersects(GDMarchingField|double|double|)", (void*) GDFieldPath_intersects);
    java_register_method("GDFieldPath", "intersects@4", (void*) GDFieldPath_intersects);
    java_register_method("GDFieldPath", "deposit", (void*) GDFieldPath_deposit);
    java_register_method("GDFieldPath", "deposit(GDMarchingField|)", (void*) GDFieldPath_deposit);
    java_register_method("GDFieldPath", "deposit@2", (void*) GDFieldPath_deposit);
    java_register_method("GDFieldPath", "display", (void*) GDFieldPath_display);
    java_register_method("GDFieldPath", "display(GDGameLayer|double|double|)", (void*) GDFieldPath_display);
    java_register_method("GDFieldPath", "display@4", (void*) GDFieldPath_display);
    registered = true;
}

static void GDFieldPath_initFields(GDFieldPath* this) {
    
    
    
    J_S(J_SET(this->x, J_X(JAVA_ARRAY_NEW(double, 32))));
    J_S(J_SET(this->y, J_X(JAVA_ARRAY_NEW(double, 32))));
    
    J_S(J_SET(this->frame, ((int64_t) (-1))));
    
    
    
    
    
    
    
}


void GDFieldPath_init(GDFieldPath* this, double width, double height, double minimumLength) {
    GDFieldPath_register();
    GDFieldPath_staticInit();
    GDFieldPath_initFields(this);
        J_S(J_SET(this->width, J_X(JAVA_MAX(1, width))));
        J_S(J_SET(this->height, J_X(JAVA_MAX(1, height))));
        J_S(J_SET(this->minimumLength, minimumLength));
}

GDFieldPath* GDFieldPath_new(double width, double height, double minimumLength) {
    GDFieldPath* this = JAVA_NEW(GDFieldPath);
    GDFieldPath_init(this, width, height, minimumLength);
    return this;
}


static void GDFieldPath_append(GDFieldPath* this, double x, double y) {
        if (J_X(J_F(this->count) == J_X(java_array_length(J_F(this->x))))) {
            J_S(J_SET(this->x, J_X(Arrays_copyOf(J_F(this->x), J_X(J_F(this->count) * 2)))));
            J_S(J_SET(this->y, J_X(Arrays_copyOf(J_F(this->y), J_X(J_F(this->count) * 2)))));
        }
        if (J_X(J_F(this->count) > 0)) {
            J_S(this->length = JAVA_NARROW(this->length, this->length + (J_X(hypot(J_X(J_L((*JAVA_AT(J_F(this->x), J_X(J_F(this->count) - 1)))) - x), J_X(J_L((*JAVA_AT(J_F(this->y), J_X(J_F(this->count) - 1)))) - y))))));
        }
        J_S(J_SET((*JAVA_AT(J_F(this->x), J_F(this->count))), x));
        J_S(J_SET((*JAVA_AT(J_F(this->y), J_F(this->count))), y));
        this->count++;
}


void GDFieldPath_reset(GDFieldPath* this, bool down, double x, double y) {
        J_S(J_SET(this->start, false));
        J_S(J_SET(this->vertex, false));
        J_S(J_SET(this->done, false));
        J_S(J_SET(this->drawing, down));
        J_S(J_SET(this->count, 0));
        J_S(J_SET(this->length, 0));
        if (down) {
            J_S(GDFieldPath_append(this, x, y));
        }
}


bool GDFieldPath_step(GDFieldPath* this, int64_t frame, bool down, double x, double y) {
        if (J_X(J_F(this->frame) == frame)) {
            return false;
        }
        J_S(J_SET(this->frame, frame));
        J_S(J_SET(this->start, false));
        J_S(J_SET(this->vertex, false));
        J_S(J_SET(this->done, false));
        if (J_X(J_X(!J_F(this->drawing)) && down)) {
            J_S(((typeof(&GDFieldPath_reset)) java_virtual_method(this, "reset", "reset(boolean|double|double|)", (void*) &GDFieldPath_reset))(this, true, x, y));
            J_S(J_SET(this->start, true));
        } else if (J_F(this->drawing)) {
            int32_t last = J_X(J_X(J_F(this->count) - 1));
            if (J_X(J_X(J_X(floor(J_X(x / J_F(this->width)))) != J_X(floor(J_X(J_L((*JAVA_AT(J_F(this->x), last))) / J_F(this->width))))) || J_X(J_X(floor(J_X(y / J_F(this->height)))) != J_X(floor(J_X(J_L((*JAVA_AT(J_F(this->y), last))) / J_F(this->height))))))) {
                J_S(GDFieldPath_append(this, x, y));
                J_S(J_SET(this->vertex, true));
            }
            if (!down) {
                J_S(J_SET(this->drawing, false));
                J_S(J_SET(this->done, J_X(((double) J_F(this->length)) >= J_F(this->minimumLength))));
                J_S(J_SET(this->vertex, false));
            }
        }
        return true;
}


bool GDFieldPath_condition(GDFieldPath* this, const char* type) {
        if (J_X(java_string_endsWith(type, "::PathIsStarted"))) {
            return J_X(J_F(this->start));
        }
        if (J_X(java_string_endsWith(type, "::VertexIsAdded"))) {
            return J_X(J_F(this->vertex));
        }
        if (J_X(java_string_endsWith(type, "::PathIsDone"))) {
            return J_X(J_F(this->done));
        }
        if (J_X(java_string_endsWith(type, "::IsDrawingPath"))) {
            return J_X(J_F(this->drawing));
        }
        if (J_X(java_string_endsWith(type, "::PathIsLongEnough"))) {
            return J_X(J_X(((double) J_F(this->length)) >= J_F(this->minimumLength)));
        }
        if (J_X(java_string_endsWith(type, "::HasIntersection"))) {
            return J_X(J_X(GDFieldPath_crossed(this)));
        }
        return false;
}


static bool GDFieldPath_crossed(GDFieldPath* this) {
        int32_t last = J_X(J_X(J_F(this->count) - 1));
        if (last < 3) {
            return false;
        }
        double ax = J_X(J_L((*JAVA_AT(J_F(this->x), last - 1))));
        double ay = J_X(J_L((*JAVA_AT(J_F(this->y), last - 1))));
        double dx = J_X(J_X(J_L((*JAVA_AT(J_F(this->x), last))) - ax));
        double dy = J_X(J_X(J_L((*JAVA_AT(J_F(this->y), last))) - ay));
        for (int32_t i = 1; i < last - 1; i++) {
            double ex = J_X(J_X(J_L((*JAVA_AT(J_F(this->x), i))) - J_L((*JAVA_AT(J_F(this->x), i - 1)))));
            double ey = J_X(J_X(J_L((*JAVA_AT(J_F(this->y), i))) - J_L((*JAVA_AT(J_F(this->y), i - 1)))));
            double divisor = dx * ey - dy * ex;
            if (divisor == 0.0) {
                continue;
            }
            double ux = J_X(J_X(J_L((*JAVA_AT(J_F(this->x), i - 1))) - ax));
            double uy = J_X(J_X(J_L((*JAVA_AT(J_F(this->y), i - 1))) - ay));
            double t = (ux * ey - uy * ex) / divisor;
            double u = (ux * dy - uy * dx) / divisor;
            if (t >= 0.0 && t <= 1.0 && u >= 0.0 && u <= 1.0) {
                J_S(J_SET(this->hitX, ax + t * dx));
                J_S(J_SET(this->hitY, ay + t * dy));
                return true;
            }
        }
        return false;
}


bool GDFieldPath_intersects(GDFieldPath* this, GDMarchingField* field, double x, double y) {
        for (int32_t i = 0; J_X(i <= J_F(this->count)); i++) {
            double px = J_X(J_X((J_X(i == J_F(this->count)) ? x : J_L((*JAVA_AT(J_F(this->x), i))))));
            double py = J_X(J_X((J_X(i == J_F(this->count)) ? y : J_L((*JAVA_AT(J_F(this->y), i))))));
            if (J_X(({ void* c23_receiver = (void*) (field); ((typeof(&GDMarchingField_contains)) java_virtual_method(c23_receiver, "contains", "contains(double|double|)", (void*) &GDMarchingField_contains))(c23_receiver, px, py); }))) {
                J_S(J_SET(this->hitX, px));
                J_S(J_SET(this->hitY, py));
                return true;
            }
        }
        return false;
}


void GDFieldPath_deposit(GDFieldPath* this, GDMarchingField* field) {
        for (int32_t i = 1; J_X(i < J_F(this->count)); i++) {
            J_S(({ void* c23_receiver = (void*) (field); ((typeof(&GDMarchingField_stroke8)) java_virtual_method(c23_receiver, "stroke@8", "stroke(double|double|double|double|double|double|boolean|)", (void*) &GDMarchingField_stroke8))(c23_receiver, J_L((*JAVA_AT(J_F(this->x), i - 1))), J_L((*JAVA_AT(J_F(this->y), i - 1))), J_L((*JAVA_AT(J_F(this->x), i))), J_L((*JAVA_AT(J_F(this->y), i))), 10, 1.5, false); }));
        }
}


void GDFieldPath_display(GDFieldPath* this, GDGameLayer* layer, double x, double y) {
        if (J_X(!(J_X(java_instanceof(J_F(layer->primitiveDrawing), "GDPrimitiveDrawing"))))) {
            return;
        }
        J_VAR(GDPrimitiveDrawing*, painter, J_X(((GDPrimitiveDrawing*) J_F(layer->primitiveDrawing))));
        J_S(({ void* c23_receiver = (void*) (painter); ((typeof(&GDPrimitiveDrawing_clearShapes)) java_virtual_method(c23_receiver, "clearShapes", "clearShapes()", (void*) &GDPrimitiveDrawing_clearShapes))(c23_receiver); }));
        if (J_X(!J_F(this->drawing))) {
            return;
        }
        for (int32_t i = 1; J_X(i <= J_F(this->count)); i++) {
            double px = J_X(J_X((J_X(i == J_F(this->count)) ? x : J_L((*JAVA_AT(J_F(this->x), i))))));
            double py = J_X(J_X((J_X(i == J_F(this->count)) ? y : J_L((*JAVA_AT(J_F(this->y), i))))));
            J_S(({ auto jo1 = J_X(J_X(({ auto jo4 = J_X(J_X(java_double_to_int32(J_L((*JAVA_AT(J_F(this->x), i - 1)))))); jo4 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); }))); auto jo2 = J_X(J_X(({ auto jo5 = J_X(J_X(java_double_to_int32(J_L((*JAVA_AT(J_F(this->y), i - 1)))))); jo5 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); }))); auto jo3 = J_X(J_X(J_X(java_double_to_int32(px)) - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })))); ({ void* c23_receiver = (void*) (painter); ((typeof(&GDPrimitiveDrawing_draw)) java_virtual_method(c23_receiver, "draw", "draw(boolean|int|int|int|int|int|)", (void*) &GDPrimitiveDrawing_draw))(c23_receiver, false, jo1, jo2, jo3, J_X(J_X(java_double_to_int32(py)) - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))), 4); }); }));
        }
}

