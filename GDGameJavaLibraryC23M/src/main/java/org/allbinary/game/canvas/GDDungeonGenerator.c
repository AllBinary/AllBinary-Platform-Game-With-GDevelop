// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDDungeonGenerator.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif




static constexpr int32_t GDDungeonGenerator_MAX_CELLS = 65536;
JAVA_REFS_OF(GDDungeonGenerator, nullptr, JAVA_FIELD_OFFSET(GDDungeonGenerator, random), JAVA_FIELD_OFFSET(GDDungeonGenerator, width), JAVA_FIELD_OFFSET(GDDungeonGenerator, height), JAVA_FIELD_OFFSET(GDDungeonGenerator, tiles), JAVA_FIELD_OFFSET(GDDungeonGenerator, rooms), JAVA_FIELD_OFFSET(GDDungeonGenerator, steps), JAVA_FIELD_OFFSET(GDDungeonGenerator, restarts), -1);



static int32_t GDDungeonGenerator_range(GDDungeonGenerator* this, int32_t min, int32_t max);

static bool GDDungeonGenerator_free(GDDungeonGenerator* this, int32_t x, int32_t y, int32_t w, int32_t h);


static void GDDungeonGenerator_join(GDDungeonGenerator* this, int32_t from, int32_t to, int32_t thickness);




static bool GDDungeonGenerator_enabled(const char* value);


static GDGameLayer* GDDungeonGenerator_place(GDInstructionState* state, GDExtensionObjectList* factory, const char* image, const char* layer, int32_t x, int32_t y, int32_t width, int32_t height);

static void GDDungeonGenerator_staticInitBody(void) {
}

void GDDungeonGenerator_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDungeonGenerator", GDDungeonGenerator_staticInitBody);
}

void GDDungeonGenerator_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDungeonGenerator", nullptr);
    java_register_class_name("GDDungeonGenerator", "org.allbinary.game.canvas.GDDungeonGenerator");
    java_register_method("GDDungeonGenerator", "range", (void*) GDDungeonGenerator_range);
    java_register_method("GDDungeonGenerator", "range(int|int|)", (void*) GDDungeonGenerator_range);
    java_register_method("GDDungeonGenerator", "range@3", (void*) GDDungeonGenerator_range);
    java_register_method("GDDungeonGenerator", "free", (void*) GDDungeonGenerator_free);
    java_register_method("GDDungeonGenerator", "free(int|int|int|int|)", (void*) GDDungeonGenerator_free);
    java_register_method("GDDungeonGenerator", "free@5", (void*) GDDungeonGenerator_free);
    java_register_method("GDDungeonGenerator", "rooms", (void*) GDDungeonGenerator_rooms);
    java_register_method("GDDungeonGenerator", "rooms(int|int|int|int|int|int|int|boolean|int|)", (void*) GDDungeonGenerator_rooms);
    java_register_method("GDDungeonGenerator", "rooms@10", (void*) GDDungeonGenerator_rooms);
    java_register_method("GDDungeonGenerator", "join", (void*) GDDungeonGenerator_join);
    java_register_method("GDDungeonGenerator", "join(int|int|int|)", (void*) GDDungeonGenerator_join);
    java_register_method("GDDungeonGenerator", "join@4", (void*) GDDungeonGenerator_join);
    java_register_method("GDDungeonGenerator", "cave", (void*) GDDungeonGenerator_cave);
    java_register_method("GDDungeonGenerator", "cave(double|int|int|)", (void*) GDDungeonGenerator_cave);
    java_register_method("GDDungeonGenerator", "cave@4", (void*) GDDungeonGenerator_cave);
    java_register_method("GDDungeonGenerator", "neighbors", (void*) GDDungeonGenerator_neighbors);
    java_register_method("GDDungeonGenerator", "neighbors(int|)", (void*) GDDungeonGenerator_neighbors);
    java_register_method("GDDungeonGenerator", "neighbors@2", (void*) GDDungeonGenerator_neighbors);
    java_register_method("GDDungeonGenerator", "entrance", (void*) GDDungeonGenerator_entrance);
    java_register_method("GDDungeonGenerator", "entrance(int|)", (void*) GDDungeonGenerator_entrance);
    java_register_method("GDDungeonGenerator", "entrance@2", (void*) GDDungeonGenerator_entrance);
    registered = true;
}

