# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/reflect/Array :as Array)
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/Map :as Map)
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDRichText" "jm_rgb" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ../../../../org/allbinary/game/layout/GDNode :as GDNode)
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/StringBuilder :as StringBuilder)
(import ../../../../java/lang/Math :as Math)
(defn- GDSceneGlobals/jm_current [& args] (JR/call jfile "./GDSceneGlobals" "jm_current" args))
(defn- GDInstruction/jnew_6 [& args] (JR/call jfile "./GDInstruction" "jnew_6" args))
(import ./GDInstructionOperands :as GDInstructionOperands)
(defn- GDShadowClones/jnew_1 [& args] (JR/call jfile "./GDShadowClones" "jnew_1" args))

# Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
# Java class GDExtensionExpression
(var jproto nil)
(var jnew_4 nil)
(var jm_processExtensionParams nil)
(var jm_applyTo nil)
(var jm_processBehavior nil)
(var jm_contains nil)
(var jm_hasSelection nil)
(var jm_initializeBehavior nil)
(var jm_stepBehavior nil)
(var jm_operatorGetter nil)
(var jm_numericParameter nil)
(var jm_evaluate nil)
(var jm_getReturnValue nil)
(JR/aliasClass (curenv) "GDExtensionExpression/")
(var Frame/jproto nil)
(var Frame/jnew_3 nil)
(var Frame/jm_canContinue nil)
(var Frame/jm_repetitions nil)
(var Frame/jm_indexedPath nil)
(var Frame/jm_bind nil)
(var Frame/jm_layers nil)
(var Frame/jm_snapshot nil)
(var Frame/jm_select nil)
(var Frame/jm_collect nil)
(var Frame/jm_countInstances nil)
(var Frame/jm_childKeys nil)
(var Frame/jm_bindChild nil)
(var Frame/jm_animateClones nil)
(var Frame/jm_snapPointyGrid nil)
(var Frame/jm_setNoiseFrequency nil)
(var Frame/jm_readNoiseFrequency nil)
(var Frame/jm_assign_3 nil)
(var Frame/jm_assign_4 nil)
(var Frame/jm_firstStep nil)
(var Frame/jm_timerSeconds nil)
(var Frame/jm_dispatch nil)
(var Frame/jm_condition nil)
(var Frame/jm_truth nil)
(var Frame/jm_overlap nil)
(var Frame/jm_collides nil)
(var Frame/jm_separate nil)
(var Frame/jm_target nil)
(var Frame/jm_propertyPath nil)
(var Frame/jm_defaultValue nil)
(var Frame/jm_fieldPath nil)
(var Frame/jm_hasBehaviorField nil)
(var Frame/jm_behaviorField nil)
(var Frame/jm_text nil)
(var Frame/jm_property nil)
(var Frame/jm_number nil)
(var Frame/jm_paintColor nil)
(var Frame/jm_draw nil)
(var Frame/jm_color nil)
(var Frame/jm_action nil)
(var Frame/jm_setResult nil)

# Java member class Frame
(def- jenv_Frame (make-env (curenv)))
(each jform '[
# Java class Frame
(var jproto nil)
(var jnew_3 nil)
(var jm_canContinue nil)
(var jm_repetitions nil)
(var jm_indexedPath nil)
(var jm_bind nil)
(var jm_layers nil)
(var jm_snapshot nil)
(var jm_select nil)
(var jm_collect nil)
(var jm_countInstances nil)
(var jm_childKeys nil)
(var jm_bindChild nil)
(var jm_animateClones nil)
(var jm_snapPointyGrid nil)
(var jm_setNoiseFrequency nil)
(var jm_readNoiseFrequency nil)
(var jm_assign_3 nil)
(var jm_assign_4 nil)
(var jm_firstStep nil)
(var jm_timerSeconds nil)
(var jm_dispatch nil)
(var jm_condition nil)
(var jm_truth nil)
(var jm_overlap nil)
(var jm_collides nil)
(var jm_separate nil)
(var jm_target nil)
(var jm_propertyPath nil)
(var jm_defaultValue nil)
(var jm_fieldPath nil)
(var jm_hasBehaviorField nil)
(var jm_behaviorField nil)
(var jm_text nil)
(var jm_property nil)
(var jm_number nil)
(var jm_paintColor nil)
(var jm_draw nil)
(var jm_color nil)
(var jm_action nil)
(var jm_setResult nil)

        
(set jm_canContinue (fn jm_canContinue [this]
            (if (> (set (this :f_iterationCount) (JR/i32 (+ (this :f_iterationCount) 1))) 1000000)
                (do
                (error (JR/newException "IllegalStateException" "Extension loop did not finish"))))
            true))
        
(set jm_repetitions (fn jm_repetitions [this _expression]
            (max 0 (JR/d2i (JR/invoke this :jm_number _expression)))))
        
(set jm_indexedPath (fn jm_indexedPath [this _path]
    (label jreturn
            (var _start (JR/indexOf _path (get "[" 0)))
            (if (< _start 0)
                (do
                (return jreturn _path)))
            (var _result (StringBuilder/jnew_1 (JR/substring _path 0 _start)))
            (do
                (while (>= _start 0)
                    (do
                (var _end (JR/indexOf _path (get "]" 0) (JR/i32 (+ _start 1))))
                (if (< _end 0)
                    (do
                    (error (JR/newException "IllegalArgumentException" _path))))
                (var _key (JR/substring _path (JR/i32 (+ _start 1)) _end))
                (if (JR/contains _key "GetArgumentAsString(")
                    (do
                    (JR/invoke (JR/invoke _result :jm_append (JR/charString (get "." 0))) :jm_append (JR/invoke this :jm_text _key)))
                    (if (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get _key) "String")
                    (do
                    (JR/invoke (JR/invoke _result :jm_append (JR/charString (get "." 0))) :jm_append (JR/invoke (this :f_arguments) :jm_get _key)))
                    (do
                    (JR/invoke (JR/invoke _result :jm_append (JR/charString (get "." 0))) :jm_append (JR/d2i (JR/invoke this :jm_number _key))))))
                (set _start (JR/indexOf _path (get "[" 0) (JR/i32 (+ _end 1))))
                (JR/invoke _result :jm_append _path (JR/i32 (+ _end 1)) (if (< _start 0) (length _path) _start)))))
            (return jreturn (JR/invoke _result :jm_toString)))))
        
(set jnew_3 (fn jnew_3 [_scene _game _registry]
    (var this (JR/constructorTable @{:jclass "Frame" :jname "org.allbinary.game.canvas.Frame" :f_groups nil :f_factories nil :f_iterationCount 0 :f_result 0.0 :f_returned nil :f_hasReturn false :f_receiverDeleted false :f_registry nil :f_extension nil :f_behaviorType nil :f_opacity 0 :f_outlineOpacity 0 :f_outlineWidth 0 :f_fillColor nil :f_outlineColor nil} jproto))
            (JR/initReceiver this GDInstructionOperands/jproto GDInstructionOperands/jnew_2 _scene _game)
        (put this :f_groups (HashMap/jnew_0))
        (put this :f_factories (HashMap/jnew_0))
        
        
        (put this :f_returned 0)
        
        
        
        (put this :f_extension "")
        (put this :f_behaviorType "")
        (put this :f_opacity 255)
        (put this :f_outlineOpacity 255)
        
        (put this :f_fillColor "255;255;255")
        (put this :f_outlineColor "0;0;0")
            (set (this :f_registry) _registry)
    this))
        
(set jm_bind (fn jm_bind [this _name _value]
    (label jreturn
            (var _layers (ArrayList/jnew_0))
            (if (JR/instanceOf _value "GDExtensionObjectList")
                (do
                (var _factory _value)
                (JR/invoke (this :f_factories) :jm_put _name _factory)
                (JR/invoke this :jm_bind _name (_factory :f_instances))
                (return jreturn)))
            (if (JR/instanceOf _value "BasicArrayList")
                (do
                (var _group _value)
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (JR/invoke _group :jm_size))
                        (do
                    (JR/invoke _layers :jm_add (JR/invoke _group :jm_get _i)))
                        (do (set _i (JR/i32 (+ _i 1)))))))
                (if (JR/instanceOf _value "")
                (do
                (do (def jeach (JR/iterableValues _value)) (var jindex 0)
                    (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                        (do
                    (if (not (nil? _layer))
                        (do
                        (JR/invoke _layers :jm_add _layer)))))))
                (if (JR/instanceOf _value "GDGameLayer")
                (do
                (JR/invoke _layers :jm_add _value))
                (do
                (JR/invoke (this :f_arguments) :jm_put _name _value)
                (return jreturn)))))
            (JR/invoke (this :f_groups) :jm_put _name _layers)
            (if (not (JR/invoke _layers :jm_isEmpty))
                (do
                (JR/invoke this :jm_select _name (JR/invoke _layers :jm_get 0)))))))
        
(set jm_layers (fn jm_layers [this _name]
            (if (not (JR/invoke (this :f_groups) :jm_containsKey _name))
                (do
                (error (JR/newException "IllegalArgumentException" (string "No object argument " (JR/str _name))))))
            (JR/invoke (this :f_groups) :jm_get _name)))
        
(set jm_snapshot (fn jm_snapshot [this _name]
            (ArrayList/jnew_1 (JR/invoke this :jm_layers _name))))
        
(set jm_select (fn jm_select [this _name _layer]
            (JR/invoke (this :f_arguments) :jm_put _name _layer)))
        
(set jm_collect (fn jm_collect [this _name _list]
            (if (JR/invoke (this :f_groups) :jm_containsKey _name)
                (do
                (JR/invoke _list :jm_clear)
                (if (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get _name) "GDGameLayer")
                    (do
                    (JR/invoke _list :jm_add (JR/invoke (this :f_arguments) :jm_get _name)))))
                (do
                (JR/invokeFrom GDInstructionOperands/jproto this :jm_collect _name _list)))))
        
(set jm_countInstances (fn jm_countInstances [this _name _picked]
            (if (JR/invoke (this :f_groups) :jm_containsKey _name)
                (do
                (break (JR/invoke (JR/invoke (this :f_groups) :jm_get _name) :jm_size))))
            (break (JR/invokeFrom GDInstructionOperands/jproto this :jm_countInstances _name _picked))))
        
(set jm_childKeys (fn jm_childKeys [this _source]
            (var _keys (ArrayList/jnew_0))
            (var _container (JR/invoke (this :f_variables) :jm_get (this :f_scene) _source))
            (if (JR/instanceOf _container "Map")
                (do
                (do (def jeach (JR/iterableValues (JR/invoke _container :jm_keySet))) (var jindex 0)
                    (while (< jindex (length jeach)) (var _key (jeach jindex)) (++ jindex)
                        (do
                    (JR/invoke _keys :jm_add (JR/str _key))))))
                (if (JR/invoke (JR/classOf _container) :jm_isArray)
                (do
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (Array/jm_getLength _container))
                        (do
                    (JR/invoke _keys :jm_add (JR/str _i)))
                        (do (set _i (JR/i32 (+ _i 1)))))))))
            _keys))
        
(set jm_bindChild (fn jm_bindChild [this _source _key _keyName _valueName]
            (var _container (JR/invoke (this :f_variables) :jm_get (this :f_scene) _source))
            (var _child (if (JR/instanceOf _container "Map") (JR/invoke _container :jm_get _key) (Array/jm_get _container (Integer/jm_parseInt _key))))
            (if (not (= _keyName ""))
                (do
                (JR/invoke (this :f_arguments) :jm_put _keyName _key)))
            (if (not (= _valueName ""))
                (do
                (JR/invoke (this :f_arguments) :jm_put _valueName _child)))))
        
