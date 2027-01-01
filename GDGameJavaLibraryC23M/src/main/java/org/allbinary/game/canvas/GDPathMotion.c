// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPathMotion.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


    
    
// No mesh provider: the cells are searched here. 
typedef struct GDPathMotion_GridNavigation GDPathMotion_GridNavigation;
struct GDPathMotion_GridNavigation {
    GDPathMotion_Navigation GDPathMotion_Navigation_interface;
};
extern const JavaRefs GDPathMotion_GridNavigation_refs;


GDPathMotion_GridNavigation* GDPathMotion_GridNavigation_new(void);
void GDPathMotion_GridNavigation_init(GDPathMotion_GridNavigation* this);
#define GDPathMotion_GridNavigation_new0 GDPathMotion_GridNavigation_new
#define GDPathMotion_GridNavigation_init0 GDPathMotion_GridNavigation_init
    
float* GDPathMotion_GridNavigation_findPath(GDPathMotion_GridNavigation* this, float startX, float startY, float endX, float endY);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_GridNavigation_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPathMotion_GridNavigation_register(void);

    
typedef struct GDPathMotion_GridNavigationFactory GDPathMotion_GridNavigationFactory;
struct GDPathMotion_GridNavigationFactory {
    GDPathMotion_NavigationFactory GDPathMotion_NavigationFactory_interface;
};
extern const JavaRefs GDPathMotion_GridNavigationFactory_refs;


GDPathMotion_GridNavigationFactory* GDPathMotion_GridNavigationFactory_new(void);
void GDPathMotion_GridNavigationFactory_init(GDPathMotion_GridNavigationFactory* this);
#define GDPathMotion_GridNavigationFactory_new0 GDPathMotion_GridNavigationFactory_new
#define GDPathMotion_GridNavigationFactory_init0 GDPathMotion_GridNavigationFactory_init
    
GDPathMotion_Navigation* GDPathMotion_GridNavigationFactory_bake(GDPathMotion_GridNavigationFactory* this, const char* cells, int32_t columns, int32_t rows);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_GridNavigationFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPathMotion_GridNavigationFactory_register(void);

    
typedef struct GDPathMotion_Obstacle GDPathMotion_Obstacle;
struct GDPathMotion_Obstacle {
    BasicArrayList* objects;
    double cost;
};
extern const JavaRefs GDPathMotion_Obstacle_refs;


GDPathMotion_Obstacle* GDPathMotion_Obstacle_new(BasicArrayList* objects, double cost);
    
void GDPathMotion_Obstacle_init(GDPathMotion_Obstacle* this, BasicArrayList* objects, double cost);
#define GDPathMotion_Obstacle_new2 GDPathMotion_Obstacle_new
#define GDPathMotion_Obstacle_init2 GDPathMotion_Obstacle_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_Obstacle_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPathMotion_Obstacle_register(void);

    
typedef struct GDPathMotion_Node GDPathMotion_Node;
struct GDPathMotion_Node {
    Comparable Comparable_interface;
    int32_t id;
    double score;
};
extern const JavaRefs GDPathMotion_Node_refs;


GDPathMotion_Node* GDPathMotion_Node_new(int32_t id, double score);
    
void GDPathMotion_Node_init(GDPathMotion_Node* this, int32_t id, double score);
    
int32_t GDPathMotion_Node_compareTo(GDPathMotion_Node* this, GDPathMotion_Node* other);
#define GDPathMotion_Node_new2 GDPathMotion_Node_new
#define GDPathMotion_Node_init2 GDPathMotion_Node_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_Node_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPathMotion_Node_register(void);

    
    
typedef struct GDPathMotion_Route GDPathMotion_Route;
struct GDPathMotion_Route {
    ArrayList* points;
    double x;
    double y;
    double speed;
    double angle;
    double heading;
    int32_t targetX;
    int32_t targetY;
    int32_t next;
    bool pending;
    bool failedRefresh;
};
extern const JavaRefs GDPathMotion_Route_refs;


GDPathMotion_Route* GDPathMotion_Route_new(GDObject* anyType, int32_t x, int32_t y);
    
void GDPathMotion_Route_init(GDPathMotion_Route* this, GDObject* anyType, int32_t x, int32_t y);
#define GDPathMotion_Route_new3 GDPathMotion_Route_new
#define GDPathMotion_Route_init3 GDPathMotion_Route_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPathMotion_Route_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPathMotion_Route_register(void);

    
static GDPathMotion_Navigation* GDPathMotion_GRID;
static GDPathMotion_NavigationFactory* GDPathMotion_factory;
GDPathMotion* GDPathMotion_EMPTY;
JAVA_REFS_OF(GDPathMotion, nullptr, JAVA_FIELD_OFFSET(GDPathMotion, provider), JAVA_FIELD_OFFSET(GDPathMotion, obstacles), JAVA_FIELD_OFFSET(GDPathMotion, speedLimits), JAVA_FIELD_OFFSET(GDPathMotion, grids), JAVA_FIELD_OFFSET(GDPathMotion, routes), JAVA_FIELD_OFFSET(GDPathMotion, navigationCells), JAVA_FIELD_OFFSET(GDPathMotion, originX), JAVA_FIELD_OFFSET(GDPathMotion, originY), JAVA_FIELD_OFFSET(GDPathMotion, columns), JAVA_FIELD_OFFSET(GDPathMotion, rows), JAVA_FIELD_OFFSET(GDPathMotion, cellWidth), JAVA_FIELD_OFFSET(GDPathMotion, cellHeight), JAVA_FIELD_OFFSET(GDPathMotion, navigationObstacles), -1);




















static double GDPathMotion_cellCost(GDPathMotion* this, double* costs, int32_t index, int32_t x, int32_t y, int32_t borderX, int32_t borderY);

static double GDPathMotion_cost(GDPathMotion* this, int32_t x, int32_t y, int32_t borderX, int32_t borderY);

static void GDPathMotion_plan(GDPathMotion* this, GDPathMotion_Route* route, GDGameLayer* layer, int32_t width, int32_t height, bool diagonal, int32_t border, int32_t offsetX, int32_t offsetY);



static void GDPathMotion_staticInitBody(void) {
    J_S(J_SET(GDPathMotion_GRID, J_X(GDPathMotion_GridNavigation_new())));
    J_S(J_SET(GDPathMotion_factory, J_X(GDPathMotion_GridNavigationFactory_new())));
    J_S(J_SET(GDPathMotion_EMPTY, J_X(GDPathMotion_new())));
}

void GDPathMotion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion", GDPathMotion_staticInitBody);
}