static void GDDungeonGenerator_initFields(GDDungeonGenerator* this) {
    
    
    
    
    J_S(J_SET(this->rooms, J_X(ArrayList_new())));
    
    
}


void GDDungeonGenerator_init(GDDungeonGenerator* this, int32_t width, int32_t height, Random* random) {
    GDDungeonGenerator_register();
    GDDungeonGenerator_staticInit();
    GDDungeonGenerator_initFields(this);
        if (J_X(width < 3 || height < 3 || J_X(width > J_X(java_int32_divide(J_F(GDDungeonGenerator_MAX_CELLS), height))))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Invalid dungeon grid")));
        }
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->tiles, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
        J_S(J_SET(this->random, random));
}

GDDungeonGenerator* GDDungeonGenerator_new(int32_t width, int32_t height, Random* random) {
    GDDungeonGenerator* this = JAVA_NEW(GDDungeonGenerator);
    GDDungeonGenerator_init(this, width, height, random);
    return this;
}


static int32_t GDDungeonGenerator_range(GDDungeonGenerator* this, int32_t min, int32_t max) {
        return J_X(J_X(min + J_X(Random_nextInt(J_F(this->random), J_X(JAVA_MAX(1, max - min + 1))))));
}


static bool GDDungeonGenerator_free(GDDungeonGenerator* this, int32_t x, int32_t y, int32_t w, int32_t h) {
        for (int32_t row = y - 1; row <= y + h; row++) {
            for (int32_t col = x - 1; col <= x + w; col++) {
                if (J_X(J_L((*JAVA_AT(J_F(this->tiles), J_X(J_X(row * J_F(this->width)) + col)))) != 0)) {
                    return false;
                }
            }
        }
        return true;
}


void GDDungeonGenerator_rooms(GDDungeonGenerator* this, int32_t count, int32_t minW, int32_t maxW, int32_t minH, int32_t maxH, int32_t attempts, int32_t thickness, bool loop, int32_t extra) {
        if (J_X(J_X(minW > J_X(J_F(this->width) - 2)) || J_X(minH > J_X(J_F(this->height) - 2)))) {
            return;
        }
        for (int32_t attempt = 0; J_X(attempt < attempts && J_X(J_X(ArrayList_size(J_F(this->rooms))) < count)); attempt++) {
            int32_t w = J_X(J_X(GDDungeonGenerator_range(this, J_X(JAVA_MAX(1, minW)), J_X(JAVA_MIN(J_X(J_F(this->width) - 2), maxW)))));
            int32_t h = J_X(J_X(GDDungeonGenerator_range(this, J_X(JAVA_MAX(1, minH)), J_X(JAVA_MIN(J_X(J_F(this->height) - 2), maxH)))));
            int32_t x = J_X(J_X(GDDungeonGenerator_range(this, 1, J_X(J_X(J_F(this->width) - w) - 1))));
            int32_t y = J_X(J_X(GDDungeonGenerator_range(this, 1, J_X(J_X(J_F(this->height) - h) - 1))));
            if (J_X(!J_X(GDDungeonGenerator_free(this, x, y, w, h)))) {
                continue;
            }
            J_S(ArrayList_add(J_F(this->rooms), J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 4, (int32_t[]){ x, y, w, h })))));
            for (int32_t row = y; row < y + h; row++) {
                for (int32_t col = x; col < x + w; col++) {
                    J_S(J_SET((*JAVA_AT(J_F(this->tiles), J_X(J_X(row * J_F(this->width)) + col))), J_X(ArrayList_size(J_F(this->rooms)))));
                }
            }
        }
        int32_t size = J_X(J_X(ArrayList_size(J_F(this->rooms))));
        if (size < 2) {
            return;
        }
        for (int32_t i = 1; i < size; i++) {
            J_S(GDDungeonGenerator_join(this, i - 1, i, thickness));
        }
        if (loop && size > 2) {
            J_S(GDDungeonGenerator_join(this, size - 1, 0, thickness));
        }
        for (int32_t i = 0; i < extra; i++) {
            int32_t start = J_X(J_X(Random_nextInt(J_F(this->random), size)));
            J_S(GDDungeonGenerator_join(this, start, J_X(java_int32_remainder((J_X(start + J_X(GDDungeonGenerator_range(this, 1, size - 1)))), size)), thickness));
        }
}


