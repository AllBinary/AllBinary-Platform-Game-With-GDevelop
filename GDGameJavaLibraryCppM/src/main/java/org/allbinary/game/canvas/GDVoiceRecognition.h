
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // The host decides whether and how to provide speech recognition. 
class GDVoiceRecognition
            : public virtual Object
             {


            
    public: GDVoiceRecognition();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDVoiceRecognition(JavaBlank javaBlank);
        
    private: std::string status_ = {};

    private: std::string error_ = {};

    private: std::string result_ = {};

    private: bool success_ = {};

    private: bool failed_ = {};

    public: virtual void listen(std::string language);

    /*protected*/ public: void begin(std::string message);

    /*protected*/ public: void reject(std::string message);

    /*protected*/ public: void recognized(std::string text);

    public: virtual bool success();

    public: virtual bool failed();

    public: virtual std::string status();

    public: virtual std::string error();

    public: virtual std::string result();

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDVOICERECOGNITION_H_COMPLETE
        
        #endif
    
