// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDParticleEmitter.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


typedef struct GDParticleEmitter_Particle GDParticleEmitter_Particle;
struct GDParticleEmitter_Particle {
    double x;
    double y;
    double vx;
    double vy;
    double age;
    double life;
    double spin;
    double bearing;
};
extern const JavaRefs GDParticleEmitter_Particle_refs;


GDParticleEmitter_Particle* GDParticleEmitter_Particle_new(void);
void GDParticleEmitter_Particle_init(GDParticleEmitter_Particle* this);
#define GDParticleEmitter_Particle_new0 GDParticleEmitter_Particle_new
#define GDParticleEmitter_Particle_init0 GDParticleEmitter_Particle_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDParticleEmitter_Particle_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDParticleEmitter_Particle_register(void);

JAVA_REFS_OF(GDParticleEmitter, nullptr, JAVA_FIELD_OFFSET(GDParticleEmitter, particles), JAVA_FIELD_OFFSET(GDParticleEmitter, random), JAVA_FIELD_OFFSET(GDParticleEmitter, count), JAVA_FIELD_OFFSET(GDParticleEmitter, remaining), JAVA_FIELD_OFFSET(GDParticleEmitter, credit), JAVA_FIELD_OFFSET(GDParticleEmitter, flow), JAVA_FIELD_OFFSET(GDParticleEmitter, autoDestroy), JAVA_FIELD_OFFSET(GDParticleEmitter, radius), JAVA_FIELD_OFFSET(GDParticleEmitter, angle), JAVA_FIELD_OFFSET(GDParticleEmitter, arc), JAVA_FIELD_OFFSET(GDParticleEmitter, force), JAVA_FIELD_OFFSET(GDParticleEmitter, forceRange), JAVA_FIELD_OFFSET(GDParticleEmitter, lifetime), JAVA_FIELD_OFFSET(GDParticleEmitter, lifeRange), JAVA_FIELD_OFFSET(GDParticleEmitter, gravityX), JAVA_FIELD_OFFSET(GDParticleEmitter, gravityY), JAVA_FIELD_OFFSET(GDParticleEmitter, start), JAVA_FIELD_OFFSET(GDParticleEmitter, end), JAVA_FIELD_OFFSET(GDParticleEmitter, additive), JAVA_FIELD_OFFSET(GDParticleEmitter, line), JAVA_FIELD_OFFSET(GDParticleEmitter, width), JAVA_FIELD_OFFSET(GDParticleEmitter, height), JAVA_FIELD_OFFSET(GDParticleEmitter, initialSize), JAVA_FIELD_OFFSET(GDParticleEmitter, sizeChange), JAVA_FIELD_OFFSET(GDParticleEmitter, texture), JAVA_FIELD_OFFSET(GDParticleEmitter, textureWidth), JAVA_FIELD_OFFSET(GDParticleEmitter, textureHeight), JAVA_FIELD_OFFSET(GDParticleEmitter, pixels), JAVA_FIELD_OFFSET(GDParticleEmitter, disk), JAVA_FIELD_OFFSET(GDParticleEmitter, minSpin), JAVA_FIELD_OFFSET(GDParticleEmitter, spinRange), -1);





static void GDParticleEmitter_emit(GDParticleEmitter* this);


static int32_t GDParticleEmitter_channel(GDParticleEmitter* this, int32_t index, double t);

static void GDParticleEmitter_blend(GDParticleEmitter* this, int32_t index, int32_t alpha, int32_t red, int32_t green, int32_t blue);


static void GDParticleEmitter_staticInitBody(void) {
}

void GDParticleEmitter_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDParticleEmitter", GDParticleEmitter_staticInitBody);
}