void GDPathMotion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPathMotion", nullptr);
    java_register_class_name("GDPathMotion", "org.allbinary.game.canvas.GDPathMotion");
    java_register_method("GDPathMotion", "<new>", (void*) GDPathMotion_new);
    java_register_method("GDPathMotion", "movingAround", (void*) GDPathMotion_movingAround);
    java_register_method("GDPathMotion", "movingAround(GDGameLayer|double|double|)", (void*) GDPathMotion_movingAround);
    java_register_method("GDPathMotion", "movingAround@4", (void*) GDPathMotion_movingAround);
    java_register_method("GDPathMotion", "speed", (void*) GDPathMotion_speed);
    java_register_method("GDPathMotion", "speed(GDGameLayer|)", (void*) GDPathMotion_speed);
    java_register_method("GDPathMotion", "speed@2", (void*) GDPathMotion_speed);
    java_register_method("GDPathMotion", "found", (void*) GDPathMotion_found);
    java_register_method("GDPathMotion", "found(GDGameLayer|)", (void*) GDPathMotion_found);
    java_register_method("GDPathMotion", "found@2", (void*) GDPathMotion_found);
    java_register_method("GDPathMotion", "paint", (void*) GDPathMotion_paint);
    java_register_method("GDPathMotion", "paint(GDGameLayer|Graphics|int|int|)", (void*) GDPathMotion_paint);
    java_register_method("GDPathMotion", "paint@5", (void*) GDPathMotion_paint);
    java_register_method("GDPathMotion", "limit", (void*) GDPathMotion_limit);
    java_register_method("GDPathMotion", "limit(GDGameLayer|)", (void*) GDPathMotion_limit);
    java_register_method("GDPathMotion", "limit@2", (void*) GDPathMotion_limit);
    java_register_method("GDPathMotion", "setSpeedLimit", (void*) GDPathMotion_setSpeedLimit);
    java_register_method("GDPathMotion", "setSpeedLimit(GDGameLayer|double|)", (void*) GDPathMotion_setSpeedLimit);
    java_register_method("GDPathMotion", "setSpeedLimit@3", (void*) GDPathMotion_setSpeedLimit);
    java_register_method("GDPathMotion", "containsObstacle", (void*) GDPathMotion_containsObstacle);
    java_register_method("GDPathMotion", "containsObstacle(GDGameLayer|)", (void*) GDPathMotion_containsObstacle);
    java_register_method("GDPathMotion", "containsObstacle@2", (void*) GDPathMotion_containsObstacle);
    java_register_method("GDPathMotion", "traversable", (void*) GDPathMotion_traversable);
    java_register_method("GDPathMotion", "traversable(int|int|)", (void*) GDPathMotion_traversable);
    java_register_method("GDPathMotion", "traversable@3", (void*) GDPathMotion_traversable);
    java_register_method("GDPathMotion", "setNavigation", (void*) GDPathMotion_setNavigation);
    java_register_method("GDPathMotion", "setNavigation(String|int|int|int|int|int|int|String|)", (void*) GDPathMotion_setNavigation);
    java_register_method("GDPathMotion", "setNavigation@9", (void*) GDPathMotion_setNavigation);
    java_register_method("GDPathMotion", "distanceSquared", (void*) GDPathMotion_distanceSquared);
    java_register_method("GDPathMotion", "distanceSquared(GDGameLayer|)", (void*) GDPathMotion_distanceSquared);
    java_register_method("GDPathMotion", "distanceSquared@2", (void*) GDPathMotion_distanceSquared);
    java_register_method("GDPathMotion", "moving", (void*) GDPathMotion_moving);
    java_register_method("GDPathMotion", "moving(GDGameLayer|)", (void*) GDPathMotion_moving);
    java_register_method("GDPathMotion", "moving@2", (void*) GDPathMotion_moving);
    java_register_method("GDPathMotion", "reached", (void*) GDPathMotion_reached);
    java_register_method("GDPathMotion", "reached(GDGameLayer|)", (void*) GDPathMotion_reached);
    java_register_method("GDPathMotion", "reached@2", (void*) GDPathMotion_reached);
    java_register_method("GDPathMotion", "stepNavigation", (void*) GDPathMotion_stepNavigation);
    java_register_method("GDPathMotion", "stepNavigation(GDGameLayer|GDInstructionState|String|long|double|double|boolean|double|double|String|int|double|)", (void*) GDPathMotion_stepNavigation);
    java_register_method("GDPathMotion", "stepNavigation@13", (void*) GDPathMotion_stepNavigation);
    java_register_method("GDPathMotion", "clear", (void*) GDPathMotion_clear);
    java_register_method("GDPathMotion", "clear()", (void*) GDPathMotion_clear);
    java_register_method("GDPathMotion", "clear@1", (void*) GDPathMotion_clear);
    java_register_method("GDPathMotion", "beginFrame", (void*) GDPathMotion_beginFrame);
    java_register_method("GDPathMotion", "beginFrame()", (void*) GDPathMotion_beginFrame);
    java_register_method("GDPathMotion", "beginFrame@1", (void*) GDPathMotion_beginFrame);
    java_register_method("GDPathMotion", "obstacles", (void*) GDPathMotion_obstacles);
    java_register_method("GDPathMotion", "obstacles(BasicArrayList|boolean|double|)", (void*) GDPathMotion_obstacles);
    java_register_method("GDPathMotion", "obstacles@4", (void*) GDPathMotion_obstacles);
    java_register_method("GDPathMotion", "destination", (void*) GDPathMotion_destination);
    java_register_method("GDPathMotion", "destination(GDGameLayer|int|int|)", (void*) GDPathMotion_destination);
    java_register_method("GDPathMotion", "destination@4", (void*) GDPathMotion_destination);
    java_register_method("GDPathMotion", "cellCost", (void*) GDPathMotion_cellCost);
    java_register_method("GDPathMotion", "cellCost(double[]|int|int|int|int|int|)", (void*) GDPathMotion_cellCost);
    java_register_method("GDPathMotion", "cellCost@7", (void*) GDPathMotion_cellCost);
    java_register_method("GDPathMotion", "cost", (void*) GDPathMotion_cost);
    java_register_method("GDPathMotion", "cost(int|int|int|int|)", (void*) GDPathMotion_cost);
    java_register_method("GDPathMotion", "cost@5", (void*) GDPathMotion_cost);
    java_register_method("GDPathMotion", "plan", (void*) GDPathMotion_plan);
    java_register_method("GDPathMotion", "plan(GDPathMotion_Route|GDGameLayer|int|int|boolean|int|int|int|)", (void*) GDPathMotion_plan);
    java_register_method("GDPathMotion", "plan@9", (void*) GDPathMotion_plan);
    java_register_method("GDPathMotion", "findRoute", (void*) GDPathMotion_findRoute);
    java_register_method("GDPathMotion", "findRoute(int|int|int|int|ArrayList|)", (void*) GDPathMotion_findRoute);
    java_register_method("GDPathMotion", "findRoute@6", (void*) GDPathMotion_findRoute);
    java_register_method("GDPathMotion", "step", (void*) GDPathMotion_step);
    java_register_method("GDPathMotion", "step(GDGameLayer|long|int|int|boolean|double|double|boolean|double|double|int|int|int|)", (void*) GDPathMotion_step);
    java_register_method("GDPathMotion", "step@14", (void*) GDPathMotion_step);
    registered = true;
}

