// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDRectanglePath.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


GDRectanglePath* GDRectanglePath_EMPTY;
JAVA_REFS_OF(GDRectanglePath, nullptr, JAVA_FIELD_OFFSET(GDRectanglePath, left), JAVA_FIELD_OFFSET(GDRectanglePath, right), JAVA_FIELD_OFFSET(GDRectanglePath, top), JAVA_FIELD_OFFSET(GDRectanglePath, bottom), JAVA_FIELD_OFFSET(GDRectanglePath, horizontal), JAVA_FIELD_OFFSET(GDRectanglePath, vertical), JAVA_FIELD_OFFSET(GDRectanglePath, progress), JAVA_FIELD_OFFSET(GDRectanglePath, easing), JAVA_FIELD_OFFSET(GDRectanglePath, previousX), JAVA_FIELD_OFFSET(GDRectanglePath, previousY), JAVA_FIELD_OFFSET(GDRectanglePath, clockwise), -1);




static double GDRectanglePath_duration(GDRectanglePath* this);



static int32_t GDRectanglePath_edge(GDRectanglePath* this);





static double GDRectanglePath_ease(GDRectanglePath* this, double t);


static void GDRectanglePath_staticInitBody(void) {
    J_S(J_SET(GDRectanglePath_EMPTY, J_X(GDRectanglePath_new())));
}

void GDRectanglePath_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDRectanglePath", GDRectanglePath_staticInitBody);
}

void GDRectanglePath_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRectanglePath", nullptr);
    java_register_class_name("GDRectanglePath", "org.allbinary.game.layer.GDRectanglePath");
    java_register_method("GDRectanglePath", "<new>", (void*) GDRectanglePath_new);
    java_register_method("GDRectanglePath", "duration", (void*) GDRectanglePath_duration);
    java_register_method("GDRectanglePath", "duration()", (void*) GDRectanglePath_duration);
    java_register_method("GDRectanglePath", "duration@1", (void*) GDRectanglePath_duration);
    java_register_method("GDRectanglePath", "nearestCorner", (void*) GDRectanglePath_nearestCorner);
    java_register_method("GDRectanglePath", "nearestCorner(double|double|)", (void*) GDRectanglePath_nearestCorner);
    java_register_method("GDRectanglePath", "nearestCorner@3", (void*) GDRectanglePath_nearestCorner);
    java_register_method("GDRectanglePath", "corner", (void*) GDRectanglePath_corner);
    java_register_method("GDRectanglePath", "corner(String|)", (void*) GDRectanglePath_corner);
    java_register_method("GDRectanglePath", "corner@2", (void*) GDRectanglePath_corner);
    java_register_method("GDRectanglePath", "edge", (void*) GDRectanglePath_edge);
    java_register_method("GDRectanglePath", "edge()", (void*) GDRectanglePath_edge);
    java_register_method("GDRectanglePath", "edge@1", (void*) GDRectanglePath_edge);
    java_register_method("GDRectanglePath", "matches", (void*) GDRectanglePath_matches);
    java_register_method("GDRectanglePath", "matches(String|)", (void*) GDRectanglePath_matches);
    java_register_method("GDRectanglePath", "matches@2", (void*) GDRectanglePath_matches);
    java_register_method("GDRectanglePath", "value", (void*) GDRectanglePath_value);
    java_register_method("GDRectanglePath", "value(String|)", (void*) GDRectanglePath_value);
    java_register_method("GDRectanglePath", "value@2", (void*) GDRectanglePath_value);
    java_register_method("GDRectanglePath", "toggle", (void*) GDRectanglePath_toggle);
    java_register_method("GDRectanglePath", "toggle()", (void*) GDRectanglePath_toggle);
    java_register_method("GDRectanglePath", "toggle@1", (void*) GDRectanglePath_toggle);
    java_register_method("GDRectanglePath", "set", (void*) GDRectanglePath_set);
    java_register_method("GDRectanglePath", "set(String|double|)", (void*) GDRectanglePath_set);
    java_register_method("GDRectanglePath", "set@3", (void*) GDRectanglePath_set);
    java_register_method("GDRectanglePath", "ease", (void*) GDRectanglePath_ease);
    java_register_method("GDRectanglePath", "ease(double|)", (void*) GDRectanglePath_ease);
    java_register_method("GDRectanglePath", "ease@2", (void*) GDRectanglePath_ease);
    java_register_method("GDRectanglePath", "step", (void*) GDRectanglePath_step);
    java_register_method("GDRectanglePath", "step(GDGameLayer|long|)", (void*) GDRectanglePath_step);
    java_register_method("GDRectanglePath", "step@3", (void*) GDRectanglePath_step);
    registered = true;
}

