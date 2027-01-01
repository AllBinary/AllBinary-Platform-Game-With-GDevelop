# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FileSystem/jm_PathDelimiter [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileSystem" "jm_PathDelimiter" args))
(defn- FileSystem/jm_UserHomePath [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileSystem" "jm_UserHomePath" args))
(defn- FileSystem/jm_DirectoryName [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileSystem" "jm_DirectoryName" args))
(defn- FileSystem/jm_ExtensionName [& args] (JR/call jfile "../../../../org/allbinary/logic/io/file/FileSystem" "jm_ExtensionName" args))
(import ../../../../java/lang/reflect/Array :as Array)
(import ../../../../java/text/NumberFormat :as NumberFormat)
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/HashMap :as HashMap)
(defn- GDRichText/jm_rgb [& args] (JR/call jfile "../../../../org/allbinary/game/layer/GDRichText" "jm_rgb" args))
(defn- GDUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Character :as Character)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/StringBuilder :as StringBuilder)
(import ../../../../java/lang/Math :as Math)
(defn- GDDialogueBox/jstatic_EMPTY [& args] (JR/call jfile "./GDDialogueBox" "jstatic_EMPTY" args))
(defn- GDCharacterSelector/jstatic_EMPTY [& args] (JR/call jfile "./GDCharacterSelector" "jstatic_EMPTY" args))
(defn- GDDirectories/jm_getInstance [& args] (JR/call jfile "./GDDirectories" "jm_getInstance" args))
(defn- GDRecolorizer/Hsl/jnew_1 [& args] (JR/call jfile "./GDRecolorizer" "Hsl/jnew_1" args))
(defn- GDInstruction/jm_tintColor [& args] (JR/call jfile "./GDInstruction" "jm_tintColor" args))
(defn- GDLinkedGrid/jstatic_DISTANCE [& args] (JR/call jfile "./GDLinkedGrid" "jstatic_DISTANCE" args))
(defn- GDWeaponHud/jstatic_EMPTY [& args] (JR/call jfile "./GDWeaponHud" "jstatic_EMPTY" args))
(defn- GDUpgradePicker/jstatic_EMPTY [& args] (JR/call jfile "./GDUpgradePicker" "jstatic_EMPTY" args))

# Resolve operands against the selected instance and the generated scene and game globals. 
# Java class GDInstructionOperands
(var jproto nil)
(var jcell_RANKS_PER_SUIT :jnone)
(var jstatic_RANKS_PER_SUIT nil)
(var jsetstatic_RANKS_PER_SUIT nil)
(var jcell_SUITS :jnone)
(var jstatic_SUITS nil)
(var jsetstatic_SUITS nil)
(var jcell_GRID_NEIGHBORS :jnone)
(var jstatic_GRID_NEIGHBORS nil)
(var jsetstatic_GRID_NEIGHBORS nil)
(var jcell_NO_FILTERS :jnone)
(var jstatic_NO_FILTERS nil)
(var jsetstatic_NO_FILTERS nil)
(var jnew_2 nil)
(var jm_cardColor nil)
(var jm_cardId nil)
(var jm_setCardId nil)
(var jm_cardNumber nil)
(var jm_checkCard nil)
(var jm_sourceLayer nil)
(var jm_addPositionFilter nil)
(var jm_pickedCount nil)
(var jm_countInstances nil)
(var jm_collect nil)
(var jm_copyGridFields nil)
(var jm_collectScene nil)
(var jm_owner nil)
(var jm_unquote nil)
(var jm_compare nil)
(var jm_expressionProperty nil)
(var jm_halfExtent nil)
(var jm_edgeCoordinate nil)
(var jm_movingCenter nil)
(var jm_distanceToClosestEdge nil)
(var jm_rectangleObjects nil)
(var jm_property nil)
(var jm_operator nil)
(var jm_term nil)
(var jm_path nil)
(var jm_scope nil)
(var jm_stringValue nil)
(var jm_variableText nil)
(var jm_channel nil)
(var jm_rgbMean nil)
(var jm_hslToRgb nil)
(var jm_cameraLayer nil)
(var jm_structurePath nil)
(var jm_objectText nil)
(var jm_choose nil)
(var jm_parseChoice nil)
(var jm_digits nil)
(var jm_text nil)
(var jm_numericVariable nil)
(var jm_behaviorValue nil)
(var jm_groupCenter nil)
(var jm_betweenPositions nil)
(var jm_number nil)
(JR/aliasClass (curenv) "GDInstructionOperands/")
(var PositionFilter/jproto nil)
(var PositionFilter/jnew_5 nil)

# Java member class PositionFilter
(def- jenv_PositionFilter (make-env (curenv)))
(each jform '[
# Java class PositionFilter
(var jproto nil)
(var jnew_5 nil)

        
(set jnew_5 (fn jnew_5 [_target _horizontal _op _threshold _inverted]
    (var this (JR/constructorTable @{:jclass "PositionFilter" :jname "org.allbinary.game.canvas.PositionFilter" :f_target nil :f_horizontal false :f_op nil :f_threshold nil :f_inverted false} jproto))
        
        
        
        
        
            (set (this :f_target) _target)
            (set (this :f_horizontal) _horizontal)
            (set (this :f_op) _op)
            (set (this :f_threshold) _threshold)
            (set (this :f_inverted) _inverted)
    this))

(set jproto @{:java-type "PositionFilter" :java-interfaces [] })

] (eval jform jenv_PositionFilter))
(JR/mergeClass (curenv) jenv_PositionFilter "PositionFilter/")

(set jstatic_RANKS_PER_SUIT (fn jstatic_RANKS_PER_SUIT []
  (when (= jcell_RANKS_PER_SUIT :jnone) (set jcell_RANKS_PER_SUIT 13))
  jcell_RANKS_PER_SUIT))
(set jsetstatic_RANKS_PER_SUIT (fn jsetstatic_RANKS_PER_SUIT [value] (set jcell_RANKS_PER_SUIT value)))

(set jstatic_SUITS (fn jstatic_SUITS []
  (when (= jcell_SUITS :jnone) (set jcell_SUITS 4))
  jcell_SUITS))
(set jsetstatic_SUITS (fn jsetstatic_SUITS [value] (set jcell_SUITS value)))

(set jstatic_GRID_NEIGHBORS (fn jstatic_GRID_NEIGHBORS []
  (when (= jcell_GRID_NEIGHBORS :jnone) (set jcell_GRID_NEIGHBORS "__Minesweeper.Neighbors"))
  jcell_GRID_NEIGHBORS))
(set jsetstatic_GRID_NEIGHBORS (fn jsetstatic_GRID_NEIGHBORS [value] (set jcell_GRID_NEIGHBORS value)))

(set jstatic_NO_FILTERS (fn jstatic_NO_FILTERS []
  (when (= jcell_NO_FILTERS :jnone) (set jcell_NO_FILTERS (JR/tagArray "I" (array/new-filled 0 0))))
  jcell_NO_FILTERS))
(set jsetstatic_NO_FILTERS (fn jsetstatic_NO_FILTERS [value] (set jcell_NO_FILTERS value)))

    
(set jm_cardColor (fn jm_cardColor [_id]
        (if (<= _id (JR/i32 (- (JR/i32 (* 2 (jstatic_RANKS_PER_SUIT))) 1))) "Red" "Black")))
    
(set jm_cardId (fn jm_cardId [this _layer _behavior]
        (var _path (string (string "__behavior." (JR/str _behavior)) ".CardId"))
        (if (not (JR/invoke (this :f_variables) :jm_has (_layer :f_gdObject) _path))
            (do
            (break 0)))
        (break (JR/invoke this :jm_numericVariable (_layer :f_gdObject) _path))))
    
(set jm_setCardId (fn jm_setCardId [this _layer _behavior _id]
        (JR/invoke (this :f_variables) :jm_set (_layer :f_gdObject) (string (string "__behavior." (JR/str _behavior)) ".CardId") _id)))
    
(set jm_cardNumber (fn jm_cardNumber [_id _member]
        (if (= "Value" _member)
            (do
            (break (% _id (jstatic_RANKS_PER_SUIT)))))
        (if (= "SuiteId" _member)
            (do
            (break (math/floor (/ _id (jstatic_RANKS_PER_SUIT))))))
        (if (= "Id" _member)
            (do
            (break _id)))
        (error (JR/newException "IllegalArgumentException" (string "Unknown card property " (JR/str _member))))))
    
(set jm_checkCard (fn jm_checkCard [this _layer _type _behavior _expression]
        (var _id (JR/invoke this :jm_cardId _layer _behavior))
        (if (JR/endsWith _type "::CheckColor")
            (do
            (break (= (jm_cardColor _id) (JR/invoke this :jm_text _expression)))))
        (break (= (jm_cardNumber _id (JR/substring _type (JR/i32 (+ (JR/lastIndexOf _type "::Check") 7)))) (JR/invoke this :jm_number _expression)))))
    
(set jm_sourceLayer (fn jm_sourceLayer [this _candidates]
    (label jreturn
        (if (this :f_pointerSource)
            (do
            (do (def jeach (JR/iterableValues _candidates)) (var jindex 0)
                (while (< jindex (length jeach)) (var _candidate (jeach jindex)) (++ jindex)
                    (do
                (if (JR/invoke (this :f_state) :jm_overPointer _candidate (JR/invoke (this :f_util) :jm_MouseX) (JR/invoke (this :f_util) :jm_MouseY))
                    (do
                    (return jreturn _candidate))))))))
        (if (and (>= (this :f_nearestNode) 0) (JR/invoke ((this :f_state) :f_nearestByNode) :jm_containsKey (this :f_nearestNode)))
            (do
            (var _nearest (JR/invoke ((this :f_state) :f_nearestByNode) :jm_get (this :f_nearestNode)))
            (if (JR/invoke _candidates :jm_contains _nearest)
                (do
                (return jreturn _nearest)))))
        (if (and (< (this :f_selected) (JR/invoke (this :f_selection) :jm_size)) (JR/invoke _candidates :jm_contains (JR/invoke (this :f_selection) :jm_get (this :f_selected))))
            (do
            (return jreturn (JR/invoke (this :f_selection) :jm_get (this :f_selected)))))
        (do (def jeach (JR/iterableValues (this :f_context))) (var jindex 0)
            (while (< jindex (length jeach)) (var _candidate (jeach jindex)) (++ jindex)
                (do
            (if (and (not (nil? _candidate)) (JR/invoke _candidates :jm_contains _candidate))
                (do
                (return jreturn _candidate))))))
        (return jreturn (JR/invoke _candidates :jm_get 0)))))
    
(set jm_addPositionFilter (fn jm_addPositionFilter [this _target _horizontal _op _threshold _inverted]
        (JR/invoke (this :f_positionFilters) :jm_add (PositionFilter/jnew_5 _target _horizontal _op _threshold _inverted))))
    
(set jm_pickedCount (fn jm_pickedCount [this _target _candidates]
    (label jreturn
        (if (JR/invoke (this :f_positionFilters) :jm_isEmpty)
            (do
            (return jreturn (JR/invoke _candidates :jm_size))))
        (var _count 0)
        (do (def jeach (JR/iterableValues _candidates)) (var jindex 0)
            (while (< jindex (length jeach)) (var _candidate (jeach jindex)) (++ jindex)
                (do
            (var _picked true)
            (do (def jeach (JR/iterableValues (this :f_positionFilters))) (var jindex 0) (var jbreak false)
                (while (and (not jbreak) (< jindex (length jeach))) (var _filter (jeach jindex)) (++ jindex)
                    (while true
                (if (= (_filter :f_target) _target)
                    (do
                    (var _position (if (_filter :f_horizontal) (JR/invoke (_candidate :f_gdObject) :jm_X) (JR/invoke (_candidate :f_gdObject) :jm_Y)))
                    (if (= (_filter :f_inverted) (jm_compare _position (_filter :f_op) (JR/invoke this :jm_number (_filter :f_threshold))))
                        (do
                        (set _picked false)
                        (do (set jbreak true) (break)))))) (break))))
            (if _picked
                (do
                (set _count (JR/i32 (+ _count 1))))))))
        (return jreturn _count))))
    
(set jm_countInstances (fn jm_countInstances [this _target _picked]
        (if _picked
            (do
            (JR/invoke this :jm_collect _target (this :f_countLayers)))
            (do
            (JR/invoke this :jm_collectScene _target (this :f_countLayers))))
        (if _picked (JR/invoke this :jm_pickedCount _target (this :f_countLayers)) (JR/invoke (this :f_countLayers) :jm_size))))
    
(set jnew_2 (fn jnew_2 [_scene _game]
    (var this (JR/constructorTable @{:jclass "GDInstructionOperands" :jname "org.allbinary.game.canvas.GDInstructionOperands" :f_scene nil :f_game nil :f_state nil :f_variables nil :f_util nil :f_arguments nil :f_selection nil :f_other nil :f_context nil :f_selected 0 :f_nearestNode 0 :f_instanceFilters nil :f_pointerSource false :f_pointerSelection nil :f_countLayers nil :f_positionFilters nil :f_pointOffsetX 0 :f_pointOffsetY 0} jproto))
    
    
    
    
    (put this :f_util (GDUtil/jm_getInstance))
    (put this :f_arguments (HashMap/jnew_0))
    (put this :f_selection (ArrayList/jnew_0))
    (put this :f_other (ArrayList/jnew_0))
    (put this :f_context (array/new-filled 0 nil))
    
    (put this :f_nearestNode (JR/i32 (- 1)))
    (put this :f_instanceFilters (jstatic_NO_FILTERS))
    
    (put this :f_pointerSelection "")
    (put this :f_countLayers (ArrayList/jnew_0))
    (put this :f_positionFilters (ArrayList/jnew_0))
    
    
        (set (this :f_scene) _scene)
        (set (this :f_game) _game)
        (set (this :f_state) (_scene :f_instructions))
        (set (this :f_variables) ((this :f_state) :f_variables))
    this))
    
(set jm_collect (fn jm_collect [this _name _list]
        (JR/invoke this :jm_collectScene _name _list)
        (if (and (not (= (this :f_pointerSelection) "")) (= (this :f_pointerSelection) _name))
            (do
            (do
                (var _n (JR/i32 (- (JR/invoke _list :jm_size) 1)))
                (while (>= (let [jv _n] jv) 0)
                    (do
                (if (not (JR/invoke (this :f_state) :jm_overPointer (JR/invoke _list :jm_get _n) (JR/invoke (this :f_util) :jm_MouseX) (JR/invoke (this :f_util) :jm_MouseY)))
                    (do
                    (JR/invoke _list :jm_remove _n))))
                    (do (set _n (JR/i32 (- _n 1))))))))
        (do (def jeach (JR/iterableValues (this :f_instanceFilters))) (var jindex 0)
            (while (< jindex (length jeach)) (var _node (jeach jindex)) (++ jindex)
                (do
            (JR/invoke (JR/invoke (this :f_state) :jm_picks _node) :jm_restrict _list))))))
    
(set jm_copyGridFields (fn jm_copyGridFields [this _source _target _fields]
    (label jreturn
        (if (or (or (or (nil? _source) (nil? _target)) (JR/invoke _source :jm_isDestroyed)) (JR/invoke _target :jm_isDestroyed))
            (do
            (return jreturn false)))
        (do (def jeach (JR/iterableValues _fields)) (var jindex 0)
            (while (< jindex (length jeach)) (var _field (jeach jindex)) (++ jindex)
                (while true
            (if (not (= ((_source :f_gdObject) :f_name) (_field 0)))
                (do
                (break)))
            (var _path (_field 1))
            (var _value (if (JR/invoke (this :f_variables) :jm_has (_source :f_gdObject) _path) (JR/invoke (this :f_variables) :jm_get (_source :f_gdObject) _path) (_field 2)))
            (JR/invoke (this :f_variables) :jm_set (_target :f_gdObject) _path _value) (break))))
        (return jreturn true))))
    
(set jm_collectScene (fn jm_collectScene [this _name _list]
        (JR/invoke _list :jm_clear)
        (if (JR/invoke ((this :f_state) :f_releasedGroups) :jm_containsKey _name)
            (do
            (var _picked (JR/invoke ((this :f_state) :f_releasedGroups) :jm_get _name))
            (if (not (JR/invoke _picked :jm_isDestroyed))
                (do
                (JR/invoke _list :jm_add _picked)))
            (break)))
        (JR/invoke (this :f_variables) :jm_collect (this :f_scene) _name _list)
        (if (JR/invoke _list :jm_isEmpty)
            (do
            (JR/invoke (this :f_variables) :jm_collect (this :f_game) _name _list)))))
    
(set jm_owner (fn jm_owner [this _path]
        (var _dot (JR/indexOf _path (get "." 0)))
        (var _bracket (JR/indexOf _path (get "[" 0)))
        (var _end (if (< _bracket 0) _dot (if (< _dot 0) _bracket (min _dot _bracket))))
        (var _root (if (< _end 0) _path (JR/substring _path 0 _end)))
        (if (and (not (JR/invoke (this :f_variables) :jm_has (this :f_scene) _root)) (JR/invoke (this :f_variables) :jm_has (this :f_game) _root))
            (do
            (break (this :f_game))))
        (break (this :f_scene))))
    
(set jm_unquote (fn jm_unquote [_value]
    (label jreturn
        (if (and (and (>= (length _value) 2) (JR/startsWith _value "\"")) (JR/endsWith _value "\""))
            (do
            (var _literal (JR/substring _value 1 (JR/i32 (- (length _value) 1))))
            (if (< (JR/indexOf _literal (get "\\" 0)) 0)
                (do
                (return jreturn _literal)))
            (var _text (StringBuilder/jnew_0))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (length _literal))
                    (do
                (var _ch (get _literal _i))
                (if (and (= _ch (get "\\" 0)) (< (JR/i32 (+ _i 1)) (length _literal)))
                    (do
                    (var _escaped (get _literal (let [jv (set _i (JR/i32 (+ _i 1)))] jv)))
                    (if (and (not= _escaped (get "\\" 0)) (not= _escaped 34))
                        (do
                        (JR/invoke _text :jm_append (JR/charString (get "\\" 0)))))
                    (JR/invoke _text :jm_append (JR/charString _escaped)))
                    (do
                    (JR/invoke _text :jm_append (JR/charString _ch)))))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (return jreturn (JR/invoke _text :jm_toString))))
        (return jreturn _value))))
    