(set jm_animateClones (fn jm_animateClones [this]
            (var _source (JR/invoke this :jm_target "Object"))
            (if (JR/invoke _source :jm_isDestroyed)
                (do
                (break)))
            (var _shadows (JR/invoke ((this :f_state) :f_shadows) :jm_get _source))
            (if (nil? _shadows)
                (do
                (set _shadows (GDShadowClones/jnew_1 _source))
                (JR/invoke ((this :f_state) :f_shadows) :jm_put _source _shadows)))
            (JR/invoke _shadows :jm_animate (this :f_state) (JR/invoke (this :f_factories) :jm_get "Clone") (JR/d2i (JR/invoke this :jm_number "ClonesCount")) (JR/d2i (JR/invoke this :jm_number "FramesGap")) (JR/invoke this :jm_number "OpacityStart") (JR/invoke this :jm_number "OpacityEnd") (JR/invoke this :jm_number "ScaleEnd") (= true (JR/invoke this :jm_behaviorField "MatchScaleX")) (= true (JR/invoke this :jm_behaviorField "MatchScaleY")) (= true (JR/invoke this :jm_behaviorField "MatchAngle")) (= true (JR/invoke this :jm_behaviorField "MatchAnimation")) (= true (JR/invoke this :jm_behaviorField "MatchAnimationFrame")) (= true (JR/invoke this :jm_behaviorField "MatchHorizontalFlip")) (= true (JR/invoke this :jm_behaviorField "MatchVerticalFlip")))))
        
(set jm_snapPointyGrid (fn jm_snapPointyGrid [this]
    (label jreturn
            (var _width (JR/invoke this :jm_number "CellWidth"))
            (var _height (JR/invoke this :jm_number "CellHeight"))
            (if (or (<= _width 0) (<= _height 0))
                (do
                (return jreturn)))
            (var _offsetX (JR/invoke this :jm_number "OffsetX"))
            (var _offsetY (JR/invoke this :jm_number "OffsetY"))
            (do (def jeach (JR/iterableValues (JR/invoke this :jm_layers "Object"))) (var jindex 0)
                (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                    (do
                (var _z (/ (* (- (JR/invoke (_layer :f_gdObject) :jm_Y) _offsetY) 4) (* 3 _height)))
                (var _x (- (/ (- (JR/invoke (_layer :f_gdObject) :jm_X) _offsetX) _width) (* 0.5 _z)))
                (var _y (- (- _x) _z))
                (var _column (math/floor (+ _x 0.5)))
                (var _row (math/floor (+ _z 0.5)))
                (var _diagonal (math/floor (+ _y 0.5)))
                (var _dx (math/abs (- _column _x)))
                (var _dy (math/abs (- _diagonal _y)))
                (var _dz (math/abs (- _row _z)))
                (if (and (> _dx _dy) (> _dx _dz))
                    (do
                    (set _column (- (- _diagonal) _row)))
                    (if (<= _dy _dz)
                    (do
                    (set _row (- (- _column) _diagonal)))))
                (var _px (JR/l2i (JR/javaRound (+ (* (+ _column (* _row 0.5)) _width) _offsetX) false)))
                (var _py (JR/l2i (JR/javaRound (+ (* (* _row 0.75) _height) _offsetY) false)))
                (JR/invoke _layer :jm_setPosition _px _py (JR/invoke _layer :jm_getZP))
                (JR/invoke _layer :jm_updateGDObject 0)))))))
        
(set jm_setNoiseFrequency (fn jm_setNoiseFrequency [this]
            (var _name (string (string (JR/str (this :f_extension)) "/") (JR/str (JR/invoke (this :f_arguments) :jm_get "Name"))))
            (JR/invoke ((this :f_state) :f_noiseFrequencies) :jm_put _name (Double/jm_parseDouble (JR/str (JR/invoke (this :f_arguments) :jm_get "Frequency"))))))
        
(set jm_readNoiseFrequency (fn jm_readNoiseFrequency [this]
            (var _name (string (string (JR/str (this :f_extension)) "/") (JR/str (JR/invoke (this :f_arguments) :jm_get "Name"))))
            (set (this :f_result) (JR/invoke ((this :f_state) :f_noiseFrequencies) :jm_getOrDefault _name 0.0))))
        
(set jm_assign_3 (fn jm_assign_3 [this _path _op _source]
            (JR/invoke this :jm_assign (this :f_scene) (JR/invoke this :jm_indexedPath _path) _op _source)))
        
(set jm_assign_4 (fn jm_assign_4 [this _owner _path _op _source]
    (label jreturn
            (var _right (JR/invoke this :jm_number _source))
            (if (= "=" _op)
                (do
                (JR/invoke (this :f_variables) :jm_set _owner _path _right)
                (return jreturn)))
            (var _left (if (JR/invoke (this :f_variables) :jm_has _owner _path) (JR/invoke (JR/invoke (this :f_variables) :jm_get _owner _path) :jm_doubleValue) 0))
            (do (def jswitch _op)
                (cond
                    (or (= jswitch "+")) (do
                    (JR/invoke (this :f_variables) :jm_set _owner _path (+ _left _right))
                    nil)
                    (or (= jswitch "-")) (do
                    (JR/invoke (this :f_variables) :jm_set _owner _path (- _left _right))
                    nil)
                    (or (= jswitch "*")) (do
                    (JR/invoke (this :f_variables) :jm_set _owner _path (* _left _right))
                    nil)
                    (or (= jswitch "/")) (do
                    (JR/invoke (this :f_variables) :jm_set _owner _path (/ _left _right))
                    nil)
                    (do
                    (error (JR/newException "IllegalArgumentException" (string "Assignment " (JR/str _op))))))))))
        
(set jm_firstStep (fn jm_firstStep [this _event]
            (var _layer (JR/invoke this :jm_target "Object"))
            (var _key (JR/invoke this :jm_propertyPath (JR/str (JR/invoke (this :f_arguments) :jm_get "Behavior")) (string "firstStep" (JR/str _event))))
            (if (JR/invoke (this :f_variables) :jm_has (_layer :f_gdObject) _key)
                (do
                (break false)))
            (JR/invoke (this :f_variables) :jm_set (_layer :f_gdObject) _key true)
            (break true)))
        
(set jm_timerSeconds (fn jm_timerSeconds [this _params]
            (JR/invoke (this :f_state) :jm_objectSeconds (JR/invoke this :jm_target (_params 0)) (JR/invoke this :jm_text (_params 1)))))
        