static void GDDungeonGenerator_join(GDDungeonGenerator* this, int32_t from, int32_t to, int32_t thickness) {
        J_VAR(int32_t*, a, J_X(ArrayList_get(J_F(this->rooms), from)));
        J_VAR(int32_t*, b, J_X(ArrayList_get(J_F(this->rooms), to)));
        int32_t x = J_X(J_X(J_F((*JAVA_AT(a, 0))) + J_X(J_F((*JAVA_AT(a, 2))) / 2)));
        int32_t y = J_X(J_X(J_F((*JAVA_AT(a, 1))) + J_X(J_F((*JAVA_AT(a, 3))) / 2)));
        int32_t targetX = J_X(J_X(J_F((*JAVA_AT(b, 0))) + J_X(J_F((*JAVA_AT(b, 2))) / 2)));
        int32_t targetY = J_X(J_X(J_F((*JAVA_AT(b, 1))) + J_X(J_F((*JAVA_AT(b, 3))) / 2)));
        bool horizontal = J_X(J_X(Random_nextBoolean(J_F(this->random))));
        int32_t size = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MIN(thickness, J_X(JAVA_MIN(J_F(this->width), J_F(this->height))))))));
        while (x != targetX || y != targetY) {
            if (x != targetX && (horizontal || y == targetY)) {
                x += (x < targetX ? 1 : -1);
            } else {
                y += (y < targetY ? 1 : -1);
            }
            for (int32_t row = J_X(J_X(JAVA_MAX(1, y - size / 2))); J_X(row < J_X(JAVA_MIN(J_X(J_F(this->height) - 1), y + (size + 1) / 2))); row++) {
                for (int32_t col = J_X(J_X(JAVA_MAX(1, x - size / 2))); J_X(col < J_X(JAVA_MIN(J_X(J_F(this->width) - 1), x + (size + 1) / 2))); col++) {
                    int32_t cell = J_X(J_X(J_X(row * J_F(this->width)) + col));
                    if (J_X(J_L((*JAVA_AT(J_F(this->tiles), cell))) == 0)) {
                        J_S(J_SET((*JAVA_AT(J_F(this->tiles), cell)), J_F(GDDungeonGenerator_CORRIDOR)));
                    }
                }
            }
            this->steps++;
        }
}


