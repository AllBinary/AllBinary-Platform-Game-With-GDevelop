// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDLevelSelector.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


GDLevelSelector* GDLevelSelector_NONE;
JAVA_REFS_OF(GDLevelSelector, nullptr, JAVA_FIELD_OFFSET(GDLevelSelector, positions), JAVA_FIELD_OFFSET(GDLevelSelector, total), JAVA_FIELD_OFFSET(GDLevelSelector, slots), JAVA_FIELD_OFFSET(GDLevelSelector, atlas), JAVA_FIELD_OFFSET(GDLevelSelector, showStars), JAVA_FIELD_OFFSET(GDLevelSelector, stars), JAVA_FIELD_OFFSET(GDLevelSelector, unlocked), JAVA_FIELD_OFFSET(GDLevelSelector, chosen), JAVA_FIELD_OFFSET(GDLevelSelector, page), -1);







static void GDLevelSelector_region(GDLevelSelector* this, Graphics* graphics, int32_t index, int32_t width, int32_t height, int32_t x, int32_t y);


static void GDLevelSelector_staticInitBody(void) {
    J_S(J_SET(GDLevelSelector_NONE, J_X(GDLevelSelector_new())));
}

void GDLevelSelector_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDLevelSelector", GDLevelSelector_staticInitBody);
}

void GDLevelSelector_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLevelSelector", nullptr);
    java_register_class_name("GDLevelSelector", "org.allbinary.game.layer.GDLevelSelector");
    java_register_method("GDLevelSelector", "<new>", (void*) GDLevelSelector_new);
    java_register_method("GDLevelSelector", "setStars", (void*) GDLevelSelector_setStars);
    java_register_method("GDLevelSelector", "setStars(Any[]|)", (void*) GDLevelSelector_setStars);
    java_register_method("GDLevelSelector", "setStars@2", (void*) GDLevelSelector_setStars);
    java_register_method("GDLevelSelector", "goToLevel", (void*) GDLevelSelector_goToLevel);
    java_register_method("GDLevelSelector", "goToLevel(int|)", (void*) GDLevelSelector_goToLevel);
    java_register_method("GDLevelSelector", "goToLevel@2", (void*) GDLevelSelector_goToLevel);
    java_register_method("GDLevelSelector", "click", (void*) GDLevelSelector_click);
    java_register_method("GDLevelSelector", "click(int|int|)", (void*) GDLevelSelector_click);
    java_register_method("GDLevelSelector", "click@3", (void*) GDLevelSelector_click);
    java_register_method("GDLevelSelector", "region", (void*) GDLevelSelector_region);
    java_register_method("GDLevelSelector", "region(Graphics|int|int|int|int|int|)", (void*) GDLevelSelector_region);
    java_register_method("GDLevelSelector", "region@7", (void*) GDLevelSelector_region);
    java_register_method("GDLevelSelector", "paint", (void*) GDLevelSelector_paint);
    java_register_method("GDLevelSelector", "paint(Graphics|int|int|)", (void*) GDLevelSelector_paint);
    java_register_method("GDLevelSelector", "paint@4", (void*) GDLevelSelector_paint);
    registered = true;
}

static void GDLevelSelector_initFields(GDLevelSelector* this) {
    
    
    
    
    
    J_S(J_SET(this->stars, J_X(JAVA_ARRAY_NEW(void*, 0))));
    
    
    
}


