// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDCurvePath.h"
#include "org/allbinary/game/layer/GDGameLayer.h"


typedef struct GDCurvePath_Track GDCurvePath_Track;
struct GDCurvePath_Track {
    ArrayList* points;
    double length;
    double x;
    double y;
    double cx;
    double cy;
};
extern const JavaRefs GDCurvePath_Track_refs;


GDCurvePath_Track* GDCurvePath_Track_new(void);
void GDCurvePath_Track_init(GDCurvePath_Track* this);
#define GDCurvePath_Track_new0 GDCurvePath_Track_new
#define GDCurvePath_Track_init0 GDCurvePath_Track_init
    
void GDCurvePath_Track_add(GDCurvePath_Track* this, double x, double y);
    
void GDCurvePath_Track_cubic(GDCurvePath_Track* this, double a, double b, double c, double d, double e, double f);
    
void GDCurvePath_Track_parse(GDCurvePath_Track* this, const char* svg);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCurvePath_Track_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCurvePath_Track_register(void);

    
    
    
typedef struct GDCurvePath_Motion GDCurvePath_Motion;
struct GDCurvePath_Motion {
    GDCurvePath_Track* track;
    double x;
    double y;
    bool repeat;
    double speed;
    double target;
    double acceleration;
    double offset;
    double angle;
};
extern const JavaRefs GDCurvePath_Motion_refs;


GDCurvePath_Motion* GDCurvePath_Motion_new(GDCurvePath_Track* track, GDGameLayer* layer, bool repeat);
    
void GDCurvePath_Motion_init(GDCurvePath_Motion* this, GDCurvePath_Track* track, GDGameLayer* layer, bool repeat);
#define GDCurvePath_Motion_new3 GDCurvePath_Motion_new
#define GDCurvePath_Motion_init3 GDCurvePath_Motion_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCurvePath_Motion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCurvePath_Motion_register(void);

    
JAVA_REFS_OF(GDCurvePath, nullptr, JAVA_FIELD_OFFSET(GDCurvePath, paths), JAVA_FIELD_OFFSET(GDCurvePath, motions), -1);











static void GDCurvePath_staticInitBody(void) {
}

void GDCurvePath_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDCurvePath", GDCurvePath_staticInitBody);
}

void GDCurvePath_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDCurvePath", nullptr);
    java_register_class_name("GDCurvePath", "org.allbinary.game.canvas.GDCurvePath");
    java_register_method("GDCurvePath", "<new>", (void*) GDCurvePath_new);
    java_register_method("GDCurvePath", "create", (void*) GDCurvePath_create);
    java_register_method("GDCurvePath", "create(String|String|)", (void*) GDCurvePath_create);
    java_register_method("GDCurvePath", "create@3", (void*) GDCurvePath_create);
    java_register_method("GDCurvePath", "endpoint", (void*) GDCurvePath_endpoint);
    java_register_method("GDCurvePath", "endpoint(String|boolean|)", (void*) GDCurvePath_endpoint);
    java_register_method("GDCurvePath", "endpoint@3", (void*) GDCurvePath_endpoint);
    java_register_method("GDCurvePath", "scale", (void*) GDCurvePath_scale);
    java_register_method("GDCurvePath", "scale(String|double|double|)", (void*) GDCurvePath_scale);
    java_register_method("GDCurvePath", "scale@4", (void*) GDCurvePath_scale);
    java_register_method("GDCurvePath", "assign", (void*) GDCurvePath_assign);
    java_register_method("GDCurvePath", "assign(GDGameLayer|String|boolean|)", (void*) GDCurvePath_assign);
    java_register_method("GDCurvePath", "assign@4", (void*) GDCurvePath_assign);
    java_register_method("GDCurvePath", "position", (void*) GDCurvePath_position);
    java_register_method("GDCurvePath", "position(GDGameLayer|double|)", (void*) GDCurvePath_position);
    java_register_method("GDCurvePath", "position@3", (void*) GDCurvePath_position);
    java_register_method("GDCurvePath", "accelerate", (void*) GDCurvePath_accelerate);
    java_register_method("GDCurvePath", "accelerate(GDGameLayer|double|double|)", (void*) GDCurvePath_accelerate);
    java_register_method("GDCurvePath", "accelerate@4", (void*) GDCurvePath_accelerate);
    java_register_method("GDCurvePath", "speed", (void*) GDCurvePath_speed);
    java_register_method("GDCurvePath", "speed(GDGameLayer|)", (void*) GDCurvePath_speed);
    java_register_method("GDCurvePath", "speed@2", (void*) GDCurvePath_speed);
    java_register_method("GDCurvePath", "angle", (void*) GDCurvePath_angle);
    java_register_method("GDCurvePath", "angle(GDGameLayer|)", (void*) GDCurvePath_angle);
    java_register_method("GDCurvePath", "angle@2", (void*) GDCurvePath_angle);
    java_register_method("GDCurvePath", "step", (void*) GDCurvePath_step);
    java_register_method("GDCurvePath", "step(GDGameLayer|long|)", (void*) GDCurvePath_step);
    java_register_method("GDCurvePath", "step@3", (void*) GDCurvePath_step);
    registered = true;
}

