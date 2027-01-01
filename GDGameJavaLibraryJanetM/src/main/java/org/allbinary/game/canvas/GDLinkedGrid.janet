# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/IdentityHashMap :as IdentityHashMap)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Math :as Math)
(defn- GDInstruction/jm_link [& args] (JR/call jfile "./GDInstruction" "jm_link" args))

# LinkTools searches expand from the targets through the caller's eligible objects. 
# Java class GDLinkedGrid
(var jproto nil)
(var jcell_DISTANCE :jnone)
(var jstatic_DISTANCE nil)
(var jsetstatic_DISTANCE nil)
(var jnew_0 nil)
(var jm_enqueue nil)
(var jm_pathAction nil)
(var jm_reach nil)
(var jm_snap nil)
(var jm_linkIsometric nil)
(var jm_inCell nil)
(JR/aliasClass (curenv) "GDLinkedGrid/")
(var Node/jproto nil)
(var Node/jnew_3 nil)
(var Motion/jproto nil)
(var Motion/jnew_0 nil)
(var Motion/jm_moving nil)
(var Motion/jm_arrived nil)
(var Motion/jm_route nil)
(var Motion/jm_step nil)

# Java member class Node
(def- jenv_Node (make-env (curenv)))
(each jform '[
# Java class Node
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_layer _cost _depth]
    (var this (JR/constructorTable @{:jclass "Node" :jname "org.allbinary.game.canvas.Node" :f_layer nil :f_cost 0.0 :f_depth 0} jproto))
        
        
        
            (set (this :f_layer) _layer)
            (set (this :f_cost) _cost)
            (set (this :f_depth) _depth)
    this))

(set jproto @{:java-type "Node" :java-interfaces [] })

] (eval jform jenv_Node))
(JR/mergeClass (curenv) jenv_Node "Node/")

# Java member class Motion
(def- jenv_Motion (make-env (curenv)))
(each jform '[
# Java class Motion
(var jproto nil)
(var jnew_0 nil)
(var jm_moving nil)
(var jm_arrived nil)
(var jm_route nil)
(var jm_step nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Motion" :jname "org.allbinary.game.canvas.Motion" :f_path nil :f_next 0 :f_x 0.0 :f_y 0.0 :f_speed 0.0 :f_atNode false} jproto))
        (put this :f_path (ArrayList/jnew_0))
        
        
        
        
        
    this))

        
(set jm_moving (fn jm_moving [this]
            (< (this :f_next) (JR/invoke (this :f_path) :jm_size))))
        
(set jm_arrived (fn jm_arrived [this]
            (and (this :f_atNode) (not (JR/invoke this :jm_moving)))))
        
