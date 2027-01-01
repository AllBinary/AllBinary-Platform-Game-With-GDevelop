
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/NumberFormatException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Output;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
class GDDeviceVibration
            : public virtual Object
             {
public: class Output;

//inner= member=true isStatic=static
public: class Output
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Output();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Output(JavaBlank javaBlank);
        
    public: virtual void vibrate(int32_t milliseconds);

};

            
    private: static JavaVar<Output*>& output_owner();
    public: static JavaVar<Output*> output;

    private: static inline bool platformInstalled= false;

    public: static void installPlatform(Output* output);

    public: static void installDisplay(Output* output);

    private: static /*final*/JavaFin<JavaArray<int32_t>> EMPTY;


            
    public: GDDeviceVibration();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDDeviceVibration(JavaBlank javaBlank);
        
    private: JavaArray<int32_t> pattern = {};

    private: int32_t index = {};

    private: int32_t remaining = {};

    private: int32_t pulseCount_ = {};

    private: int32_t lastPulse_ = {};

    public: int32_t pulseCount();

    public: int32_t lastPulse();

    public: bool active();

    public: void stop();

    public: void start(int32_t duration);

    public: void startPattern(std::string text);

    private: void play(JavaArray<int32_t> values);
    private: //array parameters by reference: temporaries

    public: void advance(int64_t elapsed);

    private: void advance(int64_t elapsed, bool starting);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H_COMPLETE
        
        #endif
    
