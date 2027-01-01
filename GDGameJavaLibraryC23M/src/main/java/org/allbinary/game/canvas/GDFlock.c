// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDFlock.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/util/BasicArrayList.h"


typedef struct GDFlock_Bird GDFlock_Bird;
struct GDFlock_Bird {
    double x;
    double y;
    double vx;
    double vy;
    double ax;
    double ay;
    double requestX;
    double requestY;
    double speed;
    double acceleration;
    double cohesion;
    double separation;
    double alignment;
    double cohesionRadius;
    double separationRadius;
    double alignmentRadius;
    bool rotate;
    bool configured;
    int32_t changed;
};
extern const JavaRefs GDFlock_Bird_refs;


GDFlock_Bird* GDFlock_Bird_new(void);
void GDFlock_Bird_init(GDFlock_Bird* this);
#define GDFlock_Bird_new0 GDFlock_Bird_new
#define GDFlock_Bird_init0 GDFlock_Bird_init
    
void GDFlock_Bird_point(GDFlock_Bird* this, double dx, double dy, double weight);
    
void GDFlock_Bird_steer(GDFlock_Bird* this, GDFlock_Bird** neighbors, int32_t size);
    
void GDFlock_Bird_move(GDFlock_Bird* this, GDGameLayer* layer, double seconds);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDFlock_Bird_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDFlock_Bird_register(void);

    
    
    
JAVA_REFS_OF(GDFlock, nullptr, JAVA_FIELD_OFFSET(GDFlock, flock), JAVA_FIELD_OFFSET(GDFlock, stepped), JAVA_FIELD_OFFSET(GDFlock, birds), -1);


static GDFlock_Bird* GDFlock_bird(GDFlock* this, GDGameLayer* layer);


static int32_t GDFlock_settingMask(const char* key);



static void GDFlock_apply(GDFlock_Bird* bird, const char* key, double value);







static void GDFlock_staticInitBody(void) {
}

void GDFlock_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDFlock", GDFlock_staticInitBody);
}

void GDFlock_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFlock", nullptr);
    java_register_class_name("GDFlock", "org.allbinary.game.canvas.GDFlock");
    java_register_method("GDFlock", "<new>", (void*) GDFlock_new);
    java_register_method("GDFlock", "bird", (void*) GDFlock_bird);
    java_register_method("GDFlock", "bird(GDGameLayer|)", (void*) GDFlock_bird);
    java_register_method("GDFlock", "bird@2", (void*) GDFlock_bird);
    java_register_method("GDFlock", "set", (void*) GDFlock_set);
    java_register_method("GDFlock", "set(GDGameLayer|String|double|)", (void*) GDFlock_set);
    java_register_method("GDFlock", "set@4", (void*) GDFlock_set);
    java_register_method("GDFlock", "needsConfiguration", (void*) GDFlock_needsConfiguration);
    java_register_method("GDFlock", "needsConfiguration(GDGameLayer|)", (void*) GDFlock_needsConfiguration);
    java_register_method("GDFlock", "needsConfiguration@2", (void*) GDFlock_needsConfiguration);
    java_register_method("GDFlock", "initial", (void*) GDFlock_initial);
    java_register_method("GDFlock", "initial(GDGameLayer|String|double|)", (void*) GDFlock_initial);
    java_register_method("GDFlock", "initial@4", (void*) GDFlock_initial);
    java_register_method("GDFlock", "seek", (void*) GDFlock_seek4);
    java_register_method("GDFlock", "seek(GDGameLayer|GDGameLayer|double|)", (void*) GDFlock_seek4);
    java_register_method("GDFlock", "seek@4", (void*) GDFlock_seek4);
    java_register_method("GDFlock", "seek(GDGameLayer|double|double|double|)", (void*) GDFlock_seek5);
    java_register_method("GDFlock", "seek@5", (void*) GDFlock_seek5);
    java_register_method("GDFlock", "avoid", (void*) GDFlock_avoid);
    java_register_method("GDFlock", "avoid(GDGameLayer|double|double|double|double|)", (void*) GDFlock_avoid);
    java_register_method("GDFlock", "avoid@6", (void*) GDFlock_avoid);
    java_register_method("GDFlock", "step", (void*) GDFlock_step);
    java_register_method("GDFlock", "step(BasicArrayList|long|long|boolean|)", (void*) GDFlock_step);
    java_register_method("GDFlock", "step@5", (void*) GDFlock_step);
    java_register_method("GDFlock", "remove", (void*) GDFlock_remove);
    java_register_method("GDFlock", "remove(GDGameLayer|)", (void*) GDFlock_remove);
    java_register_method("GDFlock", "remove@2", (void*) GDFlock_remove);
    java_register_method("GDFlock", "clear", (void*) GDFlock_clear);
    java_register_method("GDFlock", "clear()", (void*) GDFlock_clear);
    java_register_method("GDFlock", "clear@1", (void*) GDFlock_clear);
    registered = true;
}