static void GDCurvePath_initFields(GDCurvePath* this) {
    J_S(J_SET(this->paths, J_X(HashMap_new())));
    J_S(J_SET(this->motions, J_X(WeakHashMap_new())));
}

void GDCurvePath_init(GDCurvePath* this) {
    GDCurvePath_register();
    GDCurvePath_staticInit();
    GDCurvePath_initFields(this);
}

GDCurvePath* GDCurvePath_new(void) {
    GDCurvePath* this = JAVA_NEW(GDCurvePath);
    GDCurvePath_init(this);
    return this;
}


void GDCurvePath_create(GDCurvePath* this, const char* name, const char* svg) {
        J_VAR(GDCurvePath_Track*, track, J_X(GDCurvePath_Track_new()));
        J_S(({ void* c23_receiver = (void*) (track); ((typeof(&GDCurvePath_Track_parse)) java_virtual_method(c23_receiver, "parse", "parse(String|)", (void*) &GDCurvePath_Track_parse))(c23_receiver, svg); }));
        J_S(HashMap_put(J_F(this->paths), name, track));
}


double GDCurvePath_endpoint(GDCurvePath* this, const char* name, bool horizontal) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->paths), name)))) {
            return 0.0;
        }
        J_VAR(GDCurvePath_Track*, track, J_X(HashMap_get(J_F(this->paths), name)));
        return J_X(J_X((horizontal ? J_F(track->x) : J_F(track->y))));
}


void GDCurvePath_scale(GDCurvePath* this, const char* name, double x, double y) {
        J_VAR(GDCurvePath_Track*, result, J_X(GDCurvePath_Track_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_L((J_X(((GDCurvePath_Track*) J_X(HashMap_get(J_F(this->paths), name)))))->points)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(double*, point, java_iterator_7 == nullptr ? J_F(((double**) java_iterable_7)[java_index_7]) : (double*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (result); ((typeof(&GDCurvePath_Track_add)) java_virtual_method(c23_receiver, "add", "add(double|double|)", (void*) &GDCurvePath_Track_add))(c23_receiver, J_X(x * J_F((*JAVA_AT(point, 0)))), J_X(y * J_F((*JAVA_AT(point, 1))))); }));
            }
        }
        J_S(HashMap_put(J_F(this->paths), name, result));
}


void GDCurvePath_assign(GDCurvePath* this, GDGameLayer* owner, const char* name, bool repeat) {
        J_S(WeakHashMap_put(J_F(this->motions), owner, J_X(({ GDCurvePath_Motion_staticInit(); GDCurvePath_Motion_new(J_X(HashMap_get(J_F(this->paths), name)), owner, repeat); }))));
}


