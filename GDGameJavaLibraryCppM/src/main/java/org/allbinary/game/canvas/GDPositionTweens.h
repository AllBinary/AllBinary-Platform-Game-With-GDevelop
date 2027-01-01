
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
#include <java/util/ArrayList.h>
#include <java/util/HashSet.h>
#include <java/util/WeakHashMap.h>
class GDGameLayer;
class GDObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Transition.h"
//class SceneTransition;
//class CameraTransition;
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionVariables.h") && __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#else
class GDInstructionVariables;
#endif
//class VariableTransition;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Updates position relative to the layer's current position, including camera scrolling. 
class GDPositionTweens
            : public virtual Object
             {
private: class CameraTransition;
private: class SceneTransition;
private: class Transition;
private: class VariableTransition;

    private: static double eased(double t, std::string easing);

//inner= member=true isStatic=static
private: class CameraTransition
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit CameraTransition(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDInstructionState*> state = {};

    public: /*final*/std::string name = {};

    public: /*final*/std::string layer = {};

    public: /*final*/std::string easing = {};

    public: /*final*/int32_t fromX = {};

    public: /*final*/int32_t fromY = {};

    public: /*final*/double toX = {};

    public: /*final*/double toY = {};

    public: /*final*/int64_t start_ = {};

    public: /*final*/int64_t duration = {};

public: CameraTransition(GDInstructionState* state, std::string name, std::string layer, double x, double y, std::string easing, int64_t duration);
public: void javaConstruct(GDInstructionState* state, std::string name, std::string layer, double x, double y, std::string easing, int64_t duration);

    public: bool update(int64_t now);

};

            
//inner= member=true isStatic=static
private: class SceneTransition
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit SceneTransition(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDSceneGlobals*> scene = {};

    public: /*final*/JavaFin<GDInstructionVariables*> variables = {};

    public: /*final*/std::string name = {};

    public: /*final*/std::string path = {};

    public: /*final*/std::string easing = {};

    public: /*final*/double initial = {};

    public: /*final*/double target = {};

    public: /*final*/int64_t start_ = {};

    public: /*final*/int64_t duration = {};

public: SceneTransition(GDSceneGlobals* scene, GDInstructionVariables* variables, std::string name, std::string path, double target, std::string easing, int64_t start_, int64_t duration);
public: void javaConstruct(GDSceneGlobals* scene, GDInstructionVariables* variables, std::string name, std::string path, double target, std::string easing, int64_t start_, int64_t duration);
public: void javaConstruct(GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, std::string path, double target, std::string easing, int64_t start_, int64_t duration) { (JavaTemps(), javaConstruct(javaRaw(scene), javaRaw(variables), JavaTemps().keep(std::string(name)), path, target, easing, start_, duration)); }

                //@Throws(Exception.constructor)
            
    public: bool update(int64_t now);

};

            
//inner= member=true isStatic=static
private: class Transition
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Transition(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> layer = {};

    public: /*final*/JavaFin<GDObject*> owner = {};

    public: /*final*/std::string name = {};

    public: /*final*/bool horizontal = {};

    public: double distance = {};

    public: bool angular = {};

    public: bool resizing = {};

    public: bool scaling = {};

    public: float initialScaleX = {};

    public: float initialScaleY = {};

    public: int32_t initialSize = {};

    public: bool alpha = {};

    public: float initialOpacity = {};

    public: int32_t initialAngle = {};

    public: /*final*/std::string easing = {};

    public: /*final*/int64_t start_ = {};

    public: /*final*/int64_t duration = {};

    public: /*final*/bool destroy = {};

    public: int32_t advanced = {};

    public: double otherDistance = {};

    public: int32_t otherAdvanced = {};

public: Transition(GDGameLayer* layer, std::string name, bool horizontal, double target, std::string easing, int64_t start_, int64_t duration, bool destroy);
public: void javaConstruct(GDGameLayer* layer, std::string name, bool horizontal, double target, std::string easing, int64_t start_, int64_t duration, bool destroy);

    public: virtual double progress(int64_t now);

                //@Throws(Exception.constructor)
            
    public: virtual bool update(int64_t now);

                //@Throws(Exception.constructor)
            
    public: virtual void apply(double progress);

};

            
//inner= member=true isStatic=static
private: class VariableTransition: public Transition {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit VariableTransition(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDInstructionVariables*> variables = {};

    public: /*final*/std::string path = {};

    public: /*final*/double initial = {};

    public: /*final*/double target = {};

public: VariableTransition(GDGameLayer* layer, std::string name, std::string path, GDInstructionVariables* variables, double target, std::string easing, int64_t start_, int64_t duration, bool destroy);
public: void javaConstruct(GDGameLayer* layer, std::string name, std::string path, GDInstructionVariables* variables, double target, std::string easing, int64_t start_, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void apply(double progress);


};

            

            
    public: GDPositionTweens();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPositionTweens(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<Object*> lockObject = {};

    private: /*final*/JavaFin<ArrayList<Transition*>*> active = {};

    private: /*final*/JavaFin<ArrayList<SceneTransition*>*> sceneTransitions = {};

    private: /*final*/JavaFin<ArrayList<CameraTransition*>*> cameraTransitions = {};

    public: void startCamera(GDInstructionState* state, std::string name, std::string layer, double x, double y, std::string easing, int64_t duration);

                //@Throws(Exception.constructor)
            
    public: void startSceneVariable(GDSceneGlobals* scene, GDInstructionVariables* variables, std::string name, std::string path, double target, std::string easing, int64_t start_, int64_t duration);

                //@Throws(Exception.constructor)
            
    public: void startVariable(GDGameLayer* layer, std::string name, std::string path, GDInstructionVariables* variables, double target, std::string easing, int64_t start_, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void stop(GDGameLayer* layer, std::string name, bool finish);

    private: /*final*/JavaFin<WeakHashMap<GDObject*, HashSet<std::string>*>*> completed = {};

    public: void clear();

    public: bool finished(GDGameLayer* layer, std::string name);

                //@Throws(Exception.constructor)
            
    private: void complete(Transition* transition);

    public: double progress(GDGameLayer* layer, std::string name, int64_t now);

    public: bool playing(GDGameLayer* layer, std::string name);

                //@Throws(Exception.constructor)
            
    public: void start(GDGameLayer* layer, std::string name, bool horizontal, double target, std::string easing, int64_t now, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void startSize(GDGameLayer* layer, std::string name, bool width, double target, std::string easing, int64_t now, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void startOpacity(GDGameLayer* layer, std::string name, double target, std::string easing, int64_t now, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void startScale(GDGameLayer* layer, std::string name, double x, double y, std::string easing, int64_t now, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void startAngle(GDGameLayer* layer, std::string name, double target, std::string easing, int64_t now, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    public: void startPosition(GDGameLayer* layer, std::string name, double x, double y, std::string easing, int64_t now, int64_t duration, bool destroy);

                //@Throws(Exception.constructor)
            
    private: void schedule(Transition* next);

                //@Throws(Exception.constructor)
            
    public: void update(int64_t now);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPOSITIONTWEENS_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashSet.h>)
#include <java/util/HashSet.h>
#endif
#if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif

        #endif
    