static void GDFlock_initFields(GDFlock* this) {
    J_S(J_SET(this->flock, J_X(WeakHashMap_new())));
    J_S(J_SET(this->stepped, J_X(IdentityHashMap_new())));
    J_S(J_SET(this->birds, J_X(JAVA_ARRAY_NEW(GDFlock_Bird*, 0))));
}

void GDFlock_init(GDFlock* this) {
    GDFlock_register();
    GDFlock_staticInit();
    GDFlock_initFields(this);
}

GDFlock* GDFlock_new(void) {
    GDFlock* this = JAVA_NEW(GDFlock);
    GDFlock_init(this);
    return this;
}


static GDFlock_Bird* GDFlock_bird(GDFlock* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->flock), layer)))) {
            J_VAR(GDFlock_Bird*, bird, J_X(GDFlock_Bird_new()));
            J_S(J_SET(bird->x, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))));
            J_S(J_SET(bird->y, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))));
            J_S(WeakHashMap_put(J_F(this->flock), layer, bird));
        }
        return J_X(J_X(WeakHashMap_get(J_F(this->flock), layer)));
}


void GDFlock_set(GDFlock* this, GDGameLayer* layer, const char* key, double value) {
        J_VAR(GDFlock_Bird*, bird, J_X(GDFlock_bird(this, layer)));
        J_S(({ auto jold = J_L(bird->changed); bird->changed = (typeof_unqual(bird->changed)) (jold | (J_X(GDFlock_settingMask(key)))); }));
        J_S(GDFlock_apply(bird, key, value));
}


static int32_t GDFlock_settingMask(const char* key) {
    GDFlock_staticInit();
        {
            J_VAR(const char*, c23Text2, key);
            switch (J_X((J_X(java_string_equals(c23Text2, "MaxSpeed")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "MaxAcceleration")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "AlignmentWeight")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "SeparationWeight")) ? 3 : J_X((J_X(java_string_equals(c23Text2, "CohesionWeight")) ? 4 : J_X((J_X(java_string_equals(c23Text2, "AlignmentRadius")) ? 5 : J_X((J_X(java_string_equals(c23Text2, "SeparationRadius")) ? 6 : J_X((J_X(java_string_equals(c23Text2, "CohesionRadius")) ? 7 : -1))))))))))))))))) {
                case 0:
                    return 1;
                case 1:
                    return 2;
                case 2:
                    return 4;
                case 3:
                    return 8;
                case 4:
                    return 16;
                case 5:
                    return 32;
                case 6:
                    return 64;
                case 7:
                    return 128;
                default:
                    return 0;
            }
        }
}


bool GDFlock_needsConfiguration(GDFlock* this, GDGameLayer* layer) {
        return J_X(J_X(!J_L(J_X(GDFlock_bird(this, layer))->configured)));
}