(set jm_route (fn jm_route [this _data _actor _terrain _destinations _costClass]
            (JR/invoke (this :f_path) :jm_clear)
            (set (this :f_next) 0)
            (set (this :f_atNode) false)
            (set (this :f_speed) 0)
            (set (this :f_x) (JR/invoke (_actor :f_gdObject) :jm_X))
            (set (this :f_y) (JR/invoke (_actor :f_gdObject) :jm_Y))
            (var _toward (IdentityHashMap/jnew_0))
            (var _available (IdentityHashMap/jnew_0))
            (do (def jeach (JR/iterableValues _terrain)) (var jindex 0)
                (while (< jindex (length jeach)) (var _cell (jeach jindex)) (++ jindex)
                    (do
                (if (not (JR/invoke _cell :jm_isDestroyed))
                    (do
                    (JR/invoke _available :jm_put _cell true))))))
            (var _open (ArrayList/jnew_0))
            (do (def jeach (JR/iterableValues _destinations)) (var jindex 0)
                (while (< jindex (length jeach)) (var _destination (jeach jindex)) (++ jindex)
                    (do
                (if (not (JR/invoke _destination :jm_isDestroyed))
                    (do
                    (JR/invoke _open :jm_add (Node/jnew_3 _destination 0 0))
                    (JR/invoke _available :jm_remove _destination))))))
            (var _field (string "linktools_Cost." (JR/str _costClass)))
            (do
                (while (and (not (JR/invoke _open :jm_isEmpty)) (not (JR/invoke _toward :jm_containsKey _actor)))
                    (do
                (var _current (JR/invoke _open :jm_remove (JR/i32 (- (JR/invoke _open :jm_size) 1))))
                (var _linked ((_current :f_layer) :f_linkedGDGameLayerList))
                (do
                    (var _i 0)
                    (var jbreak false)
                    (while (and (not jbreak) (< (let [jv _i] jv) (JR/invoke _linked :jm_size)))
                        (while true
                    (var _adjacent (JR/invoke _linked :jm_get _i))
                    (if (= _adjacent _actor)
                        (do
                        (JR/invoke _toward :jm_put _actor (_current :f_layer))
                        (do (set jbreak true) (break))))
                    (if (nil? (JR/invoke _available :jm_remove _adjacent))
                        (do
                        (break)))
                    (if (and (not (= _costClass "")) (not (JR/invoke (_data :f_variables) :jm_has (_adjacent :f_gdObject) _field)))
                        (do
                        (break)))
                    (var _weight (if (= _costClass "") 1 (JR/invoke _data :jm_numericVariable (_adjacent :f_gdObject) _field)))
                    (JR/invoke _toward :jm_put _adjacent (_current :f_layer))
                    (GDLinkedGrid/jm_enqueue _open (Node/jnew_3 _adjacent (+ (_current :f_cost) _weight) (JR/i32 (+ (_current :f_depth) 1)))) (break))
                        (unless jbreak (set _i (JR/i32 (+ _i 1)))))))))
            (var _step _actor)
            (do
                (while (JR/invoke _toward :jm_containsKey _step)
                    (do
                (var _destination (JR/invoke _toward :jm_get _step))
                (if (or (not= (JR/invoke (_destination :f_gdObject) :jm_X) (JR/invoke (_step :f_gdObject) :jm_X)) (not= (JR/invoke (_destination :f_gdObject) :jm_Y) (JR/invoke (_step :f_gdObject) :jm_Y)))
                    (do
                    (JR/invoke (this :f_path) :jm_add @[(JR/invoke (_destination :f_gdObject) :jm_X) (JR/invoke (_destination :f_gdObject) :jm_Y)])))
                (set _step _destination))))
            (JR/invoke this :jm_moving)))
        
(set jm_step (fn jm_step [this _actor _millis _acceleration _maximum _rotate _rotationSpeed _offset]
            (if (not (JR/invoke this :jm_moving))
                (do
                (break)))
            (var _dt (/ (JR/l2d _millis) 1000.0))
            (set (this :f_speed) (min _maximum (+ (this :f_speed) (* _acceleration _dt))))
            (var _target (JR/invoke (this :f_path) :jm_get (this :f_next)))
            (var _dx (- (_target 0) (this :f_x)))
            (var _dy (- (_target 1) (this :f_y)))
            (var _remaining (JR/math_hypot _dx _dy))
            (var _travel (* (this :f_speed) _dt))
            (set (this :f_atNode) (<= _remaining _travel))
            (if (this :f_atNode)
                (do
                (set (this :f_x) (_target 0))
                (set (this :f_y) (_target 1))
                (set (this :f_next) (JR/i32 (+ (this :f_next) 1)))
                (if (not (JR/invoke this :jm_moving))
                    (do
                    (set (this :f_speed) 0))))
                (do
                (set (this :f_x) (+ (this :f_x) (/ (* _dx _travel) _remaining)))
                (set (this :f_y) (+ (this :f_y) (/ (* _dy _travel) _remaining)))))
            (if _rotate
                (do
                (var _heading (+ (* (math/atan2 _dy _dx) (/ 180 math/pi)) _offset))
                (var _angle (JR/invoke (_actor :f_gdObject) :jm_Angle))
                (var _turn (JR/math_IEEEremainder (- _heading _angle) 360))
                (var _maxTurn (* _rotationSpeed _dt))
                (JR/invoke (_actor :f_gdObject) :jm_setAngle (JR/i16 (JR/l2i (JR/javaRound (+ _angle (max (- _maxTurn) (min _maxTurn _turn))) false))) _actor)))
            (JR/invoke _actor :jm_setPosition (JR/l2i (JR/javaRound (this :f_x) false)) (JR/l2i (JR/javaRound (this :f_y) false)) (JR/invoke _actor :jm_getZP))
            (JR/invoke _actor :jm_updateGDObject 0)))