void GDDungeonGenerator_cave(GDDungeonGenerator* this, double fraction, int32_t brush, int32_t border) {
        int32_t margin = J_X(J_X(JAVA_MAX(1, border)));
        if (J_X(margin > J_X((J_X(J_X(JAVA_MIN(J_F(this->width), J_F(this->height))) - 1)) / 2))) {
            return;
        }
        int32_t target = J_X(J_X(JAVA_MIN(J_X((J_X(J_F(this->width) - 2 * margin)) * (J_X(J_F(this->height) - 2 * margin))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(JAVA_MIN(1, fraction)) * J_X(java_array_length(J_F(this->tiles)))))))))));
        J_VAR(int32_t*, frontier, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(J_F(this->tiles))))));
        J_VAR(bool*, queued, J_X(JAVA_ARRAY_NEW(bool, J_X(java_array_length(J_F(this->tiles))))));
        int32_t center = J_X(J_X(J_X(J_X(J_F(this->height) / 2) * J_F(this->width)) + J_X(J_F(this->width) / 2)));
        int32_t head = center;
        J_S(J_SET((*JAVA_AT(frontier, 0)), head));
        J_S(J_SET((*JAVA_AT(queued, head)), true));
        int32_t active = 1;
        int32_t carved = 0;
        int32_t retraced = 0;
        J_VAR(int32_t*, directions, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 4, (int32_t[]){ 1, -1, J_F(this->width), J_X(-J_F(this->width)) }))));
        int32_t size = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MIN(brush, J_X(JAVA_MIN(J_F(this->width), J_F(this->height))))))));
        while (carved < target && active > 0) {
            if (retraced >= size * 4) {
                int32_t index = J_X(J_X(Random_nextInt(J_F(this->random), active)));
                J_S(head = J_F((*JAVA_AT(frontier, index))));
                J_S(J_SET((*JAVA_AT(frontier, index)), J_F((*JAVA_AT(frontier, --active)))));
                if (J_X(J_L((*JAVA_AT(J_F(this->tiles), head))) != 0)) {
                    continue;
                }
                this->restarts++;
            }
            int32_t previous = carved;
            int32_t x = J_X(J_X(java_int32_remainder(head, J_F(this->width))));
            int32_t y = J_X(J_X(java_int32_divide(head, J_F(this->width))));
            for (int32_t row = J_X(J_X(JAVA_MAX(margin, y - size / 2))); J_X(row < J_X(JAVA_MIN(J_X(J_F(this->height) - margin), y + (size + 1) / 2))); row++) {
                for (int32_t col = J_X(J_X(JAVA_MAX(margin, x - size / 2))); J_X(col < J_X(JAVA_MIN(J_X(J_F(this->width) - margin), x + (size + 1) / 2))); col++) {
                    int32_t cell = J_X(J_X(J_X(row * J_F(this->width)) + col));
                    if (J_X(J_L((*JAVA_AT(J_F(this->tiles), cell))) != 0)) {
                        continue;
                    }
                    J_S(J_SET((*JAVA_AT(J_F(this->tiles), cell)), J_F(GDDungeonGenerator_FLOOR)));
                    carved++;
                    {
                        J_VAR(void*, java_iterable_16, (void*) (directions));
                        const int32_t java_length_16 = java_array_length(java_iterable_16);
                        for (int32_t java_index_16 = 0; java_index_16 < java_length_16; java_index_16++) {
                            int32_t delta = ((int32_t*) java_iterable_16)[java_index_16];
                        int32_t next = cell + delta;
                        int32_t nx = J_X(J_X(java_int32_remainder(next, J_F(this->width))));
                        int32_t ny = J_X(J_X(java_int32_divide(next, J_F(this->width))));
                        if (J_X(J_X(J_X(J_X(J_X(J_X(!J_F((*JAVA_AT(queued, next)))) && J_X(J_L((*JAVA_AT(J_F(this->tiles), next))) == 0)) && nx >= margin) && J_X(nx < J_X(J_F(this->width) - margin))) && ny >= margin) && J_X(ny < J_X(J_F(this->height) - margin)))) {
                            J_S(J_SET((*JAVA_AT(frontier, active++)), next));
                            J_S(J_SET((*JAVA_AT(queued, next)), true));
                        }
                        }
                    }
                }
            }
            this->steps++;
            retraced = (previous == carved ? retraced + 1 : 0);
            int32_t next = J_X(J_X(head + J_L((*JAVA_AT(directions, J_X(Random_nextInt(J_F(this->random), 4)))))));
            if (J_X(J_X(J_X(J_X(J_X(java_int32_remainder(next, J_F(this->width))) < margin) || J_X(J_X(java_int32_remainder(next, J_F(this->width))) >= J_X(J_F(this->width) - margin))) || J_X(J_X(java_int32_divide(next, J_F(this->width))) < margin)) || J_X(J_X(java_int32_divide(next, J_F(this->width))) >= J_X(J_F(this->height) - margin)))) {
                head = center;
                this->restarts++;
            } else {
                head = next;
            }
        }
}