static void GDPathMotion_initFields(GDPathMotion* this) {
    J_S(J_SET(this->provider, J_LS(GDPathMotion_staticInit(), GDPathMotion_GRID)));
    J_S(J_SET(this->obstacles, J_X(ArrayList_new())));
    J_S(J_SET(this->speedLimits, J_X(WeakHashMap_new())));
    J_S(J_SET(this->grids, J_X(WeakHashMap_new())));
    J_S(J_SET(this->routes, J_X(WeakHashMap_new())));
    J_S(J_SET(this->navigationCells, ""));
    
    
    
    
    
    
    J_S(J_SET(this->navigationObstacles, ""));
}

void GDPathMotion_init(GDPathMotion* this) {
    GDPathMotion_register();
    GDPathMotion_staticInit();
    GDPathMotion_initFields(this);
}

GDPathMotion* GDPathMotion_new(void) {
    GDPathMotion* this = JAVA_NEW(GDPathMotion);
    GDPathMotion_init(this);
    return this;
}


void GDPathMotion_registerNavigation(GDPathMotion_NavigationFactory* factory) {
    GDPathMotion_staticInit();
        J_S(J_SET(GDPathMotion_factory, factory));
}


bool GDPathMotion_movingAround(GDPathMotion* this, GDGameLayer* layer, double angle, double tolerance) {
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        return J_X(J_X(J_X(route != nullptr && J_X(J_F(route->speed) > 0)) && J_X(J_X(JAVA_ABS(J_X(java_math_IEEEremainder(J_X(J_F(route->heading) - angle), 360)))) <= tolerance)));
}


double GDPathMotion_speed(GDPathMotion* this, GDGameLayer* layer) {
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        return J_X(J_X((route == nullptr ? 0.0 : J_F(route->speed))));
}


bool GDPathMotion_found(GDPathMotion* this, GDGameLayer* layer) {
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        return J_X(J_X(J_X(J_X(route != nullptr && J_X(!J_F(route->pending))) && J_X(!J_F(route->failedRefresh))) && J_X(!J_X(ArrayList_isEmpty(J_F(route->points))))));
}


void GDPathMotion_paint(GDPathMotion* this, GDGameLayer* layer, Graphics* graphics, int32_t x, int32_t y) {
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        if (J_X(route == nullptr || J_F(route->pending))) {
            return;
        }
        int32_t previous = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, 0x4a4a4a); }));
        int32_t startX = J_X(J_X(x + J_X(J_L(J_F(layer->gdObject)->width) / 2)));
        int32_t startY = J_X(J_X(y + J_X(J_L(J_F(layer->gdObject)->height) / 2)));
        for (int32_t index = J_X(J_F(route->next)); J_X(index < J_X(ArrayList_size(J_F(route->points)))); index++) {
            J_VAR(int32_t*, node, J_X(ArrayList_get(J_F(route->points), index)));
            int32_t nextX = J_X(J_X(J_X(J_X(x + J_F((*JAVA_AT(node, 0)))) - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(J_L(J_F(layer->gdObject)->width) / 2)));
            int32_t nextY = J_X(J_X(J_X(J_X(y + J_F((*JAVA_AT(node, 1)))) - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(J_L(J_F(layer->gdObject)->height) / 2)));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, startX, startY, nextX, nextY); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawLine)) java_virtual_method(c23_receiver, "drawLine", "drawLine(int|int|int|int|)", (void*) &Graphics_drawLine))(c23_receiver, startX, startY + 1, nextX, nextY + 1); }));
            startX = nextX;
            startY = nextY;
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, previous); }));
}


double GDPathMotion_limit(GDPathMotion* this, GDGameLayer* layer) {
        return J_X(J_X(((double) java_unbox_double_nullable(J_X(Map_getOrDefault(J_F(this->speedLimits), layer, 0.0))))));
}


void GDPathMotion_setSpeedLimit(GDPathMotion* this, GDGameLayer* layer, double limit) {
        J_S(WeakHashMap_put(J_F(this->speedLimits), layer, J_X(JAVA_MAX(0, limit))));
}


bool GDPathMotion_containsObstacle(GDPathMotion* this, GDGameLayer* obstacle) {
        return J_X(J_X(J_X(!J_X((J_F(this->navigationCells)[0] == '\0'))) && J_X((strstr(J_F(this->navigationObstacles), J_X(java_concat(J_X(java_concat("|", J_L(J_F(obstacle->gdObject)->name))), "|"))) != nullptr))));
}


// throws Exception
bool GDPathMotion_traversable(GDPathMotion* this, int32_t x, int32_t y) {
        return J_X(J_X(J_X(GDPathMotion_cost(this, x, y, 0, 0)) > 0.0));
}


void GDPathMotion_setNavigation(GDPathMotion* this, const char* cells, int32_t x, int32_t y, int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight, const char* obstacles) {
        if (J_X(J_X(J_X(J_X(J_X(J_X(J_X(J_X(J_F(this->columns) == width) && J_X(J_F(this->rows) == height)) && J_X(J_F(this->originX) == x)) && J_X(J_F(this->originY) == y)) && J_X(J_F(this->cellWidth) == cellWidth)) && J_X(J_F(this->cellHeight) == cellHeight)) && J_X(java_string_equals(J_F(this->navigationCells), cells))) && J_X(java_string_equals(J_F(this->navigationObstacles), obstacles)))) {
            return;
        }
        if (J_X(J_X(J_X(J_X(((int32_t) strlen(cells))) != width * height) || cellWidth < 1) || cellHeight < 1)) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Invalid scene navigation dimensions")));
        }
        J_S(J_SET(this->provider, J_X(({ void* c23_receiver = (void*) (J_LS(GDPathMotion_staticInit(), GDPathMotion_factory)); ((typeof(&GDPathMotion_NavigationFactory_bake)) java_virtual_method(c23_receiver, "bake", "bake(String|int|int|)", (void*) &GDPathMotion_NavigationFactory_bake))(c23_receiver, cells, width, height); }))));
        J_S(J_SET(this->navigationCells, cells));
        J_S(J_SET(this->navigationObstacles, obstacles));
        J_S(J_SET(this->originX, x));
        J_S(J_SET(this->originY, y));
        J_S(J_SET(this->columns, width));
        J_S(J_SET(this->rows, height));
        J_S(J_SET(this->cellWidth, cellWidth));
        J_S(J_SET(this->cellHeight, cellHeight));
}