(set jm_dispatch (fn jm_dispatch [this _type _parameters]
            (var _function (JR/invoke (this :f_game) :jm_extensionNode (string (JR/str (JR/replace _type "::" "__")) "GDNode") (this :f_registry)))
            (var _callerSlot (and (and (and (JR/instanceOf _function "GDExtensionExpression") (= (JR/indexOf _type "::") (JR/lastIndexOf _type "::"))) (> (length _parameters) (length (_function :f_names)))) (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get (_parameters 0)) "GDGameLayer")))
            (var _start (if (and (> (length _parameters) 0) (or (JR/invoke (_parameters 0) :jm_isEmpty) _callerSlot)) 1 0))
            (var _args (array/new-filled (JR/i32 (+ (length _parameters) 1)) nil))
            (do
                (var _i _start)
                (while (< (let [jv _i] jv) (length _parameters))
                    (do
                (var _token (_parameters _i))
                (var _dot (JR/indexOf _token (get "." 0)))
                (if (JR/invoke (this :f_factories) :jm_containsKey _token)
                    (do
                    (set (_args (JR/i32 (+ (JR/i32 (- _i _start)) 1))) (JR/invoke (this :f_factories) :jm_get _token)))
                    (if (and (> _dot 0) (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get (JR/substring _token 0 _dot)) "Map"))
                    (do
                    (set (_args (JR/i32 (+ (JR/i32 (- _i _start)) 1))) (JR/invoke (this :f_variables) :jm_get (JR/invoke (this :f_arguments) :jm_get (JR/substring _token 0 _dot)) (JR/substring _token (JR/i32 (+ _dot 1))))))
                    (if (JR/invoke (this :f_arguments) :jm_containsKey _token)
                    (do
                    (set (_args (JR/i32 (+ (JR/i32 (- _i _start)) 1))) (JR/invoke (this :f_arguments) :jm_get _token)))
                    (if (and (and (JR/instanceOf _function "GDExtensionExpression") (JR/invoke _function :jm_numericParameter (JR/i32 (+ (JR/i32 (- _i _start)) 1)))) (not (= _token "")))
                    (do
                    (set (_args (JR/i32 (+ (JR/i32 (- _i _start)) 1))) (JR/invoke this :jm_number _token)))
                    (if (JR/contains _token "::")
                    (do
                    (set (_args (JR/i32 (+ (JR/i32 (- _i _start)) 1))) (JR/invoke this :jm_property (JR/replace _token "::this.gdUtil." "::"))))
                    (do
                    (set (_args (JR/i32 (+ (JR/i32 (- _i _start)) 1))) (JR/invoke this :jm_text _token)))))))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (if (JR/instanceOf _function "GDExtensionExpression")
                (do
                (var _action _function)
                (var _getterName (JR/invoke _action :jm_operatorGetter))
                (if (and (and (not (= _getterName "")) (> (length _args) 2)) (>= (length _parameters) (JR/i32 (+ _start 2))))
                    (do
                    (var _operator (_parameters _start))
                    (var _operand (JR/invoke this :jm_number (_parameters (JR/i32 (+ _start 1)))))
                    (var _target (JR/i32 (- (length (_action :f_names)) 1)))
                    (JR/arraycopy _args 3 _args 1 (JR/i32 (- _target 1)))
                    (var _value _operand)
                    (if (not (= "=" _operator))
                        (do
                        (var _getter (JR/invoke (this :f_game) :jm_extensionNode _getterName (this :f_registry)))
                        (JR/invoke _getter :jm_processExtensionParams _args (JR/tagArray "I" (array/new-filled (length _args) 0)) (JR/tagArray "J" (array/new-filled (length _args) 0)) (JR/tagArray "F" (array/new-filled (length _args) 0.0)))
                        (var _previous (JR/invoke (JR/invoke _getter :jm_getReturnValue) :jm_doubleValue))
                        (do (def jswitch _operator)
                            (cond
                                (or (= jswitch "+")) (do
                                (set _value (+ _previous _operand))
                                nil)
                                (or (= jswitch "-")) (do
                                (set _value (- _previous _operand))
                                nil)
                                (or (= jswitch "*")) (do
                                (set _value (* _previous _operand))
                                nil)
                                (or (= jswitch "/")) (do
                                (set _value (/ _previous _operand))
                                nil)
                                (do
                                (error (JR/newException "IllegalArgumentException" (string "Unsupported operator " (JR/str _operator)))))))))
                    (set (_args _target) _value)))))
            (JR/invoke _function :jm_processExtensionParams _args (JR/tagArray "I" (array/new-filled (length _args) 0)) (JR/tagArray "J" (array/new-filled (length _args) 0)) (JR/tagArray "F" (array/new-filled (length _args) 0.0)))
            (JR/invoke _function :jm_getReturnValue)))
        
(set jm_condition (fn jm_condition [this _type _inverted _parameters]
    (label jreturn
            (if (this :f_receiverDeleted)
                (do
                (return jreturn false)))
            (if (JR/startsWith _type "PlayingCard::PlayingCard::Check")
                (do
                (return jreturn (not= _inverted (JR/invoke this :jm_checkCard (JR/invoke this :jm_target (_parameters 0)) _type (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault (_parameters 1) (_parameters 1))) (_parameters 2))))))
            (if (= "GlobalVolume" _type)
                (do
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke (this :f_game) :jm_masterVolume) (_parameters 1) (JR/invoke this :jm_number (_parameters 2)))))))
            (if (or (= "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" _type) (= "SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" _type))
                (do
                (return jreturn (not= _inverted (JR/invoke (this :f_state) :jm_justSwitched (JR/invoke this :jm_target (_parameters 0)) (JR/endsWith _type "BeenChecked"))))))
            (if (= "SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" _type)
                (do
                (var _button (JR/invoke this :jm_target (_parameters 0)))
                (return jreturn (not= _inverted (and (JR/invoke _button :jm_isVisible) (JR/invoke (this :f_state) :jm_hovered _button (JR/invoke (this :f_util) :jm_MouseX) (JR/invoke (this :f_util) :jm_MouseY)))))))
            (if (= "ObjectTimer" _type)
                (do
                (return jreturn (not= _inverted (> (JR/invoke this :jm_timerSeconds _parameters) (JR/invoke this :jm_number (_parameters 2)))))))
            (if (= "CompareObjectTimer" _type)
                (do
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke this :jm_timerSeconds _parameters) (_parameters 2) (JR/invoke this :jm_number (_parameters 3)))))))
            (do (def jswitch _type) (var _layer nil) (var _path nil) (var _current nil) (var _numericText nil) (var _number nil) (var _source nil) (var _argument nil) (var _dx nil) (var _dy nil) (var _flag nil) (var _position nil)
                (cond
                    (or (= jswitch "VarGlobal")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke this :jm_numericVariable (this :f_game) (JR/invoke this :jm_indexedPath (_parameters 0))) (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "NumberVariable") (= jswitch "BuiltinCommonInstructions::CompareNumbers")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke this :jm_number (_parameters 0)) (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "BehaviorActivated")) (do
                    (return jreturn (not= _inverted (JR/invoke (this :f_state) :jm_enabled (JR/invoke this :jm_target (_parameters 0)) (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault (_parameters 1) (_parameters 1)))))))
                    (or (= jswitch "Speed") (= jswitch "Vitesse")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke ((this :f_state) :f_eventForces) :jm_speed (JR/invoke this :jm_target (_parameters 0))) (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "MouseButtonPressed")) (do
                    (return jreturn (not= _inverted (JR/invoke (this :f_state) :jm_pointerDown))))
                    (or (= jswitch "IsCursorOnObject")) (do
                    (return jreturn (not= _inverted (JR/invoke (this :f_state) :jm_hovered (JR/invoke this :jm_target (_parameters 0)) (JR/invoke (this :f_util) :jm_MouseX) (JR/invoke (this :f_util) :jm_MouseY)))))
                    (or (= jswitch "CompareObjectText") (= jswitch "TextObject::String")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke (JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_Text) :jm_compareTo (JR/invoke this :jm_text (_parameters 2))) (_parameters 1) 0))))
                    (or (= jswitch "VarObjet")) (do
                    (var _layer (JR/invoke this :jm_target (_parameters 0)))
                    (var _path (JR/invoke this :jm_indexedPath (_parameters 1)))
                    (var _current (if (JR/invoke (this :f_variables) :jm_has (_layer :f_gdObject) _path) (JR/invoke (this :f_variables) :jm_get (_layer :f_gdObject) _path) 0))
                    (var _numericText (JR/invoke (JR/str _current) :jm_trim))
                    (var _number (if (= _numericText "") 0 (Double/jm_parseDouble _numericText)))
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare _number (_parameters 2) (JR/invoke this :jm_number (_parameters 3))))))
                    (or (= jswitch "VariableChildExists2")) (do
                    (if (JR/invoke (this :f_arguments) :jm_containsKey (_parameters 0))
                        (do
                        (return jreturn (not= _inverted (JR/invoke (this :f_variables) :jm_has (JR/invoke (this :f_arguments) :jm_get (_parameters 0)) (JR/invoke this :jm_text (_parameters 1)))))))
                    nil)
                    (or (= jswitch "BooleanVariable")) (do
                    (if (JR/invoke (_parameters 0) :jm_contains "[")
                        (do
                        (return jreturn (not= _inverted (= (= true (JR/invoke (this :f_variables) :jm_get (this :f_scene) (JR/invoke this :jm_indexedPath (_parameters 0)))) (JR/invoke this :jm_truth (_parameters 1)))))))
                    (if (JR/invoke (this :f_arguments) :jm_containsKey (_parameters 0))
                        (do
                        (return jreturn (not= _inverted (= (JR/invoke this :jm_truth (JR/str (JR/invoke (this :f_arguments) :jm_get (_parameters 0)))) (JR/invoke this :jm_truth (_parameters 1)))))))
                    (if (JR/invoke this :jm_hasBehaviorField (_parameters 0))
                        (do
                        (return jreturn (not= _inverted (= (= true (JR/invoke this :jm_behaviorField (_parameters 0))) (JR/invoke this :jm_truth (_parameters 1)))))))
                    nil)
                    (or (= jswitch "StringVariable")) (do
                    (if (or (JR/invoke (this :f_arguments) :jm_containsKey (_parameters 0)) (JR/invoke this :jm_hasBehaviorField (_parameters 0)))
                        (do
                        (var _source (if (JR/invoke (this :f_arguments) :jm_containsKey (_parameters 0)) (JR/invoke (this :f_arguments) :jm_get (_parameters 0)) (JR/invoke this :jm_behaviorField (_parameters 0))))
                        (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke (JR/str _source) :jm_compareTo (JR/invoke this :jm_text (_parameters 2))) (_parameters 1) 0)))))
                    nil)
                    (or (= jswitch "CompareArgumentAsString")) (do
                    (var _argument (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault (JR/invoke this :jm_text (_parameters 0)) "")))
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/compareTo _argument (JR/invoke this :jm_text (_parameters 2))) (_parameters 1) 0))))
                    (or (= jswitch "TiledSpriteObject::Opacity")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) :f_opacity) (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "SceneVariableAsBoolean")) (do
                    (return jreturn (not= _inverted (= (= true (JR/invoke (this :f_variables) :jm_get (this :f_scene) (_parameters 0))) (JR/invoke this :jm_truth (_parameters 1))))))
                    (or (= jswitch "DepartScene")) (do
                    (return jreturn (not= _inverted ((this :f_state) :f_sceneStarted))))
                    (or (= jswitch "KeyFromTextPressed")) (do
                    (return jreturn (not= _inverted (JR/invoke (this :f_state) :jm_held (JR/invoke this :jm_text (_parameters 1))))))
                    (or (= jswitch "KeyFromTextReleased")) (do
                    (return jreturn (not= _inverted (JR/invoke (this :f_state) :jm_justReleased (JR/invoke this :jm_text (_parameters 1))))))
                    (or (= jswitch "CollisionNP")) (do
                    (return jreturn (not= _inverted (JR/invoke this :jm_collides (_parameters 0) (_parameters 1)))))
                    (or (= jswitch "FlippableCapability::FlippableBehavior::FlippedY") (= jswitch "FlippedY")) (do
                    (return jreturn (not= _inverted (< (((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) :f_scaleY) 0))))
                    (or (= jswitch "FlippableCapability::FlippableBehavior::FlippedX") (= jswitch "FlippedX")) (do
                    (return jreturn (not= _inverted (< (((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) :f_scaleX) 0))))
                    (or (= jswitch "Distance")) (do
                    (var _dx (- (JR/invoke this :jm_number (string (JR/str (_parameters 0)) ".CenterX()")) (JR/invoke this :jm_number (string (JR/str (_parameters 1)) ".CenterX()"))))
                    (var _dy (- (JR/invoke this :jm_number (string (JR/str (_parameters 0)) ".CenterY()")) (JR/invoke this :jm_number (string (JR/str (_parameters 1)) ".CenterY()"))))
                    (return jreturn (not= _inverted (<= (JR/math_hypot _dx _dy) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "ObjectVariableAsBoolean")) (do
                    (var _flag (JR/invoke (this :f_variables) :jm_get ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) (_parameters 1)))
                    (return jreturn (not= _inverted (= (= true _flag) (JR/invoke this :jm_truth (_parameters 2))))))
                    (or (= jswitch "PosX") (= jswitch "PosY")) (do
                    (var _position (JR/invoke this :jm_number (string (string (string (JR/str (_parameters 0)) ".") (JR/str (JR/substring _type 3))) "()")))
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare _position (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "BoundingBoxCenterX") (= jswitch "BoundingBoxLeft") (= jswitch "BoundingBoxRight") (= jswitch "BoundingBoxCenterY") (= jswitch "BoundingBoxTop") (= jswitch "BoundingBoxBottom")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (GDInstructionOperands/jm_property ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) _type) (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "PickedInstancesCount")) (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke (JR/invoke this :jm_layers (_parameters 0)) :jm_size) (_parameters 1) (JR/invoke this :jm_number (_parameters 2))))))
                    (or (= jswitch "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")) (do
                    (return jreturn (not= _inverted (JR/invoke (((this :f_scene) :f_instructions) :f_platforms) :jm_moving (JR/invoke this :jm_target (_parameters 0))))))
                    (or (= jswitch "PlatformBehavior::CanJump")) (do
                    (return jreturn (not= _inverted (JR/invoke ((this :f_state) :f_platforms) :jm_canJump (JR/invoke this :jm_target (_parameters 0))))))
                    (or (= jswitch "PlatformBehavior::IsJumping")) (do
                    (return jreturn (not= _inverted (JR/invoke ((this :f_state) :f_platforms) :jm_jumping (JR/invoke this :jm_target (_parameters 0))))))
                    (or (= jswitch "GetArgumentAsBoolean")) (do
                    (return jreturn (not= _inverted (JR/invoke this :jm_truth (JR/str (JR/invoke (this :f_arguments) :jm_get (GDInstructionOperands/jm_unquote (_parameters 0))))))))
                    (do
                    nil)))
            (if (= _type "LayerVisible")
                (do
                (var _layer (JR/invoke this :jm_target "Object"))
                (return jreturn (not= _inverted (and (JR/invoke _layer :jm_isVisible) (= ((_layer :f_gdObject) :f_gdLayerName) (JR/invoke this :jm_text (_parameters 1))))))))
            (if (= _type "Visible")
                (do
                (return jreturn (not= _inverted (JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_isVisible)))))
            (if (or (= _type "SourisX") (= _type "SourisY"))
                (do
                (var _layer (JR/invoke this :jm_text (_parameters 3)))
                (var _coordinate (if (= _type "SourisX") (JR/i32 (+ (JR/invoke (this :f_util) :jm_MouseX) (JR/invoke (this :f_state) :jm_cameraLeft _layer))) (JR/i32 (+ (JR/invoke (this :f_util) :jm_MouseY) (JR/invoke (this :f_state) :jm_cameraTop _layer)))))
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare _coordinate (_parameters 1) (JR/invoke this :jm_number (_parameters 2)))))))
            (if (= _type "SourisBouton")
                (do
                (return jreturn (not= _inverted ((this :f_state) :f_touchStarted)))))
            (if (= _type "Egal")
                (do
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke this :jm_number (_parameters 0)) (_parameters 1) (JR/invoke this :jm_number (_parameters 2)))))))
            (var _property (JR/lastIndexOf _type "::Property"))
            (if (> _property 0)
                (do
                (var _name (JR/invoke this :jm_propertyPath (JR/str (JR/invoke (this :f_arguments) :jm_get (_parameters 1))) (JR/substring _type (JR/i32 (+ _property 10)))))
                (var _value (JR/invoke (this :f_variables) :jm_get ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) _name))
                (if (= (length _parameters) 2)
                    (do
                    (return jreturn (not= _inverted (= true _value)))))
                (if (JR/instanceOf _value "String")
                    (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/compareTo _value (JR/invoke this :jm_text (_parameters 3))) (_parameters 2) 0)))))
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke _value :jm_doubleValue) (_parameters 2) (JR/invoke this :jm_number (_parameters 3)))))))
            (if (JR/startsWith _type (string (JR/str (this :f_extension)) "::"))
                (do
                (return jreturn (not= _inverted (= true (JR/invoke this :jm_dispatch _type _parameters))))))
            (if (= "VarScene" _type)
                (do
                (if (JR/invoke (_parameters 0) :jm_endsWith "]")
                    (do
                    (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke this :jm_number (_parameters 0)) (_parameters 1) (JR/invoke this :jm_number (_parameters 2)))))))
                (var _path (JR/invoke this :jm_indexedPath (_parameters 0)))
                (var _left (if (JR/invoke (this :f_variables) :jm_has (this :f_scene) _path) (JR/invoke (this :f_variables) :jm_get (this :f_scene) _path) 0))
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke _left :jm_doubleValue) (_parameters 1) (JR/invoke this :jm_number (_parameters 2)))))))
            (if (= "Angle" _type)
                (do
                (var _layer (JR/invoke (this :f_arguments) :jm_get (_parameters 0)))
                (return jreturn (not= _inverted (GDInstructionOperands/jm_compare (JR/invoke (_layer :f_gdObject) :jm_Angle) (_parameters 1) (JR/invoke this :jm_number (_parameters 2)))))))
            (var _instruction (GDInstruction/jnew_6 (this :f_scene) (this :f_game) (array/new-filled 0 nil) _type _inverted _parameters))
            (JR/invoke (_instruction :f_arguments) :jm_putAll (this :f_arguments))
            (return jreturn (JR/invoke _instruction :jm_execute)))))
        