void GDFlock_initial(GDFlock* this, GDGameLayer* layer, const char* key, double value) {
        J_VAR(GDFlock_Bird*, bird, J_X(GDFlock_bird(this, layer)));
        if (J_X((J_X(({ auto jo1 = J_X(J_F(bird->changed)); jo1 & J_X(GDFlock_settingMask(key)); }))) == 0)) {
            J_S(GDFlock_apply(bird, key, value));
        }
}


static void GDFlock_apply(GDFlock_Bird* bird, const char* key, double value) {
    GDFlock_staticInit();
        {
            J_VAR(const char*, c23Text1, key);
            switch (J_X((J_X(java_string_equals(c23Text1, "MaxSpeed")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "MaxAcceleration")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "AlignmentWeight")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "SeparationWeight")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "CohesionWeight")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "AlignmentRadius")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "SeparationRadius")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "CohesionRadius")) ? 7 : -1))))))))))))))))) {
                case 0:
                    J_S(J_SET(bird->speed, J_X(JAVA_MAX(0, value))));
                    break;
                case 1:
                    J_S(J_SET(bird->acceleration, J_X(JAVA_MAX(0, value))));
                    break;
                case 2:
                    J_S(J_SET(bird->alignment, value));
                    break;
                case 3:
                    J_S(J_SET(bird->separation, value));
                    break;
                case 4:
                    J_S(J_SET(bird->cohesion, value));
                    break;
                case 5:
                    J_S(J_SET(bird->alignmentRadius, J_X(JAVA_MAX(0, value))));
                    break;
                case 6:
                    J_S(J_SET(bird->separationRadius, J_X(JAVA_MAX(0, value))));
                    break;
                case 7:
                    J_S(J_SET(bird->cohesionRadius, J_X(JAVA_MAX(0, value))));
                    break;
            }
        }
}


void GDFlock_seek4(GDFlock* this, GDGameLayer* layer, GDGameLayer* target, double weight) {
        J_S(((typeof(&GDFlock_seek5)) java_virtual_method(this, "seek@5", "seek(GDGameLayer|double|double|double|)", (void*) &GDFlock_seek5))(this, layer, J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })), weight));
}


// Java overloaded method: C needs a different name
void GDFlock_seek5(GDFlock* this, GDGameLayer* layer, double x, double y, double weight) {
        J_S(({ auto jo1 = J_X(J_X(GDFlock_bird(this, layer))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDFlock_Bird_point)) java_virtual_method(c23_receiver, "point", "point(double|double|double|)", (void*) &GDFlock_Bird_point))(c23_receiver, J_X(x - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })))), J_X(y - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))), weight); }); }));
}


void GDFlock_avoid(GDFlock* this, GDGameLayer* layer, double x, double y, double radius, double weight) {
        J_VAR(GDFlock_Bird*, bird, J_X(GDFlock_bird(this, layer)));
        double speed = J_X(J_X(hypot(J_F(bird->vx), J_F(bird->vy))));
        if (speed == 0.0 || radius <= 0.0) {
            return;
        }
        double dx = J_X(J_X(x - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })))));
        double dy = J_X(J_X(y - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))));
        double distance = J_X(J_X((J_X(J_X(J_F(bird->vy) * dx) - J_X(J_F(bird->vx) * dy))) / speed));
        if (distance > 0.0 && distance < radius) {
            J_S(({ void* c23_receiver = (void*) (bird); ((typeof(&GDFlock_Bird_point)) java_virtual_method(c23_receiver, "point", "point(double|double|double|)", (void*) &GDFlock_Bird_point))(c23_receiver, -dy, dx, weight); }));
        } else if (distance < 0.0 && distance > -radius) {
            J_S(({ void* c23_receiver = (void*) (bird); ((typeof(&GDFlock_Bird_point)) java_virtual_method(c23_receiver, "point", "point(double|double|double|)", (void*) &GDFlock_Bird_point))(c23_receiver, dy, -dx, weight); }));
        }
}