void GDCurvePath_position(GDCurvePath* this, GDGameLayer* owner, double offset) {
        if (J_X(WeakHashMap_containsKey(J_F(this->motions), owner))) {
            J_S(({ auto jo1 = J_X((J_X(((GDCurvePath_Motion*) J_X(WeakHashMap_get(J_F(this->motions), owner)))))); J_SET(jo1->offset, offset); }));
        }
}


void GDCurvePath_accelerate(GDCurvePath* this, GDGameLayer* owner, double target, double amount) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), owner)))) {
            return;
        }
        J_VAR(GDCurvePath_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), owner)));
        J_S(J_SET(motion->target, target));
        J_S(J_SET(motion->acceleration, J_X(JAVA_ABS(amount))));
}


double GDCurvePath_speed(GDCurvePath* this, GDGameLayer* owner) {
        return J_X(J_X((J_X(WeakHashMap_containsKey(J_F(this->motions), owner)) ? J_L((J_X(((GDCurvePath_Motion*) J_X(WeakHashMap_get(J_F(this->motions), owner)))))->speed) : 0)));
}


double GDCurvePath_angle(GDCurvePath* this, GDGameLayer* owner) {
        return J_X(J_X((J_X(WeakHashMap_containsKey(J_F(this->motions), owner)) ? J_L((J_X(((GDCurvePath_Motion*) J_X(WeakHashMap_get(J_F(this->motions), owner)))))->angle) : 0)));
}


// throws Exception
void GDCurvePath_step(GDCurvePath* this, GDGameLayer* layer, int64_t delta) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), layer)))) {
            return;
        }
        J_VAR(GDCurvePath_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), layer)));
        double change = J_X(J_X(J_X(J_F(motion->acceleration) * delta) / 1000.0));
        J_S(motion->speed = JAVA_NARROW(motion->speed, motion->speed + (J_X(JAVA_MAX(-change, J_X(JAVA_MIN(change, J_X(J_F(motion->target) - J_F(motion->speed)))))))));
        J_VAR(GDCurvePath_Track*, track, J_F(motion->track));
        J_S(motion->offset = JAVA_NARROW(motion->offset, motion->offset + (J_X(J_X(J_F(motion->speed) * delta) / 1000.0))));
        if (J_F(motion->repeat)) {
            J_S(motion->offset = JAVA_NARROW(motion->offset, motion->offset - (J_X(J_X(floor(J_X(JAVA_DIVIDE(J_F(motion->offset), J_F(track->length))))) * ((double) J_F(track->length))))));
        } else {
            J_S(J_SET(motion->offset, J_X(JAVA_MAX(0, J_X(JAVA_MIN(J_F(track->length), J_F(motion->offset)))))));
        }
        int32_t high = J_X(J_X(J_X(ArrayList_size(J_F(track->points))) - 1));
        int32_t low = 0;
        while (high - low > 1) {
            int32_t middle = (high + low) / 2;
            if (J_X(({ auto jo1 = J_X(J_L((*JAVA_AT((J_X(((double*) J_X(ArrayList_get(J_F(track->points), middle))))), 2)))); (bool) (jo1 < J_F(motion->offset)); }))) {
                low = middle;
            } else {
                high = middle;
            }
        }
        J_VAR(double*, a, J_X(ArrayList_get(J_F(track->points), low)));
        J_VAR(double*, b, J_X(ArrayList_get(J_F(track->points), high)));
        double t = J_X(J_X(JAVA_DIVIDE((J_X(J_F(motion->offset) - J_F((*JAVA_AT(a, 2))))), J_X(JAVA_MAX(0.000001, J_X(J_F((*JAVA_AT(b, 2))) - J_F((*JAVA_AT(a, 2)))))))));
        J_S(J_SET(motion->angle, J_X(J_X(((J_X(atan2(J_X(J_F((*JAVA_AT(b, 1))) - J_F((*JAVA_AT(a, 1)))), J_X(J_F((*JAVA_AT(b, 0))) - J_F((*JAVA_AT(a, 0))))))) * 180.0 / 3.14159265358979323846)) + ((double) (J_X((J_X(J_F(motion->speed) < 0) ? 180 : 0)))))));
        if (J_X(J_F(motion->angle) < 0)) {
            motion->angle += 360;
        }
        J_S(GDObject_setX(J_F(layer->gdObject), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(J_F(motion->x) + J_F((*JAVA_AT(a, 0)))) + J_X((J_X(J_F((*JAVA_AT(b, 0))) - J_F((*JAVA_AT(a, 0))))) * t))))))));
        J_S(GDObject_setY(J_F(layer->gdObject), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(J_F(motion->y) + J_F((*JAVA_AT(a, 1)))) + J_X((J_X(J_F((*JAVA_AT(b, 1))) - J_F((*JAVA_AT(a, 1))))) * t))))))));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updatePosition)) java_virtual_method(c23_receiver, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(c23_receiver); }));
}


