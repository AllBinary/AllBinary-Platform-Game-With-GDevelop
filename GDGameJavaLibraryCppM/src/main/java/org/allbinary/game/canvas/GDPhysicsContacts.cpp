
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_CPP
        #define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_CPP

        #ifndef JAVA_COMPLETE_TYPES
        #define JAVA_COMPLETE_TYPES
        #endif
        
        #include "org/allbinary/game/canvas/GDPhysicsContacts.h"
        

            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"

        
            #include "java/lang/Object.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/IdentityHashMap.h>

      
#include <org/jbox2d/dynamics/Body.h>

      
#include <org/jbox2d/dynamics/contacts/ContactEdge.h>

      
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        // Preserve contacts that begin and end between two GDevelop event passes. 

GDPhysicsContacts::GDPhysicsContacts() : GDPhysicsContacts(javaBlankValue) {
            (JavaTemps(), this->javaConstruct());
        }
        
auto GDPhysicsContacts::javaConstruct() -> void {
        (JavaTemps(), this->javaFields());
        }
        
GDPhysicsContacts::GDPhysicsContacts(JavaBlank javaBlank) {
            (void) javaBlank;
        }

        
    auto GDPhysicsContacts::begin(Body* body) -> void{
(JavaTemps(), javaHere(this->previous)->clear());
    



        
                        for (
    JavaVar<ContactEdge*> edge = (JavaTemps(), javaFresh(javaHere(body)->getContactList()));edge != 
                                    nullptr
                                ; (JavaTemps(), edge= edge->next))
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(edge->contact))->isTouching()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->previous)->put(JavaTemps().keep(edge->other), javaRaw(Boolean::TRUE)));
    

                                    }
                                
}

(JavaTemps(), javaHere(this->current)->clear());
    
}


    auto GDPhysicsContacts::sample(Body* body) -> void{



        
                        for (
    JavaVar<ContactEdge*> edge = (JavaTemps(), javaFresh(javaHere(body)->getContactList()));edge != 
                                    nullptr
                                ; (JavaTemps(), edge= edge->next))
        {

                        if((JavaTemps(), javaHere(JavaTemps().keep(edge->contact))->isTouching()))
                        
                                    {
                                    (JavaTemps(), javaHere(this->current)->put(JavaTemps().keep(edge->other), javaRaw(Boolean::TRUE)));
    

                                    }
                                
}

}


    auto GDPhysicsContacts::touching(Body* other, bool started) -> bool{



                        //if statement needs to be on the same line and ternary does not work the same way.
                        
                        
                        return JavaTemps().keep(javaHere(this->current)->containsKey(other) && (!started || !javaHere(this->previous)->containsKey(other)));
}


    auto GDPhysicsContacts::javaFields() -> void{
(JavaTemps(), this->previous= javaFresh(JavaNew<IdentityHashMap<Body*, bool>>().get()));
    
(JavaTemps(), this->current= javaFresh(JavaNew<IdentityHashMap<Body*, bool>>().get()));
    
}




        #endif //ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSCONTACTS_CPP