void GDParticleEmitter_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDParticleEmitter", nullptr);
    java_register_class_name("GDParticleEmitter", "org.allbinary.game.layer.GDParticleEmitter");
    java_register_method("GDParticleEmitter", "configureRendering", (void*) GDParticleEmitter_configureRendering);
    java_register_method("GDParticleEmitter", "configureRendering(boolean|double|double|)", (void*) GDParticleEmitter_configureRendering);
    java_register_method("GDParticleEmitter", "configureRendering@4", (void*) GDParticleEmitter_configureRendering);
    java_register_method("GDParticleEmitter", "size", (void*) GDParticleEmitter_size);
    java_register_method("GDParticleEmitter", "size()", (void*) GDParticleEmitter_size);
    java_register_method("GDParticleEmitter", "size@1", (void*) GDParticleEmitter_size);
    java_register_method("GDParticleEmitter", "emit", (void*) GDParticleEmitter_emit);
    java_register_method("GDParticleEmitter", "emit()", (void*) GDParticleEmitter_emit);
    java_register_method("GDParticleEmitter", "emit@1", (void*) GDParticleEmitter_emit);
    java_register_method("GDParticleEmitter", "step", (void*) GDParticleEmitter_step);
    java_register_method("GDParticleEmitter", "step(long|)", (void*) GDParticleEmitter_step);
    java_register_method("GDParticleEmitter", "step@2", (void*) GDParticleEmitter_step);
    java_register_method("GDParticleEmitter", "channel", (void*) GDParticleEmitter_channel);
    java_register_method("GDParticleEmitter", "channel(int|double|)", (void*) GDParticleEmitter_channel);
    java_register_method("GDParticleEmitter", "channel@3", (void*) GDParticleEmitter_channel);
    java_register_method("GDParticleEmitter", "blend", (void*) GDParticleEmitter_blend);
    java_register_method("GDParticleEmitter", "blend(int|int|int|int|int|)", (void*) GDParticleEmitter_blend);
    java_register_method("GDParticleEmitter", "blend@6", (void*) GDParticleEmitter_blend);
    java_register_method("GDParticleEmitter", "paint", (void*) GDParticleEmitter_paint);
    java_register_method("GDParticleEmitter", "paint(Graphics|int|int|)", (void*) GDParticleEmitter_paint);
    java_register_method("GDParticleEmitter", "paint@4", (void*) GDParticleEmitter_paint);
    registered = true;
}

static void GDParticleEmitter_initFields(GDParticleEmitter* this) {
    
    J_S(J_SET(this->random, J_X(Random_new())));
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->texture, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 1, (int32_t[]){ -1 })))));
    J_S(J_SET(this->textureWidth, 1));
    J_S(J_SET(this->textureHeight, 1));
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
}


void GDParticleEmitter_init(GDParticleEmitter* this, int32_t capacity, int32_t tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int32_t* start, int32_t* end, bool additive, bool line, double width, double height, double initialSize, double finalSize, const char* resource) {
    GDParticleEmitter_register();
    GDParticleEmitter_staticInit();
    GDParticleEmitter_initFields(this);
        J_S(J_SET(this->particles, J_X(JAVA_ARRAY_NEW(GDParticleEmitter_Particle*, J_X(JAVA_MAX(1, capacity))))));
        J_S(J_SET(this->flow, flow));
        J_S(J_SET(this->autoDestroy, autoDestroy));
        J_S(J_SET(this->radius, radius));
        J_S(J_SET(this->angle, fromAngle));
        J_S(J_SET(this->arc, toAngle - fromAngle));
        J_S(J_SET(this->force, minForce));
        J_S(J_SET(this->forceRange, maxForce - minForce));
        J_S(J_SET(this->lifetime, minLife));
        J_S(J_SET(this->lifeRange, maxLife - minLife));
        J_S(J_SET(this->gravityX, gravityX));
        J_S(J_SET(this->gravityY, gravityY));
        J_S(J_SET(this->start, start));
        J_S(J_SET(this->end, end));
        J_S(J_SET(this->additive, additive));
        J_S(J_SET(this->line, line));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->initialSize, initialSize * 0.01));
        J_S(J_SET(this->sizeChange, (finalSize - initialSize) * 0.01));
        if (J_X(!line && J_X(!J_X((resource[0] == '\0'))))) {
            J_VAR(Image*, image, J_X(GDWorldImage_load(resource)));
            J_S(J_SET(this->textureWidth, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
            J_S(J_SET(this->textureHeight, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))));
            J_S(J_SET(this->texture, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->textureWidth) * J_F(this->textureHeight))))));
            J_S(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, J_F(this->texture), 0, J_F(this->textureWidth), 0, 0, J_F(this->textureWidth), J_F(this->textureHeight)); }));
        }
        J_S(J_SET(this->remaining, tank));
}