(set jm_compare (fn jm_compare [_left _op _right]
    (label jreturn
        (do (def jswitch _op)
            (cond
                (or (= jswitch "=") (= jswitch "==")) (do
                (return jreturn (= _left _right)))
                (or (= jswitch "!=") (= jswitch "<>")) (do
                (return jreturn (not= _left _right)))
                (or (= jswitch "<")) (do
                (return jreturn (< _left _right)))
                (or (= jswitch "<=")) (do
                (return jreturn (<= _left _right)))
                (or (= jswitch ">")) (do
                (return jreturn (> _left _right)))
                (or (= jswitch ">=")) (do
                (return jreturn (>= _left _right)))
                (do
                (error (JR/newException "IllegalArgumentException" (string "Comparison " (JR/str _op))))))))))
    
(set jm_expressionProperty (fn jm_expressionProperty [this _anyType _name]
        (jm_property _anyType _name)))
    
(set jm_halfExtent (fn jm_halfExtent [_anyType _horizontal]
        (var _width (if _horizontal (_anyType :f_width) (_anyType :f_height)))
        (var _height (if _horizontal (_anyType :f_height) (_anyType :f_width)))
        (var _angle (% (JR/invoke _anyType :jm_Angle) 180))
        (if (= _angle 0)
            (do
            (break (* _width 0.5))))
        (if (= (JR/i32 (math/abs _angle)) 90)
            (do
            (break (* _height 0.5))))
        (var _radians (* _angle (/ math/pi 180)))
        (break (* (+ (* (math/abs (math/cos _radians)) _width) (* (math/abs (math/sin _radians)) _height)) 0.5))))
    
(set jm_edgeCoordinate (fn jm_edgeCoordinate [_layer _side]
        (var _horizontal (or (= "BoundingBoxLeft" _side) (= "BoundingBoxRight" _side)))
        (JR/i32 (- (jm_property (_layer :f_gdObject) _side) (if _horizontal (JR/invoke _layer :jm_spriteOriginX) (JR/invoke _layer :jm_spriteOriginY))))))
    
(set jm_movingCenter (fn jm_movingCenter [_layer _horizontal]
        (var _origin (if _horizontal (JR/invoke _layer :jm_spriteOriginX) (JR/invoke _layer :jm_spriteOriginY)))
        (if (= _origin 0)
            (do
            (break (jm_property (_layer :f_gdObject) (if _horizontal "BoundingBoxCenterX" "BoundingBoxCenterY")))))
        (break (- (if _horizontal (+ (JR/invoke (_layer :f_gdObject) :jm_X) (* ((_layer :f_gdObject) :f_width) 0.5)) (+ (JR/invoke (_layer :f_gdObject) :jm_Y) (* ((_layer :f_gdObject) :f_height) 0.5))) _origin))))
    
(set jm_distanceToClosestEdge (fn jm_distanceToClosestEdge [_center _moving]
        (var _x (jm_movingCenter _moving true))
        (var _y (jm_movingCenter _moving false))
        (var _left (jm_edgeCoordinate _center "BoundingBoxLeft"))
        (var _right (jm_edgeCoordinate _center "BoundingBoxRight"))
        (var _top (jm_edgeCoordinate _center "BoundingBoxTop"))
        (var _bottom (jm_edgeCoordinate _center "BoundingBoxBottom"))
        (if (and (and (and (>= _x _left) (<= _x _right)) (>= _y _top)) (<= _y _bottom))
            (do
            (break (min (min (- _x _left) (- _right _x)) (min (- _y _top) (- _bottom _y))))))
        (break (JR/math_hypot (- _x (max _left (min _right _x))) (- _y (max _top (min _bottom _y)))))))
    
(set jm_rectangleObjects (fn jm_rectangleObjects [this _name]
        (if (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get _name) "GDGameLayer")
            (do
            (JR/invoke (this :f_other) :jm_clear)
            (JR/invoke (this :f_other) :jm_add (JR/invoke (this :f_arguments) :jm_get _name)))
            (do
            (JR/invoke this :jm_collect _name (this :f_other))))))
    
(set jm_property (fn jm_property [_anyType _name]
    (label jreturn
        (do (def jswitch _name)
            (cond
                (or (= jswitch "Opacity")) (do
                (return jreturn (_anyType :f_opacity)))
                (or (= jswitch "CurrentTime")) (do
                (return jreturn (JR/invoke (_anyType :f_video) :jm_time)))
                (or (= jswitch "Duration")) (do
                (return jreturn (JR/invoke (_anyType :f_video) :jm_duration)))
                (or (= jswitch "Volume")) (do
                (return jreturn (JR/invoke (_anyType :f_video) :jm_volume)))
                (or (= jswitch "PlaybackSpeed")) (do
                (return jreturn 1))
                (or (= jswitch "Width")) (do
                (return jreturn (_anyType :f_width)))
                (or (= jswitch "Height")) (do
                (return jreturn (_anyType :f_height)))
                (or (= jswitch "X")) (do
                (return jreturn (JR/invoke _anyType :jm_X)))
                (or (= jswitch "Y")) (do
                (return jreturn (JR/invoke _anyType :jm_Y)))
                (or (= jswitch "BoundingBoxLeft")) (do
                (return jreturn (- (+ (JR/invoke _anyType :jm_X) (* (_anyType :f_width) 0.5)) (jm_halfExtent _anyType true))))
                (or (= jswitch "BoundingBoxTop")) (do
                (return jreturn (- (+ (JR/invoke _anyType :jm_Y) (* (_anyType :f_height) 0.5)) (jm_halfExtent _anyType false))))
                (or (= jswitch "CenterX") (= jswitch "BoundingBoxCenterX")) (do
                (return jreturn (+ (JR/invoke _anyType :jm_X) (* (_anyType :f_width) (- 0.5 (_anyType :f_maskAnchorX))))))
                (or (= jswitch "CenterY") (= jswitch "BoundingBoxCenterY")) (do
                (return jreturn (+ (JR/invoke _anyType :jm_Y) (* (_anyType :f_height) (- 0.5 (_anyType :f_maskAnchorY))))))
                (or (= jswitch "BoundingBoxRight")) (do
                (return jreturn (JR/add (+ (JR/invoke _anyType :jm_X) (* (_anyType :f_width) 0.5)) (jm_halfExtent _anyType true) false)))
                (or (= jswitch "BoundingBoxBottom")) (do
                (return jreturn (JR/add (+ (JR/invoke _anyType :jm_Y) (* (_anyType :f_height) 0.5)) (jm_halfExtent _anyType false) false)))
                (or (= jswitch "Animation")) (do
                (return jreturn (_anyType :f_animation)))
                (or (= jswitch "AnimationSpeedScale")) (do
                (return jreturn (_anyType :f_timeScale)))
                (or (= jswitch "SpineObject::Animation") (= jswitch "SpineObject::SpineObject::Animation")) (do
                (return jreturn (_anyType :f_animationMixingDuration)))
                (or (= jswitch "ZOrder")) (do
                (return jreturn (JR/i32 (- (_anyType :f_zOrder) (_anyType :f_placementDepthBase)))))
                (or (= jswitch "Direction")) (do
                (return jreturn (JR/invoke _anyType :jm_directionOrAngle)))
                (or (= jswitch "ScaleX")) (do
                (return jreturn (_anyType :f_scaleX)))
                (or (= jswitch "ScaleY")) (do
                (return jreturn (_anyType :f_scaleY)))
                (or (= jswitch "Angle")) (do
                (return jreturn (JR/invoke _anyType :jm_Angle)))
                (do
                (error (JR/newException "IllegalArgumentException" (string "Object property " (JR/str _name))))))))))
    
(set jm_operator (fn jm_operator [_expression _operators]
        (var _depth 0)
        (var _last (JR/i32 (- 1)))
        (var _quoted false)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (length _expression))
                (while true
            (var _ch (get _expression _i))
            (if (and _quoted (= _ch (get "\\" 0)))
                (do
                (set _i (JR/i32 (+ _i 1)))
                (break)))
            (if (= _ch 34)
                (do
                (set _quoted (not _quoted))))
            (if _quoted
                (do
                (break)))
            (if (or (= _ch (get "(" 0)) (= _ch (get "[" 0)))
                (do
                (set _depth (JR/i32 (+ _depth 1)))))
            (if (or (= _ch (get ")" 0)) (= _ch (get "]" 0)))
                (do
                (set _depth (JR/i32 (- _depth 1)))))
            (if (< _depth 0)
                (do
                (error (JR/newException "IllegalArgumentException" (string "Unbalanced expression " (JR/str _expression))))))
            (if (and (= _depth 0) (>= (JR/indexOf _operators _ch) 0))
                (do
                (var _previous (JR/i32 (- _i 1)))
                (do
                    (while (and (>= _previous 0) (Character/jm_isWhitespace (get _expression _previous)))
                        (do
                    (set _previous (JR/i32 (- _previous 1))))))
                (if (or (< _previous 0) (>= (JR/indexOf "+-*/(" (get _expression _previous)) 0))
                    (do
                    (break)))
                (if (and (and (and (> _previous 0) (>= (JR/indexOf "eE" (get _expression _previous)) 0)) (Character/jm_isDigit (get _expression (JR/i32 (- _previous 1))))) (or (= _ch (get "+" 0)) (= _ch (get "-" 0))))
                    (do
                    (break)))
                (set _last _i))) (break))
                (do (set _i (JR/i32 (+ _i 1))))))
        (if (or (not= _depth 0) _quoted)
            (do
            (error (JR/newException "IllegalArgumentException" (string "Unbalanced expression " (JR/str _expression))))))
        _last))
    
(set jm_term (fn jm_term [_value]
        (var _term (JR/trim _value))
        (if (JR/startsWith _term "this.gdUtil.")
            (do
            (break (JR/substring _term (length "this.gdUtil.")))))
        (if (JR/startsWith _term "gdUtil.")
            (do
            (break (JR/substring _term (length "gdUtil.")))))
        (break _term)))
    
(set jm_path (fn jm_path [_value]
        (var _name (JR/trim _value))
        (if (JR/startsWith _name "this.globals.")
            (do
            (break (JR/substring _name (length "this.globals.")))))
        (if (JR/startsWith _name "this.gameGlobals.")
            (do
            (break (JR/substring _name (length "this.gameGlobals.")))))
        (if (JR/startsWith _name "globals.")
            (do
            (break (JR/substring _name (length "globals.")))))
        (if (JR/startsWith _name "gameGlobals.")
            (do
            (break (JR/substring _name (length "gameGlobals.")))))
        (if (JR/startsWith _name "this.")
            (do
            (break (JR/substring _name (length "this.")))))
        (break _name)))
    
(set jm_scope (fn jm_scope [this _expression]
        (if (or (JR/startsWith _expression "this.gameGlobals.") (JR/startsWith _expression "gameGlobals."))
            (do
            (break (this :f_game))))
        (if (or (JR/startsWith _expression "this.") (JR/startsWith _expression "globals."))
            (do
            (break (this :f_scene))))
        (break (JR/invoke this :jm_owner _expression))))
    
(set jm_stringValue (fn jm_stringValue [_value]
        (if (JR/instanceOf _value "Number")
            (do
            (var _number _value)
            (if (= (JR/invoke _number :jm_doubleValue) (JR/l2d (JR/invoke _number :jm_longValue)))
                (do
                (break (JR/str (JR/invoke _number :jm_longValue)))))))
        (break (JR/str _value))))
    
(set jm_variableText (fn jm_variableText [this _owner _path]
        (var _open (JR/indexOf _path (get "[" 0)))
        (if (and (and (> _open 0) (JR/endsWith _path "]")) (not (JR/contains _path "][")))
            (do
            (var _base (JR/substring _path 0 _open))
            (if (JR/invoke (this :f_variables) :jm_has _owner _base)
                (do
                (var _array (JR/invoke (this :f_variables) :jm_get _owner _base))
                (if (JR/invoke (JR/classOf _array) :jm_isArray)
                    (do
                    (var _index (JR/d2i (JR/invoke this :jm_number (JR/substring _path (JR/i32 (+ _open 1)) (JR/i32 (- (length _path) 1))))))
                    (if (or (< _index 0) (>= _index (Array/jm_getLength _array)))
                        (do
                        (break "")))
                    (break (jm_stringValue (Array/jm_get _array _index)))))))))
        (if (not (JR/invoke (this :f_variables) :jm_has _owner _path))
            (do
            (break "")))
        (break (jm_stringValue (JR/invoke (this :f_variables) :jm_get _owner _path)))))
    
(set jm_channel (fn jm_channel [_hue _saturation _lightness _offset]
        (var _k (% (+ _offset (/ _hue 30)) 12))
        (var _amplitude (* _saturation (min _lightness (- 1 _lightness))))
        (var _factor (max (JR/i32 (- 1)) (min 1 (min (- _k 3) (- 9 _k)))))
        (JR/l2i (JR/javaRound (* 255 (- _lightness (* _amplitude _factor))) false))))
    
(set jm_rgbMean (fn jm_rgbMean [this _arguments]
        (var _last (jm_operator _arguments ","))
        (var _first (jm_operator (JR/substring _arguments 0 _last) ","))
        (var _low (GDRichText/jm_rgb (JR/invoke this :jm_text (JR/substring _arguments 0 _first))))
        (var _high (GDRichText/jm_rgb (JR/invoke this :jm_text (JR/substring _arguments (JR/i32 (+ _first 1)) _last))))
        (var _ratio (JR/invoke this :jm_number (JR/substring _arguments (JR/i32 (+ _last 1)))))
        (var _color (StringBuilder/jnew_0))
        (do
            (var _shift 16)
            (while (>= (let [jv _shift] jv) 0)
                (do
            (if (< _shift 16)
                (do
                (JR/invoke _color :jm_append (JR/charString (get ";" 0)))))
            (var _a (JR/bitAnd (JR/urshift _low _shift) 255))
            (var _b (JR/bitAnd (JR/urshift _high _shift) 255))
            (JR/invoke _color :jm_append (max 0 (min 255 (JR/l2i (JR/javaRound (+ _a (* _ratio (JR/i32 (- _b _a)))) false))))))
                (do (set _shift (JR/i32 (- _shift 8))))))
        (JR/invoke _color :jm_toString)))
    
(set jm_hslToRgb (fn jm_hslToRgb [this _arguments]
        (var _last (jm_operator _arguments ","))
        (if (<= _last 0)
            (do
            (error (JR/newException "IllegalArgumentException" "Expected HSL components"))))
        (var _first (jm_operator (JR/substring _arguments 0 _last) ","))
        (if (or (<= _first 0) (>= (jm_operator (JR/substring _arguments 0 _first) ",") 0))
            (do
            (error (JR/newException "IllegalArgumentException" "Expected three HSL components"))))
        (var _hue (% (+ (% (JR/invoke this :jm_number (JR/substring _arguments 0 _first)) 360) 360) 360))
        (var _saturation (/ (max 0 (min 100 (JR/invoke this :jm_number (JR/substring _arguments (JR/i32 (+ _first 1)) _last)))) 100))
        (var _lightness (/ (max 0 (min 100 (JR/invoke this :jm_number (JR/substring _arguments (JR/i32 (+ _last 1)))))) 100))
        (string (string (string (string (JR/str (jm_channel _hue _saturation _lightness 0)) ";") (JR/str (jm_channel _hue _saturation _lightness 8))) ";") (JR/str (jm_channel _hue _saturation _lightness 4)))))
    
(set jm_cameraLayer (fn jm_cameraLayer [this _arguments]
        (var _comma (jm_operator _arguments ","))
        (JR/invoke this :jm_text (if (< _comma 0) _arguments (JR/substring _arguments 0 _comma)))))
    