(set jm_truth (fn jm_truth [this _value]
            (or (or (JR/equalsIgnoreCase "true" _value) (JR/equalsIgnoreCase "yes" _value)) (= "1" _value))))
        
(set jm_overlap (fn jm_overlap [this _a _b]
            (and (and (and (and (not= _a _b) (< (JR/invoke (_a :f_gdObject) :jm_X) (JR/invoke (_b :f_gdObject) :jm_X2))) (> (JR/invoke (_a :f_gdObject) :jm_X2) (JR/invoke (_b :f_gdObject) :jm_X))) (< (JR/invoke (_a :f_gdObject) :jm_Y) (JR/invoke (_b :f_gdObject) :jm_Y2))) (> (JR/invoke (_a :f_gdObject) :jm_Y2) (JR/invoke (_b :f_gdObject) :jm_Y)))))
        
(set jm_collides (fn jm_collides [this _first _second]
    (label jreturn
            (if (not (JR/invoke (this :f_arguments) :jm_containsKey _first))
                (do
                (return jreturn false)))
            (var _a (JR/invoke this :jm_target _first))
            (do (def jeach (JR/iterableValues (JR/invoke this :jm_layers _second))) (var jindex 0)
                (while (< jindex (length jeach)) (var _b (jeach jindex)) (++ jindex)
                    (do
                (if (JR/invoke this :jm_overlap _a _b)
                    (do
                    (return jreturn true))))))
            (return jreturn false))))
        
(set jm_separate (fn jm_separate [this _a _b]
            (if (not (JR/invoke this :jm_overlap _a _b))
                (do
                (break)))
            (var _left (JR/i32 (- (JR/invoke (_b :f_gdObject) :jm_X) (JR/invoke (_a :f_gdObject) :jm_X2))))
            (var _right (JR/i32 (- (JR/invoke (_b :f_gdObject) :jm_X2) (JR/invoke (_a :f_gdObject) :jm_X))))
            (var _top (JR/i32 (- (JR/invoke (_b :f_gdObject) :jm_Y) (JR/invoke (_a :f_gdObject) :jm_Y2))))
            (var _bottom (JR/i32 (- (JR/invoke (_b :f_gdObject) :jm_Y2) (JR/invoke (_a :f_gdObject) :jm_Y))))
            (var _dx (if (< (JR/i32 (math/abs _left)) (JR/i32 (math/abs _right))) _left _right))
            (var _dy (if (< (JR/i32 (math/abs _top)) (JR/i32 (math/abs _bottom))) _top _bottom))
            (var _horizontal (< (JR/i32 (math/abs _dx)) (JR/i32 (math/abs _dy))))
            (JR/invoke _a :jm_setPosition (JR/i32 (+ (JR/invoke (_a :f_gdObject) :jm_X) (if _horizontal _dx 0))) (JR/i32 (+ (JR/invoke (_a :f_gdObject) :jm_Y) (if _horizontal 0 _dy))) (JR/invoke _a :jm_getZP))
            (JR/invoke _a :jm_updateGDObject 0)))
        
(set jm_target (fn jm_target [this _name]
            (var _value (JR/invoke (this :f_arguments) :jm_get _name))
            (if (not (JR/instanceOf _value "GDGameLayer"))
                (do
                (error (JR/newException "IllegalArgumentException" (string "Missing object " (JR/str _name))))))
            _value))
        
(set jm_propertyPath (fn jm_propertyPath [this _behavior _property]
            (string (string (string "__behavior." (JR/str _behavior)) ".") (JR/str _property))))
        
(set jm_defaultValue (fn jm_defaultValue [this _key _type _value]
            (var _path (JR/invoke this :jm_propertyPath (JR/str (JR/invoke (this :f_arguments) :jm_get "Behavior")) _key))
            (var _owner (JR/invoke this :jm_target "Object"))
            (if (not (JR/invoke (this :f_variables) :jm_has (_owner :f_gdObject) _path))
                (do
                (var _initial nil)
                (if (= _type "Number")
                    (do
                    (set _initial (if (= _value "") 0.0 (Double/jm_parseDouble (JR/replace _value (get "," 0) (get "." 0))))))
                    (if (= _type "Boolean")
                    (do
                    (set _initial (= (string/ascii-lower _value) "true")))
                    (do
                    (set _initial _value))))
                (JR/invoke (this :f_variables) :jm_set (_owner :f_gdObject) _path _initial)))))
        
(set jm_fieldPath (fn jm_fieldPath [this _key]
            (JR/invoke this :jm_propertyPath (JR/str (JR/invoke (this :f_arguments) :jm_get "Behavior")) _key)))
        
(set jm_hasBehaviorField (fn jm_hasBehaviorField [this _key]
            (and (and (JR/invoke (this :f_arguments) :jm_containsKey "Behavior") (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get "Object") "GDGameLayer")) (JR/invoke (this :f_variables) :jm_has ((JR/invoke this :jm_target "Object") :f_gdObject) (JR/invoke this :jm_fieldPath _key)))))
        
(set jm_behaviorField (fn jm_behaviorField [this _key]
            (JR/invoke (this :f_variables) :jm_get ((JR/invoke this :jm_target "Object") :f_gdObject) (JR/invoke this :jm_fieldPath _key))))
        
(set jm_text (fn jm_text [this _value]
            (var _expression (JR/trim _value))
            (if (and (not (JR/invoke (this :f_arguments) :jm_containsKey _expression)) (JR/invoke this :jm_hasBehaviorField _expression))
                (do
                (var _field (JR/invoke this :jm_behaviorField _expression))
                (if (JR/instanceOf _field "String")
                    (do
                    (break _field)))))
            (var _dot (JR/indexOf _expression (get "." 0)))
            (var _separator (JR/indexOf _expression "::"))
            (if (and (and (and (and (and (and (> _dot 0) (> _separator _dot)) (JR/endsWith _expression "()")) (= (JR/indexOf _expression (get "(" 0)) (JR/i32 (- (length _expression) 2)))) (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get (JR/substring _expression 0 _dot)) "GDGameLayer")) (< (JR/indexOf _expression (get " " 0)) 0)) (< (JR/indexOf _expression (get "+" 0)) 0))
                (do
                (break (JR/str (JR/invoke this :jm_property (JR/replace _expression "::this.gdUtil." "::"))))))
            (break (JR/invokeFrom GDInstructionOperands/jproto this :jm_text _value))))
        
(set jm_property (fn jm_property [this _expression]
            (var _dot (JR/indexOf _expression (get "." 0)))
            (var _marker (JR/indexOf _expression "::"))
            (var _name (JR/substring _expression (JR/i32 (+ _dot 1)) _marker))
            (var _behavior (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault _name _name)))
            (var _owner (JR/invoke this :jm_target (JR/substring _expression 0 _dot)))
            (var _member (JR/substring _expression (JR/i32 (+ _marker 2)) (JR/i32 (- (length _expression) 2))))
            (if (or (= "PlayingCard" _behavior) (and (= "Behavior" _name) (= "PlayingCard" (this :f_behaviorType))))
                (do
                (if (or (or (= "Value" _member) (= "SuiteId" _member)) (= "Id" _member))
                    (do
                    (break (GDInstructionOperands/jm_cardNumber (JR/invoke this :jm_cardId _owner _behavior) _member))))))
            (if (= _member "MaxSpeed")
                (do
                (break (JR/invoke ((this :f_state) :f_platforms) :jm_maximumSpeed _owner))))
            (if (JR/startsWith _member "Property")
                (do
                (break (JR/invoke (this :f_variables) :jm_get (_owner :f_gdObject) (JR/invoke this :jm_propertyPath _behavior (JR/substring _member 8))))))
            (var _type (if (and (= "Behavior" _name) (not (= (this :f_behaviorType) ""))) (this :f_behaviorType) _behavior))
            (var _node (JR/invoke (this :f_game) :jm_extensionNode (string (string (string (string (string (JR/str (this :f_extension)) "__") (JR/str _type)) "__") (JR/str _member)) "GDNode") (this :f_registry)))
            (JR/invoke _node :jm_processExtensionParams @[this _owner _behavior] (JR/tagArray "I" (array/new-filled 3 0)) (JR/tagArray "J" (array/new-filled 3 0)) (JR/tagArray "F" (array/new-filled 3 0.0)))
            (break (JR/invoke _node :jm_getReturnValue))))
        