(set jproto @{:java-type "Motion" :java-interfaces [] :jm_moving jm_moving :jm_moving_0 jm_moving :jm_arrived jm_arrived :jm_arrived_0 jm_arrived :jm_route jm_route :types_jm_route_5 ["Any" "GDInstruction" "GDGameLayer" "ArrayList" "ArrayList" "String" ]  :jm_route_5 jm_route :jm_step jm_step :types_jm_step_7 ["Any" "GDGameLayer" "LONG" "DOUBLE" "DOUBLE" "BOOLEAN" "DOUBLE" "DOUBLE" ]  :jm_step_7 jm_step})

] (eval jform jenv_Motion))
(JR/mergeClass (curenv) jenv_Motion "Motion/")

(set jstatic_DISTANCE (fn jstatic_DISTANCE []
  (when (= jcell_DISTANCE :jnone) (set jcell_DISTANCE "__linkTools.weightSum"))
  jcell_DISTANCE))
(set jsetstatic_DISTANCE (fn jsetstatic_DISTANCE [value] (set jcell_DISTANCE value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDLinkedGrid" :jname "org.allbinary.game.canvas.GDLinkedGrid"} jproto))
    this))
    
(set jm_enqueue (fn jm_enqueue [_open _node]
        (var _left 0)
        (var _right (JR/invoke _open :jm_size))
        (do
            (while (< _left _right)
                (do
            (var _middle (JR/idiv (JR/i32 (+ _left _right)) 2))
            (var _current (JR/invoke _open :jm_get _middle))
            (if (or (< (_current :f_cost) (_node :f_cost)) (and (= (_current :f_cost) (_node :f_cost)) (< (_current :f_depth) (_node :f_depth))))
                (do
                (set _right _middle))
                (do
                (set _left (JR/i32 (+ _middle 1))))))))
        (JR/invoke _open :jm_add _left _node)))
    
(set jm_pathAction (fn jm_pathAction [_data _operation]
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 0) (_data :f_selection))
        (var _terrain (ArrayList/jnew_0))
        (var _destinations (ArrayList/jnew_0))
        (if (= _operation "MoveTo")
            (do
            (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 2) _terrain)
            (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 3) _destinations)))
        (var _result false)
        (do
            (set (_data :f_selected) 0)
            (while (< (_data :f_selected) (JR/invoke (_data :f_selection) :jm_size))
                (while true
            (var _actor (JR/invoke (_data :f_selection) :jm_get (_data :f_selected)))
            (if (JR/invoke _actor :jm_isDestroyed)
                (do
                (break)))
            (if (= _operation "MoveTo")
                (do
                (var _motion (Motion/jnew_0))
                (if (JR/invoke _motion :jm_route _data _actor _terrain _destinations (JR/invoke _data :jm_text (JR/invoke _data :jm_p 4)))
                    (do
                    (JR/invoke ((_data :f_state) :f_linkMotion) :jm_put _actor _motion)
                    (set _result true))
                    (do
                    (JR/invoke ((_data :f_state) :f_linkMotion) :jm_remove _actor)))
                (break)))
            (var _motion (JR/invoke ((_data :f_state) :f_linkMotion) :jm_get _actor))
            (if (nil? _motion)
                (do
                (break)))
            (if (= _operation "ForgetPath")
                (do
                (JR/invoke ((_data :f_state) :f_linkMotion) :jm_remove _actor)
                (set _result true))
                (if (or (or (and (= _operation "HasReachedNode") (_motion :f_atNode)) (and (= _operation "HasReachedDestination") (JR/invoke _motion :jm_arrived))) (and (= _operation "IsMoving") (JR/invoke _motion :jm_moving)))
                (do
                (set _result true)))) (break))
                (do (set (_data :f_selected) (JR/i32 (+ (_data :f_selected) 1))))))
        _result))
    
