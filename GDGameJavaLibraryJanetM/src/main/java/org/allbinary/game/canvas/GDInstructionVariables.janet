# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/reflect/Array :as Array)
(import ../../../../java/lang/reflect/Field :as Field)
(import ../../../../java/lang/reflect/Modifier :as Modifier)
(import ../../../../java/util/ArrayList :as ArrayList)
(import ../../../../java/util/Arrays :as Arrays)
(import ../../../../java/util/HashMap :as HashMap)
(import ../../../../java/util/Map :as Map)
(import ../../../../java/util/WeakHashMap :as WeakHashMap)
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Long :as Long)
(import ../../../../java/lang/Short :as Short)
(import ../../../../java/lang/Character :as Character)
(import ../../../../java/lang/Float :as Float)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Boolean :as Boolean)
(import ../../../../java/lang/Class :as Class)
(import ../../../../java/lang/Math :as Math)
(defn- GDVariableNameUtil/jm_getInstance [& args] (JR/call jfile "./GDVariableNameUtil" "jm_getInstance" args))

# Java class GDInstructionVariables
(var jproto nil)
(var jnew_0 nil)
(var jm_reset nil)
(var jm_field nil)
(var jm_get nil)
(var jm_has nil)
(var jm_convert nil)
(var jm_set nil)
(var jm_putDynamic nil)
(var jm_appendAll nil)
(var jm_reorder nil)
(var jm_pushString nil)
(var jm_removeChild nil)
(var jm_childKeys nil)
(var jm_structureKeys nil)
(var jm_count nil)
(var jm_removeAt nil)
(var jm_resize nil)
(var jm_collect nil)
(var jm_collectList nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDInstructionVariables" :jname "org.allbinary.game.canvas.GDInstructionVariables" :f_dynamic nil :f_fields nil :f_removed nil} jproto))
    (put this :f_dynamic (WeakHashMap/jnew_0))
    (put this :f_fields (HashMap/jnew_0))
    (put this :f_removed (JR/newJObject "Object"))
    this))

    
(set jm_reset (fn jm_reset [this]
        (JR/invoke (this :f_dynamic) :jm_clear)))
    
(set jm_field (fn jm_field [this _owner _key]
    (label jreturn
        (var _type (JR/classOf _owner))
        (if (not (JR/invoke (this :f_fields) :jm_containsKey _type))
            (do
            (var _names (HashMap/jnew_0))
            (do (def jeach (JR/iterableValues (JR/invoke _type :jm_getFields))) (var jindex 0)
                (while (< jindex (length jeach)) (var _field (jeach jindex)) (++ jindex)
                    (do
                (if (not (Modifier/jm_isStatic (JR/invoke _field :jm_getModifiers)))
                    (do
                    (var _previous (JR/invoke _names :jm_get (JR/invoke _field :jm_getName)))
                    (if (or (nil? _previous) (JR/invoke (JR/invoke _previous :jm_getDeclaringClass) :jm_isAssignableFrom (JR/invoke _field :jm_getDeclaringClass)))
                        (do
                        (JR/invoke _names :jm_put (JR/invoke _field :jm_getName) _field))))))))
            (JR/invoke (this :f_fields) :jm_put _type _names)))
        (if (and (not (= _key "")) (Character/jm_isDigit (get _key 0)))
            (do
            (return jreturn (JR/invoke (JR/invoke (this :f_fields) :jm_get _type) :jm_get (string "_" (JR/str _key))))))
        (return jreturn (JR/invoke (JR/invoke (this :f_fields) :jm_get _type) :jm_get _key)))))
    
