
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
#include <java/util/ArrayList.h>
#include <java/util/IdentityHashMap.h>
class GDGameLayer;
class BasicArrayList;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        //class Node;
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif
//class Motion;
#if !__has_include("org/allbinary/game/canvas/GDInstanceSelection.h") && __has_include("GDInstanceSelection.h")
#include "GDInstanceSelection.h"
#else
class GDInstanceSelection;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // LinkTools searches expand from the targets through the caller's eligible objects. 
class GDLinkedGrid
            : public virtual Object
             {
private: class Node;
public: class Motion;

    public: static inline const /*final*/std::string DISTANCE = "__linkTools.weightSum";

//inner= member=true isStatic=static
private: class Node
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Node(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> layer = {};

    public: /*final*/double cost = {};

    public: /*final*/int32_t depth = {};

public: Node(GDGameLayer* layer, double cost, int32_t depth);
public: void javaConstruct(GDGameLayer* layer, double cost, int32_t depth);

};

            
    private: static void enqueue(ArrayList<Node*>* open, Node* node);

//inner= member=true isStatic=static
public: class Motion
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Motion();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Motion(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<ArrayList<JavaArray<int32_t>>*> path = {};

    public: int32_t next = {};

    public: double x = {};

    public: double y = {};

    public: double speed = {};

    public: bool atNode = {};

    public: bool moving();

    public: bool arrived();

                //@Throws(Exception.constructor)
            
    public: bool route(GDInstruction* data, GDGameLayer* actor, ArrayList<GDGameLayer*>* terrain, ArrayList<GDGameLayer*>* destinations, std::string costClass);

                //@Throws(Exception.constructor)
            
    public: void step(GDGameLayer* actor, int64_t millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset);

    public: void javaFields();

};

            
                //@Throws(Exception.constructor)
            
    public: static bool pathAction(GDInstruction* data, std::string operation);

                //@Throws(Exception.constructor)
            
    public: static bool reach(GDInstruction* data, int32_t node, bool weighted);

                //@Throws(Exception.constructor)
            
    public: static bool snap(GDInstruction* data);

                //@Throws(Exception.constructor)
            
    public: static bool linkIsometric(GDInstruction* data);

    private: static bool inCell(double x, double y, double width, double height);

    public: using JavaTwoStep = void;
    public: explicit GDLinkedGrid(JavaBlank javaBlank);
        
private: GDLinkedGrid();
public: void javaConstruct();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDLINKEDGRID_H_COMPLETE
        #if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/IdentityHashMap.h>)
#include <java/util/IdentityHashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif

        #endif
    