int32_t GDPathMotion_distanceSquared(GDPathMotion* this, GDGameLayer* layer) {
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        if (route == nullptr) {
            return 0;
        }
        double dx = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) - J_F(route->targetX)));
        double dy = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) - J_F(route->targetY)));
        return J_X(J_X(java_double_to_int32((dx * dx + dy * dy))));
}


bool GDPathMotion_moving(GDPathMotion* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(((typeof(&GDPathMotion_found)) java_virtual_method(this, "found", "found(GDGameLayer|)", (void*) &GDPathMotion_found))(this, layer)) && J_X(J_X(((typeof(&GDPathMotion_speed)) java_virtual_method(this, "speed", "speed(GDGameLayer|)", (void*) &GDPathMotion_speed))(this, layer)) > 0.0)));
}


bool GDPathMotion_reached(GDPathMotion* this, GDGameLayer* layer) {
        return J_X(J_X(!J_X(WeakHashMap_containsKey(J_F(this->routes), layer))));
}


// throws Exception
void GDPathMotion_stepNavigation(GDPathMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* behavior, int64_t elapsed, double speed, double acceleration, bool rotate, double rotation, double offset, const char* prefix, int32_t directions, double directionOffset) {
        if (J_X(!J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_enabled)) java_virtual_method(c23_receiver, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(c23_receiver, layer, behavior); })))) {
            J_S(WeakHashMap_remove(J_F(this->routes), layer));
            return;
        }
        int32_t width = J_X(J_X(JAVA_MAX(1, J_F(this->cellWidth))));
        int32_t height = J_X(J_X(JAVA_MAX(1, J_F(this->cellHeight))));
        J_S(((typeof(&GDPathMotion_step)) java_virtual_method(this, "step", "step(GDGameLayer|long|int|int|boolean|double|double|boolean|double|double|int|int|int|)", (void*) &GDPathMotion_step))(this, layer, elapsed, width, height, true, speed, acceleration, rotate, rotation, offset, 0, J_F(this->originX), J_F(this->originY)));
        if (J_X(J_X(J_X(!J_X(((typeof(&GDPathMotion_moving)) java_virtual_method(this, "moving", "moving(GDGameLayer|)", (void*) &GDPathMotion_moving))(this, layer))) || directions <= 0) || J_X((prefix[0] == '\0')))) {
            return;
        }
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        double angle = J_X(J_X(J_F(route->heading) - directionOffset));
        int32_t direction = J_X(J_X(java_math_floorMod(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(angle * ((double) directions) / 360.0)))), directions)));
        J_VAR(const char*, animation, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation(String|)", (void*) &GDObject_getAnimation))(c23_receiver, J_X(java_concat(prefix, java_string_of(direction)))); })));
        if (J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAnimation)) java_virtual_method(c23_receiver, "setAnimation", "setAnimation(String|)", (void*) &GDObject_setAnimation))(c23_receiver, animation); }))) {
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
        }
}


void GDPathMotion_clear(GDPathMotion* this) {
        J_S(J_SET(this->provider, J_LS(GDPathMotion_staticInit(), GDPathMotion_GRID)));
        J_S(J_SET(this->navigationCells, ""));
        J_S(ArrayList_clear(J_F(this->obstacles)));
        J_S(WeakHashMap_clear(J_F(this->speedLimits)));
        J_S(WeakHashMap_clear(J_F(this->grids)));
        J_S(WeakHashMap_clear(J_F(this->routes)));
}


void GDPathMotion_beginFrame(GDPathMotion* this) {
        J_S(ArrayList_clear(J_F(this->obstacles)));
}


void GDPathMotion_obstacles(GDPathMotion* this, BasicArrayList* objects, bool blocked, double cost) {
        J_S(ArrayList_add(J_F(this->obstacles), J_X(({ GDPathMotion_Obstacle_staticInit(); GDPathMotion_Obstacle_new(objects, J_X((blocked ? -1 : J_X(JAVA_MAX(1, cost))))); }))));
}


// throws Exception
void GDPathMotion_destination(GDPathMotion* this, GDGameLayer* layer, int32_t x, int32_t y) {
        J_VAR(GDPathMotion_Route*, previous, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        if (J_X(J_X(previous != nullptr && J_X(J_F(previous->targetX) == x)) && J_X(J_F(previous->targetY) == y))) {
            J_S(J_SET(previous->failedRefresh, false));
            return;
        }
        J_VAR(GDPathMotion_Route*, route, J_X(GDPathMotion_Route_new(J_F(layer->gdObject), x, y)));
        if (J_X(J_X(previous != nullptr && J_X(J_X(JAVA_ROUND(J_F(previous->x))) == J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })))) && J_X(J_X(JAVA_ROUND(J_F(previous->y))) == J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))))) {
            J_S(J_SET(route->x, J_F(previous->x)));
            J_S(J_SET(route->y, J_F(previous->y)));
            J_S(J_SET(route->speed, J_F(previous->speed)));
            J_S(J_SET(route->angle, J_F(previous->angle)));
            J_S(J_SET(route->heading, J_F(previous->heading)));
        }
        J_S(WeakHashMap_put(J_F(this->routes), layer, route));
        J_VAR(int32_t*, grid, J_X(WeakHashMap_get(J_F(this->grids), layer)));
        if (grid != nullptr) {
            J_S(GDPathMotion_plan(this, route, layer, J_F((*JAVA_AT(grid, 0))), J_F((*JAVA_AT(grid, 1))), J_X(((bool) ((bool) (J_F((*JAVA_AT(grid, 2))) != 0)))), J_F((*JAVA_AT(grid, 3))), J_F((*JAVA_AT(grid, 4))), J_F((*JAVA_AT(grid, 5)))));
            if (J_X(J_X(J_X(J_X(J_X(ArrayList_isEmpty(J_F(route->points))) && previous != nullptr) && J_X(({ auto jo1 = J_X(J_F(previous->next)); (bool) (jo1 < J_X(ArrayList_size(J_F(previous->points)))); }))) && J_X(J_X(JAVA_ROUND(J_F(previous->x))) == J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })))) && J_X(J_X(JAVA_ROUND(J_F(previous->y))) == J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))))) {
                J_S(J_SET(previous->failedRefresh, true));
                J_S(WeakHashMap_put(J_F(this->routes), layer, previous));
            }
        }
}


