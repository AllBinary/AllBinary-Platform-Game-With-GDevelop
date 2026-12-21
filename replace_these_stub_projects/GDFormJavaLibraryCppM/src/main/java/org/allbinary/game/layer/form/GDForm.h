
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/RuntimeException.h"
        
            #include "java/lang/Integer.h"
        
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>
class GameKeyEvent;
#include <org/allbinary/game/input/event/RawKeyEventListener.h>
class GDGameLayer;
class MotionGestureEvent;
class AllBinaryEventObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h") && __has_include("GDGameLayerItemStateListener.h")
#include "GDGameLayerItemStateListener.h"
#else
class GDGameLayerItemStateListener;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDForm
            : public virtual Object
            , public virtual RawKeyEventListener, public virtual DownKeyEventListenerInterface {

public: GDForm();

    public: void onEventRaw(int32_t keyCode, int32_t deviceId, bool repeated);

    public: void submit();

    public: void open();

    public: void close();

    public: void onMotionGestureEvent(MotionGestureEvent* motionGestureEvent);

    public: void onPressGameKeyEvent(GameKeyEvent* gameKeyEvent);

    public: void onDownGameKeyEvent(GameKeyEvent* gameKeyEvent);

                //@Throws(Exception.constructor)
            
    public: void onDownKeyEvent(GameKeyEvent* keyInteger);

                //@Throws(Exception.constructor)
            
    public: void onDownKey(int32_t keyInteger);

    public: void onUpGameKeyEvent(GameKeyEvent* gameKeyEvent);

    public: void onEvent(AllBinaryEventObject* eventObject);

    public: int32_t append(GDGameLayer* gameLayerAsItem);

    public: void delete_(int32_t itemNum);

    public: void deleteAll();

    public: GDGameLayer* get(int32_t itemNum);

    public: int32_t getHeight();

    public: int32_t getWidth();

    public: void insert(int32_t itemNum, GDGameLayer* gameLayerAsItem);

    public: void set(int32_t itemNum, GDGameLayer* gameLayerAsItem);

    public: void setItemStateListener(GDGameLayerItemStateListener* iListener);

    public: int32_t size();

    public: void fireItemStateListener(GDGameLayer* gameLayerAsItem);

    public: void fireItemStateListener();

    public: void hideNotify();

    public: void keyPressed(int32_t keyCode);

    public: void keyReleased(int32_t keyCode);

    public: void keyRepeated(int32_t keyCode);

    public: void keyPressedByDevice(int32_t keyCode, int32_t deviceId);

    public: void keyReleasedByDevice(int32_t keyCode, int32_t deviceId);

    public: void showNotify();

    public: int32_t traverse(int32_t keyCode, int32_t top, int32_t bottom);

    private: int32_t getTopVisibleIndex(int32_t top);

    private: int32_t getBottomVisibleIndex(int32_t bottom);

    private: int32_t getHeightToItem(int32_t itemIndex);

    public: void reset();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYER_FORM_GDFORM_H_COMPLETE
        #if __has_include(<org/allbinary/game/input/event/DownKeyEventListenerInterface.h>)
#include <org/allbinary/game/input/event/DownKeyEventListenerInterface.h>
#endif
#if __has_include(<org/allbinary/game/input/event/GameKeyEvent.h>)
#include <org/allbinary/game/input/event/GameKeyEvent.h>
#endif
#if __has_include(<org/allbinary/game/input/event/RawKeyEventListener.h>)
#include <org/allbinary/game/input/event/RawKeyEventListener.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>)
#include <org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h>
#endif
#if __has_include(<org/allbinary/logic/util/event/AllBinaryEventObject.h>)
#include <org/allbinary/logic/util/event/AllBinaryEventObject.h>
#endif
#if __has_include("org/allbinary/game/layer/form/GDGameLayerItemStateListener.h")
#include "org/allbinary/game/layer/form/GDGameLayerItemStateListener.h"
#endif

        #endif
    