GDParticleEmitter* GDParticleEmitter_new(int32_t capacity, int32_t tank, double flow, bool autoDestroy, double radius, double fromAngle, double toAngle, double minForce, double maxForce, double minLife, double maxLife, double gravityX, double gravityY, int32_t* start, int32_t* end, bool additive, bool line, double width, double height, double initialSize, double finalSize, const char* resource) {
    GDParticleEmitter* this = JAVA_NEW(GDParticleEmitter);
    GDParticleEmitter_init(this, capacity, tank, flow, autoDestroy, radius, fromAngle, toAngle, minForce, maxForce, minLife, maxLife, gravityX, gravityY, start, end, additive, line, width, height, initialSize, finalSize, resource);
    return this;
}


void GDParticleEmitter_configureRendering(GDParticleEmitter* this, bool disk, double minSpin, double maxSpin) {
        J_S(J_SET(this->disk, disk));
        J_S(J_SET(this->minSpin, J_X(((minSpin) * 3.14159265358979323846 / 180.0))));
        J_S(J_SET(this->spinRange, J_X(((maxSpin - minSpin) * 3.14159265358979323846 / 180.0))));
}


int32_t GDParticleEmitter_size(GDParticleEmitter* this) {
        return J_X(J_F(this->count));
}


static void GDParticleEmitter_emit(GDParticleEmitter* this) {
        if (J_X(J_L((*JAVA_AT(J_F(this->particles), J_F(this->count)))) == nullptr)) {
            J_S(({ auto jo1 = J_X(J_F(this->count)); J_SET((*JAVA_AT(J_F(this->particles), jo1)), J_X(GDParticleEmitter_Particle_new())); }));
        }
        J_VAR(GDParticleEmitter_Particle*, particle, J_L((*JAVA_AT(J_F(this->particles), this->count++))));
        double direction = J_X(J_X(((J_X(J_F(this->angle) + J_X(J_F(this->arc) * J_X(Random_nextDouble(J_F(this->random)))))) * 3.14159265358979323846 / 180.0)));
        double speed = J_X(J_X(J_F(this->force) + J_X(J_F(this->forceRange) * J_X(Random_nextDouble(J_F(this->random))))));
        double distance = J_X(J_X(J_F(this->radius) * J_X(sqrt(J_X(Random_nextDouble(J_F(this->random)))))));
        double bearing = J_X(J_X(J_X(J_X(Random_nextDouble(J_F(this->random))) * 2.0) * J_X((Math_staticInit(), Math_PI))));
        J_S(J_SET(particle->x, J_X(distance * J_X(cos(bearing)))));
        J_S(J_SET(particle->y, J_X(distance * J_X(sin(bearing)))));
        J_S(J_SET(particle->vx, J_X(speed * J_X(cos(direction)))));
        J_S(J_SET(particle->vy, J_X(speed * J_X(sin(direction)))));
        J_S(J_SET(particle->age, 0));
        J_S(J_SET(particle->spin, J_X(({ auto jo2 = J_X(J_F(this->minSpin)); jo2 + J_X(({ auto jo3 = J_X(J_F(this->spinRange)); jo3 * J_X(Random_nextDouble(J_F(this->random))); })); }))));
        J_S(J_SET(particle->bearing, direction));
        J_S(J_SET(particle->life, J_X(JAVA_MAX(0.001, J_X(J_F(this->lifetime) + J_X(J_F(this->lifeRange) * J_X(Random_nextDouble(J_F(this->random)))))))));
        if (J_X(J_F(this->remaining) > 0)) {
            this->remaining--;
        }
}