// throws Exception
static double GDPathMotion_cellCost(GDPathMotion* this, double* costs, int32_t index, int32_t x, int32_t y, int32_t borderX, int32_t borderY) {
        if (J_X(J_F((*JAVA_AT(costs, index))) == 0.0)) {
            J_S(J_SET((*JAVA_AT(costs, index)), J_X(GDPathMotion_cost(this, x, y, borderX, borderY))));
        }
        return J_X(J_F((*JAVA_AT(costs, index))));
}


// throws Exception
static double GDPathMotion_cost(GDPathMotion* this, int32_t x, int32_t y, int32_t borderX, int32_t borderY) {
        if (J_X(!J_X((J_F(this->navigationCells)[0] == '\0')))) {
            int32_t col = J_X(J_X(java_math_floorDiv(J_X(x - J_F(this->originX)), J_F(this->cellWidth))));
            int32_t row = J_X(J_X(java_math_floorDiv(J_X(y - J_F(this->originY)), J_F(this->cellHeight))));
            if (J_X(J_X(col < 0 || row < 0 || J_X(col >= J_F(this->columns))) || J_X(row >= J_F(this->rows)))) {
                return ((double) (-1));
            }
            return J_X(((double) (J_X((J_X(J_X(java_string_charAt(J_F(this->navigationCells), J_X(J_X(row * J_F(this->columns)) + col))) == u'1') ? -1 : 1)))));
        }
        double rate = 1.0;
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->obstacles)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDPathMotion_Obstacle*, set, java_iterator_7 == nullptr ? J_F(((GDPathMotion_Obstacle**) java_iterable_7)[java_index_7]) : (GDPathMotion_Obstacle*) java_iterator_next(java_iterator_7));
            for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (J_F(set->objects)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
                J_VAR(GDGameLayer*, obstacle, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(set->objects)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
                if (J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                    continue;
                }
                J_VAR(GDObject*, obj, J_F(obstacle->gdObject));
                if (J_X(J_X(J_X(J_X(x >= J_X(J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) - borderX)) && J_X(x < J_X(J_X(J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_F(obj->width)) + borderX))) && J_X(y >= J_X(J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) - borderY))) && J_X(y < J_X(J_X(J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_F(obj->height)) + borderY)))) {
                    if (J_X(J_F(set->cost) < 0)) {
                        return ((double) (-1));
                    }
                    J_S(rate = J_X(JAVA_MAX(rate, J_F(set->cost))));
                }
            }
            }
        }
        return rate;
}


// throws Exception
static void GDPathMotion_plan(GDPathMotion* this, GDPathMotion_Route* route, GDGameLayer* layer, int32_t width, int32_t height, bool diagonal, int32_t border, int32_t offsetX, int32_t offsetY) {
        J_S(J_SET(route->pending, false));
        J_VAR(GDObject*, obj, J_F(layer->gdObject));
        if (J_X(J_F(this->provider) != J_LS(GDPathMotion_staticInit(), GDPathMotion_GRID))) {
            J_S(((typeof(&GDPathMotion_findRoute)) java_virtual_method(this, "findRoute", "findRoute(int|int|int|int|ArrayList|)", (void*) &GDPathMotion_findRoute))(this, J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })), J_F(route->targetX), J_F(route->targetY), J_F(route->points)));
            return;
        }
        int32_t halfWidth = J_X(J_X((J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hasPathOrigin)) java_virtual_method(c23_receiver, "hasPathOrigin", "hasPathOrigin()", (void*) &GDGameLayer_hasPathOrigin))(c23_receiver); })) || J_X(!J_X((J_F(this->navigationCells)[0] == '\0')))) ? 0 : J_X(J_F(obj->width) / 2))));
        int32_t halfHeight = J_X(J_X((J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_hasPathOrigin)) java_virtual_method(c23_receiver, "hasPathOrigin", "hasPathOrigin()", (void*) &GDGameLayer_hasPathOrigin))(c23_receiver); })) || J_X(!J_X((J_F(this->navigationCells)[0] == '\0')))) ? 0 : J_X(J_F(obj->height) / 2))));
        int32_t borderX = halfWidth + border;
        int32_t borderY = halfHeight + border;
        int32_t sx = J_X(J_X(java_math_floorDiv(J_X(J_X(J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + halfWidth) - offsetX), width)));
        int32_t sy = J_X(J_X(java_math_floorDiv(J_X(J_X(J_X(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + halfHeight) - offsetY), height)));
        int32_t tx = J_X(J_X(java_math_floorDiv(J_X(J_X(J_F(route->targetX) + halfWidth) - offsetX), width)));
        int32_t ty = J_X(J_X(java_math_floorDiv(J_X(J_X(J_F(route->targetY) + halfHeight) - offsetY), height)));
        if (J_X((sx != tx || sy != ty) && J_X(J_X(GDPathMotion_cost(this, offsetX + tx * width + width / 2, offsetY + ty * height + height / 2, borderX, borderY)) < 0.0))) {
            return;
        }
        int32_t left = J_X(J_X(J_X(JAVA_MIN(sx, tx)) - 32));
        int32_t top = J_X(J_X(J_X(JAVA_MIN(sy, ty)) - 32));
        int32_t cols = J_X(J_X(J_X(JAVA_ABS(tx - sx)) + 65));
        int32_t rows = J_X(J_X(J_X(JAVA_ABS(ty - sy)) + 65));
        if (cols < 1 || rows < 1 || ((int64_t) cols) * ((int64_t) rows) > 1000000LL) {
            return;
        }
        int32_t size = cols * rows;
        int32_t start = (sy - top) * cols + sx - left;
        int32_t end = (ty - top) * cols + tx - left;
        J_VAR(double*, distances, J_X(JAVA_ARRAY_NEW(double, size)));
        J_VAR(double*, costs, J_X(JAVA_ARRAY_NEW(double, size)));
        J_VAR(int32_t*, parent, J_X(JAVA_ARRAY_NEW(int32_t, size)));
        J_VAR(bool*, visited, J_X(JAVA_ARRAY_NEW(bool, size)));
        J_VAR(PriorityQueue*, queue, J_X(PriorityQueue_new()));
        J_S(PriorityQueue_add(queue, J_X(GDPathMotion_Node_new(start, 0))));
        while (J_X(!J_X(AbstractCollection_isEmpty(queue)))) {
            int32_t id = J_X(J_L((J_X(((GDPathMotion_Node*) J_X(AbstractQueue_remove((void*) queue)))))->id));
            if (J_F((*JAVA_AT(visited, id)))) {
                continue;
            }
            J_S(J_SET((*JAVA_AT(visited, id)), true));
            if (id == end) {
                break;
            }
            int32_t x = J_X(J_X(java_int32_remainder(id, cols)));
            int32_t y = J_X(J_X(java_int32_divide(id, cols)));
            for (int32_t dy = -1; dy <= 1; dy++) {
                for (int32_t dx = -1; dx <= 1; dx++) {
                    if ((!diagonal && dx * dy != 0) || x + dx < 0 || x + dx >= cols || y + dy < 0 || y + dy >= rows) {
                        continue;
                    }
                    int32_t next = id + dx + dy * cols;
                    if (J_F((*JAVA_AT(visited, next)))) {
                        continue;
                    }
                    int32_t px = offsetX + (x + dx + left) * width + width / 2;
                    int32_t py = offsetY + (y + dy + top) * height + height / 2;
                    double cost = J_X(J_X(GDPathMotion_cellCost(this, costs, next, px, py, borderX, borderY)));
                    if (J_X(cost < 0.0 || (J_X(dx * dy != 0 && (J_X(J_X(J_X(GDPathMotion_cellCost(this, costs, next - dx, px - dx * width, py, borderX, borderY)) < 0.0) || J_X(J_X(GDPathMotion_cellCost(this, costs, next - dy * cols, px, py - dy * height, borderX, borderY)) < 0.0))))))) {
                        continue;
                    }
                    double d = J_X(J_X(J_F((*JAVA_AT(distances, id))) + J_X(J_X(hypot(dx * width, dy * height)) * cost)));
                    if (J_X(J_X(J_F((*JAVA_AT(distances, next))) != 0.0) && J_X(J_F((*JAVA_AT(distances, next))) <= d))) {
                        continue;
                    }
                    J_S(J_SET((*JAVA_AT(distances, next)), d));
                    J_S(J_SET((*JAVA_AT(parent, next)), id));
                    J_S(PriorityQueue_add(queue, J_X(({ GDPathMotion_Node_staticInit(); GDPathMotion_Node_new(next, J_X(d + J_X(hypot((tx - x - dx - left) * width, (ty - y - dy - top) * height)))); }))));
                }
            }
        }
        if (J_X(!J_F((*JAVA_AT(visited, end))))) {
            return;
        }
        J_S(ArrayList_add(J_F(route->points), J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 2, (int32_t[]){ J_F(route->targetX), J_F(route->targetY) })))));
        if (end != start) {
            for (int32_t v = J_X(J_F((*JAVA_AT(parent, end)))); v != start; J_S(v = J_F((*JAVA_AT(parent, v))))) {
                J_S(ArrayList_add(J_F(route->points), J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 2, (int32_t[]){ J_X(J_X(J_X(offsetX + J_X((J_X(J_X(java_int32_remainder(v, cols)) + left)) * width)) + width / 2) - halfWidth), J_X(J_X(J_X(offsetY + J_X((J_X(J_X(java_int32_divide(v, cols)) + top)) * height)) + height / 2) - halfHeight) })))));
            }
        }
        J_S(Collections_reverse(J_F(route->points)));
}


