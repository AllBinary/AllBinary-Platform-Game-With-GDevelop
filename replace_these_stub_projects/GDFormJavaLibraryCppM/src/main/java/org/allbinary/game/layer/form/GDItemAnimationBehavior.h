
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
class GameKey;
class GameKeyFactory;
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>
class MotionGestureEvent;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDItemAnimationBehavior: public GDAnimationBehaviorBase {


            
    public: GDItemAnimationBehavior();
        
    /*protected*/ public: GameKeyFactory* gameKeyFactory;

    /*protected*/ public: bool hasFocus_= false;

    public: int32_t select(GameKey* gameKey, int32_t keyCode);

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: void keyPressed(int32_t keyCode);

    public: bool isFocusable();

    public: void setFocus(bool hasFocus_);

    public: bool hasFocus();

    public: int32_t traverse(int32_t gameKeyCode, int32_t top, int32_t bottom, bool action);


};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDITEMANIMATIONBEHAVIOR_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/GameKey.h>)
#include <org/allbinary/game/input/GameKey.h>
#endif
#if __has_include(<org/allbinary/game/input/GameKeyFactory.h>)
#include <org/allbinary/game/input/GameKeyFactory.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDAnimationBehaviorBase.h>)
#include <org/allbinary/game/layer/GDAnimationBehaviorBase.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>)
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>
#endif

        #endif
    