static void GDRectanglePath_initFields(GDRectanglePath* this) {
    
    
    
    
    
    
    
    J_S(J_SET(this->easing, ""));
    
    
    
}


void GDRectanglePath_init(GDRectanglePath* this) {
    GDRectanglePath_register();
    GDRectanglePath_staticInit();
    GDRectanglePath_initFields(this);
}

GDRectanglePath* GDRectanglePath_new(void) {
    GDRectanglePath* this = JAVA_NEW(GDRectanglePath);
    GDRectanglePath_init(this);
    return this;
}


void GDRectanglePath_init8(GDRectanglePath* this, GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, const char* corner, const char* easing) {
    GDRectanglePath_register();
    GDRectanglePath_staticInit();
    GDRectanglePath_initFields(this);
        J_S(J_SET(this->previousX, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))));
        J_S(J_SET(this->previousY, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))));
        J_S(J_SET(this->left, J_X(({ auto jo1 = J_X(J_F(this->previousX)); jo1 - (J_X((J_X((strstr(corner, "right") != nullptr)) ? width : 0))); }))));
        J_S(J_SET(this->top, J_X(J_F(this->previousY) - (J_X((J_X(java_string_startsWith(corner, "Bottom")) ? height : 0))))));
        J_S(J_SET(this->right, J_X(J_F(this->left) + width)));
        J_S(J_SET(this->bottom, J_X(J_F(this->top) + height)));
        J_S(J_SET(this->horizontal, J_X(JAVA_MAX(0.001, horizontal))));
        J_S(J_SET(this->vertical, J_X(JAVA_MAX(0.001, vertical))));
        J_S(J_SET(this->clockwise, clockwise));
        J_S(J_SET(this->easing, easing));
        J_S(((typeof(&GDRectanglePath_corner)) java_virtual_method(this, "corner", "corner(String|)", (void*) &GDRectanglePath_corner))(this, corner));
}

GDRectanglePath* GDRectanglePath_new8(GDGameLayer* layer, double width, double height, double horizontal, double vertical, bool clockwise, const char* corner, const char* easing) {
    GDRectanglePath* this = JAVA_NEW(GDRectanglePath);
    GDRectanglePath_init8(this, layer, width, height, horizontal, vertical, clockwise, corner, easing);
    return this;
}


static double GDRectanglePath_duration(GDRectanglePath* this) {
        return J_X(J_X(2.0 * (J_X(J_F(this->horizontal) + J_F(this->vertical)))));
}


void GDRectanglePath_nearestCorner(GDRectanglePath* this, double x, double y) {
        bool rightSide = J_X(J_X(J_X(JAVA_ABS(J_X(J_F(this->right) - x))) < J_X(JAVA_ABS(J_X(J_F(this->left) - x)))));
        bool bottomSide = J_X(J_X(J_X(JAVA_ABS(J_X(J_F(this->bottom) - y))) < J_X(JAVA_ABS(J_X(J_F(this->top) - y)))));
        if (bottomSide) {
            J_S(((typeof(&GDRectanglePath_corner)) java_virtual_method(this, "corner", "corner(String|)", (void*) &GDRectanglePath_corner))(this, (rightSide ? "Bottom-right corner" : "Bottom-left corner")));
        } else {
            J_S(((typeof(&GDRectanglePath_corner)) java_virtual_method(this, "corner", "corner(String|)", (void*) &GDRectanglePath_corner))(this, (rightSide ? "Top-right corner" : "Top-left corner")));
        }
}


void GDRectanglePath_corner(GDRectanglePath* this, const char* corner) {
        {
            J_VAR(const char*, c23Text4, corner);
            switch (J_X((J_X(java_string_equals(c23Text4, "Top-right corner")) ? 0 : J_X((J_X(java_string_equals(c23Text4, "Bottom-right corner")) ? 1 : J_X((J_X(java_string_equals(c23Text4, "Bottom-left corner")) ? 2 : -1))))))) {
                case 0:
                    J_S(J_SET(this->progress, J_X(J_F(this->horizontal) / J_X(GDRectanglePath_duration(this)))));
                    break;
                case 1:
                    J_S(J_SET(this->progress, 0.5));
                    break;
                case 2:
                    J_S(J_SET(this->progress, J_X(0.5 + J_X(J_F(this->horizontal) / J_X(GDRectanglePath_duration(this))))));
                    break;
                default:
                    J_S(J_SET(this->progress, 0.0));
            }
        }
}