// throws Exception
void GDFlock_step(GDFlock* this, BasicArrayList* layers, int64_t frame, int64_t elapsed, bool rotate) {
        if (J_X(J_X(IdentityHashMap_containsKey(J_F(this->stepped), layers)) && J_X(J_X(((int64_t) java_unbox_int64_nullable(J_X(IdentityHashMap_get(J_F(this->stepped), layers))))) == frame))) {
            return;
        }
        J_S(IdentityHashMap_put(J_F(this->stepped), layers, frame));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        if (J_X(J_X(java_array_length(J_F(this->birds))) < size)) {
            J_S(J_SET(this->birds, J_X(JAVA_ARRAY_NEW(GDFlock_Bird*, size))));
        }
        for (int32_t i = 0; i < size; i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            J_VAR(GDFlock_Bird*, bird, J_X(GDFlock_bird(this, layer)));
            if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); (bool) (jo1 != J_X(JAVA_ROUND(J_F(bird->x)))); }))) {
                J_S(J_SET(bird->x, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))));
            }
            if (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); (bool) (jo2 != J_X(JAVA_ROUND(J_F(bird->y)))); }))) {
                J_S(J_SET(bird->y, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))));
            }
            J_S(J_SET(bird->rotate, rotate));
            J_S(J_SET(bird->configured, true));
            J_S(J_SET((*JAVA_AT(J_F(this->birds), i)), bird));
        }
        for (int32_t i = 0; i < size; i++) {
            J_S(({ void* c23_receiver = (void*) (J_L((*JAVA_AT(J_F(this->birds), i)))); ((typeof(&GDFlock_Bird_steer)) java_virtual_method(c23_receiver, "steer", "steer(GDFlock_Bird[]|int|)", (void*) &GDFlock_Bird_steer))(c23_receiver, J_F(this->birds), size); }));
        }
        double seconds = J_X(J_X(J_X(JAVA_MAX(0, elapsed)) * 0.001));
        for (int32_t i = 0; i < size; i++) {
            J_S(({ auto jo3 = J_X(J_L((*JAVA_AT(J_F(this->birds), i)))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDFlock_Bird_move)) java_virtual_method(c23_receiver, "move", "move(GDGameLayer|double|)", (void*) &GDFlock_Bird_move))(c23_receiver, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))), seconds); }); }));
        }
}


void GDFlock_remove(GDFlock* this, GDGameLayer* layer) {
        J_S(WeakHashMap_remove(J_F(this->flock), layer));
}


void GDFlock_clear(GDFlock* this) {
        J_S(WeakHashMap_clear(J_F(this->flock)));
        J_S(IdentityHashMap_clear(J_F(this->stepped)));
        J_S(J_SET(this->birds, J_X(JAVA_ARRAY_NEW(GDFlock_Bird*, 0))));
}


JAVA_REFS_OF(GDFlock_Bird, nullptr, JAVA_FIELD_OFFSET(GDFlock_Bird, x), JAVA_FIELD_OFFSET(GDFlock_Bird, y), JAVA_FIELD_OFFSET(GDFlock_Bird, vx), JAVA_FIELD_OFFSET(GDFlock_Bird, vy), JAVA_FIELD_OFFSET(GDFlock_Bird, ax), JAVA_FIELD_OFFSET(GDFlock_Bird, ay), JAVA_FIELD_OFFSET(GDFlock_Bird, requestX), JAVA_FIELD_OFFSET(GDFlock_Bird, requestY), JAVA_FIELD_OFFSET(GDFlock_Bird, speed), JAVA_FIELD_OFFSET(GDFlock_Bird, acceleration), JAVA_FIELD_OFFSET(GDFlock_Bird, cohesion), JAVA_FIELD_OFFSET(GDFlock_Bird, separation), JAVA_FIELD_OFFSET(GDFlock_Bird, alignment), JAVA_FIELD_OFFSET(GDFlock_Bird, cohesionRadius), JAVA_FIELD_OFFSET(GDFlock_Bird, separationRadius), JAVA_FIELD_OFFSET(GDFlock_Bird, alignmentRadius), JAVA_FIELD_OFFSET(GDFlock_Bird, rotate), JAVA_FIELD_OFFSET(GDFlock_Bird, configured), JAVA_FIELD_OFFSET(GDFlock_Bird, changed), -1);

    
    
    