int32_t GDDungeonGenerator_neighbors(GDDungeonGenerator* this, int32_t cell) {
        int32_t count = 0;
        for (int32_t dy = -1; dy <= 1; dy++) {
            for (int32_t dx = -1; dx <= 1; dx++) {
                int32_t x = J_X(J_X(J_X(java_int32_remainder(cell, J_F(this->width))) + dx));
                int32_t y = J_X(J_X(J_X(java_int32_divide(cell, J_F(this->width))) + dy));
                if (J_X(J_X((dx == 0 && dy == 0) || x < 0 || y < 0 || J_X(x >= J_F(this->width))) || J_X(y >= J_F(this->height)))) {
                    continue;
                }
                int32_t adjacent = J_X(J_L((*JAVA_AT(J_F(this->tiles), J_X(J_X(y * J_F(this->width)) + x)))));
                if (adjacent != 0) {
                    count++;
                }
            }
        }
        return count;
}


bool GDDungeonGenerator_entrance(GDDungeonGenerator* this, int32_t cell) {
        return J_X(J_X(J_X(J_L((*JAVA_AT(J_F(this->tiles), cell))) == J_F(GDDungeonGenerator_CORRIDOR)) && (J_X(J_X(J_X(J_X(J_L((*JAVA_AT(J_F(this->tiles), cell - 1))) > 0) || J_X(J_L((*JAVA_AT(J_F(this->tiles), cell + 1))) > 0)) || J_X(J_L((*JAVA_AT(J_F(this->tiles), J_X(cell - J_F(this->width))))) > 0)) || J_X(J_L((*JAVA_AT(J_F(this->tiles), J_X(cell + J_F(this->width))))) > 0)))));
}


static bool GDDungeonGenerator_enabled(const char* value) {
    GDDungeonGenerator_staticInit();
        return J_X(J_X(J_X(J_X(java_string_equalsIgnoreCase("yes", value)) || J_X(java_string_equalsIgnoreCase("true", value))) || J_X(java_string_equals("1", value))));
}