static int32_t GDRectanglePath_edge(GDRectanglePath* this) {
        double t = J_X(J_X(J_F(this->progress) * J_X(GDRectanglePath_duration(this))));
        if (J_X(t < J_F(this->horizontal))) {
            return 0;
        }
        if (J_X(t < J_X(J_F(this->horizontal) + J_F(this->vertical)))) {
            return 1;
        }
        if (J_X(t < J_X(J_X(2.0 * J_F(this->horizontal)) + J_F(this->vertical)))) {
            return 2;
        }
        return 3;
}


bool GDRectanglePath_matches(GDRectanglePath* this, const char* condition) {
        int32_t edge = J_X(J_X(GDRectanglePath_edge(this)));
        int32_t moving = J_X(J_X((J_X(edge + (J_X((J_F(this->clockwise) ? 0 : 2))))) % 4));
        {
            J_VAR(const char*, c23Text3, condition);
            switch (J_X((J_X(java_string_equals(c23Text3, "IsMovingClockwise")) ? 0 : J_X((J_X(java_string_equals(c23Text3, "IsMovingRight")) ? 1 : J_X((J_X(java_string_equals(c23Text3, "IsMovingDown")) ? 2 : J_X((J_X(java_string_equals(c23Text3, "IsMovingLeft")) ? 3 : J_X((J_X(java_string_equals(c23Text3, "IsMovingUp")) ? 4 : J_X((J_X(java_string_equals(c23Text3, "IsOnTop")) ? 5 : J_X((J_X(java_string_equals(c23Text3, "IsOnRight")) ? 6 : J_X((J_X(java_string_equals(c23Text3, "IsOnBottom")) ? 7 : J_X((J_X(java_string_equals(c23Text3, "IsOnLeft")) ? 8 : -1))))))))))))))))))) {
                case 0:
                    return J_X(J_F(this->clockwise));
                case 1:
                    return moving == 0;
                case 2:
                    return moving == 1;
                case 3:
                    return moving == 2;
                case 4:
                    return moving == 3;
                case 5:
                    return edge == 0;
                case 6:
                    return edge == 1;
                case 7:
                    return edge == 2;
                case 8:
                    return edge == 3;
                default:
                    java_throw(J_X(java_exception_new("IllegalArgumentException", condition)));
            }
        }
}


double GDRectanglePath_value(GDRectanglePath* this, const char* property) {
        {
            J_VAR(const char*, c23Text2, property);
            switch (J_X((J_X(java_string_equals(c23Text2, "HorizontalEdgeDuration")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "VerticalEdgeDuration")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "Left")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "Right")) ? 3 : J_X((J_X(java_string_equals(c23Text2, "Top")) ? 4 : J_X((J_X(java_string_equals(c23Text2, "Bottom")) ? 5 : J_X((J_X(java_string_equals(c23Text2, "Width")) ? 6 : J_X((J_X(java_string_equals(c23Text2, "Height")) ? 7 : J_X((J_X(java_string_equals(c23Text2, "LoopDuration")) ? 8 : J_X((J_X(java_string_equals(c23Text2, "CurrentTime")) ? 9 : -1))))))))))))))))))))) {
                case 0:
                    return J_X(J_F(this->horizontal));
                case 1:
                    return J_X(J_F(this->vertical));
                case 2:
                    return J_X(J_F(this->left));
                case 3:
                    return J_X(J_F(this->right));
                case 4:
                    return J_X(J_F(this->top));
                case 5:
                    return J_X(J_F(this->bottom));
                case 6:
                    return J_X(J_X(J_F(this->right) - J_F(this->left)));
                case 7:
                    return J_X(J_X(J_F(this->bottom) - J_F(this->top)));
                case 8:
                    return J_X(J_X(GDRectanglePath_duration(this)));
                case 9:
                    return J_X(J_X(J_F(this->progress) * J_X(GDRectanglePath_duration(this))));
                default:
                    java_throw(J_X(java_exception_new("IllegalArgumentException", property)));
            }
        }
}


void GDRectanglePath_toggle(GDRectanglePath* this) {
        J_S(J_SET(this->clockwise, J_X(!J_F(this->clockwise))));
}