(set jm_structurePath (fn jm_structurePath [this _raw]
    (label jreturn
        (var _path (jm_path _raw))
        (var _result (StringBuilder/jnew_0))
        (var _start 0)
        (var _open (JR/indexOf _path (get "[" 0)))
        (do
            (while (>= _open 0)
                (do
            (var _end (JR/indexOf _path (get "]" 0) _open))
            (if (= _end (JR/i32 (- 1)))
                (do
                (return jreturn _path)))
            (var _identifier (JR/substring _path (JR/i32 (+ _open 1)) _end))
            (var _base (JR/substring _path 0 _open))
            (var _arrayOwner (JR/invoke this :jm_owner _base))
            (if (and (and (= _start 0) (JR/invoke (this :f_variables) :jm_has _arrayOwner _base)) (JR/invoke (JR/classOf (JR/invoke (this :f_variables) :jm_get _arrayOwner _base)) :jm_isArray))
                (do
                (JR/invoke (JR/invoke (JR/invoke _result :jm_append _base) :jm_append (JR/charString (get "." 0))) :jm_append (JR/d2i (JR/invoke this :jm_number _identifier))))
                (if (and (> (JR/indexOf _identifier (get "." 0)) 0) (not (JR/startsWith _identifier "\"")))
                (do
                (JR/invoke (JR/invoke (JR/invoke _result :jm_append _path _start _open) :jm_append (JR/charString (get "." 0))) :jm_append (JR/invoke this :jm_text _identifier)))
                (if (JR/invoke (this :f_arguments) :jm_containsKey _identifier)
                (do
                (JR/invoke (JR/invoke (JR/invoke _result :jm_append _path _start _open) :jm_append (JR/charString (get "." 0))) :jm_append (JR/invoke (this :f_arguments) :jm_get _identifier)))
                (if (or (JR/startsWith _identifier "\"") (JR/endsWith _identifier ")"))
                (do
                (JR/invoke (JR/invoke (JR/invoke _result :jm_append _path _start _open) :jm_append (JR/charString (get "." 0))) :jm_append (JR/invoke this :jm_text _identifier)))
                (do
                (JR/invoke (JR/invoke (JR/invoke _result :jm_append _path _start _open) :jm_append (JR/charString (get "." 0))) :jm_append _identifier))))))
            (set _start (JR/i32 (+ _end 1)))
            (set _open (JR/indexOf _path (get "[" 0) _start)))))
        (return jreturn (JR/toString (JR/invoke _result :jm_append (JR/substring _path _start)))))))
    
(set jm_objectText (fn jm_objectText [this _name _field]
        (JR/invoke this :jm_collect _name (this :f_other))
        (if (JR/invoke (this :f_other) :jm_isEmpty)
            (do
            (break "")))
        (var _owner ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
        (break (if (JR/invoke (this :f_variables) :jm_has _owner _field) (JR/invoke this :jm_variableText _owner _field) ""))))
    
(set jm_choose (fn jm_choose [this _argument]
        (var _choices (JR/split (JR/invoke this :jm_text _argument) "," (JR/i32 (- 1))))
        (_choices (JR/invoke (this :f_util) :jm_Random (JR/i32 (- (length _choices) 1))))))
    
(set jm_parseChoice (fn jm_parseChoice [_raw]
    (label jreturn
        (var _value (JR/trim _raw))
        (var _index (if (or (JR/startsWith _value "+") (JR/startsWith _value "-")) 1 0))
        (var _start _index)
        (do
            (while (and (and (< _index (length _value)) (>= (get _value _index) (get "0" 0))) (<= (get _value _index) (get "9" 0)))
                (do
            (set _index (JR/i32 (+ _index 1))))))
        (var _digits (JR/i32 (- _index _start)))
        (if (and (< _index (length _value)) (= (get _value _index) (get "." 0)))
            (do
            (set _index (JR/i32 (+ _index 1)))
            (do
                (while (and (and (< _index (length _value)) (>= (get _value _index) (get "0" 0))) (<= (get _value _index) (get "9" 0)))
                    (do
                (set _index (JR/i32 (+ _index 1)))
                (set _digits (JR/i32 (+ _digits 1))))))))
        (if (= _digits 0)
            (do
            (return jreturn (Double/jstatic_NaN))))
        (if (and (< _index (length _value)) (or (= (get _value _index) (get "E" 0)) (= (get _value _index) (get "e" 0))))
            (do
            (var _exp (do (def jold _index) (set _index (JR/i32 (+ _index 1))) jold))
            (if (and (< _index (length _value)) (or (= (get _value _index) (get "-" 0)) (= (get _value _index) (get "+" 0))))
                (do
                (set _index (JR/i32 (+ _index 1)))))
            (var _after _index)
            (do
                (while (and (and (< _index (length _value)) (>= (get _value _index) (get "0" 0))) (<= (get _value _index) (get "9" 0)))
                    (do
                (set _index (JR/i32 (+ _index 1))))))
            (if (= _index _after)
                (do
                (set _index _exp)))))
        (return jreturn (Double/jm_parseDouble (JR/substring _value 0 _index))))))
    
(set jm_digits (fn jm_digits [this _value _size]
        (var _text (JR/str _value))
        (if (< (length _text) _size) (string (JR/str (JR/substring "000" 0 (JR/i32 (- _size (length _text))))) (JR/str _text)) _text)))
    
(set jm_text (fn jm_text [this _value]
    (label jreturn
        (var _expression (jm_term _value))
        (if (or (= _expression "") (= _expression "EMPTY_STRING"))
            (do
            (return jreturn "")))
        (var _plus (jm_operator _expression "+"))
        (if (> _plus 0)
            (do
            (return jreturn (JR/add (JR/invoke this :jm_text (JR/substring _expression 0 _plus)) (JR/invoke this :jm_text (JR/substring _expression (JR/i32 (+ _plus 1)))) true))))
        (if (JR/startsWith _expression "\"")
            (do
            (return jreturn (jm_unquote _expression))))
        (if (JR/endsWith _expression ".ClickedButtonId()")
            (do
            (var _objectName (jm_path (JR/substring _expression 0 (JR/indexOf _expression ".ClickedButtonId()"))))
            (return jreturn (JR/invoke ((this :f_state) :f_titleClicks) :jm_getOrDefault _objectName ""))))
        (var _open (JR/indexOf _expression (get "(" 0)))
        (if (and (>= _open 0) (JR/endsWith _expression ")"))
            (do
            (var _function (JR/substring _expression 0 _open))
            (var _arg (JR/trim (JR/substring _expression (JR/i32 (+ _open 1)) (JR/i32 (- (length _expression) 1)))))
            (if (JR/startsWith _function "DialogueTree::")
                (do
                (var _operation (jm_term (JR/substring _function (length "DialogueTree::"))))
                (if (= "Option" _operation)
                    (do
                    (return jreturn (JR/invoke ((this :f_state) :f_dialogue) :jm_option (JR/d2i (JR/invoke this :jm_number _arg))))))
                (if (= "OptionsCount" _operation)
                    (do
                    (return jreturn (JR/str (JR/invoke ((this :f_state) :f_dialogue) :jm_optionCount)))))
                (return jreturn (JR/invoke ((this :f_state) :f_dialogue) :jm_expression _operation (jm_unquote _arg)))))
            (if (or (or (or (JR/endsWith _function ".PickedChoice") (JR/endsWith _function ".FocusedChoice")) (JR/endsWith _function ".Speaker")) (JR/endsWith _function ".Portrait"))
                (do
                (JR/invoke this :jm_collect (JR/substring _function 0 (JR/indexOf _function (get "." 0))) (this :f_other))
                (if (not (JR/invoke (this :f_other) :jm_isEmpty))
                    (do
                    (var _box ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_dialogueBox))
                    (if (not= _box (GDDialogueBox/jstatic_EMPTY))
                        (do
                        (if (JR/endsWith _function ".PickedChoice")
                            (do
                            (return jreturn (JR/invoke _box :jm_picked (JR/invoke (this :f_state) :jm_frameIndex)))))
                        (if (JR/endsWith _function ".FocusedChoice")
                            (do
                            (return jreturn (JR/invoke _box :jm_focusedChoice))))
                        (if (JR/endsWith _function ".Speaker")
                            (do
                            (return jreturn (JR/invoke _box :jm_speaker))))
                        (return jreturn (JR/invoke _box :jm_portrait))))))))
            (if (or (or (JR/endsWith _function ".SelectedItem") (JR/endsWith _function ".LockedItemChoice")) (JR/endsWith _function ".FocusedItem"))
                (do
                (JR/invoke this :jm_collect (JR/substring _function 0 (JR/indexOf _function (get "." 0))) (this :f_other))
                (if (JR/invoke (this :f_other) :jm_isEmpty)
                    (do
                    (return jreturn "")))
                (var _owner (JR/invoke this :jm_sourceLayer (this :f_other)))
                (if (not= (_owner :f_characterSelector) (GDCharacterSelector/jstatic_EMPTY))
                    (do
                    (if (JR/endsWith _function ".LockedItemChoice")
                        (do
                        (return jreturn (JR/invoke (_owner :f_characterSelector) :jm_lockedChoice))))
                    (if (JR/endsWith _function ".FocusedItem")
                        (do
                        (return jreturn (JR/invoke (_owner :f_characterSelector) :jm_focused))))
                    (return jreturn (JR/invoke (_owner :f_characterSelector) :jm_selected))))
                (return jreturn (JR/invoke this :jm_variableText (_owner :f_gdObject) "SelectedItemId"))))
            (if (or (or (JR/endsWith _function ".ItemIcon") (JR/endsWith _function ".EquippedItem")) (JR/endsWith _function ".FailureReason"))
                (do
                (JR/invoke this :jm_collect (JR/substring _function 0 (JR/indexOf _function (get "." 0))) (this :f_other))
                (if (JR/invoke (this :f_other) :jm_isEmpty)
                    (do
                    (return jreturn "")))
                (var _shop ((JR/invoke (this :f_other) :jm_get 0) :f_shop))
                (if (JR/endsWith _function ".FailureReason")
                    (do
                    (return jreturn (JR/invoke _shop :jm_failure))))
                (return jreturn (if (JR/endsWith _function ".ItemIcon") (JR/invoke _shop :jm_image (JR/invoke this :jm_text _arg)) (JR/invoke _shop :jm_equipped (JR/invoke this :jm_text _arg))))))
            (if (or (= _function "SettingsDialog::ChoiceValue") (= _function "SettingsDialog::this.gdUtil.ChoiceValue"))
                (do
                (return jreturn (JR/invoke ((this :f_state) :f_dialogs) :jm_label (JR/invoke this :jm_text _arg)))))
            (if (and (JR/contains _function ".Swipe::") (JR/endsWith _function "Average4Direction"))
                (do
                (return jreturn (JR/invoke ((this :f_state) :f_objectSwipe) :jm_average false))))
            (if (and (JR/contains _function ".Swipe::") (JR/endsWith _function "Average8Direction"))
                (do
                (return jreturn (JR/invoke ((this :f_state) :f_objectSwipe) :jm_average true))))
            (do (def jswitch _function) (var _globalTextPath nil) (var _comma nil) (var _source nil) (var _values nil) (var _last nil) (var _first nil) (var _whole nil) (var _find nil) (var _replacement nil) (var _found nil) (var _end nil) (var _split nil) (var _original nil) (var _begin nil) (var _length nil) (var _layoutComma nil) (var _seconds nil) (var _partial nil) (var _millis nil) (var _clock nil) (var _anyType nil) (var _anyType nil) (var _animated nil) (var _anyType nil) (var _name nil)
                (def jcase (cond (or (= jswitch "")) 0 (or (= jswitch "FileSystem.DesktopPath") (= jswitch "FileSystem::DesktopPath") (= jswitch "FileSystem::this.gdUtil.DesktopPath")) 1 (or (= jswitch "FileSystem.DocumentsPath") (= jswitch "FileSystem::DocumentsPath") (= jswitch "FileSystem::this.gdUtil.DocumentsPath")) 2 (or (= jswitch "FileSystem.PathDelimiter") (= jswitch "FileSystem::PathDelimiter") (= jswitch "FileSystem::this.gdUtil.PathDelimiter")) 3 (or (= jswitch "FileSystem.UserHomePath") (= jswitch "FileSystem::UserHomePath") (= jswitch "FileSystem::this.gdUtil.UserHomePath")) 4 (or (= jswitch "FileSystem.DirectoryName") (= jswitch "FileSystem::DirectoryName") (= jswitch "FileSystem::this.gdUtil.DirectoryName")) 5 (or (= jswitch "FileSystem.ExtensionName") (= jswitch "FileSystem::ExtensionName") (= jswitch "FileSystem::this.gdUtil.ExtensionName")) 6 (or (= jswitch "LastPressedKey")) 7 (or (= jswitch "Toolbar::SelectedTool") (= jswitch "Toolbar::this.gdUtil.SelectedTool")) 8 (or (= jswitch "NewLine")) 9 (or (= jswitch "GetArgumentAsString")) 10 (or (= jswitch "VariableString")) 11 (or (= jswitch "GlobalVariableString")) 12 (or (= jswitch "Choose::RandomString") (= jswitch "Choose::this.gdUtil.RandomString")) 13 (or (= jswitch "ArrayTools::Join") (= jswitch "ArrayTools::this.gdUtil.Join")) 14 (or (= jswitch "StrReplaceAll") (= jswitch "StrReplaceOne")) 15 (or (= jswitch "SubStr")) 16 (or (= jswitch "VoiceRecognition::RetrieveStatus") (= jswitch "VoiceRecognition::this.gdUtil.RetrieveStatus")) 17 (or (= jswitch "VoiceRecognition::RetrieveError") (= jswitch "VoiceRecognition::this.gdUtil.RetrieveError")) 18 (or (= jswitch "VoiceRecognition::RetrievetResultText") (= jswitch "VoiceRecognition::this.gdUtil.RetrievetResultText")) 19 (or (= jswitch "Gamepads::this.gdUtil.GamepadType")) 20 (or (= jswitch "Gamepads::this.gdUtil.LastButtonString")) 21 (or (= jswitch "CommonUtils::this.gdUtil.ToLocaleString")) 22 (or (= jswitch "TimeFormatter::ClipTime") (= jswitch "TimeFormatter::this.gdUtil.ClipTime")) 23 (or (= jswitch "TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) 24 (or (= jswitch "PlayerAuthentication::this.gdUtil.Username")) 25 (or (= jswitch "SwipeGesture::Layer") (= jswitch "SwipeGesture::this.gdUtil.Layer")) 26 (or (= jswitch "LargeNumberToString") (= jswitch "ToString")) 27 (or (= jswitch "PlayingCard::Color") (= jswitch "PlayingCard::this.gdUtil.Color")) 28 (or (= jswitch "ColorConversion::HslToRgb") (= jswitch "ColorConversion::this.gdUtil.HslToRgb")) 29 (or (= jswitch "ColorConversion::RgbMean") (= jswitch "ColorConversion::this.gdUtil.RgbMean")) 30 31))
                (label jswitch_label
                    (when (<= jcase 0)
                    (return jreturn (JR/invoke this :jm_text _arg)))
                    (when (<= jcase 1)
                    (return jreturn (JR/invoke (GDDirectories/jm_getInstance) :jm_desktopPath)))
                    (when (<= jcase 2)
                    (return jreturn (JR/invoke (GDDirectories/jm_getInstance) :jm_documentsPath)))
                    (when (<= jcase 3)
                    (return jreturn (JR/charString (FileSystem/jm_PathDelimiter))))
                    (when (<= jcase 4)
                    (return jreturn (FileSystem/jm_UserHomePath)))
                    (when (<= jcase 5)
                    (return jreturn (FileSystem/jm_DirectoryName (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 6)
                    (return jreturn (FileSystem/jm_ExtensionName (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 7)
                    (return jreturn (JR/invoke (this :f_state) :jm_lastPressedKey)))
                    (when (<= jcase 8)
                    (return jreturn ((this :f_state) :f_selectedTool)))
                    (when (<= jcase 9)
                    (return jreturn "\n"))
                    (when (<= jcase 10)
                    (return jreturn (jm_stringValue (JR/invoke (this :f_arguments) :jm_getOrDefault (jm_unquote _arg) ""))))
                    (when (<= jcase 11)
                    (return jreturn (JR/invoke this :jm_variableText (JR/invoke this :jm_scope _arg) (if (JR/contains _arg "[") (JR/invoke this :jm_structurePath _arg) (jm_path _arg)))))
                    (when (<= jcase 12)
                    (var _globalTextPath (if (or (JR/contains _arg "][") (JR/contains _arg ".")) (JR/invoke this :jm_structurePath _arg) (jm_path _arg)))
                    (if (JR/invoke ((this :f_game) :f_implicitStructureStrings) :jm_containsKey _globalTextPath)
                        (do
                        (return jreturn (JR/invoke ((this :f_game) :f_implicitStructureStrings) :jm_get _globalTextPath))))
                    (return jreturn (JR/invoke this :jm_variableText (this :f_game) _globalTextPath)))
                    (when (<= jcase 13)
                    (return jreturn (JR/invoke this :jm_choose _arg)))
                    (when (<= jcase 14)
                    (var _comma (jm_operator _arg ","))
                    (var _source (JR/trim (JR/substring _arg 0 _comma)))
                    (var _values (JR/invoke (this :f_variables) :jm_get (JR/invoke this :jm_scope _source) (jm_path _source)))
                    (if (not (JR/instanceOf _values ""))
                        (do
                        (return jreturn "")))
                    (return jreturn (JR/joinStrings (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _comma 1)))) _values)))
                    (when (<= jcase 15)
                    (var _last (jm_operator _arg ","))
                    (var _first (jm_operator (JR/substring _arg 0 _last) ","))
                    (var _whole (JR/invoke this :jm_text (JR/substring _arg 0 _first)))
                    (var _find (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _first 1)) _last)))
                    (var _replacement (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _last 1)))))
                    (if (= _function "StrReplaceAll")
                        (do
                        (return jreturn (JR/replace _whole _find _replacement))))
                    (var _found (JR/indexOf _whole _find))
                    (return jreturn (if (< _found 0) _whole (string (string (JR/str (JR/substring _whole 0 _found)) (JR/str _replacement)) (JR/str (JR/substring _whole (JR/i32 (+ _found (length _find)))))))))
                    (when (<= jcase 16)
                    (var _end (jm_operator _arg ","))
                    (var _split (jm_operator (JR/substring _arg 0 _end) ","))
                    (var _original (JR/invoke this :jm_text (JR/substring _arg 0 _split)))
                    (var _begin (min (length _original) (max 0 (JR/d2i (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _split 1)) _end))))))
                    (var _length (max 0 (JR/d2i (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _end 1)))))))
                    (return jreturn (JR/substring _original _begin (JR/i32 (+ _begin (min _length (JR/i32 (- (length _original) _begin))))))))
                    (when (<= jcase 17)
                    (return jreturn (JR/invoke ((this :f_state) :f_voiceRecognition) :jm_status)))
                    (when (<= jcase 18)
                    (return jreturn (JR/invoke ((this :f_state) :f_voiceRecognition) :jm_error)))
                    (when (<= jcase 19)
                    (return jreturn (JR/invoke ((this :f_state) :f_voiceRecognition) :jm_result)))
                    (when (<= jcase 20)
                    (return jreturn (JR/invoke (this :f_state) :jm_gamepadType (JR/d2i (JR/invoke this :jm_number _arg)))))
                    (when (<= jcase 21)
                    (var _layoutComma (jm_operator _arg ","))
                    (return jreturn (JR/invoke (this :f_state) :jm_lastGamepadButton (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _layoutComma))) (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _layoutComma 1)))))))
                    (when (<= jcase 22)
                    (return jreturn (JR/invoke (NumberFormat/jm_getNumberInstance) :jm_format (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 23)
                    (do
                        (var _seconds (max 0 (JR/javaRound (JR/invoke this :jm_number _arg) false)))
                        (var _partial (string (string (JR/str (JR/invoke this :jm_digits (JR/lrem (JR/ldiv _seconds 60) 60) 2)) ":") (JR/str (JR/invoke this :jm_digits (JR/lrem _seconds 60) 2))))
                        (return jreturn (if (JR/llt _seconds 3600) _partial (string (string (JR/str (JR/invoke this :jm_digits (JR/ldiv _seconds 3600) 2)) ":") (JR/str _partial))))))
                    (when (<= jcase 24)
                    (var _millis (JR/math_floorMod (JR/d2l (* (JR/invoke this :jm_number _arg) 1000)) 86400000))
                    (var _clock (string (string (string (string (string (string (JR/str (JR/invoke this :jm_digits (JR/ldiv _millis 3600000) 2)) ":") (JR/str (JR/invoke this :jm_digits (JR/lrem (JR/ldiv _millis 60000) 60) 2))) ":") (JR/str (JR/invoke this :jm_digits (JR/lrem (JR/ldiv _millis 1000) 60) 2))) ".") (JR/str (JR/invoke this :jm_digits (JR/lrem _millis 1000) 3))))
                    (return jreturn (if (JR/llt _millis 3600000) (JR/substring _clock 3) _clock)))
                    (when (<= jcase 25)
                    (return jreturn ""))
                    (when (<= jcase 26)
                    (return jreturn (((this :f_state) :f_swipe) :f_layer)))
                    (when (<= jcase 27)
                    (return jreturn (jm_stringValue (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 28)
                    (return jreturn (jm_cardColor (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 29)
                    (return jreturn (JR/invoke this :jm_hslToRgb _arg)))
                    (when (<= jcase 30)
                    (return jreturn (JR/invoke this :jm_rgbMean _arg)))
                    (when (<= jcase 31)
                    (if (and (JR/endsWith _function ".VariableString") (< (this :f_selected) (JR/invoke (this :f_selection) :jm_size)))
                        (do
                        (var _anyType ((JR/invoke (this :f_selection) :jm_get (this :f_selected)) :f_gdObject))
                        (if (= _function (string (JR/str (_anyType :f_name)) ".VariableString"))
                            (do
                            (return jreturn (JR/invoke this :jm_variableText _anyType (jm_path _arg)))))))
                    (if (JR/endsWith _function ".AnimationName")
                        (do
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/i32 (- (length _function) (length ".AnimationName")))) (this :f_other))
                        (if (JR/invoke (this :f_other) :jm_isEmpty)
                            (do
                            (return jreturn "")))
                        (var _anyType ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
                        (return jreturn (JR/invoke _anyType :jm_getAnimationFromIndex (_anyType :f_animation)))))
                    (if (JR/endsWith _function ".ObjectName")
                        (do
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/i32 (- (length _function) (length ".ObjectName")))) (this :f_other))
                        (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) "" (((JR/invoke (this :f_other) :jm_get 0) :f_gdObject) :f_name)))))
                    (if (JR/endsWith _function ".String")
                        (do
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/i32 (- (length _function) (length ".String")))) (this :f_other))
                        (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) "" (JR/invoke (JR/invoke (this :f_other) :jm_get 0) :jm_Text)))))
                    (if (JR/endsWith _function "GDGameLayer.Text")
                        (do
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/i32 (- (length _function) (length "GDGameLayer.Text")))) (this :f_other))
                        (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) "" (JR/invoke (JR/invoke this :jm_sourceLayer (this :f_other)) :jm_Text)))))
                    (if (JR/endsWith _function ".VariableString")
                        (do
                        (return jreturn (JR/invoke this :jm_objectText (JR/substring _function 0 (JR/indexOf _function (get "." 0))) _arg))))
                    (if (or (JR/endsWith _function ".Animation::Name") (JR/endsWith _function ".Animation::this.gdUtil.Name"))
                        (do
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/indexOf _function (get "." 0))) (this :f_other))
                        (if (JR/invoke (this :f_other) :jm_isEmpty)
                            (do
                            (return jreturn "")))
                        (var _animated ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
                        (return jreturn (JR/invoke _animated :jm_getAnimationFromIndex (_animated :f_animation)))))
                    (if (JR/endsWith _function ".AnimationName")
                        (do
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/i32 (- (length _function) (length ".AnimationName")))) (this :f_other))
                        (if (JR/invoke (this :f_other) :jm_isEmpty)
                            (do
                            (return jreturn "")))
                        (var _anyType ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
                        (return jreturn (JR/invoke _anyType :jm_getAnimationFromIndex (_anyType :f_animation)))))
                    (if (JR/endsWith _function ".ObjectName")
                        (do
                        (if (not (JR/invoke ((this :f_state) :f_clickedObject) :jm_isEmpty))
                            (do
                            (return jreturn ((this :f_state) :f_clickedObject))))
                        (JR/invoke this :jm_collect (JR/substring _function 0 (JR/i32 (- (length _function) 11))) (this :f_other))
                        (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) "" (((JR/invoke (this :f_other) :jm_get 0) :f_gdObject) :f_name)))))
                    (if (JR/endsWith _function ".Layer")
                        (do
                        (var _name (JR/substring _function 0 (JR/i32 (- (length _function) 6))))
                        (if (JR/instanceOf (JR/invoke (this :f_arguments) :jm_get _name) "GDGameLayer")
                            (do
                            (return jreturn (((JR/invoke (this :f_arguments) :jm_get _name) :f_gdObject) :f_gdLayerName))))
                        (if (and (< (this :f_selected) (JR/invoke (this :f_selection) :jm_size)) (= _name (((JR/invoke (this :f_selection) :jm_get (this :f_selected)) :f_gdObject) :f_name)))
                            (do
                            (return jreturn (((JR/invoke (this :f_selection) :jm_get (this :f_selected)) :f_gdObject) :f_gdLayerName))))
                        (JR/invoke this :jm_collect _name (this :f_other))
                        (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) "" (((JR/invoke (this :f_other) :jm_get 0) :f_gdObject) :f_gdLayerName)))))
                    (return jreturn (jm_stringValue (JR/invoke this :jm_number _expression))))))))
        (if (JR/invoke ((this :f_state) :f_eventNumbers) :jm_containsKey _expression)
            (do
            (return jreturn (jm_stringValue (JR/invoke ((this :f_state) :f_eventNumbers) :jm_get _expression)))))
        (if (JR/invoke (this :f_arguments) :jm_containsKey _expression)
            (do
            (return jreturn (jm_stringValue (JR/invoke (this :f_arguments) :jm_get _expression)))))
        (var _name (jm_path _expression))
        (var _separator (JR/indexOf _expression (get "." 0)))
        (if (and (and (and (> _separator 0) (not (JR/startsWith _expression "this."))) (not (JR/startsWith _expression "globals."))) (not (JR/startsWith _expression "gameGlobals.")))
            (do
            (JR/invoke this :jm_collect (JR/substring _expression 0 _separator) (this :f_other))
            (if (not (JR/invoke (this :f_other) :jm_isEmpty))
                (do
                (var _data ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
                (var _property (JR/substring _expression (JR/i32 (+ _separator 1))))
                (var _arrayStart (JR/indexOf _property (get "[" 0)))
                (if (and (and (> _arrayStart 0) (JR/endsWith _property "]")) (JR/invoke (this :f_variables) :jm_has _data (JR/substring _property 0 _arrayStart)))
                    (do
                    (return jreturn (JR/invoke this :jm_variableText _data _property))))
                (if (JR/invoke (this :f_variables) :jm_has _data _property)
                    (do
                    (return jreturn (JR/invoke this :jm_variableText _data _property))))))))
        (var _bracket (JR/indexOf _name (get "[" 0)))
        (if (and (and (> _bracket 0) (JR/endsWith _name "]")) (JR/invoke (this :f_variables) :jm_has (JR/invoke this :jm_owner _name) (JR/substring _name 0 _bracket)))
            (do
            (return jreturn (JR/invoke this :jm_variableText (JR/invoke this :jm_owner _name) _name))))
        (var _close (JR/indexOf _name "]." (JR/i32 (+ _bracket 1))))
        (if (and (> _bracket 0) (> _close _bracket))
            (do
            (var _index (JR/d2i (JR/invoke this :jm_number (JR/substring _name (JR/i32 (+ _bracket 1)) _close))))
            (var _field (string (string (JR/str (JR/substring _name 0 (JR/i32 (+ _bracket 1)))) (JR/str _index)) (JR/str (JR/substring _name _close))))
            (if (JR/invoke ((this :f_state) :f_structureStrings) :jm_containsKey _field)
                (do
                (return jreturn (JR/invoke ((this :f_state) :f_structureStrings) :jm_get _field))))
            (var _childPath (JR/invoke this :jm_structurePath _field))
            (var _childOwner (JR/invoke this :jm_scope _expression))
            (if (JR/invoke (this :f_variables) :jm_has _childOwner _childPath)
                (do
                (return jreturn (JR/invoke this :jm_variableText _childOwner _childPath))))))
        (var _scope (JR/invoke this :jm_scope _expression))
        (if (JR/invoke (this :f_variables) :jm_has _scope _name)
            (do
            (return jreturn (JR/invoke this :jm_variableText _scope _name))))
        (var _field (JR/indexOf _expression (get "." 0)))
        (if (and (> _field 0) (Character/jm_isJavaIdentifierStart (get _expression 0)))
            (do
            (return jreturn (JR/invoke this :jm_objectText (JR/substring _expression 0 _field) (JR/substring _expression (string (JR/str _field) (JR/str 1)))))))
        (return jreturn _expression))))
    