JAVA_REFS_OF(GDCurvePath_Track, nullptr, JAVA_FIELD_OFFSET(GDCurvePath_Track, points), JAVA_FIELD_OFFSET(GDCurvePath_Track, length), JAVA_FIELD_OFFSET(GDCurvePath_Track, x), JAVA_FIELD_OFFSET(GDCurvePath_Track, y), JAVA_FIELD_OFFSET(GDCurvePath_Track, cx), JAVA_FIELD_OFFSET(GDCurvePath_Track, cy), -1);

    
    
    

static void GDCurvePath_Track_staticInitBody(void) {
}

void GDCurvePath_Track_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDCurvePath$Track", GDCurvePath_Track_staticInitBody);
}

void GDCurvePath_Track_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDCurvePath_Track", nullptr);
    java_register_class_name("GDCurvePath_Track", "org.allbinary.game.canvas.GDCurvePath$Track");
    java_register_method("GDCurvePath_Track", "<new>", (void*) GDCurvePath_Track_new);
    java_register_method("GDCurvePath_Track", "add", (void*) GDCurvePath_Track_add);
    java_register_method("GDCurvePath_Track", "add(double|double|)", (void*) GDCurvePath_Track_add);
    java_register_method("GDCurvePath_Track", "add@3", (void*) GDCurvePath_Track_add);
    java_register_method("GDCurvePath_Track", "cubic", (void*) GDCurvePath_Track_cubic);
    java_register_method("GDCurvePath_Track", "cubic(double|double|double|double|double|double|)", (void*) GDCurvePath_Track_cubic);
    java_register_method("GDCurvePath_Track", "cubic@7", (void*) GDCurvePath_Track_cubic);
    java_register_method("GDCurvePath_Track", "parse", (void*) GDCurvePath_Track_parse);
    java_register_method("GDCurvePath_Track", "parse(String|)", (void*) GDCurvePath_Track_parse);
    java_register_method("GDCurvePath_Track", "parse@2", (void*) GDCurvePath_Track_parse);
    registered = true;
}

static void GDCurvePath_Track_initFields(GDCurvePath_Track* this) {
        J_S(J_SET(this->points, J_X(ArrayList_new())));
        
        
        
        
        
}

void GDCurvePath_Track_init(GDCurvePath_Track* this) {
    GDCurvePath_Track_register();
    GDCurvePath_Track_staticInit();
    GDCurvePath_Track_initFields(this);
}