static void GDFlock_Bird_staticInitBody(void) {
}

void GDFlock_Bird_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDFlock$Bird", GDFlock_Bird_staticInitBody);
}

void GDFlock_Bird_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDFlock_Bird", nullptr);
    java_register_class_name("GDFlock_Bird", "org.allbinary.game.canvas.GDFlock$Bird");
    java_register_method("GDFlock_Bird", "<new>", (void*) GDFlock_Bird_new);
    java_register_method("GDFlock_Bird", "point", (void*) GDFlock_Bird_point);
    java_register_method("GDFlock_Bird", "point(double|double|double|)", (void*) GDFlock_Bird_point);
    java_register_method("GDFlock_Bird", "point@4", (void*) GDFlock_Bird_point);
    java_register_method("GDFlock_Bird", "steer", (void*) GDFlock_Bird_steer);
    java_register_method("GDFlock_Bird", "steer(GDFlock_Bird[]|int|)", (void*) GDFlock_Bird_steer);
    java_register_method("GDFlock_Bird", "steer@3", (void*) GDFlock_Bird_steer);
    java_register_method("GDFlock_Bird", "move", (void*) GDFlock_Bird_move);
    java_register_method("GDFlock_Bird", "move(GDGameLayer|double|)", (void*) GDFlock_Bird_move);
    java_register_method("GDFlock_Bird", "move@3", (void*) GDFlock_Bird_move);
    registered = true;
}

static void GDFlock_Bird_initFields(GDFlock_Bird* this) {
        
        
        
        
        
        
        
        
        J_S(J_SET(this->speed, 360.0));
        J_S(J_SET(this->acceleration, 360.0));
        J_S(J_SET(this->cohesion, 1.0));
        J_S(J_SET(this->separation, 10.0));
        J_S(J_SET(this->alignment, 1.0));
        J_S(J_SET(this->cohesionRadius, 64.0));
        J_S(J_SET(this->separationRadius, 32.0));
        J_S(J_SET(this->alignmentRadius, 48.0));
        J_S(J_SET(this->rotate, true));
        
        
}

void GDFlock_Bird_init(GDFlock_Bird* this) {
    GDFlock_Bird_register();
    GDFlock_Bird_staticInit();
    GDFlock_Bird_initFields(this);
}