(set jm_number (fn jm_number [this _source]
            (var _expression (JR/replace (JR/replace (JR/trim _source) "::this.gdUtil." "::") "this.gdUtil." ""))
            (if (JR/startsWith _expression "PlayingCard::")
                (do
                (break (JR/invokeFrom GDInstructionOperands/jproto this :jm_number _expression))))
            (if (and (JR/invoke this :jm_hasBehaviorField _expression) (JR/instanceOf (JR/invoke this :jm_behaviorField _expression) "Number"))
                (do
                (break (JR/invoke (JR/invoke this :jm_behaviorField _expression) :jm_doubleValue))))
            (if (JR/startsWith _expression "Inventories[")
                (do
                (break (JR/invokeFrom GDInstructionOperands/jproto this :jm_number (JR/invoke this :jm_structurePath _expression)))))
            (if (and (JR/startsWith _expression "round(") (JR/endsWith _expression ")"))
                (do
                (break (JR/l2d (JR/javaRound (JR/invoke this :jm_number (JR/substring _expression 6 (JR/i32 (- (length _expression) 1)))) false)))))
            (if (and (JR/startsWith _expression "RandomFloatInRange(") (JR/endsWith _expression ")"))
                (do
                (var _args (JR/substring _expression 19 (JR/i32 (- (length _expression) 1))))
                (var _split (GDInstructionOperands/jm_operator _args ","))
                (break (JR/invoke (this :f_util) :jm_RandomFloatInRange (JR/invoke this :jm_number (JR/substring _args 0 _split)) (JR/invoke this :jm_number (JR/substring _args (JR/i32 (+ _split 1))))))))
            (if (and (JR/startsWith _expression "max(") (JR/endsWith _expression ")"))
                (do
                (var _args (JR/substring _expression 4 (JR/i32 (- (length _expression) 1))))
                (var _split (GDInstructionOperands/jm_operator _args ","))
                (break (max (JR/invoke this :jm_number (JR/substring _args 0 _split)) (JR/invoke this :jm_number (JR/substring _args (JR/i32 (+ _split 1))))))))
            (var _dot (JR/indexOf _expression (get "." 0)))
            (if (and (and (and (and (and (and (and (and (> _dot 0) (> (JR/indexOf _expression "::") _dot)) (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get (JR/substring _expression 0 _dot)) "GDGameLayer")) (JR/endsWith _expression "()")) (= (JR/indexOf _expression (get "(" 0)) (JR/i32 (- (length _expression) 2)))) (< (JR/indexOf _expression (get "*" 0)) 0)) (< (JR/indexOf _expression (get "/" 0)) 0)) (< (JR/indexOf _expression (get "+" 0)) 0)) (< (JR/indexOf _expression (get "-" 0)) 0))
                (do
                (break (JR/invoke (JR/invoke this :jm_property _expression) :jm_doubleValue))))
            (break (JR/invokeFrom GDInstructionOperands/jproto this :jm_number _expression))))
        
(set jm_paintColor (fn jm_paintColor [this _drawing _color _alpha]
            (var _first (JR/indexOf _color (get ";" 0)))
            (var _last (JR/lastIndexOf _color (get ";" 0)))
            (var _rgb (JR/i32 (+ (JR/i32 (+ (JR/i32 (* (Integer/jm_parseInt (JR/substring _color 0 _first)) 65536)) (JR/i32 (* (Integer/jm_parseInt (JR/substring _color (JR/i32 (+ _first 1)) _last)) 256)))) (Integer/jm_parseInt (JR/substring _color (JR/i32 (+ _last 1)))))))
            (JR/invoke _drawing :jm_addFillColor (JR/invoke (BasicColorFactory/jm_getInstance) :jm_createInstanceA (JR/i32 (blshift _alpha 24)) _rgb))))
        
(set jm_draw (fn jm_draw [this _kind _args]
    (label jreturn
            (var _drawing ((JR/invoke this :jm_target (_args 0)) :f_primitiveDrawing))
            (do (def jswitch _kind) (var _x nil) (var _y nil) (var _right nil) (var _bottom nil) (var _border nil) (var _cx nil) (var _cy nil) (var _radius nil) (var _chord nil)
                (cond
                    (or (= jswitch "FillOpacity")) (do
                    (set (this :f_opacity) (JR/d2i (JR/invoke this :jm_number (_args 2))))
                    (return jreturn))
                    (or (= jswitch "OutlineOpacity")) (do
                    (set (this :f_outlineOpacity) (JR/d2i (JR/invoke this :jm_number (_args 2))))
                    (return jreturn))
                    (or (= jswitch "OutlineSize")) (do
                    (set (this :f_outlineWidth) (JR/d2i (JR/invoke this :jm_number (_args 2))))
                    (return jreturn))
                    (or (= jswitch "FillColor")) (do
                    (set (this :f_fillColor) (JR/invoke this :jm_color (_args 1)))
                    (return jreturn))
                    (or (= jswitch "OutlineColor")) (do
                    (set (this :f_outlineColor) (JR/invoke this :jm_color (_args 1)))
                    (return jreturn))
                    (or (= jswitch "Rectangle")) (do
                    (var _x (JR/d2i (JR/invoke this :jm_number (_args 1))))
                    (var _y (JR/d2i (JR/invoke this :jm_number (_args 2))))
                    (var _right (JR/d2i (JR/invoke this :jm_number (_args 3))))
                    (var _bottom (JR/d2i (JR/invoke this :jm_number (_args 4))))
                    (var _border (this :f_outlineWidth))
                    (if (> _border 0)
                        (do
                        (JR/invoke this :jm_paintColor _drawing (this :f_outlineColor) (this :f_outlineOpacity))
                        (JR/invoke _drawing :jm_addFillRectangle _x _y _right _bottom)))
                    (JR/invoke this :jm_paintColor _drawing (this :f_fillColor) (this :f_opacity))
                    (JR/invoke _drawing :jm_addFillRectangle (JR/i32 (+ _x _border)) (JR/i32 (+ _y _border)) (JR/i32 (- _right _border)) (JR/i32 (- _bottom _border)))
                    (return jreturn))
                    (or (= jswitch "Circle")) (do
                    (var _cx (JR/d2i (JR/invoke this :jm_number (_args 1))))
                    (var _cy (JR/d2i (JR/invoke this :jm_number (_args 2))))
                    (var _radius (JR/d2i (JR/invoke this :jm_number (_args 3))))
                    (JR/invoke this :jm_paintColor _drawing (this :f_fillColor) (this :f_opacity))
                    (do
                        (var _row (JR/i32 (- _radius)))
                        (while (<= (let [jv _row] jv) _radius)
                            (do
                        (var _chord (JR/d2i (math/sqrt (- (* _radius _radius) (* _row _row)))))
                        (JR/invoke _drawing :jm_addFillRectangle (JR/i32 (- _cx _chord)) (JR/i32 (+ _cy _row)) (JR/i32 (+ (JR/i32 (+ _cx _chord)) 1)) (JR/i32 (+ (JR/i32 (+ _cy _row)) 1))))
                            (do (set _row (JR/i32 (+ _row 1))))))
                    (return jreturn))
                    (do
                    (error (JR/newException "UnsupportedOperationException" (string "Primitive drawing " (JR/str _kind))))))))))
        
(set jm_color (fn jm_color [this _arg]
            (if (JR/contains _arg "::") (JR/str (JR/invoke this :jm_property (JR/replace _arg "::this.gdUtil." "::"))) (JR/invoke this :jm_text _arg))))
        