bool GDParticleEmitter_step(GDParticleEmitter* this, int64_t elapsed) {
        double seconds = ((double) elapsed) * 0.001;
        for (int32_t i = J_X(J_X(J_F(this->count) - 1)); i >= 0; i--) {
            J_VAR(GDParticleEmitter_Particle*, particle, J_L((*JAVA_AT(J_F(this->particles), i))));
            J_S(particle->age = JAVA_NARROW(particle->age, particle->age + (seconds)));
            if (J_X(J_F(particle->age) >= J_F(particle->life))) {
                J_S(J_SET((*JAVA_AT(J_F(this->particles), i)), J_L((*JAVA_AT(J_F(this->particles), --this->count)))));
                J_S(J_SET((*JAVA_AT(J_F(this->particles), J_F(this->count))), particle));
                continue;
            }
            J_S(particle->x = JAVA_NARROW(particle->x, particle->x + (J_X((J_X(J_F(particle->vx) + J_X(J_X(J_F(this->gravityX) * seconds) * 0.5))) * seconds))));
            J_S(particle->y = JAVA_NARROW(particle->y, particle->y + (J_X((J_X(J_F(particle->vy) + J_X(J_X(J_F(this->gravityY) * seconds) * 0.5))) * seconds))));
            J_S(particle->vx = JAVA_NARROW(particle->vx, particle->vx + (J_X(J_F(this->gravityX) * seconds))));
            J_S(particle->vy = JAVA_NARROW(particle->vy, particle->vy + (J_X(J_F(this->gravityY) * seconds))));
        }
        J_S(this->credit += J_X((J_X(J_F(this->flow) < 0.0) ? J_X(java_array_length(J_F(this->particles))) : J_X(J_F(this->flow) * seconds))));
        int32_t requested = J_X(J_X(java_double_to_int32(J_F(this->credit))));
        this->credit -= requested;
        for (int32_t i = 0; J_X(J_X(i < requested && J_X(J_F(this->remaining) != 0)) && J_X(J_F(this->count) < J_X(java_array_length(J_F(this->particles))))); i++) {
            J_S(GDParticleEmitter_emit(this));
        }
        return J_X(J_X(J_X(J_F(this->autoDestroy) && J_X(J_F(this->remaining) == 0)) && J_X(J_F(this->count) == 0)));
}


static int32_t GDParticleEmitter_channel(GDParticleEmitter* this, int32_t index, double t) {
        return J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, J_X(java_double_to_int32((J_X(((double) J_L((*JAVA_AT(J_F(this->start), index)))) + J_X(((double) (J_X(J_L((*JAVA_AT(J_F(this->end), index))) - J_L((*JAVA_AT(J_F(this->start), index)))))) * t))))))))));
}


static void GDParticleEmitter_blend(GDParticleEmitter* this, int32_t index, int32_t alpha, int32_t red, int32_t green, int32_t blue) {
        if (alpha == 0) {
            return;
        }
        int32_t previous = J_X(J_L((*JAVA_AT(J_F(this->pixels), index))));
        int32_t weight = J_X(J_X((J_F(this->additive) ? 255 : 255 - alpha)));
        int32_t a = J_X(J_X(JAVA_MIN(255, J_X(alpha + J_X(J_X((J_X(java_int32_unsigned_shift(previous, (int32_t) (24)))) * weight) / 255)))));
        int32_t r = J_X(J_X(JAVA_MIN(255, J_X((J_X(red * alpha + J_X((J_X((J_X(java_int32_unsigned_shift(previous, (int32_t) (16)))) & 255)) * weight))) / 255))));
        int32_t g = J_X(J_X(JAVA_MIN(255, J_X((J_X(green * alpha + J_X((J_X((J_X(java_int32_unsigned_shift(previous, (int32_t) (8)))) & 255)) * weight))) / 255))));
        int32_t b = J_X(J_X(JAVA_MIN(255, (blue * alpha + (previous & 255) * weight) / 255)));
        J_S(J_SET((*JAVA_AT(J_F(this->pixels), index)), (a << 24) | (r << 16) | (g << 8) | b));
}