GDFlock_Bird* GDFlock_Bird_new(void) {
    GDFlock_Bird* this = JAVA_NEW(GDFlock_Bird);
    GDFlock_Bird_init(this);
    return this;
}
    

    void GDFlock_Bird_point(GDFlock_Bird* this, double dx, double dy, double weight) {
            double length = J_X(J_X(hypot(dx, dy)));
            if (length > 0.0) {
                this->requestX += weight * dx / length;
                this->requestY += weight * dy / length;
            }
    }
    

    void GDFlock_Bird_steer(GDFlock_Bird* this, GDFlock_Bird** neighbors, int32_t size) {
            double separateX = 0.0;
            double separateY = 0.0;
            double alignX = 0.0;
            double alignY = 0.0;
            double gatherX = 0.0;
            double gatherY = 0.0;
            double close = J_X(J_X(J_F(this->separationRadius) * J_F(this->separationRadius)));
            double parallel = J_X(J_X(J_F(this->alignmentRadius) * J_F(this->alignmentRadius)));
            double gather = J_X(J_X(J_F(this->cohesionRadius) * J_F(this->cohesionRadius)));
            for (int32_t i = 0; i < size; i++) {
                J_VAR(GDFlock_Bird*, other, J_F((*JAVA_AT(neighbors, i))));
                if (other == this) {
                    continue;
                }
                double dx = J_X(J_X(J_F(other->x) - J_F(this->x)));
                double dy = J_X(J_X(J_F(other->y) - J_F(this->y)));
                double distance = dx * dx + dy * dy;
                if (distance < close && distance > 0.0) {
                    separateX -= dx / distance;
                    separateY -= dy / distance;
                }
                if (distance < parallel) {
                    J_S(alignX += J_F(other->vx));
                    J_S(alignY += J_F(other->vy));
                }
                if (distance < gather) {
                    gatherX += dx;
                    gatherY += dy;
                }
            }
            J_S(((typeof(&GDFlock_Bird_point)) java_virtual_method(this, "point", "point(double|double|double|)", (void*) &GDFlock_Bird_point))(this, separateX, separateY, J_F(this->separation)));
            J_S(((typeof(&GDFlock_Bird_point)) java_virtual_method(this, "point", "point(double|double|double|)", (void*) &GDFlock_Bird_point))(this, alignX, alignY, J_F(this->alignment)));
            J_S(((typeof(&GDFlock_Bird_point)) java_virtual_method(this, "point", "point(double|double|double|)", (void*) &GDFlock_Bird_point))(this, gatherX, gatherY, J_F(this->cohesion)));
            double desired = J_X(J_X(hypot(J_F(this->requestX), J_F(this->requestY))));
            double factor = J_X(J_X((desired > 0.0 ? J_X(J_F(this->speed) / desired) : 0)));
            J_S(J_SET(this->ax, J_X(J_X(J_F(this->requestX) * factor) - J_F(this->vx))));
            J_S(J_SET(this->ay, J_X(J_X(J_F(this->requestY) * factor) - J_F(this->vy))));
            double length = J_X(J_X(hypot(J_F(this->ax), J_F(this->ay))));
            if (J_X(length > J_F(this->acceleration))) {
                J_S(this->ax *= J_X(J_F(this->acceleration) / length));
                J_S(this->ay *= J_X(J_F(this->acceleration) / length));
            }
            J_S(J_SET(this->requestX, 0.0));
            J_S(J_SET(this->requestY, 0.0));
    }
    

    // throws Exception
    void GDFlock_Bird_move(GDFlock_Bird* this, GDGameLayer* layer, double seconds) {
            double oldX = J_X(J_F(this->vx));
            double oldY = J_X(J_F(this->vy));
            J_S(this->vx += J_X(J_F(this->ax) * seconds));
            J_S(this->vy += J_X(J_F(this->ay) * seconds));
            double length = J_X(J_X(hypot(J_F(this->vx), J_F(this->vy))));
            if (J_X(length > J_F(this->speed))) {
                J_S(this->vx *= J_X(J_F(this->speed) / length));
                J_S(this->vy *= J_X(J_F(this->speed) / length));
            }
            J_S(this->x += J_X(J_X((J_X(oldX + J_F(this->vx))) * seconds) * 0.5));
            J_S(this->y += J_X(J_X((J_X(oldY + J_F(this->vy))) * seconds) * 0.5));
            J_VAR(GDObject*, anyType, J_F(layer->gdObject));
            J_S(GDObject_setX(anyType, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->x)))))));
            J_S(GDObject_setY(anyType, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->y)))))));
            if (J_X(J_F(this->rotate) && length > 0.0)) {
                int16_t heading = J_X(J_X((int16_t) JAVA_TO_INT32(J_X(java_math_floorMod(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((J_X(atan2(J_F(this->vy), J_F(this->vx)))) * 180.0 / 3.14159265358979323846)))))), 360)))));
                if (J_X(J_X(java_array_length(J_F(layer->worldImage))) > 0)) {
                    J_S(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAngle2)) java_virtual_method(c23_receiver, "setAngle@2", "setAngle(short|)", (void*) &GDObject_setAngle2))(c23_receiver, heading); }));
                } else {
                    J_S(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, heading, layer); }));
                }
            }
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updatePosition)) java_virtual_method(c23_receiver, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(c23_receiver); }));
    }