(set jm_action (fn jm_action [this _type _inverted _parameters]
    (label jreturn
            (if (this :f_receiverDeleted)
                (do
                (return jreturn)))
            (do (def jswitch _type) (var _outline nil) (var _shadow nil) (var _label nil) (var _content nil) (var _eventAction nil) (var _actionArgs nil) (var _action nil) (var _turning nil) (var _difference nil) (var _speedLimit nil) (var _maxTurn nil) (var _rotated nil) (var _aimed nil) (var _dx nil) (var _dy nil) (var _direction nil) (var _current nil) (var _speed nil) (var _limit nil) (var _turn nil) (var _prefix nil) (var _operation nil) (var _copyOut nil) (var _operands nil) (var _instruction nil) (var _path nil) (var _before nil) (var _effect nil) (var _name nil) (var _created nil) (var _target nil) (var _size nil) (var _ownerLayer nil) (var _fieldName nil) (var _prefix nil)
                (def jcase (cond (or (= jswitch "PlayingCard::PlayingCard::SetCardId")) 0 (or (= jswitch "Tween::TweenBehavior::AddObjectWidthTween2") (= jswitch "Tween::TweenBehavior::AddObjectHeightTween2")) 1 (or (= jswitch "TextObject::ChangeColor")) 2 (or (= jswitch "TextObject::ShowShadow")) 3 (or (= jswitch "TextObject::SetOutline")) 4 (or (= jswitch "TextObject::SetShadow")) 5 (or (= jswitch "TextObject::Text::SetFontSize")) 6 (or (= jswitch "TextObject::String")) 7 (or (= jswitch "TiledSpriteObject::Opacity") (= jswitch "SetX") (= jswitch "SetY")) 8 (or (= jswitch "RotateTowardAngle")) 9 (or (= jswitch "SetAngle")) 10 (or (= jswitch "AddForceTowardPosition") (= jswitch "RotateTowardPosition")) 11 (or (= jswitch "AddForceAL")) 12 (or (= jswitch "ClearForces") (= jswitch "Arreter")) 13 (or (= jswitch "SetNumberVariable")) 14 (or (= jswitch "SetBooleanVariable")) 15 (or (= jswitch "SetStringVariable")) 16 (or (= jswitch "PlaySound")) 17 (or (= jswitch "SceneVariablePushNumber") (= jswitch "SceneVariableRemoveAt") (= jswitch "GlobalVariableRemoveAt") (= jswitch "GlobalVariablePushString") (= jswitch "PushStringToObjectVariable") (= jswitch "CopyVariableToArgument") (= jswitch "CopyVariableToArgument2") (= jswitch "CopyArgumentToVariable") (= jswitch "CopyArgumentToVariable2") (= jswitch "SetZOrder") (= jswitch "VariableRemoveChild")) 18 (or (= jswitch "ResetTimer")) 19 (or (= jswitch "RemoveTimer")) 20 (or (= jswitch "ModVarGlobal")) 21 (or (= jswitch "ModVarGlobalTxt")) 22 (or (= jswitch "SetGlobalVariableAsBoolean")) 23 (or (= jswitch "ResetObjectTimer")) 24 (or (= jswitch "RemoveObjectTimer")) 25 (or (= jswitch "SetReturnBoolean")) 26 (or (= jswitch "SetReturnString")) 27 (or (= jswitch "EnableEffect") (= jswitch "SetEffectStringParameter")) 28 (or (= jswitch "SetSceneVariableAsBoolean")) 29 (or (= jswitch "Create")) 30 (or (= jswitch "ChangeWidth") (= jswitch "ChangeHeight")) 31 (or (= jswitch "Delete")) 32 (or (= jswitch "TopDownMovementBehavior::SimulateLeftKey") (= jswitch "TopDownMovementBehavior::SimulateRightKey") (= jswitch "TopDownMovementBehavior::SimulateUpKey") (= jswitch "TopDownMovementBehavior::SimulateDownKey")) 33 (or (= jswitch "PlatformBehavior::SimulateRightKey") (= jswitch "PlatformBehavior::SimulateLeftKey")) 34 (or (= jswitch "PlatformBehavior::MaxSpeed")) 35 (or (= jswitch "PlatformBehavior::IgnoreDefaultControls")) 36 (or (= jswitch "PlatformBehavior::ChangePlatformType")) 37 (or (= jswitch "SetBooleanObjectVariable") (= jswitch "SetObjectVariableAsBoolean")) 38 (or (= jswitch "SeparateFromObjects")) 39 (or (= jswitch "SetStringObjectVariable")) 40 (or (= jswitch "SetNumberObjectVariable") (= jswitch "ModVarObjet")) 41 42))
                (label jswitch_label
                    (when (<= jcase 0)
                    (JR/invoke this :jm_setCardId (JR/invoke this :jm_target (_parameters 0)) (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault (_parameters 1) (_parameters 1))) (JR/invoke this :jm_number (_parameters 2)))
                    (return jreturn))
                    (when (<= jcase 1)
                    (JR/invoke ((this :f_state) :f_tweens) :jm_startSize (JR/invoke this :jm_target (_parameters 0)) (JR/invoke this :jm_text (_parameters 2)) (JR/endsWith _type "WidthTween2") (JR/invoke this :jm_number (_parameters 3)) (JR/invoke this :jm_text (_parameters 4)) (JR/invoke (this :f_state) :jm_sceneTime) (JR/d2l (* 1000 (JR/invoke this :jm_number (_parameters 5)))) (JR/invoke this :jm_truth (_parameters 6)))
                    (return jreturn))
                    (when (<= jcase 2)
                    (set ((JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_textStyle) :f_color) (GDRichText/jm_rgb (JR/invoke this :jm_text (_parameters 1))))
                    (return jreturn))
                    (when (<= jcase 3)
                    (set ((JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_textStyle) :f_shadow) (or (= "yes" (_parameters 1)) (Boolean/jm_parseBoolean (_parameters 1))))
                    (return jreturn))
                    (when (<= jcase 4)
                    (var _outline (JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_textStyle))
                    (set (_outline :f_outline) (GDRichText/jm_rgb (JR/invoke this :jm_text (_parameters 1))))
                    (set (_outline :f_outlineWidth) (JR/d2i (JR/invoke this :jm_number (_parameters 2))))
                    (return jreturn))
                    (when (<= jcase 5)
                    (var _shadow (JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_textStyle))
                    (set (_shadow :f_shadowColor) (GDRichText/jm_rgb (JR/invoke this :jm_text (_parameters 1))))
                    (set (_shadow :f_distance) (JR/d2i (JR/invoke this :jm_number (_parameters 3))))
                    (set (_shadow :f_direction) (JR/invoke this :jm_number (_parameters 4)))
                    (return jreturn))
                    (when (<= jcase 6)
                    (set ((JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_textStyle) :f_size) (max 1 (JR/d2i (JR/invoke this :jm_number (_parameters 2)))))
                    (return jreturn))
                    (when (<= jcase 7)
                    (var _label (JR/invoke this :jm_target (_parameters 0)))
                    (var _content (JR/invoke this :jm_text (_parameters 2)))
                    (JR/invoke _label :jm_setText (if (= "+" (_parameters 1)) (string (JR/str (JR/invoke _label :jm_Text)) (JR/str _content)) _content))
                    (return jreturn))
                    (when (<= jcase 8)
                    (var _eventAction (if (= _type "SetX") "MettreX" (if (= _type "SetY") "MettreY" (if (= _type "TiledSpriteObject::Opacity") "Opacity" _type))))
                    (var _actionArgs (Arrays/jm_copyOf _parameters (length _parameters)))
                    (if (or (= _type "SetX") (= _type "SetY"))
                        (do
                        (set (_actionArgs 2) (JR/float (JR/invoke this :jm_number (_parameters 2))))))
                    (var _action (GDInstruction/jnew_6 (this :f_scene) (this :f_game) (array/new-filled 0 nil) _eventAction false _actionArgs))
                    (JR/invoke (_action :f_arguments) :jm_putAll (this :f_arguments))
                    (JR/invoke _action :jm_execute)
                    (return jreturn))
                    (when (<= jcase 9)
                    (var _turning (JR/invoke this :jm_target (_parameters 0)))
                    (var _difference (JR/math_IEEEremainder (- (JR/invoke this :jm_number (_parameters 1)) (JR/invoke (_turning :f_gdObject) :jm_Angle)) 360.0))
                    (var _speedLimit (math/abs (JR/invoke this :jm_number (_parameters 2))))
                    (var _maxTurn (if (= _speedLimit 0) 180 (* _speedLimit (JR/invoke (this :f_util) :jm_TimeDelta))))
                    (JR/invoke ((this :f_state) :f_eventForces) :jm_rotate _turning (max (- _maxTurn) (min _maxTurn _difference)))
                    (return jreturn))
                    (when (<= jcase 10)
                    (var _rotated (JR/invoke this :jm_target (_parameters 0)))
                    (JR/invoke (_rotated :f_gdObject) :jm_setAngle (JR/i16 (JR/l2i (JR/javaRound (JR/invoke this :jm_number (_parameters 2)) false))) _rotated)
                    (return jreturn))
                    (when (<= jcase 11)
                    (var _aimed (JR/invoke this :jm_target (_parameters 0)))
                    (var _dx (- (JR/invoke this :jm_number (_parameters 1)) (JR/invoke (_aimed :f_gdObject) :jm_CenterX)))
                    (var _dy (- (JR/invoke this :jm_number (_parameters 2)) (JR/invoke (_aimed :f_gdObject) :jm_CenterY)))
                    (if (and (= _dx 0) (= _dy 0))
                        (do
                        (return jreturn)))
                    (var _direction (* (math/atan2 _dy _dx) (/ 180 math/pi)))
                    (if (= "AddForceTowardPosition" _type)
                        (do
                        (JR/invoke ((this :f_state) :f_eventForces) :jm_add _aimed _direction (JR/invoke this :jm_number (_parameters 3))))
                        (do
                        (var _current (JR/invoke (_aimed :f_gdObject) :jm_Angle))
                        (var _speed (math/abs (JR/invoke this :jm_number (_parameters 3))))
                        (var _limit (if (= _speed 0) 180 (* _speed (JR/invoke (this :f_util) :jm_TimeDelta))))
                        (var _turn (JR/math_IEEEremainder (- _direction _current) 360))
                        (JR/invoke (_aimed :f_gdObject) :jm_setAngle (JR/i16 (JR/l2i (JR/javaRound (+ _current (max (- _limit) (min _limit _turn))) false))) _aimed)))
                    (return jreturn))
                    (when (<= jcase 12)
                    (JR/invoke ((this :f_state) :f_eventForces) :jm_add (JR/invoke this :jm_target (_parameters 0)) (JR/invoke this :jm_number (_parameters 1)) (JR/invoke this :jm_number (_parameters 2)))
                    (return jreturn))
                    (when (<= jcase 13)
                    (JR/invoke ((this :f_state) :f_eventForces) :jm_stop (JR/invoke this :jm_target (_parameters 0)))
                    (return jreturn))
                    (when (<= jcase 14)
                    (if (JR/invoke this :jm_hasBehaviorField (_parameters 0))
                        (do
                        (JR/invoke this :jm_assign ((JR/invoke this :jm_target "Object") :f_gdObject) (JR/invoke this :jm_fieldPath (_parameters 0)) (_parameters 1) (_parameters 2))
                        (return jreturn)))
                    (JR/invoke this :jm_assign (_parameters 0) (_parameters 1) (_parameters 2))
                    (return jreturn))
                    (when (<= jcase 15)
                    (if (JR/invoke this :jm_hasBehaviorField (_parameters 0))
                        (do
                        (JR/invoke (this :f_variables) :jm_set ((JR/invoke this :jm_target "Object") :f_gdObject) (JR/invoke this :jm_fieldPath (_parameters 0)) (JR/invoke this :jm_truth (_parameters 1)))
                        (return jreturn)))
                    (return jswitch_label))
                    (when (<= jcase 16)
                    (if (and (not (JR/invoke this :jm_hasBehaviorField (_parameters 0))) (= "=" (_parameters 1)))
                        (do
                        (JR/invoke (this :f_variables) :jm_set (this :f_scene) (JR/invoke this :jm_indexedPath (_parameters 0)) (JR/invoke this :jm_text (_parameters 2)))
                        (return jreturn)))
                    (if (JR/invoke this :jm_hasBehaviorField (_parameters 0))
                        (do
                        (var _prefix (if (= "+" (_parameters 1)) (JR/str (JR/invoke this :jm_behaviorField (_parameters 0))) ""))
                        (JR/invoke (this :f_variables) :jm_set ((JR/invoke this :jm_target "Object") :f_gdObject) (JR/invoke this :jm_fieldPath (_parameters 0)) (string (JR/str _prefix) (JR/str (JR/invoke this :jm_text (_parameters 2)))))
                        (return jreturn)))
                    (return jswitch_label))
                    (when (<= jcase 17)
                    (JR/invoke (this :f_game) :jm_playExtensionSound (_parameters 1))
                    (return jreturn))
                    (when (<= jcase 18)
                    (var _operation (if (= "CopyArgumentToVariable" _type) "CopyArgumentToVariable2" _type))
                    (var _copyOut (or (= _type "CopyVariableToArgument") (= _type "CopyVariableToArgument2")))
                    (var _operands (if _copyOut @[(_parameters 0) (JR/invoke this :jm_indexedPath (_parameters 1))] _parameters))
                    (var _instruction (GDInstruction/jnew_6 (this :f_scene) (this :f_game) (array/new-filled 0 nil) _operation false _operands))
                    (JR/invoke (_instruction :f_arguments) :jm_putAll (this :f_arguments))
                    (JR/invoke _instruction :jm_execute)
                    (return jreturn))
                    (when (<= jcase 19)
                    (JR/invoke (this :f_state) :jm_resetTimer (JR/invoke this :jm_text (_parameters 1)))
                    (return jreturn))
                    (when (<= jcase 20)
                    (JR/invoke (this :f_state) :jm_removeTimer (JR/invoke this :jm_text (_parameters 1)))
                    (return jreturn))
                    (when (<= jcase 21)
                    (JR/invoke this :jm_assign (this :f_game) (JR/invoke this :jm_indexedPath (_parameters 0)) (_parameters 1) (_parameters 2))
                    (return jreturn))
                    (when (<= jcase 22)
                    (do
                        (var _path (JR/invoke this :jm_indexedPath (_parameters 0)))
                        (var _before (if (and (= "+" (_parameters 1)) (JR/invoke (this :f_variables) :jm_has (this :f_game) _path)) (JR/toString (JR/invoke (this :f_variables) :jm_get (this :f_game) _path)) ""))
                        (JR/invoke (this :f_variables) :jm_set (this :f_game) _path (string (JR/str _before) (JR/str (JR/invoke this :jm_text (_parameters 2)))))
                        (return jreturn)))
                    (when (<= jcase 23)
                    (JR/invoke (this :f_variables) :jm_set (this :f_game) (JR/invoke this :jm_indexedPath (_parameters 0)) (JR/invoke this :jm_truth (_parameters 1)))
                    (return jreturn))
                    (when (<= jcase 24)
                    (JR/invoke (this :f_state) :jm_resetObjectTimer (JR/invoke this :jm_target (_parameters 0)) (JR/invoke this :jm_text (_parameters 1)))
                    (return jreturn))
                    (when (<= jcase 25)
                    (JR/invoke (this :f_state) :jm_removeObjectTimer (JR/invoke this :jm_target (_parameters 0)) (JR/invoke this :jm_text (_parameters 1)))
                    (return jreturn))
                    (when (<= jcase 26)
                    (set (this :f_returned) (JR/invoke this :jm_truth (_parameters 0)))
                    (set (this :f_hasReturn) true)
                    (return jreturn))
                    (when (<= jcase 27)
                    (set (this :f_returned) (JR/invoke this :jm_text (_parameters 0)))
                    (set (this :f_hasReturn) true)
                    (return jreturn))
                    (when (<= jcase 28)
                    (var _effect (GDInstruction/jnew_6 (this :f_scene) (this :f_game) (array/new-filled 0 nil) _type false _parameters))
                    (JR/invoke (_effect :f_arguments) :jm_putAll (this :f_arguments))
                    (JR/invoke _effect :jm_execute)
                    (return jreturn))
                    (when (<= jcase 29)
                    (JR/invoke (this :f_variables) :jm_set (this :f_scene) (JR/invoke this :jm_indexedPath (_parameters 0)) (JR/invoke this :jm_truth (_parameters 1)))
                    (return jreturn))
                    (when (<= jcase 30)
                    (var _name (_parameters 1))
                    (if (not (JR/invoke (this :f_factories) :jm_containsKey _name))
                        (do
                        (error (JR/newException "IllegalArgumentException" (string "No creation binding for " (JR/str _name))))))
                    (var _created (JR/invoke (JR/invoke (this :f_factories) :jm_get _name) :jm_create (this :f_state) (JR/d2i (JR/invoke this :jm_number (_parameters 2))) (JR/d2i (JR/invoke this :jm_number (_parameters 3))) (JR/invoke this :jm_text (_parameters 4))))
                    (JR/invoke (JR/invoke this :jm_layers _name) :jm_add _created)
                    (JR/invoke this :jm_select _name _created)
                    (return jreturn))
                    (when (<= jcase 31)
                    (var _target (JR/invoke this :jm_target (_parameters 0)))
                    (var _size (JR/d2i (JR/invoke this :jm_number (_parameters 2))))
                    (if (not (= "=" (_parameters 1)))
                        (do
                        (error (JR/newException "UnsupportedOperationException" (string (string (JR/str _type) " ") (JR/str (_parameters 1)))))))
                    (JR/invoke (_target :f_gdObject) :jm_updateSize (if (= _type "ChangeWidth") _size ((_target :f_gdObject) :f_width)) (if (= _type "ChangeHeight") _size ((_target :f_gdObject) :f_height)))
                    (JR/invoke _target :jm_updateSize)
                    (return jreturn))
                    (when (<= jcase 32)
                    (do (def jeach (JR/iterableValues (JR/invoke this :jm_layers (_parameters 0)))) (var jindex 0)
                        (while (< jindex (length jeach)) (var _anyType (jeach jindex)) (++ jindex)
                            (do
                        (if (not (JR/invoke _anyType :jm_isDestroyed))
                            (do
                            (JR/invoke _anyType :jm_setDestroyed true))))))
                    (JR/invoke (JR/invoke this :jm_layers (_parameters 0)) :jm_clear)
                    (if (and (= "Object" (_parameters 0)) (JR/invoke (this :f_arguments) :jm_containsKey "Behavior"))
                        (do
                        (set (this :f_receiverDeleted) true)))
                    (JR/invoke (this :f_arguments) :jm_remove (_parameters 0))
                    (return jreturn))
                    (when (<= jcase 33)
                    (JR/invoke ((this :f_state) :f_topDown) :jm_control (JR/invoke this :jm_target (_parameters 0)) (JR/substring _type (JR/i32 (+ (JR/indexOf _type "::Simulate") 10)) (JR/i32 (- (length _type) 3))))
                    (return jreturn))
                    (when (<= jcase 34)
                    (JR/invoke ((this :f_state) :f_platforms) :jm_control (JR/invoke this :jm_target (_parameters 0)) (if (JR/endsWith _type "RightKey") "Right" "Left"))
                    (return jreturn))
                    (when (<= jcase 35)
                    (JR/invoke ((this :f_state) :f_platforms) :jm_setMaximumSpeed (JR/invoke this :jm_target (_parameters 0)) (JR/invoke this :jm_number (_parameters 3)))
                    (return jreturn))
                    (when (<= jcase 36)
                    (JR/invoke ((this :f_state) :f_platforms) :jm_ignoreControls (JR/invoke this :jm_target (_parameters 0)) (JR/invoke this :jm_truth (_parameters 2)))
                    (return jreturn))
                    (when (<= jcase 37)
                    (JR/invoke ((this :f_state) :f_platforms) :jm_jumpThrough (JR/invoke this :jm_target (_parameters 0)) (= "Jumpthru" (JR/invoke this :jm_text (_parameters 2))))
                    (return jreturn))
                    (when (<= jcase 38)
                    (JR/invoke (this :f_variables) :jm_set ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) (_parameters 1) (JR/invoke this :jm_truth (_parameters 2)))
                    (return jreturn))
                    (when (<= jcase 39)
                    (do (def jeach (JR/iterableValues (JR/invoke this :jm_layers (_parameters 1)))) (var jindex 0)
                        (while (< jindex (length jeach)) (var _other (jeach jindex)) (++ jindex)
                            (do
                        (JR/invoke this :jm_separate (JR/invoke this :jm_target (_parameters 0)) _other))))
                    (return jreturn))
                    (when (<= jcase 40)
                    (var _ownerLayer (JR/invoke this :jm_target (_parameters 0)))
                    (var _fieldName (JR/invoke this :jm_indexedPath (_parameters 1)))
                    (var _prefix (if (and (= "+" (_parameters 2)) (JR/invoke (this :f_variables) :jm_has (_ownerLayer :f_gdObject) _fieldName)) (JR/str (JR/invoke (this :f_variables) :jm_get (_ownerLayer :f_gdObject) _fieldName)) ""))
                    (JR/invoke (this :f_variables) :jm_set (_ownerLayer :f_gdObject) _fieldName (string (JR/str _prefix) (JR/str (JR/invoke this :jm_text (_parameters 3)))))
                    (return jreturn))
                    (when (<= jcase 41)
                    (JR/invoke this :jm_assign ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) (_parameters 1) (_parameters 2) (_parameters 3))
                    (return jreturn))
                    (when (<= jcase 42)
                    (return jswitch_label))))
            (if (JR/startsWith _type "PrimitiveDrawing::")
                (do
                (JR/invoke this :jm_draw (JR/substring _type (length "PrimitiveDrawing::")) _parameters)
                (return jreturn)))
            (if (or (or (or (= _type "Montre") (= _type "Cache")) (= _type "Show")) (= _type "Hide"))
                (do
                (JR/invoke (JR/invoke this :jm_target (_parameters 0)) :jm_setVisible (or (= _type "Montre") (= _type "Show")))
                (return jreturn)))
            (var _separator (JR/lastIndexOf _type "::"))
            (if (> _separator 0)
                (do
                (var _member (JR/substring _type (JR/i32 (+ _separator 2))))
                (if (and (JR/startsWith _member "SetProperty") (= (length _parameters) 3))
                    (do
                    (var _behavior (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault (_parameters 1) (_parameters 1))))
                    (var _path (JR/invoke this :jm_propertyPath _behavior (JR/substring _member (length "SetProperty"))))
                    (JR/invoke (this :f_variables) :jm_set ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject) _path (JR/invoke this :jm_truth (_parameters 2)))
                    (return jreturn)))
                (if (and (JR/startsWith _member "SetProperty") (= (length _parameters) 4))
                    (do
                    (var _behavior (JR/str (JR/invoke (this :f_arguments) :jm_getOrDefault (_parameters 1) (_parameters 1))))
                    (var _path (JR/invoke this :jm_propertyPath _behavior (JR/substring _member (length "SetProperty"))))
                    (var _owner ((JR/invoke this :jm_target (_parameters 0)) :f_gdObject))
                    (if (JR/instanceOf (JR/invoke (this :f_variables) :jm_get _owner _path) "String")
                        (do
                        (JR/invoke (this :f_variables) :jm_set _owner _path (JR/invoke this :jm_text (_parameters 3))))
                        (do
                        (JR/invoke this :jm_assign _owner _path (_parameters 2) (_parameters 3))))
                    (return jreturn)))
                (if (and (>= (length _parameters) 4) (= (_parameters 2) "="))
                    (do
                    (var _node (JR/invoke (this :f_game) :jm_extensionNode (string (JR/str (JR/replace _type "::" "__")) "GDNode") (this :f_registry)))
                    (var _objects @[this (JR/invoke this :jm_target (_parameters 0)) (_parameters 1) (JR/invoke this :jm_number (_parameters 3))])
                    (JR/invoke _node :jm_processExtensionParams _objects (JR/tagArray "I" (array/new-filled 4 0)) (JR/tagArray "J" (array/new-filled 4 0)) (JR/tagArray "F" (array/new-filled 4 0.0)))
                    (return jreturn)))))
            (if (JR/startsWith _type (string (JR/str (this :f_extension)) "::"))
                (do
                (JR/invoke this :jm_dispatch _type _parameters)
                (return jreturn)))
            (error (JR/newException "UnsupportedOperationException" (string "Extension action " (JR/str _type)))))))
        
