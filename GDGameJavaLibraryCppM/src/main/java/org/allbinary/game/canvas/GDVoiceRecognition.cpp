
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDVoiceRecognition.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // The host decides whether and how to provide speech recognition. 

GDVoiceRecognition::GDVoiceRecognition() : GDVoiceRecognition(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDVoiceRecognition::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDVoiceRecognition::GDVoiceRecognition(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDVoiceRecognition::listen(std::string language) -> void{
(JavaTemps(), this->reject("Speech recognition unavailable"));
    
}


    auto GDVoiceRecognition::begin(std::string message) -> void{
this->success_= false;
    
this->failed_= false;
    
this->error_= "";
    
this->result_= "";
    
this->status_= message;
    
}


    auto GDVoiceRecognition::reject(std::string message) -> void{
(JavaTemps(), this->begin(message));
    
this->error_= message;
    
this->failed_= true;
    
}


    auto GDVoiceRecognition::recognized(std::string text) -> void{
(JavaTemps(), this->begin("Recognized"));
    
this->result_= text;
    
this->success_= true;
    
}


    auto GDVoiceRecognition::success() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->success_;
}


    auto GDVoiceRecognition::failed() -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->failed_;
}


    auto GDVoiceRecognition::status() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->status_;
}


    auto GDVoiceRecognition::error() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->error_;
}


    auto GDVoiceRecognition::result() -> std::string{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return this->result_;
}


    auto GDVoiceRecognition::javaFields() -> void{
this->status_= "";
    
this->error_= "";
    
this->result_= "";
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_CPP
