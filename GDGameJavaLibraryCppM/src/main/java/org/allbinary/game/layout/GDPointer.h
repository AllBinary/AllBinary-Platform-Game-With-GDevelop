
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H
        #define ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        
class GDPointer
            : public virtual Object
             {

    private: static JavaVar<GDPointer*>& instance_owner();
    private: static JavaVar<GDPointer*> instance;

    public: static GDPointer* getInstance();

    public: static void install(GDPointer* pointer);


            
    public: GDPointer();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPointer(JavaBlank javaBlank);
        
    private: bool visible = {};

    private: int32_t latestButton_ = {};

    private: int32_t rightPresses_ = {};

    public: virtual void watchButtons();

    /*protected*/ public: void recordButton(int32_t button);

    public: int32_t rightPresses();

    public: int32_t latestButton();

    public: void setVisible(bool show);

    /*protected*/ public: virtual void updateCursor(bool show);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H_COMPLETE
        
        #endif
    