void GDRectanglePath_set(GDRectanglePath* this, const char* property, double value) {
        {
            J_VAR(const char*, c23Text1, property);
            switch (J_X((J_X(java_string_equals(c23Text1, "SetLeft")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "SetRight")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "SetTop")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "SetBottom")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "SetHorizontalEdgeDuration")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "SetVerticalEdgeDuration")) ? 5 : -1))))))))))))) {
                case 0:
                    J_S(J_SET(this->left, value));
                    break;
                case 1:
                    J_S(J_SET(this->right, value));
                    break;
                case 2:
                    J_S(J_SET(this->top, value));
                    break;
                case 3:
                    J_S(J_SET(this->bottom, value));
                    break;
                case 4:
                    J_S(J_SET(this->horizontal, J_X(JAVA_MAX(0.001, value))));
                    break;
                case 5:
                    J_S(J_SET(this->vertical, J_X(JAVA_MAX(0.001, value))));
                    break;
                default:
                    java_throw(J_X(java_exception_new("IllegalArgumentException", property)));
            }
        }
}


static double GDRectanglePath_ease(GDRectanglePath* this, double t) {
        if (J_X(java_string_equals("easeInOutSine", J_F(this->easing)))) {
            return J_X(J_X((J_X(1.0 - J_X(cos(J_X(J_X((Math_staticInit(), Math_PI)) * t))))) * 0.5));
        }
        if (J_X(java_string_equals("easeInOutBack", J_F(this->easing)))) {
            double s = 1.70158 * 1.525;
            double x = (t < 0.5 ? 2.0 * t : 2.0 * t - 2.0);
            return (t < 0.5 ? x * x * ((s + 1.0) * x - s) / 2.0 : (x * x * ((s + 1.0) * x + s) + 2.0) / 2.0);
        }
        if (J_X(java_string_equals("easeInOutQuad", J_F(this->easing)))) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        return t;
}


// throws Exception
void GDRectanglePath_step(GDRectanglePath* this, GDGameLayer* layer, int64_t millis) {
        if (J_X(this == J_LS(GDRectanglePath_staticInit(), GDRectanglePath_EMPTY))) {
            return;
        }
        int32_t dx = J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo1 - J_F(this->previousX); })));
        int32_t dy = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo2 - J_F(this->previousY); })));
        this->left += dx;
        this->right += dx;
        this->top += dy;
        this->bottom += dy;
        double time = J_X(J_X(J_X(GDRectanglePath_duration(this)) * J_F(this->progress)));
        int32_t edge = J_X(J_X(GDRectanglePath_edge(this)));
        double x = J_X(J_F(this->left));
        double y = J_X(J_F(this->top));
        double width = J_X(J_X(J_F(this->right) - J_F(this->left)));
        double height = J_X(J_X(J_F(this->bottom) - J_F(this->top)));
        switch (edge) {
            case 0:
                J_S(x += J_X(width * J_X(GDRectanglePath_ease(this, J_X(time / J_F(this->horizontal))))));
                break;
            case 1:
                J_S(x = J_F(this->right));
                J_S(y += J_X(height * J_X(GDRectanglePath_ease(this, J_X((J_X(time - J_F(this->horizontal))) / J_F(this->vertical))))));
                break;
            case 2:
                J_S(y = J_F(this->bottom));
                J_S(x = J_X(({ auto jo3 = J_X(J_F(this->right)); jo3 - J_X(width * J_X(GDRectanglePath_ease(this, J_X((J_X(J_X(time - J_F(this->horizontal)) - J_F(this->vertical))) / J_F(this->horizontal))))); })));
                break;
            case 3:
                J_S(y = J_X(({ auto jo4 = J_X(J_F(this->bottom)); jo4 - J_X(height * J_X(GDRectanglePath_ease(this, J_X((J_X(J_X(time - J_X(2.0 * J_F(this->horizontal))) - J_F(this->vertical))) / J_F(this->vertical))))); })));
                break;
            default:
                java_throw(J_X(java_exception_new("IllegalStateException")));
        }
        J_S(J_SET(this->previousX, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(x))))));
        J_S(J_SET(this->previousY, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(y))))));
        J_S(GDObject_setX(J_F(layer->gdObject), J_F(this->previousX)));
        J_S(GDObject_setY(J_F(layer->gdObject), J_F(this->previousY)));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updatePosition)) java_virtual_method(c23_receiver, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(c23_receiver); }));
        J_S(this->progress += J_X(((double) (J_X(((int64_t) (J_X((J_F(this->clockwise) ? 1 : -1)))) * millis))) / (J_X(1000.0 * J_X(GDRectanglePath_duration(this))))));
        J_S(this->progress -= J_X(floor(J_F(this->progress))));
}