// throws Exception
void GDPathMotion_findRoute(GDPathMotion* this, int32_t x, int32_t y, int32_t tx, int32_t ty, ArrayList* points) {
        if (J_X(J_X(!J_X(((typeof(&GDPathMotion_traversable)) java_virtual_method(this, "traversable", "traversable(int|int|)", (void*) &GDPathMotion_traversable))(this, x, y))) || J_X(!J_X(((typeof(&GDPathMotion_traversable)) java_virtual_method(this, "traversable", "traversable(int|int|)", (void*) &GDPathMotion_traversable))(this, tx, ty))))) {
            return;
        }
        J_VAR(float*, path, J_X(({ void* c23_receiver = (void*) (J_F(this->provider)); ((typeof(&GDPathMotion_Navigation_findPath)) java_virtual_method(c23_receiver, "findPath", "findPath(float|float|float|float|)", (void*) &GDPathMotion_Navigation_findPath))(c23_receiver, J_X(J_X(java_math_floorDiv(J_X(x - J_F(this->originX)), J_F(this->cellWidth))) + 0.5f), J_X(J_X(java_math_floorDiv(J_X(y - J_F(this->originY)), J_F(this->cellHeight))) + 0.5f), J_X(J_X(java_math_floorDiv(J_X(tx - J_F(this->originX)), J_F(this->cellWidth))) + 0.5f), J_X(J_X(java_math_floorDiv(J_X(ty - J_F(this->originY)), J_F(this->cellHeight))) + 0.5f)); })));
        if (J_X(J_X(java_array_length(path)) == 0)) {
            return;
        }
        for (int32_t i = 3; J_X(i < J_X(J_X(java_array_length(path)) - 3)); i += 3) {
            J_S(ArrayList_add(points, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 2, (int32_t[]){ J_X(J_F(this->originX) + J_X(JAVA_ROUND(J_X(J_F((*JAVA_AT(path, i))) * ((float) J_F(this->cellWidth)))))), J_X(J_F(this->originY) + J_X(JAVA_ROUND(J_X(J_F((*JAVA_AT(path, i + 1))) * ((float) J_F(this->cellHeight)))))) })))));
        }
        J_S(ArrayList_add(points, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 2, (int32_t[]){ tx, ty })))));
}