(set jm_setResult (fn jm_setResult [this _expression]
            (set (this :f_result) (JR/invoke this :jm_number _expression))))

(set jproto (table/setproto @{:java-type "Frame" :java-interfaces [] :jm_canContinue jm_canContinue :jm_canContinue_0 jm_canContinue :jm_repetitions jm_repetitions :types_jm_repetitions_1 ["Any" "String" ]  :jm_repetitions_1 jm_repetitions :jm_indexedPath jm_indexedPath :types_jm_indexedPath_1 ["Any" "String" ]  :jm_indexedPath_1 jm_indexedPath :jm_bind jm_bind :types_jm_bind_2 ["Any" "String" "Any" ]  :jm_bind_2 jm_bind :jm_layers jm_layers :types_jm_layers_1 ["Any" "String" ]  :jm_layers_1 jm_layers :jm_snapshot jm_snapshot :types_jm_snapshot_1 ["Any" "String" ]  :jm_snapshot_1 jm_snapshot :jm_select jm_select :types_jm_select_2 ["Any" "String" "GDGameLayer" ]  :jm_select_2 jm_select :jm_collect jm_collect :types_jm_collect_2 ["Any" "String" "ArrayList" ]  :jm_collect_2 jm_collect :jm_countInstances jm_countInstances :types_jm_countInstances_2 ["Any" "String" "BOOLEAN" ]  :jm_countInstances_2 jm_countInstances :jm_childKeys jm_childKeys :types_jm_childKeys_1 ["Any" "String" ]  :jm_childKeys_1 jm_childKeys :jm_bindChild jm_bindChild :types_jm_bindChild_4 ["Any" "String" "String" "String" "String" ]  :jm_bindChild_4 jm_bindChild :jm_animateClones jm_animateClones :jm_animateClones_0 jm_animateClones :jm_snapPointyGrid jm_snapPointyGrid :jm_snapPointyGrid_0 jm_snapPointyGrid :jm_setNoiseFrequency jm_setNoiseFrequency :jm_setNoiseFrequency_0 jm_setNoiseFrequency :jm_readNoiseFrequency jm_readNoiseFrequency :jm_readNoiseFrequency_0 jm_readNoiseFrequency :jm_assign_3 jm_assign_3 :types_jm_assign_3 ["Any" "String" "String" "String" ]  :jm_assign_4 jm_assign_4 :types_jm_assign_4 ["Any" "Any" "String" "String" "String" ]  :jm_firstStep jm_firstStep :types_jm_firstStep_1 ["Any" "String" ]  :jm_firstStep_1 jm_firstStep :jm_timerSeconds jm_timerSeconds :jm_timerSeconds_1 jm_timerSeconds :jm_dispatch jm_dispatch :types_jm_dispatch_2 ["Any" "String" "[String" ]  :jm_dispatch_2 jm_dispatch :jm_condition jm_condition :types_jm_condition_3 ["Any" "String" "BOOLEAN" "[String" ]  :jm_condition_3 jm_condition :jm_truth jm_truth :types_jm_truth_1 ["Any" "String" ]  :jm_truth_1 jm_truth :jm_overlap jm_overlap :types_jm_overlap_2 ["Any" "GDGameLayer" "GDGameLayer" ]  :jm_overlap_2 jm_overlap :jm_collides jm_collides :types_jm_collides_2 ["Any" "String" "String" ]  :jm_collides_2 jm_collides :jm_separate jm_separate :types_jm_separate_2 ["Any" "GDGameLayer" "GDGameLayer" ]  :jm_separate_2 jm_separate :jm_target jm_target :types_jm_target_1 ["Any" "String" ]  :jm_target_1 jm_target :jm_propertyPath jm_propertyPath :types_jm_propertyPath_2 ["Any" "String" "String" ]  :jm_propertyPath_2 jm_propertyPath :jm_defaultValue jm_defaultValue :types_jm_defaultValue_3 ["Any" "String" "String" "String" ]  :jm_defaultValue_3 jm_defaultValue :jm_fieldPath jm_fieldPath :types_jm_fieldPath_1 ["Any" "String" ]  :jm_fieldPath_1 jm_fieldPath :jm_hasBehaviorField jm_hasBehaviorField :types_jm_hasBehaviorField_1 ["Any" "String" ]  :jm_hasBehaviorField_1 jm_hasBehaviorField :jm_behaviorField jm_behaviorField :types_jm_behaviorField_1 ["Any" "String" ]  :jm_behaviorField_1 jm_behaviorField :jm_text jm_text :types_jm_text_1 ["Any" "String" ]  :jm_text_1 jm_text :jm_property jm_property :types_jm_property_1 ["Any" "String" ]  :jm_property_1 jm_property :jm_number jm_number :types_jm_number_1 ["Any" "String" ]  :jm_number_1 jm_number :jm_paintColor jm_paintColor :types_jm_paintColor_3 ["Any" "GDPrimitiveDrawing" "String" "INT" ]  :jm_paintColor_3 jm_paintColor :jm_draw jm_draw :types_jm_draw_2 ["Any" "String" "[String" ]  :jm_draw_2 jm_draw :jm_color jm_color :types_jm_color_1 ["Any" "String" ]  :jm_color_1 jm_color :jm_action jm_action :types_jm_action_3 ["Any" "String" "BOOLEAN" "[String" ]  :jm_action_3 jm_action :jm_setResult jm_setResult :types_jm_setResult_1 ["Any" "String" ]  :jm_setResult_1 jm_setResult} GDInstructionOperands/jproto))

] (eval jform jenv_Frame))
(JR/mergeClass (curenv) jenv_Frame "Frame/")

    
(set jnew_4 (fn jnew_4 [_id _game _registry _names]
    (var this (JR/constructorTable @{:jclass "GDExtensionExpression" :jname "org.allbinary.game.canvas.GDExtensionExpression" :f_game nil :f_registry nil :f_names nil :f_result nil} jproto))
        (JR/initReceiver this GDNode/jproto GDNode/jnew_1 _id)
    
    
    
    (put this :f_result 0)
        (set (this :f_game) _game)
        (set (this :f_names) _names)
        (set (this :f_registry) _registry)
    this))
    