(set jm_numericVariable (fn jm_numericVariable [this _scope _path]
        (if (and (= _scope (this :f_scene)) (JR/invoke ((this :f_state) :f_sliderNumbers) :jm_containsKey _path))
            (do
            (break (JR/invoke ((this :f_state) :f_sliderNumbers) :jm_get _path))))
        (if (not (JR/invoke (this :f_variables) :jm_has _scope _path))
            (do
            (break 0)))
        (var _value (JR/invoke (this :f_variables) :jm_get _scope _path))
        (if (JR/instanceOf _value "Number")
            (do
            (break (JR/invoke _value :jm_doubleValue))))
        (if (JR/instanceOf _value "Boolean")
            (do
            (break (if (= true _value) 1 0))))
        (var _literal (JR/trim (JR/toString _value)))
        (if (= _literal "")
            (do
            (break 0)))
        (break (Double/jm_parseDouble _literal))))
    
(set jm_behaviorValue (fn jm_behaviorValue [this _layer _function _argument]
        (var _method (JR/replace _function "::this.gdUtil." "::"))
        (if (JR/contains _method ".PlayingCard::")
            (do
            (break (jm_cardNumber (JR/invoke this :jm_cardId _layer "PlayingCard") (JR/substring _method (JR/i32 (+ (JR/lastIndexOf _method "::") 2)))))))
        (if (JR/endsWith _method "::AimingAngle")
            (do
            (break (JR/invoke (JR/invoke (_layer :f_gdObject) :jm_turret (JR/substring _method (JR/i32 (+ (JR/indexOf _method (get "." 0)) 1)) (JR/indexOf _method "::"))) :jm_angle))))
        (if (or (JR/endsWith _method ".PathPainter::IntersectionX") (JR/endsWith _method ".PathPainter::IntersectionY"))
            (do
            (if (JR/invoke ((this :f_state) :f_fieldPaths) :jm_containsKey _layer)
                (do
                (var _path (JR/invoke ((this :f_state) :f_fieldPaths) :jm_get _layer))
                (break (if (JR/endsWith _method "IntersectionX") (_path :f_hitX) (_path :f_hitY)))))
            (var _field (string "__behavior.PathPainter.MarchingSquare" (JR/str (JR/substring _method (JR/i32 (+ (JR/indexOf _method "::") 2))))))
            (if (JR/invoke (this :f_variables) :jm_has (_layer :f_gdObject) _field)
                (do
                (break (JR/invoke this :jm_numericVariable (_layer :f_gdObject) _field))))))
        (error (JR/newException "IllegalArgumentException" (string "Unknown behavior expression " (JR/str _function))))))
    
(set jm_groupCenter (fn jm_groupCenter [this _group _horizontal]
        (var _layers (ArrayList/jnew_0))
        (JR/invoke this :jm_collect (JR/trim _group) _layers)
        (var _min (Double/jstatic_POSITIVE_INFINITY))
        (var _max (Double/jstatic_NEGATIVE_INFINITY))
        (do (def jeach (JR/iterableValues _layers)) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (while true
            (if (JR/invoke _layer :jm_isDestroyed)
                (do
                (break)))
            (set _min (min _min (jm_property (_layer :f_gdObject) (if _horizontal "BoundingBoxLeft" "BoundingBoxTop"))))
            (set _max (max _max (jm_property (_layer :f_gdObject) (if _horizontal "BoundingBoxRight" "BoundingBoxBottom")))) (break))))
        (if (<= _min _max) (* (+ _min _max) 0.5) 0)))
    
(set jm_betweenPositions (fn jm_betweenPositions [this _coordinates _distance]
        (var _third (jm_operator _coordinates ","))
        (var _second (jm_operator (JR/substring _coordinates 0 _third) ","))
        (var _first (jm_operator (JR/substring _coordinates 0 _second) ","))
        (var _x1 (JR/invoke this :jm_number (JR/substring _coordinates 0 _first)))
        (var _y1 (JR/invoke this :jm_number (JR/substring _coordinates (JR/i32 (+ _first 1)) _second)))
        (var _x2 (JR/invoke this :jm_number (JR/substring _coordinates (JR/i32 (+ _second 1)) _third)))
        (var _y2 (JR/invoke this :jm_number (JR/substring _coordinates (JR/i32 (+ _third 1)))))
        (if _distance
            (do
            (break (JR/math_hypot (- _x2 _x1) (- _y2 _y1)))))
        (break (* (math/atan2 (- _y2 _y1) (- _x2 _x1)) (/ 180 math/pi)))))
    