GDCurvePath_Track* GDCurvePath_Track_new(void) {
    GDCurvePath_Track* this = JAVA_NEW(GDCurvePath_Track);
    GDCurvePath_Track_init(this);
    return this;
}
    

    void GDCurvePath_Track_add(GDCurvePath_Track* this, double x, double y) {
            if (J_X(!J_X(ArrayList_isEmpty(J_F(this->points))))) {
                J_S(this->length = JAVA_NARROW(this->length, this->length + (J_X(hypot(J_X(x - J_F(this->x)), J_X(y - J_F(this->y)))))));
            }
            J_S(J_SET(this->x, x));
            J_S(J_SET(this->y, y));
            J_S(ArrayList_add(J_F(this->points), J_X(((double*) JAVA_ARRAY_FROM(double, 3, (double[]){ x, y, ((double) J_F(this->length)) })))));
    }
    

    void GDCurvePath_Track_cubic(GDCurvePath_Track* this, double a, double b, double c, double d, double e, double f) {
            double startX = J_X(J_F(this->x));
            double startY = J_X(J_F(this->y));
            for (int32_t i = 1; i <= 48; i++) {
                double t = ((double) i) / 48.0;
                double u = 1.0 - t;
                J_S(((typeof(&GDCurvePath_Track_add)) java_virtual_method(this, "add", "add(double|double|)", (void*) &GDCurvePath_Track_add))(this, u * u * u * startX + 3.0 * u * u * t * a + 3.0 * u * t * t * c + t * t * t * e, u * u * u * startY + 3.0 * u * u * t * b + 3.0 * u * t * t * d + t * t * t * f));
            }
            J_S(J_SET(this->cx, c));
            J_S(J_SET(this->cy, d));
    }
    

    void GDCurvePath_Track_parse(GDCurvePath_Track* this, const char* svg) {
            int32_t index = 0;
            uint16_t mode = u'M';
            J_VAR(double*, values, J_X(JAVA_ARRAY_NEW(double, 6)));
            int32_t count = 0;
            while (J_X(index < J_X(((int32_t) strlen(svg))))) {
                uint16_t first = J_X(J_X(java_string_charAt(svg, index)));
                if (J_X(J_X(isspace(first)) || first == u',')) {
                    index++;
                    continue;
                }
                if (J_X(isalpha(first))) {
                    mode = first;
                    index++;
                    if (mode == u'z' || mode == u'Z') {
                        J_S(({ auto jo1 = J_X(J_L((*JAVA_AT((J_X(((double*) J_X(ArrayList_get(J_F(this->points), 0))))), 0)))); ((typeof(&GDCurvePath_Track_add)) java_virtual_method(this, "add", "add(double|double|)", (void*) &GDCurvePath_Track_add))(this, jo1, J_L((*JAVA_AT((J_X(((double*) J_X(ArrayList_get(J_F(this->points), 0))))), 1)))); }));
                    }
                    continue;
                }
                int32_t start = index;
                if (first == u'-' || first == u'+') {
                    index++;
                }
                while (J_X(J_X(index < J_X(((int32_t) strlen(svg)))) && J_X(isdigit(J_X(java_string_charAt(svg, index)))))) {
                    index++;
                }
                if (J_X(J_X(index < J_X(((int32_t) strlen(svg)))) && J_X(J_X(java_string_charAt(svg, index)) == u'.'))) {
                    index++;
                    while (J_X(J_X(index < J_X(((int32_t) strlen(svg)))) && J_X(isdigit(J_X(java_string_charAt(svg, index)))))) {
                        index++;
                    }
                }
                double base = J_X(J_X((J_X(Character_isLowerCase(mode)) ? (J_X((count % 2 == 0 ? J_F(this->x) : J_F(this->y)))) : 0)));
                J_S(({ auto jo2 = J_X(count++); J_SET((*JAVA_AT(values, jo2)), J_X(base + J_X(java_parse_double(J_X(java_substring(svg, start, index)))))); }));
                switch (J_X(((uint16_t) toupper(mode)))) {
                    case u'M':
                    case u'L':
                        if (count == 2) {
                            J_S(((typeof(&GDCurvePath_Track_add)) java_virtual_method(this, "add", "add(double|double|)", (void*) &GDCurvePath_Track_add))(this, J_F((*JAVA_AT(values, 0))), J_F((*JAVA_AT(values, 1)))));
                            count = 0;
                        }
                        break;
                    case u'C':
                        if (count == 6) {
                            J_S(((typeof(&GDCurvePath_Track_cubic)) java_virtual_method(this, "cubic", "cubic(double|double|double|double|double|double|)", (void*) &GDCurvePath_Track_cubic))(this, J_F((*JAVA_AT(values, 0))), J_F((*JAVA_AT(values, 1))), J_F((*JAVA_AT(values, 2))), J_F((*JAVA_AT(values, 3))), J_F((*JAVA_AT(values, 4))), J_F((*JAVA_AT(values, 5)))));
                            count = 0;
                        }
                        break;
                    case u'S':
                        if (count == 4) {
                            J_S(((typeof(&GDCurvePath_Track_cubic)) java_virtual_method(this, "cubic", "cubic(double|double|double|double|double|double|)", (void*) &GDCurvePath_Track_cubic))(this, J_X(J_X(2.0 * J_F(this->x)) - J_F(this->cx)), J_X(J_X(2.0 * J_F(this->y)) - J_F(this->cy)), J_F((*JAVA_AT(values, 0))), J_F((*JAVA_AT(values, 1))), J_F((*JAVA_AT(values, 2))), J_F((*JAVA_AT(values, 3)))));
                            count = 0;
                        }
                        break;
                    default:
                        java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unsupported SVG command ", java_string_of_char(mode))))));
                }
            }
            if (J_X(count != 0 || J_X(J_F(this->length) == 0))) {
                java_throw(J_X(java_exception_new("IllegalArgumentException", "Incomplete SVG path")));
            }
    }