void GDLevelSelector_init(GDLevelSelector* this) {
    GDLevelSelector_register();
    GDLevelSelector_staticInit();
    GDLevelSelector_initFields(this);
        J_S(J_SET(this->positions, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
        J_S(J_SET(this->total, 0));
        J_S(J_SET(this->slots, 0));
        J_S(J_SET(this->atlas, J_X(JAVA_ARRAY_NEW(Image*, 0))));
        J_S(J_SET(this->showStars, false));
}

GDLevelSelector* GDLevelSelector_new(void) {
    GDLevelSelector* this = JAVA_NEW(GDLevelSelector);
    GDLevelSelector_init(this);
    return this;
}


void GDLevelSelector_init5(GDLevelSelector* this, const char* resource, int32_t count, int32_t available, bool showStars, int32_t* positions) {
    GDLevelSelector_register();
    GDLevelSelector_staticInit();
    GDLevelSelector_initFields(this);
        J_S(J_SET(this->positions, positions));
        J_S(J_SET(this->total, count));
        J_S(J_SET(this->unlocked, available));
        J_S(J_SET(this->slots, J_X(J_X(J_X(java_array_length(positions)) / 2) - 3)));
        J_S(J_SET(this->showStars, showStars));
        J_S(J_SET(this->atlas, J_X(((Image**) JAVA_ARRAY_FROM(Image*, 1, (Image*[]){ J_X(GDWorldImage_load(resource)) })))));
}

GDLevelSelector* GDLevelSelector_new5(const char* resource, int32_t count, int32_t available, bool showStars, int32_t* positions) {
    GDLevelSelector* this = JAVA_NEW(GDLevelSelector);
    GDLevelSelector_init5(this, resource, count, available, showStars, positions);
    return this;
}


void GDLevelSelector_setStars(GDLevelSelector* this, void** values) {
        J_S(J_SET(this->stars, values));
}


void GDLevelSelector_goToLevel(GDLevelSelector* this, int32_t level) {
        if (J_X(J_F(this->slots) > 0)) {
            J_S(J_SET(this->page, J_X(JAVA_DIVIDE(J_X(JAVA_MAX(0, J_X(J_X(JAVA_MIN(level, J_F(this->total))) - 1))), J_F(this->slots)))));
        }
}


void GDLevelSelector_click(GDLevelSelector* this, int32_t x, int32_t y) {
        for (int32_t i = 0; J_X(i < J_X(J_F(this->slots) + 2)); i++) {
            int32_t dx = J_X(J_X(x - J_L((*JAVA_AT(J_F(this->positions), i * 2)))));
            int32_t dy = J_X(J_X(y - J_L((*JAVA_AT(J_F(this->positions), i * 2 + 1)))));
            int32_t size = J_X(J_X((J_X(i < J_F(this->slots)) ? 96 : 64)));
            if (dx < 0 || dy < 0 || dx >= size || dy >= size) {
                continue;
            }
            if (J_X(i == J_F(this->slots))) {
                J_S(J_SET(this->page, J_X(JAVA_MAX(0, J_X(J_F(this->page) - 1)))));
            } else if (J_X(i > J_F(this->slots))) {
                if (J_X(J_X((J_X(J_F(this->page) + 1)) * J_F(this->slots)) < J_F(this->total))) {
                    this->page++;
                }
            } else {
                int32_t level = J_X(J_X(J_X(J_X(J_F(this->page) * J_F(this->slots)) + i) + 1));
                if (J_X(J_X(level <= J_F(this->unlocked)) && J_X(level <= J_F(this->total)))) {
                    J_S(J_SET(this->chosen, level));
                }
            }
            return;
        }
}


static void GDLevelSelector_region(GDLevelSelector* this, Graphics* graphics, int32_t index, int32_t width, int32_t height, int32_t x, int32_t y) {
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRegion)) java_virtual_method(c23_receiver, "drawRegion", "drawRegion(Image|int|int|int|int|int|int|int|int|)", (void*) &Graphics_drawRegion))(c23_receiver, J_L((*JAVA_AT(J_F(this->atlas), 0))), index % 10 * 96, index / 10 * 96, width, height, 0, x, y, J_X(J_LS(Graphics_staticInit(), Graphics_TOP) | J_LS(Graphics_staticInit(), Graphics_LEFT))); }));
}


void GDLevelSelector_paint(GDLevelSelector* this, Graphics* graphics, int32_t x, int32_t y) {
        for (int32_t i = 0; J_X(i < J_F(this->slots)); i++) {
            int32_t level = J_X(J_X(J_X(J_X(J_F(this->page) * J_F(this->slots)) + i) + 1));
            if (J_X(level > J_F(this->total))) {
                break;
            }
            int32_t left = J_X(J_X(x + J_L((*JAVA_AT(J_F(this->positions), 2 * i)))));
            int32_t top = J_X(J_X(y + J_L((*JAVA_AT(J_F(this->positions), 2 * i + 1)))));
            J_S(GDLevelSelector_region(this, graphics, J_X((J_X(level <= J_F(this->unlocked)) ? level : 0)), 96, 96, left, top));
            if (J_F(this->showStars)) {
                int32_t score = J_X(J_X((J_X(J_X(level <= J_X(java_array_length(J_F(this->stars)))) && J_X(java_instanceof(J_L((*JAVA_AT(J_F(this->stars), level - 1))), "Number"))) ? J_X(Number_intValue((J_X(((Number*) J_L((*JAVA_AT(J_F(this->stars), level - 1)))))))) : 0)));
                J_S(GDLevelSelector_region(this, graphics, J_X(J_X(J_F(this->total) + 1) + J_X(JAVA_MAX(0, J_X(JAVA_MIN(3, score))))), 91, 35, left + 2, top + 98));
            }
        }
        if (J_X(J_F(this->total) > J_F(this->slots))) {
            J_S(GDLevelSelector_region(this, graphics, J_X(J_X(J_F(this->total) + 7) + J_F(this->page)), 96, 40, J_X(x + J_L((*JAVA_AT(J_F(this->positions), J_X(J_X(java_array_length(J_F(this->positions))) - 2))))), J_X(y + J_L((*JAVA_AT(J_F(this->positions), J_X(J_X(java_array_length(J_F(this->positions))) - 1)))))));
            for (int32_t i = 0; i < 2; i++) {
                int32_t offset = J_X(J_X(2 * (J_X(J_F(this->slots) + i))));
                J_S(GDLevelSelector_region(this, graphics, J_X(J_X(J_F(this->total) + 5) + i), 64, 64, J_X(x + J_L((*JAVA_AT(J_F(this->positions), offset)))), J_X(y + J_L((*JAVA_AT(J_F(this->positions), offset + 1))))));
            }
        }
}