(set jm_get (fn jm_get [this _owner _path]
        (if (or (nil? _owner) (= _owner (this :f_removed)))
            (do
            (break (this :f_removed))))
        (var _dot (JR/indexOf _path (get "." 0)))
        (if (> _dot 0)
            (do
            (break (JR/invoke this :jm_get (JR/invoke this :jm_get _owner (JR/substring _path 0 _dot)) (JR/substring _path (JR/i32 (+ _dot 1)))))))
        (if (and (and (JR/invoke (JR/classOf _owner) :jm_isArray) (not (= _path ""))) (Character/jm_isDigit (get _path 0)))
            (do
            (var _index (Integer/jm_parseInt _path))
            (if (and (>= _index 0) (< _index (Array/jm_getLength _owner)))
                (do
                (break (Array/jm_get _owner _index))))))
        (if (and (and (or (JR/instanceOf _owner "ArrayList") (JR/instanceOf _owner "BasicArrayList")) (not (= _path ""))) (Character/jm_isDigit (get _path 0)))
            (do
            (var _index (Integer/jm_parseInt _path))
            (if (JR/instanceOf _owner "ArrayList")
                (do
                (var _list _owner)
                (break (if (< _index (JR/invoke _list :jm_size)) (JR/invoke _list :jm_get _index) (this :f_removed)))))
            (var _list _owner)
            (break (if (< _index (JR/invoke _list :jm_size)) (JR/invoke _list :jm_get _index) (this :f_removed)))))
        (if (JR/instanceOf _owner "Map")
            (do
            (break (JR/invoke _owner :jm_get _path))))
        (if (and (JR/invoke (this :f_dynamic) :jm_containsKey _owner) (JR/invoke (JR/invoke (this :f_dynamic) :jm_get _owner) :jm_containsKey _path))
            (do
            (break (JR/invoke (JR/invoke (this :f_dynamic) :jm_get _owner) :jm_get _path))))
        (var _field (JR/invoke this :jm_field _owner _path))
        (if (nil? _field)
            (do
            (if (JR/instanceOf _owner "GDVariableNames")
                (do
                (var _value (JR/invoke _owner :jm_getVariableByName _path))
                (if (not= _value ((GDVariableNameUtil/jm_getInstance) :f_NOT_FOUND))
                    (do
                    (break _value)))))
            (break (this :f_removed))))
        (break (JR/invoke _field :jm_get _owner))))
    
(set jm_has (fn jm_has [this _owner _path]
        (if (> (JR/indexOf _path (get "." 0)) 0)
            (do
            (var _dot (JR/indexOf _path (get "." 0)))
            (break (and (JR/invoke this :jm_has _owner (JR/substring _path 0 _dot)) (JR/invoke this :jm_has (JR/invoke this :jm_get _owner (JR/substring _path 0 _dot)) (JR/substring _path (JR/i32 (+ _dot 1))))))))
        (var _value (JR/invoke this :jm_get _owner _path))
        (break (and (not= _value (this :f_removed)) (not (nil? _value))))))
    
(set jm_convert (fn jm_convert [_type _value]
        (if (= _type (JR/classForName "java.lang.String"))
            (do
            (break (JR/toString _value))))
        (if (JR/instanceOf _value "Number")
            (do
            (var _number _value)
            (if (= _type (Integer/jstatic_TYPE))
                (do
                (break (JR/invoke _number :jm_intValue))))
            (if (= _type (Long/jstatic_TYPE))
                (do
                (break (JR/invoke _number :jm_longValue))))
            (if (= _type (Float/jstatic_TYPE))
                (do
                (break (JR/invoke _number :jm_floatValue))))
            (if (= _type (Double/jstatic_TYPE))
                (do
                (break (JR/invoke _number :jm_doubleValue))))
            (if (= _type (Short/jstatic_TYPE))
                (do
                (break (JR/invoke _number :jm_shortValue))))))
        (break _value)))
    