(set jm_reach (fn jm_reach [_data _node _weighted]
    (label jreturn
        (var _matches (JR/invoke (_data :f_state) :jm_picks _node))
        (JR/invoke _matches :jm_reset)
        (var _candidates (ArrayList/jnew_0))
        (JR/invoke _data :jm_collectScene (JR/invoke _data :jm_p 1) _candidates)
        (do (def jeach (JR/iterableValues _candidates)) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (do
            (JR/invoke _matches :jm_consider _layer))))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 1) _candidates)
        (var _available (IdentityHashMap/jnew_0))
        (do (def jeach (JR/iterableValues _candidates)) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (do
            (if (not (JR/invoke _layer :jm_isDestroyed))
                (do
                (JR/invoke _available :jm_put _layer true))))))
        (var _targets (ArrayList/jnew_0))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 2) _targets)
        (if (or (JR/invoke _targets :jm_isEmpty) (JR/invoke _available :jm_isEmpty))
            (do
            (return jreturn false)))
        (var _initial (if _weighted (JR/invoke _data :jm_text (JR/invoke _data :jm_p 3)) ""))
        (var _limit (JR/invoke _data :jm_n (if _weighted 4 3)))
        (var _costClass (JR/invoke _data :jm_text (JR/invoke _data :jm_p (if _weighted 5 4))))
        (var _maxDepth (if _weighted (JR/invoke _data :jm_n 6) (Integer/jstatic_MAX_VALUE)))
        (var _skipFirst (and _weighted (or (JR/equalsIgnoreCase "yes" (JR/invoke _data :jm_p 7)) (JR/equalsIgnoreCase "true" (JR/invoke _data :jm_p 7)))))
        (var _path (string "linktools_Cost." (JR/str _costClass)))
        (var _open (ArrayList/jnew_0))
        (do (def jeach (JR/iterableValues _targets)) (var jindex 0)
            (while (< jindex (length jeach)) (var _target (jeach jindex)) (++ jindex)
                (while true
            (if (JR/invoke _target :jm_isDestroyed)
                (do
                (break)))
            (var _start (if (= _initial "") 0 (JR/invoke _data :jm_numericVariable (_target :f_gdObject) _initial)))
            (JR/invoke (_data :f_variables) :jm_set (_target :f_gdObject) (jstatic_DISTANCE) _start)
            (jm_enqueue _open (Node/jnew_3 _target _start 0)) (break))))
        (var _found false)
        (do
            (while (not (JR/invoke _open :jm_isEmpty))
                (while true
            (var _current (JR/invoke _open :jm_remove (JR/i32 (- (JR/invoke _open :jm_size) 1))))
            (if (>= (_current :f_depth) _maxDepth)
                (do
                (break)))
            (var _links ((_current :f_layer) :f_linkedGDGameLayerList))
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke _links :jm_size))
                    (while true
                (var _next (JR/invoke _links :jm_get _i))
                (if (not (JR/invoke _available :jm_containsKey _next))
                    (do
                    (break)))
                (if (and (not (= _costClass "")) (not (JR/invoke (_data :f_variables) :jm_has (_next :f_gdObject) _path)))
                    (do
                    (break)))
                (var _terrain (if (= _costClass "") 1 (JR/invoke _data :jm_numericVariable (_next :f_gdObject) _path)))
                (var _cost (if (or (= _terrain 0) _weighted) _terrain 1))
                (if (> (+ (_current :f_cost) _cost) _limit)
                    (do
                    (break)))
                (var _sum (if (and _skipFirst (= (_current :f_depth) 0)) (_current :f_cost) (+ (_current :f_cost) _cost)))
                (JR/invoke _available :jm_remove _next)
                (JR/invoke _matches :jm_include _next)
                (set _found true)
                (JR/invoke (_data :f_variables) :jm_set (_next :f_gdObject) (jstatic_DISTANCE) _sum)
                (jm_enqueue _open (Node/jnew_3 _next _sum (JR/i32 (+ (_current :f_depth) 1)))) (break))
                    (do (set _i (JR/i32 (+ _i 1)))))) (break))))
        (return jreturn _found))))
    
