
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDDeviceVibration.h"
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/JavaStringRegex.h"
        
            #include "java/lang/NumberFormatException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //#include "org/allbinary/game/canvas/Output.h"
// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 

GDDeviceVibration::GDDeviceVibration() : GDDeviceVibration(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDDeviceVibration::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDDeviceVibration::GDDeviceVibration(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
GDDeviceVibration::Output::Output() : Output(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDDeviceVibration::Output::javaConstruct() -> void {
        }
        
GDDeviceVibration::Output::Output(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDDeviceVibration::Output::vibrate(int32_t milliseconds) -> void{
}

auto GDDeviceVibration::output_owner() -> JavaVar<Output*>& { static JavaOnce<JavaVar<Output*>> value; return value.get([](JavaVar<Output*>& made) { made = (JavaTemps(), javaFresh(JavaNew<Output>().get())); }); }
decltype(GDDeviceVibration::output) GDDeviceVibration::output = std::move(GDDeviceVibration::output_owner());

    auto GDDeviceVibration::installPlatform(Output* output) -> void{
GDDeviceVibration::output= output;
    
GDDeviceVibration::platformInstalled= true;
    
}


    auto GDDeviceVibration::installDisplay(Output* output) -> void{

                        if(!GDDeviceVibration::platformInstalled)
                        
                                    {
                                    GDDeviceVibration::output= output;
    

                                    }
                                
}

decltype(GDDeviceVibration::EMPTY) GDDeviceVibration::EMPTY __attribute__((init_priority(1000))) = (JavaTemps(), JavaArray<int32_t>(0));

    auto GDDeviceVibration::pulseCount() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->pulseCount_;
}


    auto GDDeviceVibration::lastPulse() -> int32_t{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->lastPulse_;
}


    auto GDDeviceVibration::active() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(this->index < this->pattern.javaLength());
}


    auto GDDeviceVibration::stop() -> void{

                        if((JavaTemps(), this->active()))
                        
                                    {
                                    (JavaTemps(), javaHere(GDDeviceVibration::output)->vibrate(int32_t(0)));
    

                                    }
                                
this->pattern= GDDeviceVibration::EMPTY;
    
this->index= 0;
    
this->remaining= 0;
    
}


    auto GDDeviceVibration::start(int32_t duration) -> void{
(JavaTemps(), this->stop());
    

                        if(duration > 0)
                        
                                    {
                                    (JavaTemps(), this->play(JavaTemps().keep((JavaArray<int32_t>{duration}))));
    

                                    }
                                
}


    auto GDDeviceVibration::startPattern(std::string text) -> void{

    JavaArray<std::string> parts = (JavaTemps(), JavaString::split(text, ",",  -1));;
    

    JavaArray<int32_t> values = (JavaTemps(), JavaArray<int32_t>(JavaTemps().keep(parts.javaLength())));;
    



        
                        for (
    int32_t i = 0;(JavaTemps(), i < parts.javaLength()); i++)
        {

        try {
            (JavaTemps(), values[i]= javaFresh(Math::max(int32_t(0), JavaTemps().keep(Integer.parseInt(JavaTemps().keep(JavaString::trim(JavaTemps().keep(parts[i]))))))));
    

                //: 
} catch(NumberFormatException& invalid_javaThrown)
            { const auto invalid_javaHeld = javaCaught(invalid_javaThrown); NumberFormatException& invalid = *invalid_javaHeld.get(); (void) invalid;



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;
}

}

(JavaTemps(), this->stop());
    
(JavaTemps(), this->play(values));
    
}


    auto GDDeviceVibration::play(JavaArray<int32_t> values) -> void{
this->pattern= values;
    
(JavaTemps(), this->remaining= javaFresh(values[0]));
    
(JavaTemps(), this->advance(int32_t(0), true));
    
}


    auto GDDeviceVibration::advance(int64_t elapsed) -> void{

                        if(elapsed > 0)
                        
                                    {
                                    (JavaTemps(), this->advance(elapsed, false));
    

                                    }
                                
}


    auto GDDeviceVibration::advance(int64_t elapsed, bool starting) -> void{

                        if((JavaTemps(), !this->active()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                

    int32_t previous = this->index;;
    

    int64_t delta = (JavaTemps(), Math::max(javaNumberCast<int64_t>(0), elapsed));;
    

        while((JavaTemps(), this->active() && delta >= this->remaining))
        {
delta -= this->remaining;
    
this->index++;
    

                        if((JavaTemps(), this->active()))
                        
                                    {
                                    (JavaTemps(), this->remaining= javaFresh(this->pattern[this->index]));
    

                                    }
                                
}


                        if((JavaTemps(), !this->active()))
                        
                                    {
                                    


                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return ;

                                    }
                                
this->remaining -= javaNumberCast<int32_t>(delta);
    

                        if((this->index&1) == 0 && (previous != this->index || starting))
                        
                                    {
                                    this->pulseCount_++;
    
(JavaTemps(), this->lastPulse_= javaFresh(this->pattern[this->index]));
    
(JavaTemps(), javaHere(GDDeviceVibration::output)->vibrate(javaRaw(this->remaining)));
    

                                    }
                                
}


    auto GDDeviceVibration::javaFields() -> void{
this->pattern= GDDeviceVibration::EMPTY;
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_CPP