// throws Exception
void GDPathMotion_step(GDPathMotion* this, GDGameLayer* layer, int64_t milliseconds, int32_t cellWidth, int32_t cellHeight, bool diagonal, double speed, double acceleration, bool rotate, double rotationSpeed, double offset, int32_t border, int32_t offsetX, int32_t offsetY) {
        J_VAR(GDPathMotion_Route*, route, J_X(WeakHashMap_get(J_F(this->routes), layer)));
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->grids), layer)))) {
            J_S(WeakHashMap_put(J_F(this->grids), layer, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 6, (int32_t[]){ J_X(JAVA_MAX(1, cellWidth)), J_X(JAVA_MAX(1, cellHeight)), (diagonal ? 1 : 0), border, offsetX, offsetY })))));
        }
        if (route == nullptr || milliseconds <= 0LL) {
            return;
        }
        J_VAR(GDObject*, obj, J_F(layer->gdObject));
        if (J_F(route->pending)) {
            J_S(GDPathMotion_plan(this, route, layer, J_X(JAVA_MAX(1, cellWidth)), J_X(JAVA_MAX(1, cellHeight)), diagonal, border, offsetX, offsetY));
        }
        double seconds = ((double) milliseconds) * 0.001;
        double limitSpeed = J_X(J_X(((double) java_unbox_double(J_X(Map_getOrDefault(J_F(this->speedLimits), layer, speed))))));
        J_S(J_SET(route->speed, J_X((acceleration > 0.0 ? J_X(JAVA_MIN(limitSpeed, J_X(J_F(route->speed) + acceleration * seconds))) : limitSpeed))));
        double remaining = J_X(J_X(J_F(route->speed) * seconds));
        while (J_X(J_X(({ auto jo1 = J_X(J_F(route->next)); (bool) (jo1 < J_X(ArrayList_size(J_F(route->points)))); })) && remaining > 0.0)) {
            J_VAR(int32_t*, point, J_X(ArrayList_get(J_F(route->points), J_F(route->next))));
            double dx = J_X(J_X(J_F((*JAVA_AT(point, 0))) - J_F(route->x)));
            double dy = J_X(J_X(J_F((*JAVA_AT(point, 1))) - J_F(route->y)));
            double distance = J_X(J_X(hypot(dx, dy)));
            if (distance > 0.0) {
                J_S(J_SET(route->heading, J_X(((J_X(atan2(dy, dx))) * 180.0 / 3.14159265358979323846))));
            }
            if (rotate && distance > 0.0) {
                double turn = J_X(J_X(java_math_IEEEremainder(J_X(J_X(J_F(route->heading) + offset) - J_F(route->angle)), 360)));
                double limit = rotationSpeed * seconds;
                J_S(route->angle = JAVA_NARROW(route->angle, route->angle + (J_X(JAVA_MAX(-limit, J_X(JAVA_MIN(turn, limit)))))));
                J_S(({ void* c23_receiver = (void*) (obj); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X((int16_t) JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(route->angle))))), layer); }));
            }
            if (distance <= remaining) {
                J_S(J_SET(route->x, J_F((*JAVA_AT(point, 0)))));
                J_S(J_SET(route->y, J_F((*JAVA_AT(point, 1)))));
                remaining -= distance;
                route->next++;
            } else {
                J_S(route->x = JAVA_NARROW(route->x, route->x + (dx * remaining / distance)));
                J_S(route->y = JAVA_NARROW(route->y, route->y + (dy * remaining / distance)));
                break;
            }
        }
        if (J_X(!J_X(ArrayList_isEmpty(J_F(route->points))))) {
            J_S(GDObject_setX(obj, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(route->x)))))));
            J_S(GDObject_setY(obj, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(route->y)))))));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updatePosition)) java_virtual_method(c23_receiver, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(c23_receiver); }));
        }
        if (J_X(({ auto jo2 = J_X(J_F(route->next)); (bool) (jo2 >= J_X(ArrayList_size(J_F(route->points)))); }))) {
            J_S(WeakHashMap_remove(J_F(this->routes), layer));
        }
}



static void GDPathMotion_Navigation_staticInitBody(void) {
}

void GDPathMotion_Navigation_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$Navigation", GDPathMotion_Navigation_staticInitBody);
}



static void GDPathMotion_NavigationFactory_staticInitBody(void) {
}

void GDPathMotion_NavigationFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$NavigationFactory", GDPathMotion_NavigationFactory_staticInitBody);
}


JAVA_REFS_OF(GDPathMotion_GridNavigation, nullptr, -1);

    

static void GDPathMotion_GridNavigation_staticInitBody(void) {
}

void GDPathMotion_GridNavigation_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$GridNavigation", GDPathMotion_GridNavigation_staticInitBody);
}

void GDPathMotion_GridNavigation_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPathMotion_GridNavigation", nullptr);
    java_register_class_name("GDPathMotion_GridNavigation", "org.allbinary.game.canvas.GDPathMotion$GridNavigation");
    java_register_interfaces("GDPathMotion_GridNavigation", " GDPathMotion_Navigation ");
    java_register_method("GDPathMotion_GridNavigation", "<new>", (void*) GDPathMotion_GridNavigation_new);
    java_register_method("GDPathMotion_GridNavigation", "findPath", (void*) GDPathMotion_GridNavigation_findPath);
    java_register_method("GDPathMotion_GridNavigation", "findPath(float|float|float|float|)", (void*) GDPathMotion_GridNavigation_findPath);
    java_register_method("GDPathMotion_GridNavigation", "findPath@5", (void*) GDPathMotion_GridNavigation_findPath);
    registered = true;
}

void GDPathMotion_GridNavigation_init(GDPathMotion_GridNavigation* this) {
    GDPathMotion_GridNavigation_register();
    GDPathMotion_GridNavigation_staticInit();
}

GDPathMotion_GridNavigation* GDPathMotion_GridNavigation_new(void) {
    GDPathMotion_GridNavigation* this = JAVA_NEW(GDPathMotion_GridNavigation);
    GDPathMotion_GridNavigation_init(this);
    return this;
}
    

    float* GDPathMotion_GridNavigation_findPath(GDPathMotion_GridNavigation* this, float startX, float startY, float endX, float endY) {
            return J_X(J_X(JAVA_ARRAY_NEW(float, 0)));
    }


JAVA_REFS_OF(GDPathMotion_GridNavigationFactory, nullptr, -1);

    

static void GDPathMotion_GridNavigationFactory_staticInitBody(void) {
}

void GDPathMotion_GridNavigationFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$GridNavigationFactory", GDPathMotion_GridNavigationFactory_staticInitBody);
}

void GDPathMotion_GridNavigationFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPathMotion_GridNavigationFactory", nullptr);
    java_register_class_name("GDPathMotion_GridNavigationFactory", "org.allbinary.game.canvas.GDPathMotion$GridNavigationFactory");
    java_register_interfaces("GDPathMotion_GridNavigationFactory", " GDPathMotion_NavigationFactory ");
    java_register_method("GDPathMotion_GridNavigationFactory", "<new>", (void*) GDPathMotion_GridNavigationFactory_new);
    java_register_method("GDPathMotion_GridNavigationFactory", "bake", (void*) GDPathMotion_GridNavigationFactory_bake);
    java_register_method("GDPathMotion_GridNavigationFactory", "bake(String|int|int|)", (void*) GDPathMotion_GridNavigationFactory_bake);
    java_register_method("GDPathMotion_GridNavigationFactory", "bake@4", (void*) GDPathMotion_GridNavigationFactory_bake);
    registered = true;
}

