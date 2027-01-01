
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
            #include "java/lang/Object.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/IdentityHashMap.h>
class Body;
class ContactEdge;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        
                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Preserve contacts that begin and end between two GDevelop event passes. 
class GDPhysicsContacts
            : public virtual Object
             {


            
    public: GDPhysicsContacts();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDPhysicsContacts(JavaBlank javaBlank);
        
    private: /*final*/JavaFin<IdentityHashMap<Body*, bool>*> previous = {};

    private: /*final*/JavaFin<IdentityHashMap<Body*, bool>*> current = {};

    public: void begin(Body* body);

    public: void sample(Body* body);

    public: bool touching(Body* other, bool started);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_H_COMPLETE
        #if __has_include(<java/util/IdentityHashMap.h>)
#include <java/util/IdentityHashMap.h>
#endif
#if __has_include(<org/jbox2d/dynamics/Body.h>)
#include <org/jbox2d/dynamics/Body.h>
#endif
#if __has_include(<org/jbox2d/dynamics/contacts/ContactEdge.h>)
#include <org/jbox2d/dynamics/contacts/ContactEdge.h>
#endif

        #endif
    