void GDParticleEmitter_paint(GDParticleEmitter* this, Graphics* graphics, int32_t x, int32_t y) {
        if (J_X(J_F(this->count) == 0)) {
            return;
        }
        int32_t left = J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)));
        int32_t top = J_X(J_X((Integer_staticInit(), Integer_MAX_VALUE)));
        int32_t right = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
        int32_t bottom = J_X(J_X((Integer_staticInit(), Integer_MIN_VALUE)));
        int32_t pad = J_X(J_X(2 + J_X(java_double_to_int32(J_X(ceil(J_X((J_X(J_F(this->width) + J_F(this->height))) * J_X(JAVA_MAX(J_F(this->initialSize), J_X(J_F(this->initialSize) + J_F(this->sizeChange)))))))))));
        for (int32_t i = 0; J_X(i < J_F(this->count)); i++) {
            J_VAR(GDParticleEmitter_Particle*, p, J_L((*JAVA_AT(J_F(this->particles), i))));
            J_S(left = J_X(JAVA_MIN(left, J_X(J_X(JAVA_TO_INT32(J_F(p->x))) - pad))));
            J_S(right = J_X(JAVA_MAX(right, J_X(J_X(JAVA_TO_INT32(J_F(p->x))) + pad))));
            J_S(top = J_X(JAVA_MIN(top, J_X(J_X(JAVA_TO_INT32(J_F(p->y))) - pad))));
            J_S(bottom = J_X(JAVA_MAX(bottom, J_X(J_X(JAVA_TO_INT32(J_F(p->y))) + pad))));
        }
        J_S(left = J_X(JAVA_MAX(left, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo1 - x; })))));
        J_S(top = J_X(JAVA_MAX(top, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo2 - y; })))));
        J_S(right = J_X(JAVA_MIN(right, J_X(({ auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo4 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); }))); jo3 - x; })))));
        J_S(bottom = J_X(JAVA_MIN(bottom, J_X(({ auto jo5 = J_X(J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo6 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); }))); jo5 - y; })))));
        int32_t stride = right - left;
        int32_t rows = bottom - top;
        if (stride <= 0 || rows <= 0) {
            return;
        }
        int32_t length = stride * rows;
        if (J_X(J_X(java_array_length(J_F(this->pixels))) < length)) {
            J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, length + length / 4))));
        }
        J_S(Arrays_fill(J_F(this->pixels), 0, length, 0));
        for (int32_t i = 0; J_X(i < J_F(this->count)); i++) {
            J_VAR(GDParticleEmitter_Particle*, p, J_L((*JAVA_AT(J_F(this->particles), i))));
            double t = J_X(J_X(JAVA_DIVIDE(J_F(p->age), J_F(p->life))));
            int32_t alpha = J_X(J_X(GDParticleEmitter_channel(this, 3, t)));
            int32_t red = J_X(J_X(GDParticleEmitter_channel(this, 0, t)));
            int32_t green = J_X(J_X(GDParticleEmitter_channel(this, 1, t)));
            int32_t blue = J_X(J_X(GDParticleEmitter_channel(this, 2, t)));
            double scale = J_X(J_X(J_F(this->initialSize) + J_X(t * J_F(this->sizeChange))));
            int32_t w = J_X(J_X(JAVA_MAX(1, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->width) * scale))))))));
            int32_t h = J_X(J_X(JAVA_MAX(1, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->height) * scale))))))));
            int32_t cx = J_X(J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(p->x))))) - left));
            int32_t cy = J_X(J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(p->y))))) - top));
            if (J_F(this->disk)) {
                for (int32_t dy = J_X(J_X(JAVA_MAX(-w, -cy))); J_X(dy <= J_X(JAVA_MIN(w, rows - 1 - cy))); dy++) {
                    int32_t extent = J_X(J_X(java_double_to_int32(J_X(sqrt(((double) w) * ((double) w) - dy * dy)))));
                    for (int32_t dx = J_X(J_X(JAVA_MAX(-extent, -cx))); J_X(dx <= J_X(JAVA_MIN(extent, stride - 1 - cx))); dx++) {
                        J_S(GDParticleEmitter_blend(this, (((double) cy) + dy) * ((double) stride) + ((double) cx) + dx, alpha, red, green, blue));
                    }
                }
            } else if (J_F(this->line)) {
                double direction = J_X(J_X((J_X(J_X(J_F(p->spin) == 0) && (J_X(J_X(J_F(p->vx) != 0) || J_X(J_F(p->vy) != 0)))) ? J_X(atan2(J_F(p->vy), J_F(p->vx))) : J_X(J_F(p->bearing) + J_X(J_F(p->age) * J_F(p->spin))))));
                double cos = J_X(J_X(__builtin_cos(direction)));
                double sin = J_X(J_X(__builtin_sin(direction)));
                for (int32_t j = -w / 2; j < w - w / 2; j++) {
                    for (int32_t k = -h / 2; k < h - h / 2; k++) {
                        int32_t px = J_X(J_X(cx + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(cos * ((double) j) - sin * ((double) k)))))));
                        int32_t py = J_X(J_X(cy + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(sin * ((double) j) + cos * ((double) k)))))));
                        if (px >= 0 && py >= 0 && px < stride && py < rows) {
                            J_S(GDParticleEmitter_blend(this, py * stride + px, alpha, red, green, blue));
                        }
                    }
                }
            } else if (J_X(J_F(p->spin) != 0)) {
                double cos = J_X(J_X(__builtin_cos(J_X(J_F(p->age) * J_F(p->spin)))));
                double sin = J_X(J_X(__builtin_sin(J_X(J_F(p->age) * J_F(p->spin)))));
                int32_t radius = J_X(J_X(java_double_to_int32(J_X(ceil(J_X(J_X(hypot(w, h)) / 2.0))))));
                for (int32_t py = J_X(J_X(JAVA_MAX(0, cy - radius))); J_X(py < J_X(JAVA_MIN(rows, cy + radius))); py++) {
                    for (int32_t px = J_X(J_X(JAVA_MAX(0, cx - radius))); J_X(px < J_X(JAVA_MIN(stride, cx + radius))); px++) {
                        double dx = ((double) (px - cx)) + 0.5;
                        double dy = ((double) (py - cy)) + 0.5;
                        int32_t sx = J_X(J_X(java_double_to_int32(J_X(floor(J_X((0.5 + (dx * cos + dy * sin) / ((double) w)) * ((double) J_F(this->textureWidth))))))));
                        int32_t sy = J_X(J_X(java_double_to_int32(J_X(floor(J_X((0.5 + (dy * cos - dx * sin) / ((double) h)) * ((double) J_F(this->textureHeight))))))));
                        if (J_X(J_X(sx < 0 || sy < 0 || J_X(sx >= J_F(this->textureWidth))) || J_X(sy >= J_F(this->textureHeight)))) {
                            continue;
                        }
                        int32_t sample = J_X(J_L((*JAVA_AT(J_F(this->texture), J_X(J_X(sy * J_F(this->textureWidth)) + sx)))));
                        J_S(GDParticleEmitter_blend(this, py * stride + px, J_X(J_X(alpha * (J_X(java_int32_unsigned_shift(sample, (int32_t) (24))))) / 255), J_X(J_X(red * (J_X((J_X(java_int32_unsigned_shift(sample, (int32_t) (16)))) & 255))) / 255), J_X(J_X(green * (J_X((J_X(java_int32_unsigned_shift(sample, (int32_t) (8)))) & 255))) / 255), blue * (sample & 255) / 255));
                    }
                }
            } else {
                int32_t ox = cx - w / 2;
                int32_t oy = cy - h / 2;
                for (int32_t py = J_X(J_X(JAVA_MAX(0, oy))); J_X(py < J_X(JAVA_MIN(rows, oy + h))); py++) {
                    int32_t sy = J_X(J_X(java_int32_divide(J_X((py - oy) * J_F(this->textureHeight)), h)));
                    for (int32_t px = J_X(J_X(JAVA_MAX(0, ox))); J_X(px < J_X(JAVA_MIN(stride, ox + w))); px++) {
                        int32_t sample = J_X(J_L((*JAVA_AT(J_F(this->texture), J_X(J_X(sy * J_F(this->textureWidth)) + J_X(java_int32_divide(J_X((px - ox) * J_F(this->textureWidth)), w)))))));
                        J_S(GDParticleEmitter_blend(this, py * stride + px, J_X(J_X(alpha * (J_X(java_int32_unsigned_shift(sample, (int32_t) (24))))) / 255), J_X(J_X(red * (J_X((J_X(java_int32_unsigned_shift(sample, (int32_t) (16)))) & 255))) / 255), J_X(J_X(green * (J_X((J_X(java_int32_unsigned_shift(sample, (int32_t) (8)))) & 255))) / 255), blue * (sample & 255) / 255));
                    }
                }
            }
        }
        for (int32_t i = 0; i < length; i++) {
            int32_t pixel = J_X(J_L((*JAVA_AT(J_F(this->pixels), i))));
            int32_t alpha = J_X(J_X(java_int32_unsigned_shift(pixel, (int32_t) (24))));
            if (alpha > 0 && alpha < 255) {
                J_S(J_SET((*JAVA_AT(J_F(this->pixels), i)), J_X(J_X(J_X((alpha << 24) | (J_X((J_X(java_int32_divide(J_X((J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (16)))) & 255)) * 255), alpha))) << 16))) | (J_X((J_X(java_int32_divide(J_X((J_X((J_X(java_int32_unsigned_shift(pixel, (int32_t) (8)))) & 255)) * 255), alpha))) << 8))) | (J_X(java_int32_divide((pixel & 255) * 255, alpha))))));
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, stride, x + left, y + top, stride, rows, true); }));
}