// throws Exception
bool GDDungeonGenerator_generate(GDInstruction* call, bool cave, HashMap* objects, HashMap* images) {
    GDDungeonGenerator_staticInit();
        int32_t tile = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 1); })))));
        int32_t width = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); })))));
        int32_t height = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); })))));
        if (J_X(J_X(tile <= 0 || width < 3 || height < 3 || J_X(width > J_X(java_int32_divide(J_F(GDDungeonGenerator_MAX_CELLS), height)))) || J_X(tile > J_X(JAVA_DIVIDE(J_X((Integer_staticInit(), Integer_MAX_VALUE)), J_X(JAVA_MAX(width, height))))))) {
            return false;
        }
        J_VAR(GDDungeonGenerator*, map, J_X(GDDungeonGenerator_new(width, height, J_L(J_F(call->base.state)->instanceRandom))));
        J_VAR(const char*, layer, J_X(GDInstructionOperands_unquote(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, (cave ? 6 : 8)); })))));
        bool clear = J_X(J_X(GDDungeonGenerator_enabled(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, (cave ? 11 : 19)); })))));
        J_VAR(const char*, floor, J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 5); })));
        J_VAR(const char*, wall, J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, (cave ? 12 : 20)); })));
        if (J_X(J_X(!J_X(HashMap_containsKey(objects, floor))) || (J_X(!cave && J_X(!J_X(HashMap_containsKey(objects, J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 6); }))))))))) {
            return false;
        }
        if (cave) {
            J_S(({ auto jo9 = J_X(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); }))); auto jo10 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 9); }))))); ({ void* c23_receiver = (void*) (map); ((typeof(&GDDungeonGenerator_cave)) java_virtual_method(c23_receiver, "cave", "cave(double|int|int|)", (void*) &GDDungeonGenerator_cave))(c23_receiver, jo9, jo10, J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 10); }))))); }); }));
        } else {
            J_S(({ auto jo1 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); }))))); auto jo2 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 9); }))))); auto jo3 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 10); }))))); auto jo4 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 11); }))))); auto jo5 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 12); }))))); auto jo6 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 15); }))))); auto jo7 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 17); }))))); auto jo8 = J_X(J_X(((bool) (GDDungeonGenerator_enabled(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 16); }))))))); ({ void* c23_receiver = (void*) (map); ((typeof(&GDDungeonGenerator_rooms)) java_virtual_method(c23_receiver, "rooms", "rooms(int|int|int|int|int|int|int|boolean|int|)", (void*) &GDDungeonGenerator_rooms))(c23_receiver, jo1, jo2, jo3, jo4, jo5, jo6, jo7, jo8, J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 18); }))))); }); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(call->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(call->base.scene), "__DungeonGenerator.StepsTaken", J_X(JAVA_BOX(J_F(map->steps)))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(call->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(call->base.scene), "__DungeonGenerator.WalkerRestarts", J_X(JAVA_BOX(J_F(map->restarts)))); }));
        J_VAR(GDInstructionState*, state, J_F(call->base.state));
        if (J_X(HashSet_add(J_F(state->dungeonLayers), layer))) {
            J_S(({ auto jo11 = J_X(J_X((J_X(width * tile - J_X(({ void* c23_receiver = (void*) (J_F(call->base.util)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })))) / 2)); ({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_centerWorldView)) java_virtual_method(c23_receiver, "centerWorldView", "centerWorldView(String|int|int|)", (void*) &GDInstructionState_centerWorldView))(c23_receiver, layer, jo11, J_X((J_X(height * tile - J_X(({ void* c23_receiver = (void*) (J_F(call->base.util)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); })))) / 2)); }); }));
            double preview = J_X(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(c23_receiver, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(c23_receiver, J_F(call->base.scene), "ZoomTarget"); })));
            if (preview > 0.0) {
                J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_setCameraZoom)) java_virtual_method(c23_receiver, "setCameraZoom", "setCameraZoom(String|double|)", (void*) &GDInstructionState_setCameraZoom))(c23_receiver, layer, preview); }));
            }
        }
        for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(map->rooms)))); i++) {
            J_VAR(int32_t*, bounds, J_X(ArrayList_get(J_F(map->rooms), i)));
            J_VAR(GDGameLayer*, room, J_X(({ auto jo12 = J_X(J_X(HashMap_get(objects, floor))); auto jo13 = J_X(J_X(HashMap_get(images, floor))); GDDungeonGenerator_place(state, jo12, jo13, layer, J_X(tile * J_F((*JAVA_AT(bounds, 0)))), J_X(tile * J_F((*JAVA_AT(bounds, 1)))), J_X(tile * J_F((*JAVA_AT(bounds, 2)))), J_X(tile * J_F((*JAVA_AT(bounds, 3))))); })));
            J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(room->gdObject), "__DungeonGenerator.RoomID", J_X(JAVA_BOX((i + 1)))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(room->gdObject), "__DungeonGenerator.RoomWidth", J_X(JAVA_BOX(J_F((*JAVA_AT(bounds, 2)))))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(room->gdObject), "__DungeonGenerator.RoomHeight", J_X(JAVA_BOX(J_F((*JAVA_AT(bounds, 3)))))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(room->gdObject), "__DungeonGenerator.Visited", J_X(JAVA_BOX(true))); }));
        }
        for (int32_t cell = 0; J_X(cell < J_X(java_array_length(J_F(map->tiles)))); cell++) {
            int32_t kind = J_X(J_L((*JAVA_AT(J_F(map->tiles), cell))));
            if (kind > 0) {
                continue;
            }
            J_VAR0(const char*, name);
            if (J_X(kind == J_F(GDDungeonGenerator_FLOOR))) {
                J_S(J_SETV(name, floor));
            } else if (J_X(kind == J_F(GDDungeonGenerator_CORRIDOR))) {
                J_S(J_SETV(name, J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 6); }))));
            } else if (J_X(J_X(HashMap_containsKey(objects, wall)) && J_X(J_X(({ void* c23_receiver = (void*) (map); ((typeof(&GDDungeonGenerator_neighbors)) java_virtual_method(c23_receiver, "neighbors", "neighbors(int|)", (void*) &GDDungeonGenerator_neighbors))(c23_receiver, cell); })) != 0))) {
                J_S(J_SETV(name, wall));
            } else if (J_X(!clear && J_X(HashMap_containsKey(objects, J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 4); })))))) {
                J_S(J_SETV(name, J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 4); }))));
            } else {
                continue;
            }
            J_VAR(GDGameLayer*, item, J_X(({ auto jo14 = J_X(J_X(HashMap_get(objects, name))); auto jo15 = J_X(J_X(HashMap_get(images, name))); GDDungeonGenerator_place(state, jo14, jo15, layer, J_X(tile * (J_X(java_int32_remainder(cell, width)))), J_X(tile * (J_X(java_int32_divide(cell, width)))), tile, tile); })));
            if (J_X(kind == J_F(GDDungeonGenerator_CORRIDOR))) {
                J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(item->gdObject), "__DungeonGenerator.IsRoomEntrance", J_X(JAVA_BOX((J_X((J_X(({ void* c23_receiver = (void*) (map); ((typeof(&GDDungeonGenerator_entrance)) java_virtual_method(c23_receiver, "entrance", "entrance(int|)", (void*) &GDDungeonGenerator_entrance))(c23_receiver, cell); })) ? 1 : 0)))))); }));
            } else if (J_X(J_X(kind == J_F(GDDungeonGenerator_FLOOR)) && J_X(GDDungeonGenerator_enabled(J_X(({ void* c23_receiver = (void*) (call); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 13); })))))) {
                J_S(({ auto jo16 = J_X(J_F(state->variables)); auto jo17 = J_X(J_F(item->gdObject)); ({ void* c23_receiver = (void*) (jo16); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, jo17, "__DungeonGenerator.Neighbors", J_X(JAVA_BOX(J_X(({ void* c23_receiver = (void*) (map); ((typeof(&GDDungeonGenerator_neighbors)) java_virtual_method(c23_receiver, "neighbors", "neighbors(int|)", (void*) &GDDungeonGenerator_neighbors))(c23_receiver, cell); }))))); }); }));
            }
        }
        return true;
}


