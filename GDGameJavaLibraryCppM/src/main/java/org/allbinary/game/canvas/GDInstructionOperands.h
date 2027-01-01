
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/NumberFormatException.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
class FileSystem;
#include <java/lang/reflect/Array.h>
#include <java/text/NumberFormat.h>
#include <java/util/ArrayList.h>
#include <java/util/HashMap.h>
class GDGameLayer;
class GDRichText;
class SoftJoystickInterface;
class GDObject;
class GDUtil;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobals.h") && __has_include("GDGlobals.h")
#include "GDGlobals.h"
#else
class GDGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionState.h") && __has_include("GDInstructionState.h")
#include "GDInstructionState.h"
#else
class GDInstructionState;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionVariables.h") && __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#else
class GDInstructionVariables;
#endif
//class PositionFilter;
#if !__has_include("org/allbinary/game/canvas/StringBuilder.h") && __has_include("StringBuilder.h")
#include "StringBuilder.h"
#else
class StringBuilder;
#endif
#if !__has_include("org/allbinary/game/canvas/GDDialogueBox.h") && __has_include("GDDialogueBox.h")
#include "GDDialogueBox.h"
#else
class GDDialogueBox;
#endif
#if !__has_include("org/allbinary/game/canvas/GDCharacterSelector.h") && __has_include("GDCharacterSelector.h")
#include "GDCharacterSelector.h"
#else
class GDCharacterSelector;
#endif
#if !__has_include("org/allbinary/game/canvas/GDShopDialog.h") && __has_include("GDShopDialog.h")
#include "GDShopDialog.h"
#else
class GDShopDialog;
#endif
#if !__has_include("org/allbinary/game/canvas/GDDirectories.h") && __has_include("GDDirectories.h")
#include "GDDirectories.h"
#else
class GDDirectories;
#endif
#if !__has_include("org/allbinary/game/canvas/GDFieldPath.h") && __has_include("GDFieldPath.h")
#include "GDFieldPath.h"
#else
class GDFieldPath;
#endif
#if !__has_include("org/allbinary/game/canvas/UnsupportedOperationException.h") && __has_include("UnsupportedOperationException.h")
#include "UnsupportedOperationException.h"
#else
class UnsupportedOperationException;
#endif
#if !__has_include("org/allbinary/game/canvas/GDRecolorizer.h") && __has_include("GDRecolorizer.h")
#include "GDRecolorizer.h"
#else
class GDRecolorizer;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif
#if !__has_include("org/allbinary/game/canvas/GDLinkedGrid.h") && __has_include("GDLinkedGrid.h")
#include "GDLinkedGrid.h"
#else
class GDLinkedGrid;
#endif
#if !__has_include("org/allbinary/game/canvas/GDWeaponHud.h") && __has_include("GDWeaponHud.h")
#include "GDWeaponHud.h"
#else
class GDWeaponHud;
#endif
#if !__has_include("org/allbinary/game/canvas/GDUpgradePicker.h") && __has_include("GDUpgradePicker.h")
#include "GDUpgradePicker.h"
#else
class GDUpgradePicker;
#endif

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Resolve operands against the selected instance and the generated scene and game globals. 
class GDInstructionOperands
            : public virtual Object
             {
private: class PositionFilter;

    private: static inline const /*final*/int32_t RANKS_PER_SUIT = 13;

    private: static inline const /*final*/int32_t SUITS = 4;

    public: static std::string cardColor(double id);

    public: static double cardNumber(double id, std::string member);

    public: static inline const /*final*/std::string GRID_NEIGHBORS = "__Minesweeper.Neighbors";

    private: static /*final*/JavaFin<JavaArray<int32_t>> NO_FILTERS;

//inner= member=true isStatic=static
private: class PositionFilter
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit PositionFilter(JavaBlank javaBlank);
        
    public: /*final*/std::string target = {};

    public: /*final*/bool horizontal = {};

    public: /*final*/std::string op = {};

    public: /*final*/std::string threshold = {};

    public: /*final*/bool inverted = {};

public: PositionFilter(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted);
public: void javaConstruct(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted);

};

            
    public: static std::string unquote(std::string value);

    public: static bool compare(double left, std::string op, double right);

    private: static double halfExtent(GDObject* anyType, bool horizontal);

    public: static double edgeCoordinate(GDGameLayer* layer, std::string side);

    public: static double movingCenter(GDGameLayer* layer, bool horizontal);

    public: static double distanceToClosestEdge(GDGameLayer* center, GDGameLayer* moving);

    public: static double property(GDObject* anyType, std::string name);

    public: static int32_t operator_(std::string expression, std::string operators);

    private: static std::string term(std::string value);

    private: static std::string path(std::string value);

    public: static std::string stringValue(Object* value);
    public: static std::string stringValue(const std::string& value) { return JavaTemps().keep(stringValue(JavaTemps().keep(JavaString::box(value)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> static std::string stringValue(BoxValue value) { return JavaTemps().keep(stringValue(JavaTemps().keep(JavaBoxes::toObject(value)))); }
    public: template<typename BoxElement> static std::string stringValue(JavaArray<BoxElement> value) { return JavaTemps().keep(stringValue(JavaTemps().keep(JavaBoxes::toObject(value)))); }

    public: static int32_t channel(double hue, double saturation, double lightness, int32_t offset);

    private: static double parseChoice(std::string raw);

    public: using JavaTwoStep = void;
    public: explicit GDInstructionOperands(JavaBlank javaBlank);
        
                //@Throws(Exception.constructor)
            
    public: virtual double cardId(GDGameLayer* layer, std::string behavior);

                //@Throws(Exception.constructor)
            
    public: virtual void setCardId(GDGameLayer* layer, std::string behavior, double id);

                //@Throws(Exception.constructor)
            
    public: virtual bool checkCard(GDGameLayer* layer, std::string type, std::string behavior, std::string expression);

    public: /*final*/JavaFin<GDSceneGlobals*> scene = {};

    public: /*final*/JavaFin<GDGlobals*> game = {};

    public: /*final*/JavaFin<GDInstructionState*> state = {};

    public: /*final*/JavaFin<GDInstructionVariables*> variables = {};

    public: /*final*/JavaFin<GDUtil*> util = {};

    public: /*final*/JavaFin<HashMap<std::string, Object*>*> arguments = {};

    public: /*final*/JavaFin<ArrayList<GDGameLayer*>*> selection = {};

    private: /*final*/JavaFin<ArrayList<GDGameLayer*>*> other = {};

    public: JavaArray<GDGameLayer*> context = {};

    public: int32_t selected = {};

    public: int32_t nearestNode = {};

    public: JavaArray<int32_t> instanceFilters = {};

    public: bool pointerSource = {};

    public: std::string pointerSelection = {};

    public: virtual GDGameLayer* sourceLayer(ArrayList<GDGameLayer*>* candidates);

    private: /*final*/JavaFin<ArrayList<GDGameLayer*>*> countLayers = {};

    private: /*final*/JavaFin<ArrayList<PositionFilter*>*> positionFilters = {};

    public: virtual void addPositionFilter(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted);

                //@Throws(Exception.constructor)
            
    public: virtual int32_t pickedCount(std::string target, ArrayList<GDGameLayer*>* candidates);

                //@Throws(Exception.constructor)
            
    public: virtual int32_t countInstances(std::string target, bool picked);

public: GDInstructionOperands(GDSceneGlobals* scene, GDGlobals* game);
public: void javaConstruct(GDSceneGlobals* scene, GDGlobals* game);

                //@Throws(Exception.constructor)
            
    public: virtual void collect(std::string name, ArrayList<GDGameLayer*>* list);

                //@Throws(Exception.constructor)
            
    public: virtual bool copyGridFields(GDGameLayer* source, GDGameLayer* target, JavaArray<JavaArray<std::string>> fields);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: virtual void collectScene(std::string name, ArrayList<GDGameLayer*>* list);

                //@Throws(Exception.constructor)
            
    public: virtual Object* owner(std::string path);

    public: int32_t pointOffsetX = {};

    public: int32_t pointOffsetY = {};

    public: virtual double expressionProperty(GDObject* anyType, std::string name);

                //@Throws(Exception.constructor)
            
    private: void rectangleObjects(std::string name);

                //@Throws(Exception.constructor)
            
    private: Object* scope(std::string expression);

                //@Throws(Exception.constructor)
            
    private: std::string variableText(Object* owner, std::string path);
    private: std::string variableText(const std::string& owner, std::string path) { return JavaTemps().keep(variableText(JavaTemps().keep(JavaString::box(owner)), path)); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> std::string variableText(BoxValue owner, std::string path) { return JavaTemps().keep(variableText(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }
    private: template<typename BoxElement> std::string variableText(JavaArray<BoxElement> owner, std::string path) { return JavaTemps().keep(variableText(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }

                //@Throws(Exception.constructor)
            
    private: std::string rgbMean(std::string arguments);

                //@Throws(Exception.constructor)
            
    private: std::string hslToRgb(std::string arguments);

                //@Throws(Exception.constructor)
            
    private: std::string cameraLayer(std::string arguments);

                //@Throws(Exception.constructor)
            
    public: virtual std::string structurePath(std::string raw);

                //@Throws(Exception.constructor)
            
    private: std::string objectText(std::string name, std::string field);

                //@Throws(Exception.constructor)
            
    private: std::string choose(std::string argument);

    private: std::string digits(int64_t value, int32_t size);

                //@Throws(Exception.constructor)
            
    public: virtual std::string text(std::string value);

                //@Throws(Exception.constructor)
            
    public: virtual double numericVariable(Object* scope, std::string path);
    public: double numericVariable(const std::string& scope, std::string path) { return JavaTemps().keep(numericVariable(JavaTemps().keep(JavaString::box(scope)), path)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> double numericVariable(BoxValue scope, std::string path) { return JavaTemps().keep(numericVariable(JavaTemps().keep(JavaBoxes::toObject(scope)), path)); }
    public: template<typename BoxElement> double numericVariable(JavaArray<BoxElement> scope, std::string path) { return JavaTemps().keep(numericVariable(JavaTemps().keep(JavaBoxes::toObject(scope)), path)); }

                //@Throws(Exception.constructor)
            
    public: virtual double behaviorValue(GDGameLayer* layer, std::string function, std::string argument);

                //@Throws(Exception.constructor)
            
    private: double groupCenter(std::string group, bool horizontal);

                //@Throws(Exception.constructor)
            
    private: double betweenPositions(std::string coordinates, bool distance);

                //@Throws(Exception.constructor)
            
    public: virtual double number(std::string value);

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H_COMPLETE
        #if __has_include(<org/allbinary/logic/io/file/FileSystem.h>)
#include <org/allbinary/logic/io/file/FileSystem.h>
#endif
#if __has_include(<java/lang/reflect/Array.h>)
#include <java/lang/reflect/Array.h>
#endif
#if __has_include(<java/text/NumberFormat.h>)
#include <java/text/NumberFormat.h>
#endif
#if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDRichText.h>)
#include <org/allbinary/game/layer/GDRichText.h>
#endif
#if __has_include(<org/allbinary/game/layer/SoftJoystickInterface.h>)
#include <org/allbinary/game/layer/SoftJoystickInterface.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDUtil.h>)
#include <org/allbinary/game/layout/GDUtil.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/StringBuilder.h")
#include "org/allbinary/game/canvas/StringBuilder.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueBox.h")
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCharacterSelector.h")
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShopDialog.h")
#include "org/allbinary/game/canvas/GDShopDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/UnsupportedOperationException.h")
#include "org/allbinary/game/canvas/UnsupportedOperationException.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRecolorizer.h")
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDWeaponHud.h")
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDUpgradePicker.h")
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#endif

        #endif
    