(set jm_processExtensionParams (fn jm_processExtensionParams [this _objects _ints _longs _floats]
    (label jreturn
        (var _frame (Frame/jnew_3 (GDSceneGlobals/jm_current) (this :f_game) (this :f_registry)))
        (if (and (and (not (nil? _objects)) (> (length _objects) 0)) (JR/instanceOf (_objects 0) "HashMap"))
            (do
            (do (def jeach (JR/iterableValues (JR/invoke (_objects 0) :jm_entrySet))) (var jindex 0)
                (while (< jindex (length jeach)) (var _entry (jeach jindex)) (++ jindex)
                    (do
                (if (JR/instanceOf (JR/invoke _entry :jm_getValue) "GDGameLayer")
                    (do
                    (JR/invoke _frame :jm_bind (JR/str (JR/invoke _entry :jm_getKey)) (JR/invoke _entry :jm_getValue)))))))))
        (do
            (var _i 1)
            (while (< (let [jv _i] jv) (length (this :f_names)))
                (do
            (if (and (and (not (nil? _objects)) (< _i (length _objects))) (not (nil? (_objects _i))))
                (do
                (JR/invoke _frame :jm_bind ((this :f_names) _i) (_objects _i)))
                (if (and (not (nil? _ints)) (< _i (length _ints)))
                (do
                (JR/invoke _frame :jm_bind ((this :f_names) _i) (_ints _i))))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (try
            (do
            (if (and (and (not (nil? _objects)) (> (length _objects) 0)) (JR/instanceOf (_objects 0) ""))
                (do
                (do (def jeach (JR/iterableValues (_objects 0))) (var jindex 0)
                    (while (< jindex (length jeach)) (var _entry (jeach jindex)) (++ jindex)
                        (do
                    (JR/invoke _frame :jm_defaultValue (_entry 0) (_entry 1) (_entry 2)))))))
            (JR/invoke this :jm_evaluate _frame)
            (set (this :f_result) (if (_frame :f_hasReturn) (_frame :f_returned) (_frame :f_result)))
            (return jreturn true))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "Exception"))
            (do (var _problem jexception)
            (error (JR/newException "IllegalStateException" _problem))) (propagate jerror jfiber))))))))
    
(set jm_applyTo (fn jm_applyTo [this _caller _layer _defaults]
        (var _args (array/new-filled (length (this :f_names)) nil))
        (set (_args 0) _defaults)
        (set (_args 1) _layer)
        (set (_args 2) (JR/invoke _caller :jm_p 1))
        (do
            (var _i 3)
            (while (< (let [jv _i] jv) (length _args))
                (do
            (var _argument (JR/invoke _caller :jm_p (JR/i32 (- _i 1))))
            (if (JR/invoke this :jm_numericParameter _i)
                (do
                (set (_args _i) (JR/invoke _caller :jm_n (JR/i32 (- _i 1)))))
                (do
                (set (_args _i) _argument))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke this :jm_processExtensionParams _args (JR/tagArray "I" (array/new-filled (length _args) 0)) (JR/tagArray "J" (array/new-filled (length _args) 0)) (JR/tagArray "F" (array/new-filled (length _args) 0.0)))))
    
(set jm_processBehavior (fn jm_processBehavior [this _scene _params _types _index _picks _factories]
        (var _frame (Frame/jnew_3 _scene (this :f_game) (this :f_registry)))
        (var _layers (ArrayList/jnew_0))
        (set (_frame :f_context) _picks)
        (JR/invoke _frame :jm_collect (_params 0) _layers)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (while true
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (and (>= _index 0) (not= _i _index))
                (do
                (break)))
            (if (and (and (> (length _picks) 0) (not (jm_contains _picks _layer))) (jm_hasSelection _picks _layers))
                (do
                (break)))
            (var _args (array/new-filled (length (this :f_names)) nil))
            (set (_args 1) _layer)
            (do
                (var _p 1)
                (while (and (< (let [jv _p] jv) (length _types)) (< (let [jv _p] jv) (length _params)))
                    (do
                (if (and (or (= "objectListOrEmptyIfJustDeclared" (_types _p)) (= "objectList" (_types _p))) (> (length _factories) 0))
                    (do
                    (set (_args (JR/i32 (+ _p 1))) (_factories 0)))
                    (if (= "expression" (_types _p))
                    (do
                    (set (_args (JR/i32 (+ _p 1))) (JR/invoke _frame :jm_number (_params _p))))
                    (do
                    (set (_args (JR/i32 (+ _p 1))) (JR/invoke _frame :jm_text (_params _p)))))))
                    (do (set _p (JR/i32 (+ _p 1))))))
            (if (and (and (= (length _args) (JR/i32 (+ (length _types) 2))) (= "Value" ((this :f_names) (JR/i32 (- (length (this :f_names)) 1))))) (> (length _params) (length _types)))
                (do
                (var _valueIndex (if (= "=" (_params (JR/i32 (- (length _types) 1)))) (length _types) (JR/i32 (+ (length _types) 1))))
                (if (< _valueIndex (length _params))
                    (do
                    (set (_args (JR/i32 (- (length _args) 1))) (JR/invoke _frame :jm_number (_params _valueIndex)))))))
            (JR/invoke this :jm_processExtensionParams _args (JR/tagArray "I" (array/new-filled (length _args) 0)) (JR/tagArray "J" (array/new-filled (length _args) 0)) (JR/tagArray "F" (array/new-filled (length _args) 0.0))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        true))
    
(set jm_contains (fn jm_contains [_picks _layer]
    (label jreturn
        (do (def jeach (JR/iterableValues _picks)) (var jindex 0)
            (while (< jindex (length jeach)) (var _picked (jeach jindex)) (++ jindex)
                (do
            (if (= _picked _layer)
                (do
                (return jreturn true))))))
        (return jreturn false))))
    
(set jm_hasSelection (fn jm_hasSelection [_picks _layers]
    (label jreturn
        (do (def jeach (JR/iterableValues _picks)) (var jindex 0)
            (while (< jindex (length jeach)) (var _picked (jeach jindex)) (++ jindex)
                (do
            (if (JR/invoke _layers :jm_contains _picked)
                (do
                (return jreturn true))))))
        (return jreturn false))))
    
(set jm_initializeBehavior (fn jm_initializeBehavior [this _layers _behavior _defaults]
        (var _variables (((GDSceneGlobals/jm_current) :f_instructions) :f_variables))
        (var _initialized (string (string "__behavior." (JR/str _behavior)) ".__initialized"))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (while true
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (JR/invoke _variables :jm_has (_layer :f_gdObject) _initialized)
                (do
                (break)))
            (var _parameters @[_defaults _layer _behavior])
            (JR/invoke this :jm_processExtensionParams _parameters (JR/tagArray "I" (array/new-filled 3 0)) (JR/tagArray "J" (array/new-filled 3 0)) (JR/tagArray "F" (array/new-filled 3 0.0)))
            (JR/invoke _variables :jm_set (_layer :f_gdObject) _initialized true) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_stepBehavior (fn jm_stepBehavior [this _layers _behavior _defaults]
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke _layers :jm_size))
                (while true
            (var _layer (JR/invoke _layers :jm_get _i))
            (if (not (JR/invoke ((GDSceneGlobals/jm_current) :f_instructions) :jm_enabled _layer _behavior))
                (do
                (break)))
            (var _parameters @[_defaults _layer _behavior])
            (JR/invoke this :jm_processExtensionParams _parameters (JR/tagArray "I" (array/new-filled 3 0)) (JR/tagArray "J" (array/new-filled 3 0)) (JR/tagArray "F" (array/new-filled 3 0.0))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))))
    
(set jm_operatorGetter (fn jm_operatorGetter [this]
        ""))
    
(set jm_numericParameter (fn jm_numericParameter [this _position]
        false))
    
(set jm_evaluate (fn jm_evaluate [this _frame]
        (error (JR/newException "UnsupportedOperationException" "Missing expression body"))))
    
(set jm_getReturnValue (fn jm_getReturnValue [this]
        (this :f_result)))

(set jproto (table/setproto @{:java-type "GDExtensionExpression" :java-interfaces [] :jm_processExtensionParams jm_processExtensionParams :jm_processExtensionParams_4 jm_processExtensionParams :jm_applyTo jm_applyTo :types_jm_applyTo_3 ["Any" "GDInstruction" "GDGameLayer" "[" ]  :jm_applyTo_3 jm_applyTo :jm_processBehavior jm_processBehavior :types_jm_processBehavior_6 ["Any" "GDSceneGlobals" "[String" "[String" "INT" "[GDGameLayer" "GDExtensionObjectList" ]  :jm_processBehavior_6 jm_processBehavior :jm_initializeBehavior jm_initializeBehavior :types_jm_initializeBehavior_3 ["Any" "BasicArrayList" "String" "[" ]  :jm_initializeBehavior_3 jm_initializeBehavior :jm_stepBehavior jm_stepBehavior :types_jm_stepBehavior_3 ["Any" "BasicArrayList" "String" "[" ]  :jm_stepBehavior_3 jm_stepBehavior :jm_operatorGetter jm_operatorGetter :jm_operatorGetter_0 jm_operatorGetter :jm_numericParameter jm_numericParameter :jm_numericParameter_1 jm_numericParameter :jm_evaluate jm_evaluate :types_jm_evaluate_1 ["Any" "Frame" ]  :jm_evaluate_1 jm_evaluate :jm_getReturnValue jm_getReturnValue :jm_getReturnValue_0 jm_getReturnValue} GDNode/jproto))