(set jm_set (fn jm_set [this _owner _path _value]
        (if (= _path "")
            (do
            (break)))
        (var _dot (JR/indexOf _path (get "." 0)))
        (if (> _dot 0)
            (do
            (var _name (JR/substring _path 0 _dot))
            (if (not (JR/invoke this :jm_has _owner _name))
                (do
                (JR/invoke this :jm_set _owner _name (HashMap/jnew_0))))
            (JR/invoke this :jm_set (JR/invoke this :jm_get _owner _name) (JR/substring _path (JR/i32 (+ _dot 1))) _value)
            (break)))
        (if (and (and (JR/invoke (JR/classOf _owner) :jm_isArray) (Character/jm_isDigit (get _path 0))) (not= _value (this :f_removed)))
            (do
            (var _index (Integer/jm_parseInt _path))
            (if (and (>= _index 0) (< _index (Array/jm_getLength _owner)))
                (do
                (Array/jm_set _owner _index (jm_convert (JR/invoke (JR/classOf _owner) :jm_getComponentType) _value))
                (break)))))
        (if (JR/instanceOf _owner "Map")
            (do
            (var _values _owner)
            (if (= _value (this :f_removed))
                (do
                (JR/invoke _values :jm_remove _path))
                (do
                (JR/invoke _values :jm_put _path _value)))
            (break)))
        (var _field (JR/invoke this :jm_field _owner _path))
        (if (and (and (and (nil? _field) (not= _value (this :f_removed))) (JR/instanceOf _owner "GDVariableNames")) (JR/invoke _owner :jm_setVariableByName _path _value))
            (do
            (break)))
        (if (and (and (and (and (not (nil? _field)) (not= _value (this :f_removed))) (not (Modifier/jm_isFinal (JR/invoke _field :jm_getModifiers)))) (or (not (JR/invoke (JR/invoke _field :jm_getType) :jm_isPrimitive)) (not (JR/instanceOf _value "String")))) (or (not (JR/invoke (JR/classOf _value) :jm_isArray)) (JR/invoke (JR/invoke _field :jm_getType) :jm_isAssignableFrom (JR/classOf _value))))
            (do
            (JR/invoke _field :jm_set _owner (jm_convert (JR/invoke _field :jm_getType) _value))
            (if (JR/invoke (this :f_dynamic) :jm_containsKey _owner)
                (do
                (JR/invoke (JR/invoke (this :f_dynamic) :jm_get _owner) :jm_remove _path))))
            (do
            (JR/invoke this :jm_putDynamic _owner _path _value)))))
    
(set jm_putDynamic (fn jm_putDynamic [this _owner _path _value]
        (if (not (JR/invoke (this :f_dynamic) :jm_containsKey _owner))
            (do
            (JR/invoke (this :f_dynamic) :jm_put _owner (HashMap/jnew_0))))
        (JR/invoke (JR/invoke (this :f_dynamic) :jm_get _owner) :jm_put _path _value)))
    