(set jm_number (fn jm_number [this _value]
    (label jreturn
        (var _expression (jm_term _value))
        (if (= _expression "")
            (do
            (return jreturn 0)))
        (if (or (= _expression "gameTickTimeDelayHelper.startTime") (= _expression "this.gameTickTimeDelayHelper.startTime"))
            (do
            (return jreturn (JR/l2d (((this :f_util) :f_globalsGameTickTimeDelayHelper) :f_startTime)))))
        (try
            (do
            (return jreturn (Double/jm_parseDouble _expression)))
            ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "NumberFormatException"))
            (do (var _notLiteral jexception)
            nil) (propagate jerror jfiber)))))
        (var _split (jm_operator _expression "+-"))
        (if (< _split 0)
            (do
            (set _split (jm_operator _expression "*/"))))
        (if (> _split 0)
            (do
            (var _left (JR/invoke this :jm_number (JR/substring _expression 0 _split)))
            (var _right (JR/invoke this :jm_number (JR/substring _expression (JR/i32 (+ _split 1)))))
            (do (def jswitch (get _expression _split))
                (cond
                    (or (= jswitch (get "+" 0))) (do
                    (return jreturn (+ _left _right)))
                    (or (= jswitch (get "-" 0))) (do
                    (return jreturn (- _left _right)))
                    (or (= jswitch (get "*" 0))) (do
                    (return jreturn (* _left _right)))
                    (do
                    (return jreturn (/ _left _right)))))))
        (if (JR/startsWith _expression "-")
            (do
            (return jreturn (- (JR/invoke this :jm_number (JR/substring _expression 1))))))
        (var _open (JR/indexOf _expression (get "(" 0)))
        (if (and (>= _open 0) (JR/endsWith _expression ")"))
            (do
            (var _function (JR/substring _expression 0 _open))
            (var _arg (JR/substring _expression (JR/i32 (+ _open 1)) (JR/i32 (- (length _expression) 1))))
            (if (JR/contains _function ".Swipe::")
                (do
                (return jreturn (JR/invoke ((this :f_state) :f_objectSwipe) :jm_measure _function))))
            (if (JR/startsWith _function "SwipeGesture::")
                (do
                (return jreturn (JR/invoke ((this :f_state) :f_swipe) :jm_value _function (JR/invoke (this :f_state) :jm_sceneTime)))))
            (do (def jswitch _function) (var _separator nil) (var _stickComma nil) (var _lastComma nil) (var _firstComma nil) (var _separator nil) (var _searched nil) (var _axes nil) (var _horizontal nil) (var _min nil) (var _max nil) (var _argument nil) (var _centerX nil) (var _mouseLayerX nil) (var _centerY nil) (var _mouseLayerY nil) (var _divider nil) (var _lhs nil) (var _rhs nil) (var _weight nil) (var _boundary nil) (var _from nil) (var _last nil) (var _first nil) (var _idExpression nil) (var _touchSeparator nil) (var _touchId nil) (var _moduloComma nil) (var _divisor nil) (var _powerComma nil) (var _pixelComma nil) (var _px nil) (var _py nil) (var _roundSeparator nil) (var _precision nil) (var _edgeSeparator nil) (var _center nil) (var _splitAt nil) (var _radians nil) (var _distance nil) (var _stepSeparator nil) (var _limitSeparator nil) (var _noiseSeparator nil) (var _noiseSecondComma nil) (var _noiseFirstComma nil) (var _generator nil) (var _numbers nil) (var _end nil) (var _start nil) (var _floatComma nil) (var _comma nil) (var _angleSeparator nil) (var _axis nil) (var _volumeChannel nil) (var _music nil) (var _splitAt nil) (var _sourceName nil) (var _items nil) (var _sought nil) (var _item nil) (var _separator nil) (var _inventoryName nil) (var _itemName nil) (var _dot nil) (var _name nil) (var _method nil) (var _layer nil) (var _behaviorSeparator nil) (var _stat nil) (var _behavior nil) (var _property nil) (var _setting nil) (var _measurement nil) (var _jumpSeparator nil) (var _property nil) (var _fieldMethod nil) (var _normalSeparator nil) (var _pointComma nil) (var _center nil) (var _angleSeparatorForPoint nil) (var _distanceComma nil) (var _target nil) (var _horizontal nil) (var _point nil) (var _coordinate nil) (var _scale nil) (var _offset nil) (var _dimension nil)
                (def jcase (cond (or (= jswitch "Gamepads::GamepadCount") (= jswitch "Gamepads::this.gdUtil.GamepadCount")) 0 (or (= jswitch "SpriteMultitouchJoystick::StickAngle") (= jswitch "SpriteMultitouchJoystick::this.gdUtil.StickAngle") (= jswitch "SpriteMultitouchJoystick::StickForce") (= jswitch "SpriteMultitouchJoystick::this.gdUtil.StickForce")) 1 (or (= jswitch "Gamepads::StickAngle") (= jswitch "Gamepads::this.gdUtil.StickAngle") (= jswitch "Gamepads::StickForce") (= jswitch "Gamepads::this.gdUtil.StickForce")) 2 (or (= jswitch "Gamepads::LastButtonID") (= jswitch "Gamepads::this.gdUtil.LastButtonID")) 3 (or (= jswitch "Gamepads::AxisValue") (= jswitch "Gamepads::this.gdUtil.AxisValue")) 4 (or (= jswitch "SettingsDialog::NumberValue") (= jswitch "SettingsDialog::this.gdUtil.NumberValue")) 5 (or (= jswitch "StrFind")) 6 (or (= jswitch "StrLength")) 7 (or (= jswitch "DistanceBetweenPositions")) 8 (or (= jswitch "DeviceSensors::OrientationAlpha") (= jswitch "DeviceSensors::this.gdUtil.OrientationAlpha")) 9 (or (= jswitch "DeviceSensors::OrientationBeta") (= jswitch "DeviceSensors::this.gdUtil.OrientationBeta")) 10 (or (= jswitch "DeviceSensors::OrientationGamma") (= jswitch "DeviceSensors::this.gdUtil.OrientationGamma")) 11 (or (= jswitch "SaveState::TimeSinceLastSave") (= jswitch "SaveState::this.gdUtil.TimeSinceLastSave")) 12 (or (= jswitch "SaveState::TimeSinceLastLoad") (= jswitch "SaveState::this.gdUtil.TimeSinceLastLoad")) 13 (or (= jswitch "ToRad")) 14 (or (= jswitch "ToDeg")) 15 (or (= jswitch "cos")) 16 (or (= jswitch "sign")) 17 (or (= jswitch "sin")) 18 (or (= jswitch "atan2")) 19 (or (= jswitch "AngleBetweenPositions")) 20 (or (= jswitch "FindCenterOfObjects::CenterOfObjectsX") (= jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX") (= jswitch "FindCenterOfObjects::CenterOfObjectsY") (= jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) 21 (or (= jswitch "DungeonGenerator::RoomID") (= jswitch "DungeonGenerator::this.gdUtil.RoomID") (= jswitch "DungeonGenerator::NeighborCount") (= jswitch "DungeonGenerator::this.gdUtil.NeighborCount")) 22 (or (= jswitch "MinesweeperFunctions::NeighborCount") (= jswitch "MinesweeperFunctions::this.gdUtil.NeighborCount")) 23 (or (= jswitch "Count")) 24 (or (= jswitch "") (= jswitch "Variable") (= jswitch "VariableNumber")) 25 (or (= jswitch "GlobalVariable")) 26 (or (= jswitch "GetArgumentAsNumber")) 27 (or (= jswitch "SceneWindowWidth") (= jswitch "CameraWidth")) 28 (or (= jswitch "ScreenHeight") (= jswitch "SceneWindowHeight") (= jswitch "CameraHeight")) 29 (or (= jswitch "MouseX") (= jswitch "CursorX")) 30 (or (= jswitch "MouseY") (= jswitch "CursorY")) 31 (or (= jswitch "min") (= jswitch "max")) 32 (or (= jswitch "lerp")) 33 (or (= jswitch "clamp")) 34 (or (= jswitch "PinchGesture::CurrentCenterX") (= jswitch "PinchGesture::this.gdUtil.CurrentCenterX")) 35 (or (= jswitch "PinchGesture::CurrentCenterY") (= jswitch "PinchGesture::this.gdUtil.CurrentCenterY")) 36 (or (= jswitch "StartedTouchOrMouseCount") (= jswitch "StartedTouchCount")) 37 (or (= jswitch "StartedTouchOrMouseId") (= jswitch "StartedTouchId")) 38 (or (= jswitch "TouchX") (= jswitch "TouchY")) 39 (or (= jswitch "ToNumber")) 40 (or (= jswitch "sqrt")) 41 (or (= jswitch "mod")) 42 (or (= jswitch "pow")) 43 (or (= jswitch "floor")) 44 (or (= jswitch "ReadPixels::this.gdUtil.ReadPixelRed") (= jswitch "ReadPixels::this.gdUtil.ReadPixelGreen") (= jswitch "ReadPixels::this.gdUtil.ReadPixelBlue") (= jswitch "ReadPixels::this.gdUtil.ReadPixelAlpha") (= jswitch "ReadPixels::ReadPixelRed") (= jswitch "ReadPixels::ReadPixelGreen") (= jswitch "ReadPixels::ReadPixelBlue") (= jswitch "ReadPixels::ReadPixelAlpha")) 45 (or (= jswitch "roundTo")) 46 (or (= jswitch "round")) 47 (or (= jswitch "ceil")) 48 (or (= jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX") (= jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY") (= jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX") (= jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) 49 (or (= jswitch "PlayingCard::Value") (= jswitch "PlayingCard::this.gdUtil.Value") (= jswitch "PlayingCard::SuiteId") (= jswitch "PlayingCard::this.gdUtil.SuiteId")) 50 (or (= jswitch "PlayingCard::Count") (= jswitch "PlayingCard::this.gdUtil.Count")) 51 (or (= jswitch "RectangleMovement::DistanceToClosestEdge") (= jswitch "RectangleMovement::this.gdUtil.DistanceToClosestEdge")) 52 (or (= jswitch "PlayingCard::MaxValue") (= jswitch "PlayingCard::this.gdUtil.MaxValue")) 53 (or (= jswitch "CurvedMovement::PathEndX") (= jswitch "CurvedMovement::PathEndY") (= jswitch "CurvedMovement::this.gdUtil.PathEndX") (= jswitch "CurvedMovement::this.gdUtil.PathEndY")) 54 (or (= jswitch "XFromAngleAndDistance") (= jswitch "YFromAngleAndDistance")) 55 (or (= jswitch "Choose::RandomNumber") (= jswitch "Choose::this.gdUtil.RandomNumber")) 56 (or (= jswitch "RandomWithStep")) 57 (or (= jswitch "Noise::Seed") (= jswitch "Noise::this.gdUtil.Seed")) 58 (or (= jswitch "Noise::Simplex2") (= jswitch "Noise::this.gdUtil.Simplex2")) 59 (or (= jswitch "Noise::Noise2d") (= jswitch "Noise::this.gdUtil.Noise2d")) 60 (or (= jswitch "ExtendedMath::Map") (= jswitch "ExtendedMath::this.gdUtil.Map")) 61 (or (= jswitch "RandomFloat")) 62 (or (= jswitch "RandomFloatInRange")) 63 (or (= jswitch "RandomInRange")) 64 (or (= jswitch "Random")) 65 (or (= jswitch "DialogueTree::OptionsCount") (= jswitch "DialogueTree::this.gdUtil.OptionsCount")) 66 (or (= jswitch "AngleDifference")) 67 (or (= jswitch "exp")) 68 (or (= jswitch "abs")) 69 (or (= jswitch "MousePointerLock::MovementX") (= jswitch "MousePointerLock::this.gdUtil.MovementX") (= jswitch "MousePointerLock::MovementY") (= jswitch "MousePointerLock::this.gdUtil.MovementY")) 70 (or (= jswitch "MousePointerLock::TouchSpeedFactor") (= jswitch "MousePointerLock::this.gdUtil.TouchSpeedFactor")) 71 (or (= jswitch "MousePointerLock::TouchX") (= jswitch "MousePointerLock::this.gdUtil.TouchX") (= jswitch "MousePointerLock::TouchY") (= jswitch "MousePointerLock::this.gdUtil.TouchY")) 72 (or (= jswitch "WithThreeJS::this.gdUtil.CameraAngle")) 73 (or (= jswitch "TimerElapsedTime")) 74 (or (= jswitch "Raycaster3D::IntersectionX") (= jswitch "Raycaster3D::this.gdUtil.IntersectionX")) 75 (or (= jswitch "Raycaster3D::IntersectionY") (= jswitch "Raycaster3D::this.gdUtil.IntersectionY")) 76 (or (= jswitch "ColorConversion::Hue") (= jswitch "ColorConversion::this.gdUtil.Hue")) 77 (or (= jswitch "ColorConversion::Saturation") (= jswitch "ColorConversion::this.gdUtil.Saturation")) 78 (or (= jswitch "ColorConversion::Lightness") (= jswitch "ColorConversion::this.gdUtil.Lightness")) 79 (or (= jswitch "LinkTools::CostSum") (= jswitch "LinkTools::this.gdUtil.CostSum")) 80 (or (= jswitch "FPS::FPS") (= jswitch "FPS::PreciseFPS")) 81 (or (= jswitch "TimeDelta")) 82 (or (= jswitch "SoundChannelVolume") (= jswitch "MusicChannelVolume")) 83 (or (= jswitch "MusicChannelPlayingOffset")) 84 (or (= jswitch "TimeFromStart")) 85 (or (= jswitch "TimeScale")) 86 (or (= jswitch "LayerTimeScale")) 87 (or (= jswitch "Time")) 88 (or (= jswitch "CameraZoom")) 89 (or (= jswitch "CameraX") (= jswitch "CameraCenterX")) 90 (or (= jswitch "CameraY") (= jswitch "CameraCenterY")) 91 (or (= jswitch "CameraRotation") (= jswitch "VueRotation") (= jswitch "CameraAngle")) 92 (or (= jswitch "CameraBorderLeft")) 93 (or (= jswitch "CameraBorderTop")) 94 (or (= jswitch "CameraBorderRight")) 95 (or (= jswitch "CameraBorderBottom")) 96 (or (= jswitch "ArrayTools::IndexOf") (= jswitch "ArrayTools::this.gdUtil.IndexOf")) 97 (or (= jswitch "Inventory::Count") (= jswitch "Inventories::ItemCount") (= jswitch "Inventories::this.gdUtil.ItemCount") (= jswitch "Inventories::ItemCapacity") (= jswitch "Inventories::this.gdUtil.ItemCapacity")) 98 (or (= jswitch "SceneInstancesCount")) 99 (or (= jswitch "PickedInstancesCount")) 100 (or (= jswitch "VariableChildCount")) 101 (or (= jswitch "GlobalVariableChildCount")) 102 103))
                (label jswitch_label
                    (when (<= jcase 0)
                    (return jreturn (JR/invoke (this :f_state) :jm_gamepadCount)))
                    (when (<= jcase 1)
                    (do
                        (var _separator (jm_operator _arg ","))
                        (if (< _separator 0)
                            (do
                            (return jreturn 0)))
                        (return jreturn (JR/invoke (this :f_state) :jm_touchStick (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _separator))) (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _separator 1)))) (JR/endsWith _function "StickAngle")))))
                    (when (<= jcase 2)
                    (do
                        (var _stickComma (jm_operator _arg ","))
                        (return jreturn (JR/invoke (this :f_state) :jm_stick (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _stickComma))) (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _stickComma 1)))) (JR/endsWith _function "StickAngle")))))
                    (when (<= jcase 3)
                    (return jreturn (JR/invoke (this :f_state) :jm_lastButtonId (JR/d2i (JR/invoke this :jm_number _arg)))))
                    (when (<= jcase 4)
                    (do
                        (var _lastComma (jm_operator _arg ","))
                        (var _firstComma (jm_operator (JR/substring _arg 0 _lastComma) ","))
                        (return jreturn (JR/invoke (this :f_state) :jm_axisValue (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _firstComma))) (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _firstComma 1)) _lastComma)) (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _lastComma 1))))))))
                    (when (<= jcase 5)
                    (return jreturn (JR/invoke ((this :f_state) :f_dialogs) :jm_number (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 6)
                    (do
                        (var _separator (jm_operator _arg ","))
                        (if (< _separator 0)
                            (do
                            (return jreturn (JR/i32 (- 1)))))
                        (var _searched (JR/invoke this :jm_text (JR/substring _arg 0 _separator)))
                        (return jreturn (JR/indexOf _searched (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _separator 1))))))))
                    (when (<= jcase 7)
                    (return jreturn (length (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 8)
                    (return jreturn (JR/invoke this :jm_betweenPositions _arg true)))
                    (when (<= jcase 9)
                    (return jreturn (JR/invoke (this :f_state) :jm_orientationAlpha)))
                    (when (<= jcase 10)
                    (return jreturn (JR/invoke (this :f_state) :jm_orientationBeta)))
                    (when (<= jcase 11)
                    (return jreturn (JR/invoke (this :f_state) :jm_orientationGamma)))
                    (when (<= jcase 12)
                    (return jreturn (JR/invoke ((this :f_state) :f_saves) :jm_elapsed true (JR/invoke (this :f_state) :jm_sceneTime))))
                    (when (<= jcase 13)
                    (return jreturn (JR/invoke ((this :f_state) :f_saves) :jm_elapsed false (JR/invoke (this :f_state) :jm_sceneTime))))
                    (when (<= jcase 14)
                    (return jreturn (* (JR/invoke this :jm_number _arg) (/ math/pi 180))))
                    (when (<= jcase 15)
                    (return jreturn (* (JR/invoke this :jm_number _arg) (/ 180 math/pi))))
                    (when (<= jcase 16)
                    (return jreturn (math/cos (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 17)
                    (return jreturn (cmp (JR/invoke this :jm_number _arg) 0)))
                    (when (<= jcase 18)
                    (return jreturn (math/sin (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 19)
                    (var _axes (jm_operator _arg ","))
                    (return jreturn (math/atan2 (JR/invoke this :jm_number (JR/substring _arg 0 _axes)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _axes 1)))))))
                    (when (<= jcase 20)
                    (return jreturn (JR/invoke this :jm_betweenPositions _arg false)))
                    (when (<= jcase 21)
                    (do
                        (JR/invoke this :jm_collect (jm_path _arg) (this :f_other))
                        (var _horizontal (JR/endsWith _function "X"))
                        (var _min (Integer/jstatic_MAX_VALUE))
                        (var _max (Integer/jstatic_MIN_VALUE))
                        (do (def jeach (JR/iterableValues (this :f_other))) (var jindex 0)
                            (while (< jindex (length jeach)) (var _item (jeach jindex)) (++ jindex)
                                (do
                            (if (not (JR/invoke _item :jm_isDestroyed))
                                (do
                                (set _min (min _min (if _horizontal (JR/invoke _item :jm_getXP) (JR/invoke _item :jm_getYP))))
                                (set _max (max _max (if _horizontal (JR/invoke _item :jm_getX2) (JR/invoke _item :jm_getY2)))))))))
                        (if (< _max _min)
                            (do
                            (return jreturn (if _horizontal (JR/i32 (+ (JR/invoke (this :f_state) :jm_cameraLeft "") (JR/idiv (JR/invoke (this :f_util) :jm_SceneWindowWidth) 2))) (JR/i32 (+ (JR/invoke (this :f_state) :jm_cameraTop "") (JR/idiv (JR/invoke (this :f_util) :jm_SceneWindowHeight) 2)))))))
                        (return jreturn (/ (+ _max _min) 2))))
                    (when (<= jcase 22)
                    (JR/invoke this :jm_collect (jm_path _arg) (this :f_other))
                    (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) 0 (JR/invoke this :jm_numericVariable ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject) (if (JR/endsWith _function "RoomID") "__DungeonGenerator.RoomID" "__DungeonGenerator.Neighbors")))))
                    (when (<= jcase 23)
                    (JR/invoke this :jm_collect (jm_path _arg) (this :f_other))
                    (return jreturn (if (JR/invoke (this :f_other) :jm_isEmpty) 0 (JR/invoke this :jm_numericVariable ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject) (jstatic_GRID_NEIGHBORS)))))
                    (when (<= jcase 24)
                    (return jreturn (JR/invoke this :jm_countInstances (jm_path _arg) true)))
                    (when (<= jcase 25)
                    (if (or (or (or (JR/contains _arg "][") (JR/contains _arg "].")) (JR/contains _arg ".VariableString(")) (JR/contains _arg "[\""))
                        (do
                        (return jreturn (JR/invoke this :jm_numericVariable (JR/invoke this :jm_scope _arg) (JR/invoke this :jm_structurePath _arg)))))
                    (return jreturn (JR/invoke this :jm_number _arg)))
                    (when (<= jcase 26)
                    (return jreturn (JR/invoke this :jm_numericVariable (this :f_game) (jm_path _arg))))
                    (when (<= jcase 27)
                    (do
                        (var _argument (JR/trim (JR/toString (JR/invoke (this :f_arguments) :jm_getOrDefault (jm_unquote _arg) 0))))
                        (return jreturn (if (= _argument "") 0.0 (Double/jm_parseDouble _argument)))))
                    (when (<= jcase 28)
                    (return jreturn (JR/invoke (this :f_util) :jm_SceneWindowWidth)))
                    (when (<= jcase 29)
                    (return jreturn (JR/invoke (this :f_util) :jm_SceneWindowHeight)))
                    (when (<= jcase 30)
                    (var _centerX (/ (JR/invoke (this :f_util) :jm_SceneWindowWidth) 2.0))
                    (var _mouseLayerX (JR/invoke this :jm_cameraLayer _arg))
                    (return jreturn (+ (+ (JR/invoke (this :f_state) :jm_projectedOrigin _mouseLayerX true) _centerX) (/ (- (JR/invoke (this :f_util) :jm_MouseX) _centerX) (JR/invoke (this :f_state) :jm_cameraZoom _mouseLayerX)))))
                    (when (<= jcase 31)
                    (var _centerY (/ (JR/invoke (this :f_util) :jm_SceneWindowHeight) 2.0))
                    (var _mouseLayerY (JR/invoke this :jm_cameraLayer _arg))
                    (return jreturn (+ (+ (JR/invoke (this :f_state) :jm_projectedOrigin _mouseLayerY false) _centerY) (/ (- (JR/invoke (this :f_util) :jm_MouseY) _centerY) (JR/invoke (this :f_state) :jm_cameraZoom _mouseLayerY)))))
                    (when (<= jcase 32)
                    (var _divider (jm_operator _arg ","))
                    (var _lhs (JR/invoke this :jm_number (JR/substring _arg 0 _divider)))
                    (var _rhs (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _divider 1)))))
                    (return jreturn (if (= "min" _function) (min _lhs _rhs) (max _lhs _rhs))))
                    (when (<= jcase 33)
                    (var _weight (jm_operator _arg ","))
                    (var _boundary (jm_operator (JR/substring _arg 0 _weight) ","))
                    (var _from (JR/invoke this :jm_number (JR/substring _arg 0 _boundary)))
                    (return jreturn (+ _from (* (- (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _boundary 1)) _weight)) _from) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _weight 1))))))))
                    (when (<= jcase 34)
                    (var _last (jm_operator _arg ","))
                    (var _first (jm_operator (JR/substring _arg 0 _last) ","))
                    (return jreturn (max (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _first 1)) _last)) (min (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _last 1)))) (JR/invoke this :jm_number (JR/substring _arg 0 _first))))))
                    (when (<= jcase 35)
                    (return jreturn (JR/invoke (this :f_state) :jm_pinchCenter true (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 36)
                    (return jreturn (JR/invoke (this :f_state) :jm_pinchCenter false (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 37)
                    (return jreturn (JR/invoke (this :f_state) :jm_startedTouches)))
                    (when (<= jcase 38)
                    (return jreturn (JR/invoke (this :f_state) :jm_startedId (JR/d2i (JR/invoke this :jm_number _arg)))))
                    (when (<= jcase 39)
                    (var _idExpression _arg)
                    (var _touchSeparator (jm_operator _idExpression ","))
                    (do
                        (while (>= _touchSeparator 0)
                            (do
                        (set _idExpression (JR/substring _idExpression 0 _touchSeparator))
                        (set _touchSeparator (jm_operator _idExpression ",")))))
                    (var _touchId (JR/d2i (JR/invoke this :jm_number _idExpression)))
                    (return jreturn (JR/invoke (this :f_state) :jm_touchCoordinate _touchId (= "TouchX" _function))))
                    (when (<= jcase 40)
                    (try
                        (do
                        (return jreturn (Double/jm_parseDouble (JR/invoke this :jm_text _arg))))
                        ([jerror jfiber] (do (def jexception (JR/javaException jerror)) (cond (or (JR/exceptionIs jexception "NumberFormatException"))
                        (do (var _invalid jexception)
                        (return jreturn 0)) (propagate jerror jfiber))))))
                    (when (<= jcase 41)
                    (return jreturn (math/sqrt (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 42)
                    (var _moduloComma (jm_operator _arg ","))
                    (var _divisor (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _moduloComma 1)))))
                    (return jreturn (if (= _divisor 0) 0 (% (JR/invoke this :jm_number (JR/substring _arg 0 _moduloComma)) _divisor))))
                    (when (<= jcase 43)
                    (var _powerComma (jm_operator _arg ","))
                    (return jreturn (math/pow (JR/invoke this :jm_number (JR/substring _arg 0 _powerComma)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _powerComma 1)))))))
                    (when (<= jcase 44)
                    (return jreturn (math/floor (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 45)
                    (var _pixelComma (jm_operator _arg ","))
                    (var _px (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _pixelComma))))
                    (var _py (JR/d2i (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _pixelComma 1))))))
                    (return jreturn (JR/invoke (this :f_state) :jm_channel _function _px _py)))
                    (when (<= jcase 46)
                    (var _roundSeparator (jm_operator _arg ","))
                    (var _precision (math/pow 10 (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _roundSeparator 1))))))
                    (return jreturn (/ (math/floor (+ (* (JR/invoke this :jm_number (JR/substring _arg 0 _roundSeparator)) _precision) 0.5)) _precision)))
                    (when (<= jcase 47)
                    (return jreturn (math/floor (+ (JR/invoke this :jm_number _arg) 0.5))))
                    (when (<= jcase 48)
                    (return jreturn (math/ceil (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 49)
                    (return jreturn (JR/invoke this :jm_groupCenter _arg (JR/endsWith _function "X"))))
                    (when (<= jcase 50)
                    (return jreturn (jm_cardNumber (JR/invoke this :jm_number _arg) (JR/replace (JR/substring _function (JR/i32 (+ (JR/lastIndexOf _function "::") 2))) "this.gdUtil." ""))))
                    (when (<= jcase 51)
                    (return jreturn (JR/imul (jstatic_RANKS_PER_SUIT) (jstatic_SUITS))))
                    (when (<= jcase 52)
                    (do
                        (var _edgeSeparator (jm_operator _arg ","))
                        (if (< _edgeSeparator 0)
                            (do
                            (return jreturn 0)))
                        (JR/invoke this :jm_rectangleObjects (JR/trim (JR/substring _arg 0 _edgeSeparator)))
                        (if (JR/invoke (this :f_other) :jm_isEmpty)
                            (do
                            (return jreturn 0)))
                        (var _center (JR/invoke this :jm_sourceLayer (this :f_other)))
                        (JR/invoke this :jm_rectangleObjects (JR/trim (JR/substring _arg (JR/i32 (+ _edgeSeparator 1)))))
                        (if (JR/invoke (this :f_other) :jm_isEmpty)
                            (do
                            (return jreturn 0)))
                        (return jreturn (jm_distanceToClosestEdge _center (JR/invoke this :jm_sourceLayer (this :f_other))))))
                    (when (<= jcase 53)
                    (return jreturn (JR/i32 (- (jstatic_RANKS_PER_SUIT) 1))))
                    (when (<= jcase 54)
                    (return jreturn (JR/invoke ((this :f_state) :f_curves) :jm_endpoint (JR/invoke this :jm_text _arg) (JR/endsWith _function "X"))))
                    (when (<= jcase 55)
                    (do
                        (var _splitAt (jm_operator _arg ","))
                        (if (< _splitAt 0)
                            (do
                            (error (JR/newException "IllegalArgumentException" "Expected angle and distance"))))
                        (var _radians (* (JR/invoke this :jm_number (JR/substring _arg 0 _splitAt)) (/ math/pi 180)))
                        (var _distance (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _splitAt 1)))))
                        (return jreturn (* _distance (if (JR/startsWith _function "X") (math/cos _radians) (math/sin _radians))))))
                    (when (<= jcase 56)
                    (return jreturn (jm_parseChoice (JR/invoke this :jm_choose _arg))))
                    (when (<= jcase 57)
                    (var _stepSeparator (jm_operator _arg ","))
                    (var _limitSeparator (jm_operator (JR/substring _arg 0 _stepSeparator) ","))
                    (return jreturn (JR/invoke (this :f_util) :jm_RandomWithStep (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _limitSeparator))) (JR/d2i (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _limitSeparator 1)) _stepSeparator))) (JR/d2i (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _stepSeparator 1))))))))
                    (when (<= jcase 58)
                    (return jreturn (JR/invoke ((this :f_state) :f_noise) :jm_seed)))
                    (when (<= jcase 59)
                    (do
                        (var _noiseSeparator (jm_operator _arg ","))
                        (return jreturn (JR/invoke (this :f_state) :jm_noise2d "" (JR/invoke this :jm_number (JR/substring _arg 0 _noiseSeparator)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _noiseSeparator 1))))))))
                    (when (<= jcase 60)
                    (do
                        (var _noiseSecondComma (jm_operator _arg ","))
                        (var _noiseFirstComma (jm_operator (JR/substring _arg 0 _noiseSecondComma) ","))
                        (var _generator (JR/invoke this :jm_text (JR/substring _arg 0 _noiseFirstComma)))
                        (return jreturn (JR/invoke (this :f_state) :jm_noise2d _generator (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _noiseFirstComma 1)) _noiseSecondComma)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _noiseSecondComma 1))))))))
                    (when (<= jcase 61)
                    (do
                        (var _numbers (JR/tagArray "D" (array/new-filled 5 0.0)))
                        (var _end (length _arg))
                        (do
                            (var _index 4)
                            (while (>= (let [jv _index] jv) 0)
                                (do
                            (var _start (jm_operator (JR/substring _arg 0 _end) ","))
                            (set (_numbers _index) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _start 1)) _end)))
                            (set _end _start))
                                (do (set _index (JR/i32 (- _index 1))))))
                        (if (= (_numbers 2) (_numbers 1))
                            (do
                            (return jreturn (_numbers 3))))
                        (return jreturn (+ (_numbers 3) (/ (* (- (_numbers 0) (_numbers 1)) (- (_numbers 4) (_numbers 3))) (- (_numbers 2) (_numbers 1)))))))
                    (when (<= jcase 62)
                    (return jreturn (JR/invoke (this :f_util) :jm_RandomFloat (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 63)
                    (var _floatComma (jm_operator _arg ","))
                    (return jreturn (JR/invoke (this :f_util) :jm_RandomFloatInRange (JR/invoke this :jm_number (JR/substring _arg 0 _floatComma)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _floatComma 1)))))))
                    (when (<= jcase 64)
                    (var _comma (jm_operator _arg ","))
                    (return jreturn (JR/invoke (this :f_util) :jm_RandomInRange (JR/d2i (JR/invoke this :jm_number (JR/substring _arg 0 _comma))) (JR/d2i (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _comma 1))))))))
                    (when (<= jcase 65)
                    (return jreturn (JR/invoke (this :f_util) :jm_Random (JR/d2i (JR/invoke this :jm_number _arg)))))
                    (when (<= jcase 66)
                    (return jreturn (JR/invoke ((this :f_state) :f_dialogue) :jm_optionCount)))
                    (when (<= jcase 67)
                    (var _angleSeparator (jm_operator _arg ","))
                    (return jreturn (JR/math_IEEEremainder (- (JR/invoke this :jm_number (JR/substring _arg 0 _angleSeparator)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _angleSeparator 1))))) 360.0)))
                    (when (<= jcase 68)
                    (return jreturn (math/exp (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 69)
                    (return jreturn (math/abs (JR/invoke this :jm_number _arg))))
                    (when (<= jcase 70)
                    (JR/invoke ((this :f_state) :f_relativePointer) :jm_hover (JR/invoke (this :f_util) :jm_MouseX) (JR/invoke (this :f_util) :jm_MouseY))
                    (return jreturn (if (JR/endsWith _function "MovementX") (((this :f_state) :f_relativePointer) :f_dx) (((this :f_state) :f_relativePointer) :f_dy))))
                    (when (<= jcase 71)
                    (return jreturn (((this :f_state) :f_relativePointer) :f_touchSpeed)))
                    (when (<= jcase 72)
                    (return jreturn (JR/invoke (this :f_state) :jm_touchCoordinate (JR/d2i (JR/invoke this :jm_number _arg)) (JR/endsWith _function "TouchX"))))
                    (when (<= jcase 73)
                    (var _axis (JR/invoke this :jm_text _arg))
                    (if (= "X" _axis)
                        (do
                        (return jreturn (- (JR/math_IEEEremainder ((this :f_state) :f_cameraPitch) 360)))))
                    (if (= "Y" _axis)
                        (do
                        (return jreturn (JR/math_IEEEremainder ((this :f_state) :f_cameraYaw) 360))))
                    (error (JR/newException "UnsupportedOperationException" (string "Camera axis " (JR/str _axis)))))
                    (when (<= jcase 74)
                    (return jreturn (JR/invoke (this :f_state) :jm_timerSeconds (JR/invoke this :jm_text _arg))))
                    (when (<= jcase 75)
                    (return jreturn ((this :f_state) :f_intersectionX)))
                    (when (<= jcase 76)
                    (return jreturn ((this :f_state) :f_intersectionY)))
                    (when (<= jcase 77)
                    (return jreturn (* ((GDRecolorizer/Hsl/jnew_1 (GDInstruction/jm_tintColor (JR/invoke this :jm_text _arg))) :f_hue) 360)))
                    (when (<= jcase 78)
                    (return jreturn (* ((GDRecolorizer/Hsl/jnew_1 (GDInstruction/jm_tintColor (JR/invoke this :jm_text _arg))) :f_saturation) 100)))
                    (when (<= jcase 79)
                    (return jreturn (* ((GDRecolorizer/Hsl/jnew_1 (GDInstruction/jm_tintColor (JR/invoke this :jm_text _arg))) :f_lightness) 100)))
                    (when (<= jcase 80)
                    (JR/invoke this :jm_collect (JR/trim _arg) (this :f_other))
                    (if (JR/invoke (this :f_other) :jm_isEmpty)
                        (do
                        (return jreturn 0)))
                    (return jreturn (JR/invoke this :jm_numericVariable ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject) (GDLinkedGrid/jstatic_DISTANCE))))
                    (when (<= jcase 81)
                    (return jreturn (JR/invoke (this :f_state) :jm_frameRate)))
                    (when (<= jcase 82)
                    (return jreturn (JR/invoke (this :f_util) :jm_TimeDelta)))
                    (when (<= jcase 83)
                    (do
                        (var _volumeChannel (JR/invoke (if (= "SoundChannelVolume" _function) ((this :f_game) :f_soundChannels) ((this :f_game) :f_musicChannels)) :jm_get (JR/d2i (JR/invoke this :jm_number _arg))))
                        (return jreturn (if (nil? _volumeChannel) 0 (+ (_volumeChannel :f_volume) (_volumeChannel :f_volumeFraction))))))
                    (when (<= jcase 84)
                    (var _music (JR/invoke ((this :f_game) :f_musicChannels) :jm_get (JR/d2i (JR/invoke this :jm_number _arg))))
                    (return jreturn (if (nil? _music) 0 (/ (JR/l2d (JR/invoke (_music :f_player) :jm_getMediaTime)) 1000000.0))))
                    (when (<= jcase 85)
                    (return jreturn (* (JR/l2d (JR/invoke (this :f_state) :jm_sceneTime)) 0.001)))
                    (when (<= jcase 86)
                    (return jreturn ((this :f_state) :f_timeScale)))
                    (when (<= jcase 87)
                    (return jreturn (JR/invoke ((this :f_state) :f_layerTimeScale) :jm_getOrDefault (JR/invoke this :jm_text _arg) 1.0)))
                    (when (<= jcase 88)
                    (return jreturn (JR/l2d (JR/invoke (this :f_util) :jm_Time (JR/invoke this :jm_text _arg)))))
                    (when (<= jcase 89)
                    (return jreturn (JR/invoke (this :f_state) :jm_cameraZoom (JR/invoke this :jm_cameraLayer _arg))))
                    (when (<= jcase 90)
                    (return jreturn (+ (JR/invoke (this :f_state) :jm_cameraLeft (JR/invoke this :jm_cameraLayer _arg)) (/ (JR/invoke (this :f_util) :jm_SceneWindowWidth) 2.0))))
                    (when (<= jcase 91)
                    (return jreturn (+ (JR/invoke (this :f_state) :jm_cameraTop (JR/invoke this :jm_cameraLayer _arg)) (/ (JR/invoke (this :f_util) :jm_SceneWindowHeight) 2.0))))
                    (when (<= jcase 92)
                    (return jreturn (JR/invoke ((this :f_state) :f_cameraAngles) :jm_getOrDefault (JR/invoke this :jm_cameraLayer _arg) 0.0)))
                    (when (<= jcase 93)
                    (return jreturn (JR/invoke (this :f_state) :jm_cameraLeft (JR/invoke this :jm_cameraLayer _arg))))
                    (when (<= jcase 94)
                    (return jreturn (JR/invoke (this :f_state) :jm_cameraTop (JR/invoke this :jm_cameraLayer _arg))))
                    (when (<= jcase 95)
                    (return jreturn (JR/i32 (+ (JR/invoke (this :f_state) :jm_cameraLeft (JR/invoke this :jm_cameraLayer _arg)) (JR/invoke (this :f_util) :jm_SceneWindowWidth)))))
                    (when (<= jcase 96)
                    (return jreturn (JR/i32 (+ (JR/invoke (this :f_state) :jm_cameraTop (JR/invoke this :jm_cameraLayer _arg)) (JR/invoke (this :f_util) :jm_SceneWindowHeight)))))
                    (when (<= jcase 97)
                    (var _splitAt (jm_operator _arg ","))
                    (if (< _splitAt 0)
                        (do
                        (return jreturn (JR/i32 (- 1)))))
                    (var _sourceName (jm_path (JR/trim (JR/substring _arg 0 _splitAt))))
                    (var _items (JR/invoke (this :f_variables) :jm_get (JR/invoke this :jm_scope _sourceName) _sourceName))
                    (if (not (JR/invoke (JR/classOf _items) :jm_isArray))
                        (do
                        (return jreturn (JR/i32 (- 1)))))
                    (var _sought (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _splitAt 1)))))
                    (do
                        (var _at 0)
                        (while (< (let [jv _at] jv) (Array/jm_getLength _items))
                            (do
                        (var _item (Array/jm_get _items _at))
                        (if (and (JR/instanceOf _item "Number") (= (JR/invoke _item :jm_doubleValue) _sought))
                            (do
                            (return jreturn _at))))
                            (do (set _at (JR/i32 (+ _at 1))))))
                    (return jreturn (JR/i32 (- 1))))
                    (when (<= jcase 98)
                    (var _separator (jm_operator _arg ","))
                    (if (< _separator 0)
                        (do
                        (return jreturn 0)))
                    (var _inventoryName (JR/invoke this :jm_text (JR/substring _arg 0 _separator)))
                    (var _itemName (JR/invoke this :jm_text (JR/substring _arg (JR/i32 (+ _separator 1)))))
                    (if (= _itemName "")
                        (do
                        (return jreturn 0)))
                    (return jreturn (JR/invoke this :jm_numericVariable (this :f_scene) (string (string (string (string "Inventories." (JR/str _inventoryName)) ".") (JR/str _itemName)) (JR/str (if (JR/endsWith _function "ItemCapacity") ".Capacity" ".Count"))))))
                    (when (<= jcase 99)
                    (return jreturn (JR/invoke this :jm_countInstances (jm_path _arg) false)))
                    (when (<= jcase 100)
                    (return jreturn (JR/invoke this :jm_countInstances (jm_path _arg) true)))
                    (when (<= jcase 101)
                    (return jreturn (JR/invoke (this :f_variables) :jm_count (JR/invoke this :jm_scope _arg) (if (JR/contains _arg "][") (JR/invoke this :jm_structurePath _arg) (jm_path _arg)))))
                    (when (<= jcase 102)
                    (return jreturn (JR/invoke (this :f_variables) :jm_count (this :f_game) (jm_path _arg))))
                    (when (<= jcase 103)
                    (var _dot (JR/indexOf _function (get "." 0)))
                    (if (> _dot 0)
                        (do
                        (var _name (JR/substring _function 0 _dot))
                        (var _method (JR/substring _function (JR/i32 (+ _dot 1))))
                        (var _layer nil)
                        (if (and (< (this :f_selected) (JR/invoke (this :f_selection) :jm_size)) (= _name (((JR/invoke (this :f_selection) :jm_get (this :f_selected)) :f_gdObject) :f_name)))
                            (do
                            (set _layer (JR/invoke (this :f_selection) :jm_get (this :f_selected))))
                            (do
                            (JR/invoke this :jm_collect _name (this :f_other))
                            (if (JR/invoke (this :f_other) :jm_isEmpty)
                                (do
                                (return jreturn 0)))
                            (set _layer (JR/invoke this :jm_sourceLayer (this :f_other)))))
                        (var _behaviorSeparator (JR/indexOf _method "::"))
                        (if (not= (_layer :f_dialogueBox) (GDDialogueBox/jstatic_EMPTY))
                            (do
                            (if (= _method "LineCount")
                                (do
                                (return jreturn (JR/invoke (_layer :f_dialogueBox) :jm_lineCount))))
                            (if (= _method "CurrentLineIndex")
                                (do
                                (return jreturn (JR/invoke (_layer :f_dialogueBox) :jm_lineIndex))))))
                        (if (and (not= (_layer :f_weaponHud) (GDWeaponHud/jstatic_EMPTY)) (= _method "ActiveSlot"))
                            (do
                            (return jreturn (JR/invoke (_layer :f_weaponHud) :jm_selected))))
                        (if (JR/startsWith _method "FireBullet::")
                            (do
                            (var _stat (jm_term (JR/substring _method (length "FireBullet::"))))
                            (if (= _stat "ReloadTimeLeft")
                                (do
                                (return jreturn (max 0 (- (JR/invoke this :jm_numericVariable (_layer :f_gdObject) "__behavior.FireBullet.ReloadDuration") (JR/invoke (this :f_state) :jm_readObjectTimer _layer "__FireBullet.ReloadingTimer"))))))
                            (if (or (or (or (= _stat "ShotsPerReload") (= _stat "ShotsBeforeNextReload")) (= _stat "AmmoQuantity")) (= _stat "ReloadDuration"))
                                (do
                                (return jreturn (JR/invoke this :jm_numericVariable (_layer :f_gdObject) (string "__behavior.FireBullet." (JR/str _stat))))))))
                        (if (not= (_layer :f_upgradePicker) (GDUpgradePicker/jstatic_EMPTY))
                            (do
                            (if (or (= _method "RerollCount") (= _method "this.gdUtil.RerollCount"))
                                (do
                                (return jreturn ((_layer :f_upgradePicker) :f_rerolls))))
                            (if (or (= _method "CardCount") (= _method "this.gdUtil.CardCount"))
                                (do
                                (return jreturn (JR/invoke (_layer :f_upgradePicker) :jm_count))))))
                        (if (JR/startsWith _method "PlayingCard::")
                            (do
                            (return jreturn (JR/invoke this :jm_behaviorValue _layer _function _arg))))
                        (if (and (and (> _behaviorSeparator 0) (JR/endsWith _method "Id")) (= _arg ""))
                            (do
                            (var _behavior (JR/substring _method 0 (JR/i32 (+ _behaviorSeparator 2))))
                            (var _property (jm_term (JR/substring _method (JR/i32 (+ _behaviorSeparator 2)))))
                            (return jreturn (JR/invoke this :jm_numericVariable (_layer :f_gdObject) (string (JR/str _behavior) (JR/str _property))))))
                        (if (or (= _method "TweenBehavior::Progress") (= _method "TweenBehavior::this.gdUtil.Progress"))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_tweens) :jm_progress _layer (JR/invoke this :jm_text _arg) (JR/invoke (this :f_state) :jm_sceneTime)))))
                        (if (or (or (= "JoystickAngle" _method) (= "JoystickForce" _method)) (= "StickAngle" _method))
                            (do
                            (return jreturn (JR/invoke (this :f_state) :jm_joystick _layer (not (= "JoystickForce" _method))))))
                        (if (and (= "StickForce" _method) (JR/instanceOf (_layer :f_gdObject) "SoftJoystickInterface"))
                            (do
                            (return jreturn (JR/invoke (this :f_state) :jm_joystick _layer false))))
                        (if (or (= _method "PlatformerObject::MaxSpeed") (= _method "PlatformerObject::this.gdUtil.MaxSpeed"))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_maximumSpeed _layer))))
                        (if (JR/startsWith _method "PlatformerObject::")
                            (do
                            (var _setting (JR/replace (JR/substring _method (JR/i32 (+ _behaviorSeparator 2))) "this.gdUtil." ""))
                            (do (def jswitch _setting)
                                (cond
                                    (or (= jswitch "Gravity")) (do
                                    (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_gravity _layer)))
                                    (or (= jswitch "MaxFallingSpeed")) (do
                                    (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_maxFall _layer)))
                                    (or (= jswitch "JumpSustainTime")) (do
                                    (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_sustain _layer)))
                                    (or (= jswitch "JumpSpeed")) (do
                                    (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_jumpSpeed _layer)))))))
                        (if (JR/startsWith _method "PlatformerEvaluator::")
                            (do
                            (var _measurement (JR/replace (JR/substring _method (JR/i32 (+ _behaviorSeparator 2))) "this.gdUtil." ""))
                            (var _jumpSeparator (jm_operator _arg ","))
                            (if (or (= _measurement "JumpPeakY") (= _measurement "JumpPeakTime"))
                                (do
                                (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_evaluateJump _layer _measurement 0 (JR/invoke this :jm_number _arg)))))
                            (if (and (>= _jumpSeparator 0) (or (or (= _measurement "JumpY") (= _measurement "JumpUpTime")) (= _measurement "JumpDownTime")))
                                (do
                                (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_evaluateJump _layer _measurement (JR/invoke this :jm_number (JR/substring _arg 0 _jumpSeparator)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _jumpSeparator 1))))))))))
                        (if (or (JR/endsWith _method "::CurrentSpeed") (JR/endsWith _method "::this.gdUtil.CurrentSpeed"))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_platforms) :jm_horizontalSpeed _layer))))
                        (if (or (JR/startsWith _method "Physics2::") (JR/startsWith _method "Physics2Behavior::"))
                            (do
                            (var _property (JR/replace (JR/substring _method (JR/i32 (+ (JR/indexOf _method "::") 2))) "this.gdUtil." ""))
                            (if (= _property "TimeScale")
                                (do
                                (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_timeScale))))
                            (if (and (JR/contains _property "Joint") (not (= _property "JointReactionForce")))
                                (do
                                (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_jointValue _property (JR/d2i (JR/invoke this :jm_number _arg))))))
                            (if (= _property "Mass")
                                (do
                                (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_mass _layer))))
                            (if (= _property "MassCenterX")
                                (do
                                (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_massCenter _layer true))))
                            (if (= _property "MassCenterY")
                                (do
                                (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_massCenter _layer false))))
                            (if (= _property "LinearVelocityAngle")
                                (do
                                (if (not (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_ready))
                                    (do
                                    (return jreturn 0)))
                                (return jreturn (* (math/atan2 (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_velocity _layer false) (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_velocity _layer true)) (/ 180 math/pi)))))
                            (if (or (= _property "LinearVelocity") (= _property "LinearVelocityLength"))
                                (do
                                (if (not (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_ready))
                                    (do
                                    (return jreturn 0)))
                                (return jreturn (JR/math_hypot (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_velocity _layer true) (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_velocity _layer false)))))
                            (if (or (= _property "LinearVelocityX") (= _property "LinearVelocityY"))
                                (do
                                (if (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_ready)
                                    (do
                                    (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_velocity _layer (JR/endsWith _property "X")))))))))
                        (if (or (JR/endsWith _method "::JointReactionForce") (JR/endsWith _method "::this.gdUtil.JointReactionForce"))
                            (do
                            (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_reactionForce (JR/d2i (JR/invoke this :jm_number _arg))))))
                        (if (JR/startsWith _method "RectangleMovement::")
                            (do
                            (return jreturn (JR/invoke (_layer :f_rectanglePath) :jm_value (JR/replace (JR/substring _method (JR/i32 (+ (JR/lastIndexOf _method (get ":" 0)) 1))) "this.gdUtil." "")))))
                        (if (and (JR/startsWith _method "SpeedPathMovement::") (JR/endsWith _method "MovementAngle"))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_curves) :jm_angle _layer))))
                        (if (and (JR/startsWith _method "SpeedPathMovement::") (JR/endsWith _method "Speed"))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_curves) :jm_speed _layer))))
                        (if (or (= "TopDownMovement::Angle" _method) (= "TopDownMovement::this.gdUtil.Angle" _method))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_topDown) :jm_angle _layer))))
                        (if (or (= _method "Territory::Completion") (= _method "Territory::this.gdUtil.Completion"))
                            (do
                            (return jreturn (JR/invoke (_layer :f_field) :jm_completion))))
                        (if (JR/startsWith _method "MarchingSquaresBehavior::")
                            (do
                            (var _fieldMethod (jm_term (JR/substring _method (JR/i32 (+ (JR/indexOf _method "::") 2)))))
                            (if (= "CellWidth" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_cellWidth))))
                            (if (= "CellHeight" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_cellHeight))))
                            (if (= "ContourThreshold" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_threshold))))
                            (if (= "DimensionX" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_columns))))
                            (if (= "DimensionY" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_rows))))
                            (if (or (= "AreaLeft" _fieldMethod) (= "AreaTop" _fieldMethod))
                                (do
                                (return jreturn 0)))
                            (if (= "AreaRight" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_width))))
                            (if (= "AreaBottom" _fieldMethod)
                                (do
                                (return jreturn (JR/invoke (_layer :f_field) :jm_height))))
                            (if (or (or (= "NormalX" _fieldMethod) (= "NormalY" _fieldMethod)) (= "NormalZ" _fieldMethod))
                                (do
                                (var _normalSeparator (jm_operator _arg ","))
                                (return jreturn (JR/invoke (_layer :f_field) :jm_normal (JR/invoke this :jm_number (JR/substring _arg 0 _normalSeparator)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _normalSeparator 1)))) (JR/i32 (- (get _fieldMethod 6) (get "X" 0)))))))
                            (if (= "FieldValue" _fieldMethod)
                                (do
                                (var _pointComma (jm_operator _arg ","))
                                (return jreturn (JR/invoke (_layer :f_field) :jm_valueAt (JR/invoke this :jm_number (JR/substring _arg 0 _pointComma)) (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _pointComma 1))))))))))
                        (if (and (and (JR/contains _method "::") (not (JR/startsWith _method "DraggableSliderControl::"))) (not (JR/startsWith _method "Physics2::this.gdUtil.LinearVelocity")))
                            (do
                            (return jreturn (JR/invoke this :jm_behaviorValue _layer _function _arg))))
                        (if (or (= _method "Charges") (= _method "this.gdUtil.Charges"))
                            (do
                            (return jreturn (JR/invoke (_layer :f_abilities) :jm_charges (JR/invoke this :jm_text _arg)))))
                        (if (= _method "ForceLength")
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_eventForces) :jm_speed _layer))))
                        (if (or (= _method "ForceX") (= _method "ForceY"))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_eventForces) :jm_component _layer (= _method "ForceX") (JR/invoke (this :f_state) :jm_frameIndex)))))
                        (if (= _method "ForceAngle")
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_eventForces) :jm_angle _layer))))
                        (if (= _method "ObjectTimerElapsedTime")
                            (do
                            (return jreturn (JR/invoke (this :f_state) :jm_readObjectTimer _layer (JR/invoke this :jm_text _arg)))))
                        (if (= _method "AngleToObject")
                            (do
                            (JR/invoke this :jm_collect (JR/trim _arg) (this :f_other))
                            (if (JR/invoke (this :f_other) :jm_isEmpty)
                                (do
                                (return jreturn 0)))
                            (var _center ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
                            (return jreturn (* (math/atan2 (JR/i32 (- (JR/invoke _center :jm_CenterY) (JR/invoke (_layer :f_gdObject) :jm_CenterY))) (JR/i32 (- (JR/invoke _center :jm_CenterX) (JR/invoke (_layer :f_gdObject) :jm_CenterX)))) (/ 180 math/pi)))))
                        (if (= _method "AngleToPosition")
                            (do
                            (var _angleSeparatorForPoint (jm_operator _arg ","))
                            (return jreturn (* (math/atan2 (- (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _angleSeparatorForPoint 1)))) (JR/invoke (_layer :f_gdObject) :jm_CenterY)) (- (JR/invoke this :jm_number (JR/substring _arg 0 _angleSeparatorForPoint)) (JR/invoke (_layer :f_gdObject) :jm_CenterX))) (/ 180 math/pi)))))
                        (if (= _method "VariableChildCount")
                            (do
                            (return jreturn (JR/invoke (this :f_variables) :jm_count (_layer :f_gdObject) (jm_path _arg)))))
                        (if (= _method "Sprite")
                            (do
                            (return jreturn (JR/invoke (JR/invoke _layer :jm_getIndexedAnimationInterface) :jm_getFrame))))
                        (if (= _method "XOffset")
                            (do
                            (return jreturn (_layer :f_textureOffsetX))))
                        (if (= _method "YOffset")
                            (do
                            (return jreturn (_layer :f_textureOffsetY))))
                        (if (= _method "ClaimedReward")
                            (do
                            (return jreturn (JR/invoke this :jm_numericVariable (_layer :f_gdObject) "ClaimedAmount"))))
                        (if (= _method "ActiveSlot")
                            (do
                            (return jreturn (JR/invoke this :jm_numericVariable (_layer :f_gdObject) "ActiveSlotNum"))))
                        (if (= _method "Variable")
                            (do
                            (return jreturn (JR/invoke this :jm_numericVariable (_layer :f_gdObject) _arg))))
                        (if (= "Physics2::this.gdUtil.LinearVelocityX" _method)
                            (do
                            (return jreturn (JR/invoke _layer :jm_isMovingX))))
                        (if (= "Physics2::this.gdUtil.LinearVelocityY" _method)
                            (do
                            (return jreturn (JR/invoke _layer :jm_isMovingY))))
                        (if (= "DistanceToPosition" _method)
                            (do
                            (var _distanceComma (jm_operator _arg ","))
                            (return jreturn (JR/math_hypot (- (JR/invoke this :jm_number (JR/substring _arg 0 _distanceComma)) (JR/invoke (_layer :f_gdObject) :jm_CenterX)) (- (JR/invoke this :jm_number (JR/substring _arg (JR/i32 (+ _distanceComma 1)))) (JR/invoke (_layer :f_gdObject) :jm_CenterY))))))
                        (if (= "Distance" _method)
                            (do
                            (JR/invoke this :jm_collect _arg (this :f_other))
                            (if (JR/invoke (this :f_other) :jm_isEmpty)
                                (do
                                (return jreturn 0)))
                            (var _target ((JR/invoke (this :f_other) :jm_get 0) :f_gdObject))
                            (return jreturn (JR/math_hypot (JR/i32 (- (JR/invoke _target :jm_CenterX) (JR/invoke (_layer :f_gdObject) :jm_CenterX))) (JR/i32 (- (JR/invoke _target :jm_CenterY) (JR/invoke (_layer :f_gdObject) :jm_CenterY)))))))
                        (if (= "ChosenLevel" _method)
                            (do
                            (return jreturn ((_layer :f_selector) :f_chosen))))
                        (if (= "ItemLevel" _method)
                            (do
                            (return jreturn (JR/invoke (_layer :f_shop) :jm_level (JR/invoke this :jm_text _arg)))))
                        (if (= "Money" _method)
                            (do
                            (return jreturn (JR/invoke (_layer :f_shop) :jm_money (JR/invoke this :jm_text _arg)))))
                        (if (or (= "Scale::Value" _method) (= "Scale::this.gdUtil.Value" _method))
                            (do
                            (return jreturn ((_layer :f_gdObject) :f_scaleX))))
                        (if (or (= "Value" _method) (= "this.gdUtil.Value" _method))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_panelControls) :jm_get _layer))))
                        (if (or (= "DraggableSliderControl::this.gdUtil.Value" _method) (= "DraggableSliderControl::Value" _method))
                            (do
                            (return jreturn (JR/invoke ((this :f_state) :f_sliderValues) :jm_getOrDefault _layer 0.0))))
                        (if (and (and (or (= "PointX" _method) (= "PointY" _method)) (JR/invoke (this :f_state) :jm_hasPhysics)) (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_hasAnchor _layer (jm_path (jm_unquote _arg))))
                            (do
                            (return jreturn (JR/invoke (JR/invoke (this :f_state) :jm_physics) :jm_anchorValue _layer (jm_path (jm_unquote _arg)) (= "PointX" _method)))))
                        (if (or (= "PointX" _method) (= "PointY" _method))
                            (do
                            (var _horizontal (= "PointX" _method))
                            (var _point (jm_path (jm_unquote _arg)))
                            (if (and (JR/invoke (this :f_state) :jm_hasOffsetOrigin (_layer :f_gdObject) _point) (not (JR/invoke ((this :f_state) :f_platforms) :jm_usesLayerBounds _layer)))
                                (do
                                (return jreturn (JR/invoke (this :f_state) :jm_spriteWorldPoint (_layer :f_gdObject) _point _horizontal))))
                            (var _coordinate (JR/invoke (this :f_state) :jm_pointOffset _layer _point (if _horizontal 0 1) (if _horizontal (this :f_pointOffsetX) (this :f_pointOffsetY))))
                            (var _scale (if _horizontal ((_layer :f_gdObject) :f_scaleX) ((_layer :f_gdObject) :f_scaleY)))
                            (var _offset (JR/javaRound (* (math/abs _scale) _coordinate) true))
                            (var _dimension (if _horizontal ((_layer :f_gdObject) :f_width) ((_layer :f_gdObject) :f_height)))
                            (return jreturn (JR/i32 (+ (if _horizontal (JR/invoke _layer :jm_getXP) (JR/invoke _layer :jm_getYP)) (if (< _scale 0) (JR/i32 (- _dimension _offset)) _offset))))))
                        (return jreturn (JR/invoke this :jm_expressionProperty (_layer :f_gdObject) _method)))))))
            (error (JR/newException "IllegalArgumentException" (string "Unsupported numeric expression " (JR/str _expression))))))
        (if (JR/invoke (this :f_arguments) :jm_containsKey _expression)
            (do
            (return jreturn (Double/jm_parseDouble (JR/toString (JR/invoke (this :f_arguments) :jm_get _expression))))))
        (if (JR/invoke ((this :f_state) :f_eventNumbers) :jm_containsKey _expression)
            (do
            (return jreturn (JR/invoke ((this :f_state) :f_eventNumbers) :jm_get _expression))))
        (var _arrayStart (JR/indexOf _expression (get "[" 0)))
        (var _arrayEnd (JR/indexOf _expression "]." (JR/i32 (+ _arrayStart 1))))
        (if (and (and (> _arrayStart 0) (> _arrayEnd _arrayStart)) (not (JR/invoke ((this :f_state) :f_structureStrings) :jm_isEmpty)))
            (do
            (var _arrayName (jm_path (JR/substring _expression 0 _arrayStart)))
            (var _item (JR/d2i (JR/invoke this :jm_number (JR/substring _expression (JR/i32 (+ _arrayStart 1)) _arrayEnd))))
            (var _key (string (string (string (JR/str _arrayName) (JR/charString (get "[" 0))) (JR/str _item)) (JR/str (JR/substring _expression _arrayEnd))))
            (if (JR/invoke ((this :f_state) :f_structureStrings) :jm_containsKey _key)
                (do
                (var _valueText (JR/invoke ((this :f_state) :f_structureStrings) :jm_get _key))
                (return jreturn (if (= _valueText "") 0 (Double/jm_parseDouble _valueText)))))))
        (var _dot (JR/indexOf _expression (get "." 0)))
        (if (and (> _dot 0) (not (JR/startsWith _expression "this.")))
            (do
            (JR/invoke this :jm_collect (JR/substring _expression 0 _dot) (this :f_other))
            (if (not (JR/invoke (this :f_other) :jm_isEmpty))
                (do
                (var _owner ((JR/invoke this :jm_sourceLayer (this :f_other)) :f_gdObject))
                (var _path (JR/substring _expression (JR/i32 (+ _dot 1))))
                (var _bracket (JR/indexOf _path (get "[" 0)))
                (if (and (> _bracket 0) (JR/endsWith _path "]"))
                    (do
                    (var _fieldName (JR/substring _path 0 _bracket))
                    (if (not (JR/invoke (this :f_variables) :jm_has _owner _fieldName))
                        (do
                        (return jreturn 0)))
                    (var _array (JR/invoke (this :f_variables) :jm_get _owner _fieldName))
                    (var _index (JR/d2i (JR/invoke this :jm_number (JR/substring _path (JR/i32 (+ _bracket 1)) (JR/i32 (- (length _path) 1))))))
                    (if (or (or (not (JR/invoke (JR/classOf _array) :jm_isArray)) (< _index 0)) (>= _index (Array/jm_getLength _array)))
                        (do
                        (return jreturn 0)))
                    (return jreturn (Double/jm_parseDouble (JR/toString (Array/jm_get _array _index))))))
                (return jreturn (JR/invoke this :jm_numericVariable _owner _path))))))
        (var _bracketStart (JR/indexOf _expression (get "[" 0)))
        (if (and (> _bracketStart 0) (JR/endsWith _expression "]"))
            (do
            (var _container (JR/substring _expression 0 _bracketStart))
            (var _parent (JR/invoke this :jm_scope _container))
            (var _field (jm_path _container))
            (if (not (JR/invoke (this :f_variables) :jm_has _parent _field))
                (do
                (return jreturn 0)))
            (var _values (JR/invoke (this :f_variables) :jm_get _parent _field))
            (if (and (not (JR/invoke (JR/classOf _values) :jm_isArray)) (JR/contains (JR/substring _expression _bracketStart) "."))
                (do
                (return jreturn (JR/invoke this :jm_numericVariable _parent (JR/invoke this :jm_structurePath _expression)))))
            (var _nested (JR/indexOf _expression "][" (JR/i32 (+ _bracketStart 1))))
            (if (and (> _nested 0) (JR/instanceOf _values ""))
                (do
                (var _row (JR/d2i (JR/invoke this :jm_number (JR/substring _expression (JR/i32 (+ _bracketStart 1)) _nested))))
                (var _col (JR/d2i (JR/invoke this :jm_number (JR/substring _expression (JR/i32 (+ _nested 2)) (JR/i32 (- (length _expression) 1))))))
                (var _rows _values)
                (if (or (or (or (< _row 0) (>= _row (length _rows))) (< _col 0)) (>= _col (length (_rows _row))))
                    (do
                    (return jreturn 0)))
                (return jreturn (Double/jm_parseDouble ((_rows _row) _col)))))
            (var _index (JR/d2i (JR/invoke this :jm_number (JR/substring _expression (JR/i32 (+ _bracketStart 1)) (JR/i32 (- (length _expression) 1))))))
            (if (or (or (not (JR/invoke (JR/classOf _values) :jm_isArray)) (< _index 0)) (>= _index (Array/jm_getLength _values)))
                (do
                (return jreturn 0)))
            (var _entry (Array/jm_get _values _index))
            (if (nil? _entry)
                (do
                (return jreturn 0)))
            (if (JR/instanceOf _entry "Number")
                (do
                (return jreturn (JR/invoke _entry :jm_doubleValue))))
            (return jreturn (Double/jm_parseDouble (JR/toString _entry)))))
        (return jreturn (JR/invoke this :jm_numericVariable (JR/invoke this :jm_scope _expression) (jm_path _expression))))))