(set jm_snap (fn jm_snap [_data]
    (label jreturn
        (var _width (JR/invoke _data :jm_n 2))
        (var _height (JR/invoke _data :jm_n 3))
        (if (not (and (> _width 0) (> _height 0)))
            (do
            (return jreturn false)))
        (var _offsetX (JR/invoke _data :jm_n 4))
        (var _offsetY (JR/invoke _data :jm_n 5))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 1) (_data :f_selection))
        (do (def jeach (JR/iterableValues (_data :f_selection))) (var jindex 0)
            (while (< jindex (length jeach)) (var _layer (jeach jindex)) (++ jindex)
                (while true
            (if (JR/invoke _layer :jm_isDestroyed)
                (do
                (break)))
            (var _x (/ (- (JR/invoke (_layer :f_gdObject) :jm_X) _offsetX) _width))
            (var _y (/ (- (JR/invoke (_layer :f_gdObject) :jm_Y) _offsetY) _height))
            (var _col (JR/javaRound (* 2 _x) false))
            (var _row (JR/javaRound (* 2 _y) false))
            (if (not= (JR/lrem (JR/ladd _col _row) 2) 0)
                (do
                (var _dx (- _x (* (JR/l2d _col) 0.5)))
                (var _dy (- _y (* (JR/l2d _row) 0.5)))
                (if (> (math/abs _dx) (math/abs _dy))
                    (do
                    (set _col (JR/ladd _col (if (> _dx 0) 1 (JR/i32 (- 1))))))
                    (do
                    (set _row (JR/ladd _row (if (> _dy 0) 1 (JR/i32 (- 1)))))))))
            (JR/invoke _layer :jm_setPosition (JR/l2i (JR/javaRound (+ _offsetX (* (* (JR/l2d _col) 0.5) _width)) false)) (JR/l2i (JR/javaRound (+ _offsetY (* (* (JR/l2d _row) 0.5) _height)) false)) (JR/invoke _layer :jm_getZP))
            (JR/invoke _layer :jm_updateGDObject 0) (break))))
        (return jreturn true))))
    
(set jm_linkIsometric (fn jm_linkIsometric [_data]
    (label jreturn
        (var _width (JR/invoke _data :jm_n 3))
        (var _height (JR/invoke _data :jm_n 4))
        (if (not (and (> _width 0) (> _height 0)))
            (do
            (return jreturn false)))
        (var _diagonal (or (JR/equalsIgnoreCase "yes" (JR/invoke _data :jm_p 5)) (JR/equalsIgnoreCase "true" (JR/invoke _data :jm_p 5))))
        (var _neighbors (ArrayList/jnew_0))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 1) (_data :f_selection))
        (JR/invoke _data :jm_collect (JR/invoke _data :jm_p 2) _neighbors)
        (do (def jeach (JR/iterableValues (_data :f_selection))) (var jindex 0)
            (while (< jindex (length jeach)) (var _source (jeach jindex)) (++ jindex)
                (while true
            (if (JR/invoke _source :jm_isDestroyed)
                (do
                (break)))
            (do (def jeach (JR/iterableValues _neighbors)) (var jindex 0)
                (while (< jindex (length jeach)) (var _neighbor (jeach jindex)) (++ jindex)
                    (while true
                (if (or (= _source _neighbor) (JR/invoke _neighbor :jm_isDestroyed))
                    (do
                    (break)))
                (var _x (JR/i32 (math/abs (JR/i32 (- (JR/invoke (_source :f_gdObject) :jm_X) (JR/invoke (_neighbor :f_gdObject) :jm_X))))))
                (var _y (JR/i32 (math/abs (JR/i32 (- (JR/invoke (_source :f_gdObject) :jm_Y) (JR/invoke (_neighbor :f_gdObject) :jm_Y))))))
                (if (or (jm_inCell (- _x (* _width 0.5)) (- _y (* _height 0.5)) _width _height) (and _diagonal (or (jm_inCell (- _x _width) _y _width _height) (jm_inCell _x (- _y _height) _width _height))))
                    (do
                    (GDInstruction/jm_link _source _neighbor))) (break)))) (break))))
        (return jreturn true))))
    
(set jm_inCell (fn jm_inCell [_x _y _width _height]
        (< (+ (/ (math/abs _x) _width) (/ (math/abs _y) _height)) 0.5)))

(set jproto @{:java-type "GDLinkedGrid" :java-interfaces [] })