JAVA_REFS_OF(GDParticleEmitter_Particle, nullptr, JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, x), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, y), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, vx), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, vy), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, age), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, life), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, spin), JAVA_FIELD_OFFSET(GDParticleEmitter_Particle, bearing), -1);


static void GDParticleEmitter_Particle_staticInitBody(void) {
}

void GDParticleEmitter_Particle_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDParticleEmitter$Particle", GDParticleEmitter_Particle_staticInitBody);
}

void GDParticleEmitter_Particle_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDParticleEmitter_Particle", nullptr);
    java_register_class_name("GDParticleEmitter_Particle", "org.allbinary.game.layer.GDParticleEmitter$Particle");
    java_register_method("GDParticleEmitter_Particle", "<new>", (void*) GDParticleEmitter_Particle_new);
    registered = true;
}

static void GDParticleEmitter_Particle_initFields(GDParticleEmitter_Particle* this) {
        
        
        
        
        
        
        
        
}

void GDParticleEmitter_Particle_init(GDParticleEmitter_Particle* this) {
    GDParticleEmitter_Particle_register();
    GDParticleEmitter_Particle_staticInit();
    GDParticleEmitter_Particle_initFields(this);
}

GDParticleEmitter_Particle* GDParticleEmitter_Particle_new(void) {
    GDParticleEmitter_Particle* this = JAVA_NEW(GDParticleEmitter_Particle);
    GDParticleEmitter_Particle_init(this);
    return this;
}