(set jproto @{:java-type "GDInstructionOperands" :java-interfaces [] :jm_cardId jm_cardId :types_jm_cardId_2 ["Any" "GDGameLayer" "String" ]  :jm_cardId_2 jm_cardId :jm_setCardId jm_setCardId :types_jm_setCardId_3 ["Any" "GDGameLayer" "String" "DOUBLE" ]  :jm_setCardId_3 jm_setCardId :jm_checkCard jm_checkCard :types_jm_checkCard_4 ["Any" "GDGameLayer" "String" "String" "String" ]  :jm_checkCard_4 jm_checkCard :jm_sourceLayer jm_sourceLayer :types_jm_sourceLayer_1 ["Any" "ArrayList" ]  :jm_sourceLayer_1 jm_sourceLayer :jm_addPositionFilter jm_addPositionFilter :types_jm_addPositionFilter_5 ["Any" "String" "BOOLEAN" "String" "String" "BOOLEAN" ]  :jm_addPositionFilter_5 jm_addPositionFilter :jm_pickedCount jm_pickedCount :types_jm_pickedCount_2 ["Any" "String" "ArrayList" ]  :jm_pickedCount_2 jm_pickedCount :jm_countInstances jm_countInstances :types_jm_countInstances_2 ["Any" "String" "BOOLEAN" ]  :jm_countInstances_2 jm_countInstances :jm_collect jm_collect :types_jm_collect_2 ["Any" "String" "ArrayList" ]  :jm_collect_2 jm_collect :jm_copyGridFields jm_copyGridFields :types_jm_copyGridFields_3 ["Any" "GDGameLayer" "GDGameLayer" "[" ]  :jm_copyGridFields_3 jm_copyGridFields :jm_collectScene jm_collectScene :types_jm_collectScene_2 ["Any" "String" "ArrayList" ]  :jm_collectScene_2 jm_collectScene :jm_owner jm_owner :types_jm_owner_1 ["Any" "String" ]  :jm_owner_1 jm_owner :jm_expressionProperty jm_expressionProperty :types_jm_expressionProperty_2 ["Any" "GDObject" "String" ]  :jm_expressionProperty_2 jm_expressionProperty :jm_rectangleObjects jm_rectangleObjects :types_jm_rectangleObjects_1 ["Any" "String" ]  :jm_rectangleObjects_1 jm_rectangleObjects :jm_scope jm_scope :types_jm_scope_1 ["Any" "String" ]  :jm_scope_1 jm_scope :jm_variableText jm_variableText :types_jm_variableText_2 ["Any" "Any" "String" ]  :jm_variableText_2 jm_variableText :jm_rgbMean jm_rgbMean :types_jm_rgbMean_1 ["Any" "String" ]  :jm_rgbMean_1 jm_rgbMean :jm_hslToRgb jm_hslToRgb :types_jm_hslToRgb_1 ["Any" "String" ]  :jm_hslToRgb_1 jm_hslToRgb :jm_cameraLayer jm_cameraLayer :types_jm_cameraLayer_1 ["Any" "String" ]  :jm_cameraLayer_1 jm_cameraLayer :jm_structurePath jm_structurePath :types_jm_structurePath_1 ["Any" "String" ]  :jm_structurePath_1 jm_structurePath :jm_objectText jm_objectText :types_jm_objectText_2 ["Any" "String" "String" ]  :jm_objectText_2 jm_objectText :jm_choose jm_choose :types_jm_choose_1 ["Any" "String" ]  :jm_choose_1 jm_choose :jm_digits jm_digits :jm_digits_2 jm_digits :jm_text jm_text :types_jm_text_1 ["Any" "String" ]  :jm_text_1 jm_text :jm_numericVariable jm_numericVariable :types_jm_numericVariable_2 ["Any" "Any" "String" ]  :jm_numericVariable_2 jm_numericVariable :jm_behaviorValue jm_behaviorValue :types_jm_behaviorValue_3 ["Any" "GDGameLayer" "String" "String" ]  :jm_behaviorValue_3 jm_behaviorValue :jm_groupCenter jm_groupCenter :types_jm_groupCenter_2 ["Any" "String" "BOOLEAN" ]  :jm_groupCenter_2 jm_groupCenter :jm_betweenPositions jm_betweenPositions :types_jm_betweenPositions_2 ["Any" "String" "BOOLEAN" ]  :jm_betweenPositions_2 jm_betweenPositions :jm_number jm_number :types_jm_number_1 ["Any" "String" ]  :jm_number_1 jm_number})