JAVA_REFS_OF(GDCurvePath_Motion, nullptr, JAVA_FIELD_OFFSET(GDCurvePath_Motion, track), JAVA_FIELD_OFFSET(GDCurvePath_Motion, x), JAVA_FIELD_OFFSET(GDCurvePath_Motion, y), JAVA_FIELD_OFFSET(GDCurvePath_Motion, repeat), JAVA_FIELD_OFFSET(GDCurvePath_Motion, speed), JAVA_FIELD_OFFSET(GDCurvePath_Motion, target), JAVA_FIELD_OFFSET(GDCurvePath_Motion, acceleration), JAVA_FIELD_OFFSET(GDCurvePath_Motion, offset), JAVA_FIELD_OFFSET(GDCurvePath_Motion, angle), -1);

    

static void GDCurvePath_Motion_staticInitBody(void) {
}

void GDCurvePath_Motion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDCurvePath$Motion", GDCurvePath_Motion_staticInitBody);
}

void GDCurvePath_Motion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDCurvePath_Motion", nullptr);
    java_register_class_name("GDCurvePath_Motion", "org.allbinary.game.canvas.GDCurvePath$Motion");
    registered = true;
}

static void GDCurvePath_Motion_initFields(GDCurvePath_Motion* this) {
        
        
        
        
        
        
        
        
        
}
    

    void GDCurvePath_Motion_init(GDCurvePath_Motion* this, GDCurvePath_Track* track, GDGameLayer* layer, bool repeat) {
    GDCurvePath_Motion_register();
    GDCurvePath_Motion_staticInit();
        GDCurvePath_Motion_initFields(this);
            J_S(J_SET(this->track, track));
            J_S(J_SET(this->x, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo1 - J_L((*JAVA_AT((J_X(((double*) J_X(ArrayList_get(J_F(track->points), 0))))), 0))); }))));
            J_S(J_SET(this->y, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo2 - J_L((*JAVA_AT((J_X(((double*) J_X(ArrayList_get(J_F(track->points), 0))))), 1))); }))));
            J_S(J_SET(this->repeat, repeat));
    }

    GDCurvePath_Motion* GDCurvePath_Motion_new(GDCurvePath_Track* track, GDGameLayer* layer, bool repeat) {
        GDCurvePath_Motion* this = JAVA_NEW(GDCurvePath_Motion);
        GDCurvePath_Motion_init(this, track, layer, repeat);
        return this;
    }