(set jm_appendAll (fn jm_appendAll [this _owner _source _name]
    (label jreturn
        (var _array (JR/invoke this :jm_get _owner _source))
        (var _target (JR/invoke this :jm_get _owner _name))
        (if (and (JR/instanceOf _array "") (JR/instanceOf _target ""))
            (do
            (var _rows _array)
            (var _previous _target)
            (var _joined (array/new-filled (JR/i32 (+ (length _previous) (length _rows))) nil))
            (JR/arraycopy _previous 0 _joined 0 (length _previous))
            (do
                (var _index 0)
                (while (< (let [jv _index] jv) (length _rows))
                    (do
                (set (_joined (JR/i32 (+ (length _previous) _index))) (Arrays/jm_copyOf (_rows _index) (length (_rows _index)))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke this :jm_set _owner _name _joined)
            (return jreturn)))
        (var _start (Array/jm_getLength _target))
        (var _size (Array/jm_getLength _array))
        (var _result (Array/jm_newInstance (JR/invoke (JR/classOf _target) :jm_getComponentType) (JR/i32 (+ _start _size))))
        (JR/arraycopy _target 0 _result 0 _start)
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) _size)
                (do
            (var _value (Array/jm_get _array _i))
            (if (JR/instanceOf _value "")
                (do
                (Array/jm_set _result (JR/i32 (+ _start _i)) (Arrays/jm_copyOf _value (length _value))))
                (do
                (Array/jm_set _result (JR/i32 (+ _start _i)) _value))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke this :jm_set _owner _name _result))))
    
(set jm_reorder (fn jm_reorder [this _owner _name _shuffle]
        (var _array (JR/invoke this :jm_get _owner _name))
        (do
            (var _i (JR/i32 (- (Array/jm_getLength _array) 1)))
            (while (> (let [jv _i] jv) 0)
                (do
            (if _shuffle
                (do
                (var _pick (JR/d2i (* (math/random) (JR/i32 (+ _i 1)))))
                (var _value (Array/jm_get _array _i))
                (Array/jm_set _array _i (Array/jm_get _array _pick))
                (Array/jm_set _array _pick _value))
                (do
                (var _minimum _i)
                (do
                    (var _j 0)
                    (while (< (let [jv _j] jv) _i)
                        (do
                    (if (< (Double/jm_parseDouble (JR/toString (Array/jm_get _array _j))) (Double/jm_parseDouble (JR/toString (Array/jm_get _array _minimum))))
                        (do
                        (set _minimum _j))))
                        (do (set _j (JR/i32 (+ _j 1))))))
                (var _value (Array/jm_get _array _i))
                (Array/jm_set _array _i (Array/jm_get _array _minimum))
                (Array/jm_set _array _minimum _value))))
                (do (set _i (JR/i32 (- _i 1))))))))
    
(set jm_pushString (fn jm_pushString [this _owner _path _value]
        (var _current (JR/invoke this :jm_get _owner _path))
        (var _size (if (and (not (nil? _current)) (JR/invoke (JR/classOf _current) :jm_isArray)) (Array/jm_getLength _current) 0))
        (var _result (array/new-filled (JR/i32 (+ _size 1)) nil))
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) _size)
                (do
            (set (_result _index) (JR/str (Array/jm_get _current _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (_result _size) _value)
        (JR/invoke this :jm_set _owner _path _result)))
    
(set jm_removeChild (fn jm_removeChild [this _owner _path _child]
        (if (JR/invoke this :jm_has _owner _path)
            (do
            (JR/invoke this :jm_set (JR/invoke this :jm_get _owner _path) _child (this :f_removed))))))
    
(set jm_childKeys (fn jm_childKeys [this _owner _path]
    (label jreturn
        (if (not (JR/invoke this :jm_has _owner _path))
            (do
            (return jreturn (array/new-filled 0 nil))))
        (var _value (JR/invoke this :jm_get _owner _path))
        (if (JR/instanceOf _value "Map")
            (do
            (var _names (ArrayList/jnew_0))
            (do (def jeach (JR/iterableValues (JR/invoke _value :jm_keySet))) (var jindex 0)
                (while (< jindex (length jeach)) (var _key (jeach jindex)) (++ jindex)
                    (do
                (JR/invoke _names :jm_add (JR/str _key)))))
            (return jreturn (JR/invoke _names :jm_toArray (array/new-filled 0 nil)))))
        (if (or (or (JR/invoke (JR/classOf _value) :jm_isArray) (JR/instanceOf _value "ArrayList")) (JR/instanceOf _value "BasicArrayList"))
            (do
            (var _indices (array/new-filled (JR/invoke this :jm_count _owner _path) nil))
            (do
                (var _index 0)
                (while (< (let [jv _index] jv) (length _indices))
                    (do
                (set (_indices _index) (JR/str _index)))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (return jreturn _indices)))
        (if (or (or (JR/instanceOf _value "String") (JR/instanceOf _value "Boolean")) (JR/instanceOf _value "Number"))
            (do
            (return jreturn (array/new-filled 0 nil))))
        (var _names (ArrayList/jnew_0))
        (do (def jeach (JR/iterableValues (JR/invoke (JR/classOf _value) :jm_getFields))) (var jindex 0)
            (while (< jindex (length jeach)) (var _field (jeach jindex)) (++ jindex)
                (do
            (if (not (Modifier/jm_isStatic (JR/invoke _field :jm_getModifiers)))
                (do
                (JR/invoke _names :jm_add (JR/invoke _field :jm_getName)))))))
        (return jreturn (JR/invoke this :jm_structureKeys _value (JR/invoke _names :jm_toArray (array/new-filled 0 nil)))))))
    
(set jm_structureKeys (fn jm_structureKeys [this _structure _declared]
        (var _names (ArrayList/jnew_0))
        (do (def jeach (JR/iterableValues _declared)) (var jindex 0)
            (while (< jindex (length jeach)) (var _name (jeach jindex)) (++ jindex)
                (do
            (if (JR/invoke this :jm_has _structure _name)
                (do
                (JR/invoke _names :jm_add _name))))))
        (if (JR/invoke (this :f_dynamic) :jm_containsKey _structure)
            (do
            (do (def jeach (JR/iterableValues (JR/invoke (JR/invoke (this :f_dynamic) :jm_get _structure) :jm_keySet))) (var jindex 0)
                (while (< jindex (length jeach)) (var _name (jeach jindex)) (++ jindex)
                    (do
                (if (and (not (JR/invoke _names :jm_contains _name)) (JR/invoke this :jm_has _structure _name))
                    (do
                    (JR/invoke _names :jm_add _name))))))))
        (JR/invoke _names :jm_toArray (array/new-filled 0 nil))))
    
(set jm_count (fn jm_count [this _owner _name]
    (label jreturn
        (if (not (JR/invoke this :jm_has _owner _name))
            (do
            (return jreturn 0)))
        (var _value (JR/invoke this :jm_get _owner _name))
        (if (JR/invoke (JR/classOf _value) :jm_isArray)
            (do
            (return jreturn (Array/jm_getLength _value))))
        (if (JR/instanceOf _value "Map")
            (do
            (return jreturn (JR/invoke _value :jm_size))))
        (if (JR/instanceOf _value "ArrayList")
            (do
            (return jreturn (JR/invoke _value :jm_size))))
        (if (JR/instanceOf _value "BasicArrayList")
            (do
            (return jreturn (JR/invoke _value :jm_size))))
        (if (or (or (JR/instanceOf _value "Number") (JR/instanceOf _value "String")) (JR/instanceOf _value "Boolean"))
            (do
            (return jreturn 0)))
        (var _count 0)
        (do (def jeach (JR/iterableValues (JR/invoke (JR/classOf _value) :jm_getDeclaredFields))) (var jindex 0)
            (while (< jindex (length jeach)) (var _field (jeach jindex)) (++ jindex)
                (do
            (if (and (and (Modifier/jm_isPublic (JR/invoke _field :jm_getModifiers)) (not (Modifier/jm_isStatic (JR/invoke _field :jm_getModifiers)))) (JR/invoke this :jm_has _value (JR/invoke _field :jm_getName)))
                (do
                (set _count (JR/i32 (+ _count 1))))))))
        (return jreturn _count))))
    
(set jm_removeAt (fn jm_removeAt [this _owner _path _index]
        (if (not (JR/invoke this :jm_has _owner _path))
            (do
            (break)))
        (var _current (JR/invoke this :jm_get _owner _path))
        (if (and (and (not (JR/invoke (JR/classOf _current) :jm_isArray)) (not (JR/instanceOf _current "BasicArrayList"))) (not (JR/instanceOf _current "ArrayList")))
            (do
            (break)))
        (var _size (JR/invoke this :jm_count _owner _path))
        (var _position (if (< _index 0) (max 0 (JR/i32 (+ _size _index))) _index))
        (if (>= _position _size)
            (do
            (break)))
        (if (JR/instanceOf _current "ArrayList")
            (do
            (JR/invoke _current :jm_remove _position)
            (break)))
        (JR/invoke this :jm_resize _owner _path _position 0 false)))
    
(set jm_resize (fn jm_resize [this _owner _name _index _number _push]
        (if (not (JR/invoke this :jm_has _owner _name))
            (do
            (if _push
                (do
                (JR/invoke this :jm_set _owner _name @[_number])))
            (break)))
        (var _array (JR/invoke this :jm_get _owner _name))
        (var _size (JR/invoke this :jm_count _owner _name))
        (if (and (not _push) (or (< _index 0) (>= _index _size)))
            (do
            (break)))
        (if (JR/instanceOf _array "BasicArrayList")
            (do
            (var _list _array)
            (if _push
                (do
                (JR/invoke _list :jm_add _number))
                (do
                (JR/invoke _list :jm_remove _index)))
            (break)))
        (var _type (JR/invoke (JR/classOf _array) :jm_getComponentType))
        (if (nil? _type)
            (do
            (error (JR/newException "IllegalArgumentException" (string "Expected array " (JR/str _name))))))
        (var _result (Array/jm_newInstance _type (if _push (JR/i32 (+ _size 1)) (JR/i32 (- _size 1)))))
        (if _push
            (do
            (JR/arraycopy _array 0 _result 0 _size)
            (Array/jm_set _result _size (jm_convert _type _number)))
            (do
            (JR/arraycopy _array 0 _result 0 _index)
            (JR/arraycopy _array (JR/i32 (+ _index 1)) _result _index (JR/i32 (- (JR/i32 (- _size _index)) 1)))))
        (JR/invoke this :jm_set _owner _name _result)))
    
(set jm_collect (fn jm_collect [this _owner _anyType _layers]
        (var _list (string (JR/str _anyType) "GDGameLayerList"))
        (if (JR/invoke this :jm_has _owner _list)
            (do
            (JR/invoke this :jm_collectList (JR/invoke this :jm_get _owner _list) _layers))
            (if (JR/invoke this :jm_has _owner (string (JR/str _list) "OfList"))
            (do
            (JR/invoke this :jm_collectList (JR/invoke this :jm_get _owner (string (JR/str _list) "OfList")) _layers))
            (if (JR/instanceOf _owner "GDSceneGlobals")
            (do
            (var _state (_owner :f_instructions))
            (if (JR/invoke (_state :f_layerListMap) :jm_containsKey _anyType)
                (do
                (JR/invoke this :jm_collectList (JR/invoke (_state :f_layerListMap) :jm_get _anyType) _layers)))))))))
    
(set jm_collectList (fn jm_collectList [this _list _layers]
        (do
            (var _index 0)
            (while (< (let [jv _index] jv) (JR/invoke _list :jm_size))
                (do
            (var _element (JR/invoke _list :jm_get _index))
            (if (JR/instanceOf _element "GDGameLayer")
                (do
                (JR/invoke _layers :jm_add _element))
                (if (JR/instanceOf _element "BasicArrayList")
                (do
                (JR/invoke this :jm_collectList _element _layers)))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "GDInstructionVariables" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_field jm_field :types_jm_field_2 ["Any" "Any" "String" ]  :jm_field_2 jm_field :jm_get jm_get :types_jm_get_2 ["Any" "Any" "String" ]  :jm_get_2 jm_get :jm_has jm_has :types_jm_has_2 ["Any" "Any" "String" ]  :jm_has_2 jm_has :jm_set jm_set :types_jm_set_3 ["Any" "Any" "String" "Any" ]  :jm_set_3 jm_set :jm_putDynamic jm_putDynamic :types_jm_putDynamic_3 ["Any" "Any" "String" "Any" ]  :jm_putDynamic_3 jm_putDynamic :jm_appendAll jm_appendAll :types_jm_appendAll_3 ["Any" "Any" "String" "String" ]  :jm_appendAll_3 jm_appendAll :jm_reorder jm_reorder :types_jm_reorder_3 ["Any" "Any" "String" "BOOLEAN" ]  :jm_reorder_3 jm_reorder :jm_pushString jm_pushString :types_jm_pushString_3 ["Any" "Any" "String" "String" ]  :jm_pushString_3 jm_pushString :jm_removeChild jm_removeChild :types_jm_removeChild_3 ["Any" "Any" "String" "String" ]  :jm_removeChild_3 jm_removeChild :jm_childKeys jm_childKeys :types_jm_childKeys_2 ["Any" "Any" "String" ]  :jm_childKeys_2 jm_childKeys :jm_structureKeys jm_structureKeys :types_jm_structureKeys_2 ["Any" "Any" "[String" ]  :jm_structureKeys_2 jm_structureKeys :jm_count jm_count :types_jm_count_2 ["Any" "Any" "String" ]  :jm_count_2 jm_count :jm_removeAt jm_removeAt :types_jm_removeAt_3 ["Any" "Any" "String" "INT" ]  :jm_removeAt_3 jm_removeAt :jm_resize jm_resize :types_jm_resize_5 ["Any" "Any" "String" "INT" "DOUBLE" "BOOLEAN" ]  :jm_resize_5 jm_resize :jm_collect jm_collect :types_jm_collect_3 ["Any" "Any" "String" "ArrayList" ]  :jm_collect_3 jm_collect :jm_collectList jm_collectList :types_jm_collectList_2 ["Any" "BasicArrayList" "ArrayList" ]  :jm_collectList_2 jm_collectList})