// throws Exception
static GDGameLayer* GDDungeonGenerator_place(GDInstructionState* state, GDExtensionObjectList* factory, const char* image, const char* layer, int32_t x, int32_t y, int32_t width, int32_t height) {
    GDDungeonGenerator_staticInit();
        J_VAR(GDGameLayer*, item, J_X(({ void* c23_receiver = (void*) (factory); ((typeof(&GDExtensionObjectList_createSized)) java_virtual_method(c23_receiver, "createSized", "createSized(GDInstructionState|int|int|String|int|int|GDWorldImage[]|)", (void*) &GDExtensionObjectList_createSized))(c23_receiver, state, x, y, layer, width, height, J_X((J_X((image[0] == '\0')) ? J_LS(GDObject_staticInit(), GDObject_NO_SHARED_FRAME) : J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_worldImage)) java_virtual_method(c23_receiver, "worldImage", "worldImage(String|)", (void*) &GDInstructionState_worldImage))(c23_receiver, image); }))))); })));
        J_S(({ void* c23_receiver = (void*) (item); ((typeof(&GDGameLayer_setTextGeometry)) java_virtual_method(c23_receiver, "setTextGeometry", "setTextGeometry(int|int|)", (void*) &GDGameLayer_setTextGeometry))(c23_receiver, width, height); }));
        J_S(J_SET(item->viewZoom, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, layer); }))));
        J_S(J_SET(item->viewOriginX, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, layer); }))));
        J_S(J_SET(item->viewOriginY, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, layer); }))));
        return J_X(item);
}