void GDPathMotion_GridNavigationFactory_init(GDPathMotion_GridNavigationFactory* this) {
    GDPathMotion_GridNavigationFactory_register();
    GDPathMotion_GridNavigationFactory_staticInit();
}

GDPathMotion_GridNavigationFactory* GDPathMotion_GridNavigationFactory_new(void) {
    GDPathMotion_GridNavigationFactory* this = JAVA_NEW(GDPathMotion_GridNavigationFactory);
    GDPathMotion_GridNavigationFactory_init(this);
    return this;
}
    

    GDPathMotion_Navigation* GDPathMotion_GridNavigationFactory_bake(GDPathMotion_GridNavigationFactory* this, const char* cells, int32_t columns, int32_t rows) {
            return J_X(J_LS(GDPathMotion_staticInit(), GDPathMotion_GRID));
    }


JAVA_REFS_OF(GDPathMotion_Obstacle, nullptr, JAVA_FIELD_OFFSET(GDPathMotion_Obstacle, objects), JAVA_FIELD_OFFSET(GDPathMotion_Obstacle, cost), -1);

    

static void GDPathMotion_Obstacle_staticInitBody(void) {
}

void GDPathMotion_Obstacle_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$Obstacle", GDPathMotion_Obstacle_staticInitBody);
}

void GDPathMotion_Obstacle_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPathMotion_Obstacle", nullptr);
    java_register_class_name("GDPathMotion_Obstacle", "org.allbinary.game.canvas.GDPathMotion$Obstacle");
    registered = true;
}

static void GDPathMotion_Obstacle_initFields(GDPathMotion_Obstacle* this) {
        
        
}
    

    void GDPathMotion_Obstacle_init(GDPathMotion_Obstacle* this, BasicArrayList* objects, double cost) {
    GDPathMotion_Obstacle_register();
    GDPathMotion_Obstacle_staticInit();
        GDPathMotion_Obstacle_initFields(this);
            J_S(J_SET(this->objects, objects));
            J_S(J_SET(this->cost, cost));
    }

    GDPathMotion_Obstacle* GDPathMotion_Obstacle_new(BasicArrayList* objects, double cost) {
        GDPathMotion_Obstacle* this = JAVA_NEW(GDPathMotion_Obstacle);
        GDPathMotion_Obstacle_init(this, objects, cost);
        return this;
    }


JAVA_REFS_OF(GDPathMotion_Node, nullptr, JAVA_FIELD_OFFSET(GDPathMotion_Node, id), JAVA_FIELD_OFFSET(GDPathMotion_Node, score), -1);

    
    

static void GDPathMotion_Node_staticInitBody(void) {
}

void GDPathMotion_Node_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$Node", GDPathMotion_Node_staticInitBody);
}

void GDPathMotion_Node_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPathMotion_Node", nullptr);
    java_register_class_name("GDPathMotion_Node", "org.allbinary.game.canvas.GDPathMotion$Node");
    java_register_interfaces("GDPathMotion_Node", " Comparable ");
    java_register_method("GDPathMotion_Node", "compareTo", (void*) GDPathMotion_Node_compareTo);
    java_register_method("GDPathMotion_Node", "compareTo(GDPathMotion_Node|)", (void*) GDPathMotion_Node_compareTo);
    java_register_method("GDPathMotion_Node", "compareTo@2", (void*) GDPathMotion_Node_compareTo);
    registered = true;
}

static void GDPathMotion_Node_initFields(GDPathMotion_Node* this) {
        
        
}
    

    void GDPathMotion_Node_init(GDPathMotion_Node* this, int32_t id, double score) {
    GDPathMotion_Node_register();
    GDPathMotion_Node_staticInit();
        GDPathMotion_Node_initFields(this);
            J_S(J_SET(this->id, id));
            J_S(J_SET(this->score, score));
    }

    GDPathMotion_Node* GDPathMotion_Node_new(int32_t id, double score) {
        GDPathMotion_Node* this = JAVA_NEW(GDPathMotion_Node);
        GDPathMotion_Node_init(this, id, score);
        return this;
    }
    

    int32_t GDPathMotion_Node_compareTo(GDPathMotion_Node* this, GDPathMotion_Node* other) {
            return J_X(J_X(Double_compare(J_F(this->score), J_F(other->score))));
    }


JAVA_REFS_OF(GDPathMotion_Route, nullptr, JAVA_FIELD_OFFSET(GDPathMotion_Route, points), JAVA_FIELD_OFFSET(GDPathMotion_Route, x), JAVA_FIELD_OFFSET(GDPathMotion_Route, y), JAVA_FIELD_OFFSET(GDPathMotion_Route, speed), JAVA_FIELD_OFFSET(GDPathMotion_Route, angle), JAVA_FIELD_OFFSET(GDPathMotion_Route, heading), JAVA_FIELD_OFFSET(GDPathMotion_Route, targetX), JAVA_FIELD_OFFSET(GDPathMotion_Route, targetY), JAVA_FIELD_OFFSET(GDPathMotion_Route, next), JAVA_FIELD_OFFSET(GDPathMotion_Route, pending), JAVA_FIELD_OFFSET(GDPathMotion_Route, failedRefresh), -1);

    

static void GDPathMotion_Route_staticInitBody(void) {
}

void GDPathMotion_Route_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPathMotion$Route", GDPathMotion_Route_staticInitBody);
}

void GDPathMotion_Route_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPathMotion_Route", nullptr);
    java_register_class_name("GDPathMotion_Route", "org.allbinary.game.canvas.GDPathMotion$Route");
    registered = true;
}

static void GDPathMotion_Route_initFields(GDPathMotion_Route* this) {
        J_S(J_SET(this->points, J_X(ArrayList_new())));
        
        
        
        
        
        
        
        
        J_S(J_SET(this->pending, true));
        
}
    

    void GDPathMotion_Route_init(GDPathMotion_Route* this, GDObject* anyType, int32_t x, int32_t y) {
    GDPathMotion_Route_register();
    GDPathMotion_Route_staticInit();
        GDPathMotion_Route_initFields(this);
            J_S(J_SET(this->x, ((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })))));
            J_S(J_SET(this->y, ((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))));
            J_S(J_SET(this->angle, ((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })))));
            J_S(J_SET(this->targetX, x));
            J_S(J_SET(this->targetY, y));
    }

    GDPathMotion_Route* GDPathMotion_Route_new(GDObject* anyType, int32_t x, int32_t y) {
        GDPathMotion_Route* this = JAVA_NEW(GDPathMotion_Route);
        GDPathMotion_Route_init(this, anyType, x, y);
        return this;
    }

