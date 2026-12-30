#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/text/NumberFormat.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/util/HashMap.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Character.rkt"
  "../../../../java/lang/Double.rkt"
  "../../../../java/lang/Boolean.rkt"
  "../../../../java/lang/StringBuilder.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/FileSystem.rkt" (FileSystem.jm_PathDelimiter_0)])
(lazy-require ["../../../../org/allbinary/game/layer/GDGameLayer.rkt" (GDGameLayer.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layer/GDRichText.rkt" (GDRichText.jm_rgb_1)])
(lazy-require ["../../../../org/allbinary/game/layer/SoftJoystickInterface.rkt" (SoftJoystickInterface.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/layout/GDUtil.rkt" (GDUtil.jm_getInstance_0)])
(lazy-require ["./GDDialogueBox.rkt" (GDDialogueBox.jstatic_EMPTY)])
(lazy-require ["./GDCharacterSelector.rkt" (GDCharacterSelector.jstatic_EMPTY)])
(lazy-require ["./GDDirectories.rkt" (GDDirectories.jm_getInstance_0)])
(lazy-require ["./GDRecolorizer.rkt" (GDRecolorizer_Hsl.jnew_1)])
(lazy-require ["./GDInstruction.rkt" (GDInstruction.jm_tintColor_1)])
(lazy-require ["./GDLinkedGrid.rkt" (GDLinkedGrid.jstatic_DISTANCE)])
(lazy-require ["./GDWeaponHud.rkt" (GDWeaponHud.jstatic_EMPTY)])
(lazy-require ["./GDUpgradePicker.rkt" (GDUpgradePicker.jstatic_EMPTY)])
(provide (all-defined-out))

; Resolve operands against the selected instance and the generated scene and game globals. 
(define GDInstructionOperands%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionOperands")
    (field [f_scene JR.null])
    (field [f_game JR.null])
    (field [f_state JR.null])
    (field [f_variables JR.null])
    (field [f_util JR.null])
    (field [f_arguments JR.null])
    (field [f_selection JR.null])
    (field [f_other JR.null])
    (field [f_context JR.null])
    (field [f_selected 0])
    (field [f_nearestNode 0])
    (field [f_instanceFilters JR.null])
    (field [f_pointerSource #f])
    (field [f_pointerSelection JR.null])
    (field [f_countLayers JR.null])
    (field [f_positionFilters JR.null])
    (field [f_pointOffsetX 0])
    (field [f_pointOffsetY 0])
    (define/public (jm_cardId_2 _layer _behavior)
    (let ([_path JR.null])
      (let/ec jreturn
        (set! _path (JR.concat (JR.concat "__behavior." _behavior) ".CardId"))
        (when (not (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _layer) _path))
            (begin
            (jreturn 0.0)))
        (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) _path)))))
    (define/public (jm_setCardId_3 _layer _behavior _id)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _layer) (JR.concat (JR.concat "__behavior." _behavior) ".CardId") _id))))
    (define/public (jm_checkCard_4 _layer _type _behavior _expression)
    (let ([_id JR.null])
      (let/ec jreturn
        (set! _id (JR.send this jm_cardId_2 _layer _behavior))
        (when (JR.endsWith _type "::CheckColor")
            (begin
            (jreturn (JR.equals (GDInstructionOperands.jm_cardColor_1 _id) (JR.send this jm_text_1 _expression)))))
        (jreturn (eq? (GDInstructionOperands.jm_cardNumber_2 _id (JR.substring _type (JR.i32 (+ (JR.lastIndexOf _type "::Check") 7)))) (JR.send this jm_number_1 _expression))))))
    (define/public (jm_sourceLayer_1 _candidates)
    (let ([_candidate JR.null][_nearest JR.null])
      (let/ec jreturn
        (when (JR.get-field f_pointerSource this)
            (begin
            (let/ec jbreak (JR.forEach _candidates (lambda (_candidate)
                    (let/ec jcontinue
                (when (JR.send (JR.get-field f_state this) jm_overPointer_3 _candidate (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))
                    (begin
                    (jreturn _candidate)))))))))
        (when (and (>= (JR.get-field f_nearestNode this) 0) (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_containsKey_1 (JR.get-field f_nearestNode this)))
            (begin
            (set! _nearest (JR.send (JR.get-field f_nearestByNode (JR.get-field f_state this)) jm_get_1 (JR.get-field f_nearestNode this)))
            (when (JR.send _candidates jm_contains_1 _nearest)
                (begin
                (jreturn _nearest)))))
        (when (and (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0)) (JR.send _candidates jm_contains_1 (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))
            (begin
            (jreturn (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))))
        (let/ec jbreak (JR.forEach (JR.get-field f_context this) (lambda (_candidate)
                (let/ec jcontinue
            (when (and (not (JR.null? _candidate)) (JR.send _candidates jm_contains_1 _candidate))
                (begin
                (jreturn _candidate)))))))
        (jreturn (JR.send _candidates jm_get_1 0)))))
    (define/public (jm_addPositionFilter_5 _target _horizontal _op _threshold _inverted)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_positionFilters this) jm_add_1 (GDInstructionOperands_PositionFilter.jnew_5 _target _horizontal _op _threshold _inverted)))))
    (define/public (jm_pickedCount_2 _target _candidates)
    (let ([_count JR.null][_picked JR.null][_position JR.null][_filter JR.null][_candidate JR.null])
      (let/ec jreturn
        (when (JR.send (JR.get-field f_positionFilters this) jm_isEmpty_0)
            (begin
            (jreturn (JR.send _candidates jm_size_0))))
        (set! _count 0)
        (let/ec jbreak (JR.forEach _candidates (lambda (_candidate)
                (let/ec jcontinue
            (set! _picked #t)
            (let/ec jbreak (JR.forEach (JR.get-field f_positionFilters this) (lambda (_filter)
                    (let/ec jcontinue
                (when (JR.equals (JR.get-field f_target _filter) _target)
                    (begin
                    (set! _position (JR.toDouble (if (JR.get-field f_horizontal _filter) (JR.send (JR.get-field f_gdObject _candidate) jm_X_0) (JR.send (JR.get-field f_gdObject _candidate) jm_Y_0))))
                    (when (eq? (JR.get-field f_inverted _filter) (GDInstructionOperands.jm_compare_3 _position (JR.get-field f_op _filter) (JR.send this jm_number_1 (JR.get-field f_threshold _filter))))
                        (begin
                        (set! _picked #f)
                        (jbreak (void))))))))))
            (when _picked
                (begin
                (set! _count (JR.i32 (+ _count 1)))))))))
        (jreturn _count))))
    (define/public (jm_countInstances_2 _target _picked)
    (let ()
      (let/ec jreturn
        (if _picked
            (begin
            (JR.send this jm_collect_2 _target (JR.get-field f_countLayers this)))
            (begin
            (JR.send this jm_collectScene_2 _target (JR.get-field f_countLayers this))))
        (jreturn (if _picked (JR.send this jm_pickedCount_2 _target (JR.get-field f_countLayers this)) (JR.send (JR.get-field f_countLayers this) jm_size_0))))))
    (define/public (jm_collect_2 _name _list)
    (let ([_n JR.null][_node JR.null])
      (let/ec jreturn
        (JR.send this jm_collectScene_2 _name _list)
        (when (and (not (= (string-length (JR.get-field f_pointerSelection this)) 0)) (equal? (JR.get-field f_pointerSelection this) _name))
            (begin
            (begin
                (set! _n (JR.i32 (- (JR.send _list jm_size_0) 1)))
                (let/ec jbreak (let jloop () (when (>= _n 0)
                    (let/ec jcontinue
                (when (not (JR.send (JR.get-field f_state this) jm_overPointer_3 (JR.send _list jm_get_1 _n) (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0)))
                    (begin
                    (JR.send _list jm_remove_1 _n))))
                    (set! _n (JR.i32 (- _n 1))) (jloop)))))))
        (let/ec jbreak (JR.forEach (JR.get-field f_instanceFilters this) (lambda (_node)
                (let/ec jcontinue
            (JR.send (JR.send (JR.get-field f_state this) jm_picks_1 _node) jm_restrict_1 _list))))))))
    (define/public (jm_copyGridFields_3 _source _target _fields)
    (let ([_path JR.null][_value JR.null][_field JR.null])
      (let/ec jreturn
        (when (or (or (or (JR.null? _source) (JR.null? _target)) (JR.send _source jm_isDestroyed_0)) (JR.send _target jm_isDestroyed_0))
            (begin
            (jreturn #f)))
        (let/ec jbreak (JR.forEach _fields (lambda (_field)
                (let/ec jcontinue
            (when (not (JR.equals (JR.get-field f_name (JR.get-field f_gdObject _source)) (vector-ref _field 0)))
                (begin
                (jcontinue (void))))
            (set! _path (vector-ref _field 1))
            (set! _value (if (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _source) _path) (JR.send (JR.get-field f_variables this) jm_get_2 (JR.get-field f_gdObject _source) _path) (vector-ref _field 2)))
            (JR.send (JR.get-field f_variables this) jm_set_3 (JR.get-field f_gdObject _target) _path _value)))))
        (jreturn #t))))
    (define/public (jm_collectScene_2 _name _list)
    (let ([_picked JR.null])
      (let/ec jreturn
        (JR.send _list jm_clear_0)
        (when (JR.send (JR.get-field f_releasedGroups (JR.get-field f_state this)) jm_containsKey_1 _name)
            (begin
            (set! _picked (JR.send (JR.get-field f_releasedGroups (JR.get-field f_state this)) jm_get_1 _name))
            (when (not (JR.send _picked jm_isDestroyed_0))
                (begin
                (JR.send _list jm_add_1 _picked)))
            (jreturn (void))))
        (JR.send (JR.get-field f_variables this) jm_collect_3 (JR.get-field f_scene this) _name _list)
        (when (JR.send _list jm_isEmpty_0)
            (begin
            (JR.send (JR.get-field f_variables this) jm_collect_3 (JR.get-field f_game this) _name _list))))))
    (define/public (jm_owner_1 _path)
    (let ([_dot JR.null][_bracket JR.null][_end JR.null][_root JR.null])
      (let/ec jreturn
        (set! _dot (JR.indexOf _path (char->integer #\.)))
        (set! _bracket (JR.indexOf _path (char->integer #\[)))
        (set! _end (if (< _bracket 0) _dot (if (< _dot 0) _bracket (min _dot _bracket))))
        (set! _root (if (< _end 0) _path (JR.substring _path 0 _end)))
        (when (and (not (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_scene this) _root)) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_game this) _root))
            (begin
            (jreturn (JR.get-field f_game this))))
        (jreturn (JR.get-field f_scene this)))))
    (define/public (jm_expressionProperty_2 _anyType _name)
    (let ()
      (let/ec jreturn
        (jreturn (GDInstructionOperands.jm_property_2 _anyType _name)))))
    (define/public (jm_rectangleObjects_1 _name)
    (let ()
      (let/ec jreturn
        (if (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 _name) (GDGameLayer.jclassValue))
            (begin
            (JR.send (JR.get-field f_other this) jm_clear_0)
            (JR.send (JR.get-field f_other this) jm_add_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _name)))
            (begin
            (JR.send this jm_collect_2 _name (JR.get-field f_other this)))))))
    (define/public (jm_scope_1 _expression)
    (let ()
      (let/ec jreturn
        (when (or (JR.startsWith _expression "this.gameGlobals.") (JR.startsWith _expression "gameGlobals."))
            (begin
            (jreturn (JR.get-field f_game this))))
        (when (or (JR.startsWith _expression "this.") (JR.startsWith _expression "globals."))
            (begin
            (jreturn (JR.get-field f_scene this))))
        (jreturn (JR.send this jm_owner_1 _expression)))))
    (define/public (jm_variableText_2 _owner _path)
    (let ([_open JR.null][_base JR.null][_array JR.null][_index JR.null])
      (let/ec jreturn
        (set! _open (JR.indexOf _path (char->integer #\[)))
        (when (and (and (> _open 0) (JR.endsWith _path "]")) (not (JR.contains _path "][")))
            (begin
            (set! _base (JR.substring _path 0 _open))
            (when (JR.send (JR.get-field f_variables this) jm_has_2 _owner _base)
                (begin
                (set! _array (JR.send (JR.get-field f_variables this) jm_get_2 _owner _base))
                (when (JR.send (JR.javaClass _array) jm_isArray_0)
                    (begin
                    (set! _index (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _path (JR.i32 (+ _open 1)) (JR.i32 (- (string-length _path) 1))))))
                    (when (or (< _index 0) (>= _index (Array.jm_getLength_1 _array)))
                        (begin
                        (jreturn "")))
                    (jreturn (GDInstructionOperands.jm_stringValue_1 (Array.jm_get_2 _array _index)))))))))
        (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _owner _path))
            (begin
            (jreturn "")))
        (jreturn (GDInstructionOperands.jm_stringValue_1 (JR.send (JR.get-field f_variables this) jm_get_2 _owner _path))))))
    (define/public (jm_rgbMean_1 _arguments)
    (let ([_last JR.null][_first JR.null][_low JR.null][_high JR.null][_ratio JR.null][_color JR.null][_a JR.null][_b JR.null][_shift JR.null])
      (let/ec jreturn
        (set! _last (GDInstructionOperands.jm_operator_2 _arguments ","))
        (set! _first (GDInstructionOperands.jm_operator_2 (JR.substring _arguments 0 _last) ","))
        (set! _low (GDRichText.jm_rgb_1 (JR.send this jm_text_1 (JR.substring _arguments 0 _first))))
        (set! _high (GDRichText.jm_rgb_1 (JR.send this jm_text_1 (JR.substring _arguments (JR.i32 (+ _first 1)) _last))))
        (set! _ratio (JR.send this jm_number_1 (JR.substring _arguments (JR.i32 (+ _last 1)))))
        (set! _color (StringBuilder.jnew_0))
        (begin
            (set! _shift 16)
            (let/ec jbreak (let jloop () (when (>= _shift 0)
                (let/ec jcontinue
            (when (< _shift 16)
                (begin
                (send _color jm_append_1 (JR.charString (char->integer #\;)))))
            (set! _a (bitwise-and (JR.urshift _low _shift) 255))
            (set! _b (bitwise-and (JR.urshift _high _shift) 255))
            (JR.send _color jm_append_1 (max 0 (min 255 (JR.castIntegral 'INT (JR.round JR.d2l (+ (JR.toDouble _a) (* _ratio (JR.toDouble (JR.i32 (- _b _a)))))))))))
                (set! _shift (JR.i32 (- _shift 8))) (jloop)))))
        (jreturn (JR.send _color jm_toString_0)))))
    (define/public (jm_hslToRgb_1 _arguments)
    (let ([_last JR.null][_first JR.null][_hue JR.null][_saturation JR.null][_lightness JR.null])
      (let/ec jreturn
        (set! _last (GDInstructionOperands.jm_operator_2 _arguments ","))
        (when (<= _last 0)
            (begin
            (raise (JR.newException "IllegalArgumentException" "Expected HSL components"))))
        (set! _first (GDInstructionOperands.jm_operator_2 (JR.substring _arguments 0 _last) ","))
        (when (or (<= _first 0) (>= (GDInstructionOperands.jm_operator_2 (JR.substring _arguments 0 _first) ",") 0))
            (begin
            (raise (JR.newException "IllegalArgumentException" "Expected three HSL components"))))
        (set! _hue (JR.frem (+ (JR.frem (JR.send this jm_number_1 (JR.substring _arguments 0 _first)) 360.0) 360.0) 360.0))
        (set! _saturation (JR.idiv (max 0 (min 100 (JR.send this jm_number_1 (JR.substring _arguments (JR.i32 (+ _first 1)) _last)))) 100))
        (set! _lightness (JR.idiv (max 0 (min 100 (JR.send this jm_number_1 (JR.substring _arguments (JR.i32 (+ _last 1)))))) 100))
        (jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 0)) ";") (JR.str (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 8))) ";") (JR.str (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 4)))))))
    (define/public (jm_cameraLayer_1 _arguments)
    (let ([_comma JR.null])
      (let/ec jreturn
        (set! _comma (GDInstructionOperands.jm_operator_2 _arguments ","))
        (jreturn (JR.send this jm_text_1 (if (< _comma 0) _arguments (JR.substring _arguments 0 _comma)))))))
    (define/public (jm_structurePath_1 _raw)
    (let ([_path JR.null][_result JR.null][_start JR.null][_open JR.null][_end JR.null][_identifier JR.null][_base JR.null][_arrayOwner JR.null])
      (let/ec jreturn
        (set! _path (GDInstructionOperands.jm_path_1 _raw))
        (set! _result (StringBuilder.jnew_0))
        (set! _start 0)
        (set! _open (JR.indexOf _path (char->integer #\[)))
        (let/ec jbreak (let jloop () (when (>= _open 0)
                (let/ec jcontinue
            (set! _end (JR.indexOf _path (char->integer #\]) _open))
            (when (= _end (JR.i32 (- 1)))
                (begin
                (jreturn _path)))
            (set! _identifier (JR.substring _path (JR.i32 (+ _open 1)) _end))
            (set! _base (JR.substring _path 0 _open))
            (set! _arrayOwner (JR.send this jm_owner_1 _base))
            (if (and (and (= _start 0) (JR.send (JR.get-field f_variables this) jm_has_2 _arrayOwner _base)) (JR.send (JR.javaClass (JR.send (JR.get-field f_variables this) jm_get_2 _arrayOwner _base)) jm_isArray_0))
                (begin
                (JR.send (send (JR.send _result jm_append_1 _base) jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _identifier))))
                (if (and (> (JR.indexOf _identifier (char->integer #\.)) 0) (not (JR.startsWith _identifier "\"")))
                (begin
                (JR.send (send (JR.send _result jm_append_3 _path _start _open) jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.send this jm_text_1 _identifier)))
                (if (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _identifier)
                (begin
                (JR.send (send (JR.send _result jm_append_3 _path _start _open) jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _identifier)))
                (if (or (JR.startsWith _identifier "\"") (JR.endsWith _identifier ")"))
                (begin
                (JR.send (send (JR.send _result jm_append_3 _path _start _open) jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 (JR.send this jm_text_1 _identifier)))
                (begin
                (JR.send (send (JR.send _result jm_append_3 _path _start _open) jm_append_1 (JR.charString (char->integer #\.))) jm_append_1 _identifier))))))
            (set! _start (JR.i32 (+ _end 1)))
            (set! _open (JR.indexOf _path (char->integer #\[) _start))) (jloop))))
        (jreturn (JR.toString (JR.send _result jm_append_1 (JR.substring _path _start)))))))
    (define/public (jm_objectText_2 _name _field)
    (let ([_owner JR.null])
      (let/ec jreturn
        (JR.send this jm_collect_2 _name (JR.get-field f_other this))
        (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
            (begin
            (jreturn "")))
        (set! _owner (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
        (jreturn (if (JR.send (JR.get-field f_variables this) jm_has_2 _owner _field) (JR.send this jm_variableText_2 _owner _field) "")))))
    (define/public (jm_choose_1 _argument)
    (let ([_choices JR.null])
      (let/ec jreturn
        (set! _choices (JR.split (JR.send this jm_text_1 _argument) "," (JR.i32 (- 1))))
        (jreturn (vector-ref _choices (JR.send (JR.get-field f_util this) jm_Random_1 (JR.i32 (- (JR.length _choices) 1))))))))
    (define/public (jm_digits_2 _value _size)
    (let ([_text JR.null])
      (let/ec jreturn
        (set! _text (JR.str _value))
        (jreturn (if (< (string-length _text) _size) (JR.concat (JR.substring "000" 0 (JR.i32 (- _size (string-length _text)))) _text) _text)))))
    (define/public (jm_text_1 _value)
    (let ([_expression JR.null][_plus JR.null][_objectName JR.null][_open JR.null][_function JR.null][_arg JR.null][_operation JR.null][_box JR.null][_owner JR.null][_shop JR.null][_globalTextPath JR.null][_comma JR.null][_source JR.null][_values JR.null][_end JR.null][_split JR.null][_original JR.null][_begin JR.null][_length JR.null][_layoutComma JR.null][_seconds JR.null][_partial JR.null][_millis JR.null][_clock JR.null][_anyType JR.null][_animated JR.null][_name JR.null][_separator JR.null][_data JR.null][_property JR.null][_arrayStart JR.null][_bracket JR.null][_close JR.null][_index JR.null][_field JR.null][_childPath JR.null][_childOwner JR.null][_scope JR.null])
      (let/ec jreturn
        (set! _expression (GDInstructionOperands.jm_term_1 _value))
        (when (or (= (string-length _expression) 0) (equal? _expression "EMPTY_STRING"))
            (begin
            (jreturn "")))
        (set! _plus (GDInstructionOperands.jm_operator_2 _expression "+"))
        (when (> _plus 0)
            (begin
            (jreturn (JR.concat (JR.send this jm_text_1 (JR.substring _expression 0 _plus)) (JR.send this jm_text_1 (JR.substring _expression (JR.i32 (+ _plus 1))))))))
        (when (JR.startsWith _expression "\"")
            (begin
            (jreturn (GDInstructionOperands.jm_unquote_1 _expression))))
        (when (JR.endsWith _expression ".ClickedButtonId()")
            (begin
            (set! _objectName (GDInstructionOperands.jm_path_1 (JR.substring _expression 0 (JR.indexOf _expression ".ClickedButtonId()"))))
            (jreturn (JR.send (JR.get-field f_titleClicks (JR.get-field f_state this)) jm_getOrDefault_2 _objectName ""))))
        (set! _open (JR.indexOf _expression (char->integer #\()))
        (when (and (>= _open 0) (JR.endsWith _expression ")"))
            (begin
            (set! _function (JR.substring _expression 0 _open))
            (set! _arg (JR.trim (JR.substring _expression (JR.i32 (+ _open 1)) (JR.i32 (- (string-length _expression) 1)))))
            (when (JR.startsWith _function "DialogueTree::")
                (begin
                (set! _operation (GDInstructionOperands.jm_term_1 (JR.substring _function (string-length "DialogueTree::"))))
                (when (equal? "Option" _operation)
                    (begin
                    (jreturn (JR.send (JR.get-field f_dialogue (JR.get-field f_state this)) jm_option_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))))
                (when (equal? "OptionsCount" _operation)
                    (begin
                    (jreturn (JR.str (JR.send (JR.get-field f_dialogue (JR.get-field f_state this)) jm_optionCount_0)))))
                (jreturn (JR.send (JR.get-field f_dialogue (JR.get-field f_state this)) jm_expression_2 _operation (GDInstructionOperands.jm_unquote_1 _arg)))))
            (when (or (or (or (JR.endsWith _function ".PickedChoice") (JR.endsWith _function ".FocusedChoice")) (JR.endsWith _function ".Speaker")) (JR.endsWith _function ".Portrait"))
                (begin
                (JR.send this jm_collect_2 (JR.substring _function 0 (JR.indexOf _function (char->integer #\.))) (JR.get-field f_other this))
                (when (not (JR.send (JR.get-field f_other this) jm_isEmpty_0))
                    (begin
                    (set! _box (JR.get-field f_dialogueBox (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                    (when (not (eq? _box (GDDialogueBox.jstatic_EMPTY)))
                        (begin
                        (when (JR.endsWith _function ".PickedChoice")
                            (begin
                            (jreturn (JR.send _box jm_picked_1 (JR.send (JR.get-field f_state this) jm_frameIndex_0)))))
                        (when (JR.endsWith _function ".FocusedChoice")
                            (begin
                            (jreturn (JR.send _box jm_focusedChoice_0))))
                        (when (JR.endsWith _function ".Speaker")
                            (begin
                            (jreturn (JR.send _box jm_speaker_0))))
                        (jreturn (JR.send _box jm_portrait_0))))))))
            (when (or (or (JR.endsWith _function ".SelectedItem") (JR.endsWith _function ".LockedItemChoice")) (JR.endsWith _function ".FocusedItem"))
                (begin
                (JR.send this jm_collect_2 (JR.substring _function 0 (JR.indexOf _function (char->integer #\.))) (JR.get-field f_other this))
                (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                    (begin
                    (jreturn "")))
                (set! _owner (JR.send this jm_sourceLayer_1 (JR.get-field f_other this)))
                (when (not (eq? (JR.get-field f_characterSelector _owner) (GDCharacterSelector.jstatic_EMPTY)))
                    (begin
                    (when (JR.endsWith _function ".LockedItemChoice")
                        (begin
                        (jreturn (JR.send (JR.get-field f_characterSelector _owner) jm_lockedChoice_0))))
                    (when (JR.endsWith _function ".FocusedItem")
                        (begin
                        (jreturn (JR.send (JR.get-field f_characterSelector _owner) jm_focused_0))))
                    (jreturn (JR.send (JR.get-field f_characterSelector _owner) jm_selected_0))))
                (jreturn (JR.send this jm_variableText_2 (JR.get-field f_gdObject _owner) "SelectedItemId"))))
            (when (or (or (JR.endsWith _function ".ItemIcon") (JR.endsWith _function ".EquippedItem")) (JR.endsWith _function ".FailureReason"))
                (begin
                (JR.send this jm_collect_2 (JR.substring _function 0 (JR.indexOf _function (char->integer #\.))) (JR.get-field f_other this))
                (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                    (begin
                    (jreturn "")))
                (set! _shop (JR.get-field f_shop (JR.send (JR.get-field f_other this) jm_get_1 0)))
                (when (JR.endsWith _function ".FailureReason")
                    (begin
                    (jreturn (JR.send _shop jm_failure_0))))
                (jreturn (if (JR.endsWith _function ".ItemIcon") (JR.send _shop jm_image_1 (JR.send this jm_text_1 _arg)) (JR.send _shop jm_equipped_1 (JR.send this jm_text_1 _arg))))))
            (when (or (equal? _function "SettingsDialog::ChoiceValue") (equal? _function "SettingsDialog::this.gdUtil.ChoiceValue"))
                (begin
                (jreturn (JR.send (JR.get-field f_dialogs (JR.get-field f_state this)) jm_label_1 (JR.send this jm_text_1 _arg)))))
            (when (and (JR.contains _function ".Swipe::") (JR.endsWith _function "Average4Direction"))
                (begin
                (jreturn (JR.send (JR.get-field f_objectSwipe (JR.get-field f_state this)) jm_average_1 #f))))
            (when (and (JR.contains _function ".Swipe::") (JR.endsWith _function "Average8Direction"))
                (begin
                (jreturn (JR.send (JR.get-field f_objectSwipe (JR.get-field f_state this)) jm_average_1 #t))))
            (let ([jswitch _function]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn (JR.send this jm_text_1 _arg)) (jcase2))]
            [jcase2 (lambda () (void)
                (void) (jcase3))]
            [jcase3 (lambda () (void)
                (void) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn (JR.send (GDDirectories.jm_getInstance_0) jm_desktopPath_0)) (jcase5))]
            [jcase5 (lambda () (void)
                (void) (jcase6))]
            [jcase6 (lambda () (void)
                (void) (jcase7))]
            [jcase7 (lambda () (void)
                    (jreturn (JR.send (GDDirectories.jm_getInstance_0) jm_documentsPath_0)) (jcase8))]
            [jcase8 (lambda () (void)
                (void) (jcase9))]
            [jcase9 (lambda () (void)
                (void) (jcase10))]
            [jcase10 (lambda () (void)
                    (jreturn (JR.charString (FileSystem.jm_PathDelimiter_0))) (jcase11))]
            [jcase11 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_lastPressedKey_0)) (jcase12))]
            [jcase12 (lambda () (void)
                (void) (jcase13))]
            [jcase13 (lambda () (void)
                    (jreturn (JR.get-field f_selectedTool (JR.get-field f_state this))) (jcase14))]
            [jcase14 (lambda () (void)
                    (jreturn "\n") (jcase15))]
            [jcase15 (lambda () (void)
                    (jreturn (GDInstructionOperands.jm_stringValue_1 (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (GDInstructionOperands.jm_unquote_1 _arg) ""))) (jcase16))]
            [jcase16 (lambda () (void)
                    (jreturn (JR.send this jm_variableText_2 (JR.send this jm_scope_1 _arg) (if (JR.contains _arg "[") (JR.send this jm_structurePath_1 _arg) (GDInstructionOperands.jm_path_1 _arg)))) (jcase17))]
            [jcase17 (lambda () (void)
                    (set! _globalTextPath (if (or (JR.contains _arg "][") (JR.contains _arg ".")) (JR.send this jm_structurePath_1 _arg) (GDInstructionOperands.jm_path_1 _arg)))
                    (when (JR.send (JR.get-field f_implicitStructureStrings (JR.get-field f_game this)) jm_containsKey_1 _globalTextPath)
                        (begin
                        (jreturn (JR.send (JR.get-field f_implicitStructureStrings (JR.get-field f_game this)) jm_get_1 _globalTextPath))))
                    (jreturn (JR.send this jm_variableText_2 (JR.get-field f_game this) _globalTextPath)) (jcase18))]
            [jcase18 (lambda () (void)
                (void) (jcase19))]
            [jcase19 (lambda () (void)
                    (jreturn (JR.send this jm_choose_1 _arg)) (jcase20))]
            [jcase20 (lambda () (void)
                (void) (jcase21))]
            [jcase21 (lambda () (void)
                    (set! _comma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _source (JR.trim (JR.substring _arg 0 _comma)))
                    (set! _values (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send this jm_scope_1 _source) (GDInstructionOperands.jm_path_1 _source)))
                    (when (not (vector? _values))
                        (begin
                        (jreturn "")))
                    (jreturn (String.jm_join_2 (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _comma 1)))) _values)) (jcase22))]
            [jcase22 (lambda () (void)
                    (set! _end (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _split (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _end) ","))
                    (set! _original (JR.send this jm_text_1 (JR.substring _arg 0 _split)))
                    (set! _begin (min (string-length _original) (max 0 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _split 1)) _end))))))
                    (set! _length (max 0 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _end 1)))))))
                    (jreturn (JR.substring _original _begin (JR.i32 (+ _begin (min _length (JR.i32 (- (string-length _original) _begin))))))) (jcase23))]
            [jcase23 (lambda () (void)
                (void) (jcase24))]
            [jcase24 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_voiceRecognition (JR.get-field f_state this)) jm_status_0)) (jcase25))]
            [jcase25 (lambda () (void)
                (void) (jcase26))]
            [jcase26 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_voiceRecognition (JR.get-field f_state this)) jm_error_0)) (jcase27))]
            [jcase27 (lambda () (void)
                (void) (jcase28))]
            [jcase28 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_voiceRecognition (JR.get-field f_state this)) jm_result_0)) (jcase29))]
            [jcase29 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_gamepadType_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg)))) (jcase30))]
            [jcase30 (lambda () (void)
                    (set! _layoutComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (jreturn (JR.send (JR.get-field f_state this) jm_lastGamepadButton_2 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _layoutComma))) (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _layoutComma 1)))))) (jcase31))]
            [jcase31 (lambda () (void)
                    (jreturn (JR.send (NumberFormat.jm_getNumberInstance_0) jm_format_1 (JR.send this jm_number_1 _arg))) (jcase32))]
            [jcase32 (lambda () (void)
                (void) (jcase33))]
            [jcase33 (lambda () (void)
                    (begin
                        (set! _seconds (max 0 (JR.round JR.d2l (JR.send this jm_number_1 _arg))))
                        (set! _partial (JR.concat (JR.concat (JR.str (JR.send this jm_digits_2 (remainder (JR.ldiv _seconds 60) 60) 2)) ":") (JR.str (JR.send this jm_digits_2 (remainder _seconds 60) 2))))
                        (jreturn (if (< _seconds 3600) _partial (JR.concat (JR.concat (JR.str (JR.send this jm_digits_2 (JR.ldiv _seconds 3600) 2)) ":") _partial)))) (jcase34))]
            [jcase34 (lambda () (void)
                    (set! _millis (floorMod (JR.castIntegral 'LONG (* (JR.send this jm_number_1 _arg) 1000.0)) 86400000))
                    (set! _clock (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.str (JR.send this jm_digits_2 (JR.ldiv _millis 3600000) 2)) ":") (JR.str (JR.send this jm_digits_2 (remainder (JR.ldiv _millis 60000) 60) 2))) ":") (JR.str (JR.send this jm_digits_2 (remainder (JR.ldiv _millis 1000) 60) 2))) ".") (JR.str (JR.send this jm_digits_2 (remainder _millis 1000) 3))))
                    (jreturn (if (< _millis 3600000) (JR.substring _clock 3) _clock)) (jcase35))]
            [jcase35 (lambda () (void)
                    (jreturn "") (jcase36))]
            [jcase36 (lambda () (void)
                (void) (jcase37))]
            [jcase37 (lambda () (void)
                    (jreturn (JR.get-field f_layer (JR.get-field f_swipe (JR.get-field f_state this)))) (jcase38))]
            [jcase38 (lambda () (void)
                (void) (jcase39))]
            [jcase39 (lambda () (void)
                    (jreturn (GDInstructionOperands.jm_stringValue_1 (JR.send this jm_number_1 _arg))) (jcase40))]
            [jcase40 (lambda () (void)
                (void) (jcase41))]
            [jcase41 (lambda () (void)
                    (jreturn (GDInstructionOperands.jm_cardColor_1 (JR.send this jm_number_1 _arg))) (jcase42))]
            [jcase42 (lambda () (void)
                (void) (jcase43))]
            [jcase43 (lambda () (void)
                    (jreturn (JR.send this jm_hslToRgb_1 _arg)) (jcase44))]
            [jcase44 (lambda () (void)
                (void) (jcase45))]
            [jcase45 (lambda () (void)
                    (jreturn (JR.send this jm_rgbMean_1 _arg)) (jcase46))]
            [jcase46 (lambda () (void)
                    (when (and (JR.endsWith _function ".VariableString") (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0)))
                        (begin
                        (set! _anyType (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))
                        (when (equal? _function (JR.concat (JR.str (JR.get-field f_name _anyType)) ".VariableString"))
                            (begin
                            (jreturn (JR.send this jm_variableText_2 _anyType (GDInstructionOperands.jm_path_1 _arg)))))))
                    (when (JR.endsWith _function ".AnimationName")
                        (begin
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.i32 (- (string-length _function) (string-length ".AnimationName")))) (JR.get-field f_other this))
                        (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                            (begin
                            (jreturn "")))
                        (set! _anyType (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                        (jreturn (JR.send _anyType jm_getAnimationFromIndex_1 (JR.get-field f_animation _anyType)))))
                    (when (JR.endsWith _function ".ObjectName")
                        (begin
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.i32 (- (string-length _function) (string-length ".ObjectName")))) (JR.get-field f_other this))
                        (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) "" (JR.get-field f_name (JR.get-field f_gdObject (JR.send (JR.get-field f_other this) jm_get_1 0)))))))
                    (when (JR.endsWith _function ".String")
                        (begin
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.i32 (- (string-length _function) (string-length ".String")))) (JR.get-field f_other this))
                        (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) "" (JR.send (JR.send (JR.get-field f_other this) jm_get_1 0) jm_Text_0)))))
                    (when (JR.endsWith _function "GDGameLayer.Text")
                        (begin
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.i32 (- (string-length _function) (string-length "GDGameLayer.Text")))) (JR.get-field f_other this))
                        (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) "" (JR.send (JR.send this jm_sourceLayer_1 (JR.get-field f_other this)) jm_Text_0)))))
                    (when (JR.endsWith _function ".VariableString")
                        (begin
                        (jreturn (JR.send this jm_objectText_2 (JR.substring _function 0 (JR.indexOf _function (char->integer #\.))) _arg))))
                    (when (or (JR.endsWith _function ".Animation::Name") (JR.endsWith _function ".Animation::this.gdUtil.Name"))
                        (begin
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.indexOf _function (char->integer #\.))) (JR.get-field f_other this))
                        (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                            (begin
                            (jreturn "")))
                        (set! _animated (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                        (jreturn (JR.send _animated jm_getAnimationFromIndex_1 (JR.get-field f_animation _animated)))))
                    (when (JR.endsWith _function ".AnimationName")
                        (begin
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.i32 (- (string-length _function) (string-length ".AnimationName")))) (JR.get-field f_other this))
                        (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                            (begin
                            (jreturn "")))
                        (set! _anyType (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                        (jreturn (JR.send _anyType jm_getAnimationFromIndex_1 (JR.get-field f_animation _anyType)))))
                    (when (JR.endsWith _function ".ObjectName")
                        (begin
                        (when (not (JR.send (JR.get-field f_clickedObject (JR.get-field f_state this)) jm_isEmpty_0))
                            (begin
                            (jreturn (JR.get-field f_clickedObject (JR.get-field f_state this)))))
                        (JR.send this jm_collect_2 (JR.substring _function 0 (JR.i32 (- (string-length _function) 11))) (JR.get-field f_other this))
                        (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) "" (JR.get-field f_name (JR.get-field f_gdObject (JR.send (JR.get-field f_other this) jm_get_1 0)))))))
                    (when (JR.endsWith _function ".Layer")
                        (begin
                        (set! _name (JR.substring _function 0 (JR.i32 (- (string-length _function) 6))))
                        (when (is-a? (JR.send (JR.get-field f_arguments this) jm_get_1 _name) (GDGameLayer.jclassValue))
                            (begin
                            (jreturn (JR.get-field f_gdLayerName (JR.get-field f_gdObject (JR.send (JR.get-field f_arguments this) jm_get_1 _name))))))
                        (when (and (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0)) (equal? _name (JR.get-field f_name (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))))
                            (begin
                            (jreturn (JR.get-field f_gdLayerName (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this)))))))
                        (JR.send this jm_collect_2 _name (JR.get-field f_other this))
                        (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) "" (JR.get-field f_gdLayerName (JR.get-field f_gdObject (JR.send (JR.get-field f_other this) jm_get_1 0)))))))
                    (jreturn (GDInstructionOperands.jm_stringValue_1 (JR.send this jm_number_1 _expression))))]) (cond
            [(or (equal? jswitch "")) (jcase1)]
            [(or (equal? jswitch "FileSystem.DesktopPath")) (jcase2)]
            [(or (equal? jswitch "FileSystem::DesktopPath")) (jcase3)]
            [(or (equal? jswitch "FileSystem::this.gdUtil.DesktopPath")) (jcase4)]
            [(or (equal? jswitch "FileSystem.DocumentsPath")) (jcase5)]
            [(or (equal? jswitch "FileSystem::DocumentsPath")) (jcase6)]
            [(or (equal? jswitch "FileSystem::this.gdUtil.DocumentsPath")) (jcase7)]
            [(or (equal? jswitch "FileSystem.PathDelimiter")) (jcase8)]
            [(or (equal? jswitch "FileSystem::PathDelimiter")) (jcase9)]
            [(or (equal? jswitch "FileSystem::this.gdUtil.PathDelimiter")) (jcase10)]
            [(or (equal? jswitch "LastPressedKey")) (jcase11)]
            [(or (equal? jswitch "Toolbar::SelectedTool")) (jcase12)]
            [(or (equal? jswitch "Toolbar::this.gdUtil.SelectedTool")) (jcase13)]
            [(or (equal? jswitch "NewLine")) (jcase14)]
            [(or (equal? jswitch "GetArgumentAsString")) (jcase15)]
            [(or (equal? jswitch "VariableString")) (jcase16)]
            [(or (equal? jswitch "GlobalVariableString")) (jcase17)]
            [(or (equal? jswitch "Choose::RandomString")) (jcase18)]
            [(or (equal? jswitch "Choose::this.gdUtil.RandomString")) (jcase19)]
            [(or (equal? jswitch "ArrayTools::Join")) (jcase20)]
            [(or (equal? jswitch "ArrayTools::this.gdUtil.Join")) (jcase21)]
            [(or (equal? jswitch "SubStr")) (jcase22)]
            [(or (equal? jswitch "VoiceRecognition::RetrieveStatus")) (jcase23)]
            [(or (equal? jswitch "VoiceRecognition::this.gdUtil.RetrieveStatus")) (jcase24)]
            [(or (equal? jswitch "VoiceRecognition::RetrieveError")) (jcase25)]
            [(or (equal? jswitch "VoiceRecognition::this.gdUtil.RetrieveError")) (jcase26)]
            [(or (equal? jswitch "VoiceRecognition::RetrievetResultText")) (jcase27)]
            [(or (equal? jswitch "VoiceRecognition::this.gdUtil.RetrievetResultText")) (jcase28)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.GamepadType")) (jcase29)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.LastButtonString")) (jcase30)]
            [(or (equal? jswitch "CommonUtils::this.gdUtil.ToLocaleString")) (jcase31)]
            [(or (equal? jswitch "TimeFormatter::ClipTime")) (jcase32)]
            [(or (equal? jswitch "TimeFormatter::this.gdUtil.ClipTime")) (jcase33)]
            [(or (equal? jswitch "TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) (jcase34)]
            [(or (equal? jswitch "PlayerAuthentication::this.gdUtil.Username")) (jcase35)]
            [(or (equal? jswitch "SwipeGesture::Layer")) (jcase36)]
            [(or (equal? jswitch "SwipeGesture::this.gdUtil.Layer")) (jcase37)]
            [(or (equal? jswitch "LargeNumberToString")) (jcase38)]
            [(or (equal? jswitch "ToString")) (jcase39)]
            [(or (equal? jswitch "PlayingCard::Color")) (jcase40)]
            [(or (equal? jswitch "PlayingCard::this.gdUtil.Color")) (jcase41)]
            [(or (equal? jswitch "ColorConversion::HslToRgb")) (jcase42)]
            [(or (equal? jswitch "ColorConversion::this.gdUtil.HslToRgb")) (jcase43)]
            [(or (equal? jswitch "ColorConversion::RgbMean")) (jcase44)]
            [(or (equal? jswitch "ColorConversion::this.gdUtil.RgbMean")) (jcase45)] [else (jcase46)]))))))
        (when (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_containsKey_1 _expression)
            (begin
            (jreturn (GDInstructionOperands.jm_stringValue_1 (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_get_1 _expression)))))
        (when (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _expression)
            (begin
            (jreturn (GDInstructionOperands.jm_stringValue_1 (JR.send (JR.get-field f_arguments this) jm_get_1 _expression)))))
        (set! _name (GDInstructionOperands.jm_path_1 _expression))
        (set! _separator (JR.indexOf _expression (char->integer #\.)))
        (when (and (and (and (> _separator 0) (not (JR.startsWith _expression "this."))) (not (JR.startsWith _expression "globals."))) (not (JR.startsWith _expression "gameGlobals.")))
            (begin
            (JR.send this jm_collect_2 (JR.substring _expression 0 _separator) (JR.get-field f_other this))
            (when (not (JR.send (JR.get-field f_other this) jm_isEmpty_0))
                (begin
                (set! _data (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                (set! _property (JR.substring _expression (JR.i32 (+ _separator 1))))
                (set! _arrayStart (JR.indexOf _property (char->integer #\[)))
                (when (and (and (> _arrayStart 0) (JR.endsWith _property "]")) (JR.send (JR.get-field f_variables this) jm_has_2 _data (JR.substring _property 0 _arrayStart)))
                    (begin
                    (jreturn (JR.send this jm_variableText_2 _data _property))))
                (when (JR.send (JR.get-field f_variables this) jm_has_2 _data _property)
                    (begin
                    (jreturn (JR.send this jm_variableText_2 _data _property))))))))
        (set! _bracket (JR.indexOf _name (char->integer #\[)))
        (when (and (and (> _bracket 0) (JR.endsWith _name "]")) (JR.send (JR.get-field f_variables this) jm_has_2 (JR.send this jm_owner_1 _name) (JR.substring _name 0 _bracket)))
            (begin
            (jreturn (JR.send this jm_variableText_2 (JR.send this jm_owner_1 _name) _name))))
        (set! _close (JR.indexOf _name "]." (JR.i32 (+ _bracket 1))))
        (when (and (> _bracket 0) (> _close _bracket))
            (begin
            (set! _index (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _name (JR.i32 (+ _bracket 1)) _close))))
            (set! _field (JR.concat (JR.concat (JR.substring _name 0 (JR.i32 (+ _bracket 1))) (JR.str _index)) (JR.substring _name _close)))
            (when (JR.send (JR.get-field f_structureStrings (JR.get-field f_state this)) jm_containsKey_1 _field)
                (begin
                (jreturn (JR.send (JR.get-field f_structureStrings (JR.get-field f_state this)) jm_get_1 _field))))
            (set! _childPath (JR.send this jm_structurePath_1 _field))
            (set! _childOwner (JR.send this jm_scope_1 _expression))
            (when (JR.send (JR.get-field f_variables this) jm_has_2 _childOwner _childPath)
                (begin
                (jreturn (JR.send this jm_variableText_2 _childOwner _childPath))))))
        (set! _scope (JR.send this jm_scope_1 _expression))
        (when (JR.send (JR.get-field f_variables this) jm_has_2 _scope _name)
            (begin
            (jreturn (JR.send this jm_variableText_2 _scope _name))))
        (set! _field (JR.indexOf _expression (char->integer #\.)))
        (when (and (> _field 0) (Character.jm_isJavaIdentifierStart_1 (JR.charAt _expression 0)))
            (begin
            (jreturn (JR.send this jm_objectText_2 (JR.substring _expression 0 _field) (JR.substring _expression (JR.i32 (+ _field 1)))))))
        (jreturn _expression))))
    (define/public (jm_numericVariable_2 _scope _path)
    (let ([_value JR.null][_literal JR.null])
      (let/ec jreturn
        (when (and (eq? _scope (JR.get-field f_scene this)) (JR.send (JR.get-field f_sliderNumbers (JR.get-field f_state this)) jm_containsKey_1 _path))
            (begin
            (jreturn (JR.send (JR.get-field f_sliderNumbers (JR.get-field f_state this)) jm_get_1 _path))))
        (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _scope _path))
            (begin
            (jreturn 0.0)))
        (set! _value (JR.send (JR.get-field f_variables this) jm_get_2 _scope _path))
        (when (real? _value)
            (begin
            (jreturn (JR.toDouble _value))))
        (when (boolean? _value)
            (begin
            (jreturn (JR.toDouble (if (JR.equals #t _value) 1 0)))))
        (set! _literal (JR.trim (JR.toString _value)))
        (when (= (string-length _literal) 0)
            (begin
            (jreturn 0.0)))
        (jreturn (Double.jm_parseDouble_1 _literal)))))
    (define/public (jm_behaviorValue_3 _layer _function _argument)
    (let ([_method JR.null][_path JR.null][_field JR.null])
      (let/ec jreturn
        (set! _method (JR.replace _function "::this.gdUtil." "::"))
        (when (JR.contains _method ".PlayingCard::")
            (begin
            (jreturn (GDInstructionOperands.jm_cardNumber_2 (JR.send this jm_cardId_2 _layer "PlayingCard") (JR.substring _method (JR.i32 (+ (JR.lastIndexOf _method "::") 2)))))))
        (when (JR.endsWith _method "::AimingAngle")
            (begin
            (jreturn (JR.send (JR.send (JR.get-field f_gdObject _layer) jm_turret_1 (JR.substring _method (JR.i32 (+ (JR.indexOf _method (char->integer #\.)) 1)) (JR.indexOf _method "::"))) jm_angle_0))))
        (when (or (JR.endsWith _method ".PathPainter::IntersectionX") (JR.endsWith _method ".PathPainter::IntersectionY"))
            (begin
            (when (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_containsKey_1 _layer)
                (begin
                (set! _path (JR.send (JR.get-field f_fieldPaths (JR.get-field f_state this)) jm_get_1 _layer))
                (jreturn (if (JR.endsWith _method "IntersectionX") (JR.get-field f_hitX _path) (JR.get-field f_hitY _path)))))
            (set! _field (JR.concat "__behavior.PathPainter.MarchingSquare" (JR.substring _method (JR.i32 (+ (JR.indexOf _method "::") 2)))))
            (when (JR.send (JR.get-field f_variables this) jm_has_2 (JR.get-field f_gdObject _layer) _field)
                (begin
                (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) _field))))))
        (raise (JR.newException "IllegalArgumentException" (JR.concat "Unknown behavior expression " _function))))))
    (define/public (jm_groupCenter_2 _group _horizontal)
    (let ([_layers JR.null][_min JR.null][_max JR.null][_layer JR.null])
      (let/ec jreturn
        (set! _layers (ArrayList.jnew_0))
        (JR.send this jm_collect_2 (JR.trim _group) _layers)
        (set! _min (Double.jstatic_POSITIVE_INFINITY))
        (set! _max (Double.jstatic_NEGATIVE_INFINITY))
        (let/ec jbreak (JR.forEach _layers (lambda (_layer)
                (let/ec jcontinue
            (when (JR.send _layer jm_isDestroyed_0)
                (begin
                (jcontinue (void))))
            (set! _min (min _min (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _layer) (if _horizontal "BoundingBoxLeft" "BoundingBoxTop"))))
            (set! _max (max _max (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _layer) (if _horizontal "BoundingBoxRight" "BoundingBoxBottom"))))))))
        (jreturn (if (<= _min _max) (* (+ _min _max) 0.5) (JR.toDouble 0))))))
    (define/public (jm_betweenPositions_2 _coordinates _distance)
    (let ([_third JR.null][_second JR.null][_first JR.null][_x1 JR.null][_y1 JR.null][_x2 JR.null][_y2 JR.null])
      (let/ec jreturn
        (set! _third (GDInstructionOperands.jm_operator_2 _coordinates ","))
        (set! _second (GDInstructionOperands.jm_operator_2 (JR.substring _coordinates 0 _third) ","))
        (set! _first (GDInstructionOperands.jm_operator_2 (JR.substring _coordinates 0 _second) ","))
        (set! _x1 (JR.send this jm_number_1 (JR.substring _coordinates 0 _first)))
        (set! _y1 (JR.send this jm_number_1 (JR.substring _coordinates (JR.i32 (+ _first 1)) _second)))
        (set! _x2 (JR.send this jm_number_1 (JR.substring _coordinates (JR.i32 (+ _second 1)) _third)))
        (set! _y2 (JR.send this jm_number_1 (JR.substring _coordinates (JR.i32 (+ _third 1)))))
        (when _distance
            (begin
            (jreturn (hypot (- _x2 _x1) (- _y2 _y1)))))
        (jreturn (toDegrees (atan2 (- _y2 _y1) (- _x2 _x1)))))))
    (define/public (jm_number_1 _value)
    (let ([_expression JR.null][_split JR.null][_left JR.null][_right JR.null][_open JR.null][_function JR.null][_arg JR.null][_separator JR.null][_stickComma JR.null][_lastComma JR.null][_firstComma JR.null][_searched JR.null][_axes JR.null][_horizontal JR.null][_min JR.null][_max JR.null][_item JR.null][_argument JR.null][_centerX JR.null][_mouseLayerX JR.null][_centerY JR.null][_mouseLayerY JR.null][_divider JR.null][_lhs JR.null][_rhs JR.null][_weight JR.null][_boundary JR.null][_from JR.null][_last JR.null][_first JR.null][_idExpression JR.null][_touchSeparator JR.null][_touchId JR.null][_moduloComma JR.null][_divisor JR.null][_powerComma JR.null][_pixelComma JR.null][_px JR.null][_py JR.null][_roundSeparator JR.null][_precision JR.null][_edgeSeparator JR.null][_center JR.null][_splitAt JR.null][_radians JR.null][_distance JR.null][_stepSeparator JR.null][_limitSeparator JR.null][_noiseSeparator JR.null][_noiseSecondComma JR.null][_noiseFirstComma JR.null][_generator JR.null][_numbers JR.null][_end JR.null][_start JR.null][_index JR.null][_floatComma JR.null][_comma JR.null][_angleSeparator JR.null][_axis JR.null][_volumeChannel JR.null][_music JR.null][_sourceName JR.null][_items JR.null][_sought JR.null][_at JR.null][_inventoryName JR.null][_itemName JR.null][_dot JR.null][_name JR.null][_method JR.null][_layer JR.null][_behaviorSeparator JR.null][_stat JR.null][_behavior JR.null][_property JR.null][_setting JR.null][_measurement JR.null][_jumpSeparator JR.null][_fieldMethod JR.null][_normalSeparator JR.null][_pointComma JR.null][_angleSeparatorForPoint JR.null][_distanceComma JR.null][_target JR.null][_point JR.null][_coordinate JR.null][_scale JR.null][_offset JR.null][_dimension JR.null][_arrayStart JR.null][_arrayEnd JR.null][_arrayName JR.null][_key JR.null][_valueText JR.null][_owner JR.null][_path JR.null][_bracket JR.null][_fieldName JR.null][_array JR.null][_bracketStart JR.null][_container JR.null][_parent JR.null][_field JR.null][_values JR.null][_nested JR.null][_row JR.null][_col JR.null][_rows JR.null][_entry JR.null])
      (let/ec jreturn
        (set! _expression (GDInstructionOperands.jm_term_1 _value))
        (when (= (string-length _expression) 0)
            (begin
            (jreturn 0.0)))
        (when (or (equal? _expression "gameTickTimeDelayHelper.startTime") (equal? _expression "this.gameTickTimeDelayHelper.startTime"))
            (begin
            (jreturn (JR.toDouble (JR.get-field f_startTime (JR.get-field f_globalsGameTickTimeDelayHelper (JR.get-field f_util this)))))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "NumberFormatException")) (lambda (jerror) (let ([_notLiteral (JR.caughtThrowable jerror)])
            (void)))])
            (jreturn (Double.jm_parseDouble_1 _expression)))
        (set! _split (GDInstructionOperands.jm_operator_2 _expression "+-"))
        (when (< _split 0)
            (begin
            (set! _split (GDInstructionOperands.jm_operator_2 _expression "*/"))))
        (when (> _split 0)
            (begin
            (set! _left (JR.send this jm_number_1 (JR.substring _expression 0 _split)))
            (set! _right (JR.send this jm_number_1 (JR.substring _expression (JR.i32 (+ _split 1)))))
            (let ([jswitch (JR.charAt _expression _split)]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                    (jreturn (+ _left _right)) (jcase2))]
            [jcase2 (lambda () (void)
                    (jreturn (- _left _right)) (jcase3))]
            [jcase3 (lambda () (void)
                    (jreturn (* _left _right)) (jcase4))]
            [jcase4 (lambda () (void)
                    (jreturn (JR.fdiv _left _right)))]) (cond
            [(or (equal? jswitch (char->integer #\+))) (jcase1)]
            [(or (equal? jswitch (char->integer #\-))) (jcase2)]
            [(or (equal? jswitch (char->integer #\*))) (jcase3)] [else (jcase4)]))))))
        (when (JR.startsWith _expression "-")
            (begin
            (jreturn (- (JR.send this jm_number_1 (JR.substring _expression 1))))))
        (set! _open (JR.indexOf _expression (char->integer #\()))
        (when (and (>= _open 0) (JR.endsWith _expression ")"))
            (begin
            (set! _function (JR.substring _expression 0 _open))
            (set! _arg (JR.substring _expression (JR.i32 (+ _open 1)) (JR.i32 (- (string-length _expression) 1))))
            (when (JR.contains _function ".Swipe::")
                (begin
                (jreturn (JR.send (JR.get-field f_objectSwipe (JR.get-field f_state this)) jm_measure_1 _function))))
            (when (JR.startsWith _function "SwipeGesture::")
                (begin
                (jreturn (JR.send (JR.get-field f_swipe (JR.get-field f_state this)) jm_value_2 _function (JR.send (JR.get-field f_state this) jm_sceneTime_0)))))
            (let ([jswitch _function]) (let/ec jbreak (letrec (
            [jcase1 (lambda () (void)
                (void) (jcase2))]
            [jcase2 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_gamepadCount_0))) (jcase3))]
            [jcase3 (lambda () (void)
                (void) (jcase4))]
            [jcase4 (lambda () (void)
                (void) (jcase5))]
            [jcase5 (lambda () (void)
                (void) (jcase6))]
            [jcase6 (lambda () (void)
                    (begin
                        (set! _separator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (when (< _separator 0)
                            (begin
                            (jreturn 0.0)))
                        (jreturn (JR.send (JR.get-field f_state this) jm_touchStick_3 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _separator))) (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _separator 1)))) (JR.endsWith _function "StickAngle")))) (jcase7))]
            [jcase7 (lambda () (void)
                (void) (jcase8))]
            [jcase8 (lambda () (void)
                (void) (jcase9))]
            [jcase9 (lambda () (void)
                (void) (jcase10))]
            [jcase10 (lambda () (void)
                    (begin
                        (set! _stickComma (GDInstructionOperands.jm_operator_2 _arg ","))
                        (jreturn (JR.send (JR.get-field f_state this) jm_stick_3 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _stickComma))) (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _stickComma 1)))) (JR.endsWith _function "StickAngle")))) (jcase11))]
            [jcase11 (lambda () (void)
                (void) (jcase12))]
            [jcase12 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_lastButtonId_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))) (jcase13))]
            [jcase13 (lambda () (void)
                (void) (jcase14))]
            [jcase14 (lambda () (void)
                    (begin
                        (set! _lastComma (GDInstructionOperands.jm_operator_2 _arg ","))
                        (set! _firstComma (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _lastComma) ","))
                        (jreturn (JR.send (JR.get-field f_state this) jm_axisValue_3 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _firstComma))) (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _firstComma 1)) _lastComma)) (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _lastComma 1))))))) (jcase15))]
            [jcase15 (lambda () (void)
                (void) (jcase16))]
            [jcase16 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_dialogs (JR.get-field f_state this)) jm_number_1 (JR.send this jm_text_1 _arg))) (jcase17))]
            [jcase17 (lambda () (void)
                    (begin
                        (set! _separator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (when (< _separator 0)
                            (begin
                            (jreturn (JR.toDouble (JR.i32 (- 1))))))
                        (set! _searched (JR.send this jm_text_1 (JR.substring _arg 0 _separator)))
                        (jreturn (JR.toDouble (JR.indexOf _searched (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _separator 1)))))))) (jcase18))]
            [jcase18 (lambda () (void)
                    (jreturn (JR.toDouble (string-length (JR.send this jm_text_1 _arg)))) (jcase19))]
            [jcase19 (lambda () (void)
                    (jreturn (JR.send this jm_betweenPositions_2 _arg #t)) (jcase20))]
            [jcase20 (lambda () (void)
                (void) (jcase21))]
            [jcase21 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_orientationAlpha_0)) (jcase22))]
            [jcase22 (lambda () (void)
                (void) (jcase23))]
            [jcase23 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_orientationBeta_0)) (jcase24))]
            [jcase24 (lambda () (void)
                (void) (jcase25))]
            [jcase25 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_orientationGamma_0)) (jcase26))]
            [jcase26 (lambda () (void)
                (void) (jcase27))]
            [jcase27 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_saves (JR.get-field f_state this)) jm_elapsed_2 #t (JR.send (JR.get-field f_state this) jm_sceneTime_0))) (jcase28))]
            [jcase28 (lambda () (void)
                (void) (jcase29))]
            [jcase29 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_saves (JR.get-field f_state this)) jm_elapsed_2 #f (JR.send (JR.get-field f_state this) jm_sceneTime_0))) (jcase30))]
            [jcase30 (lambda () (void)
                    (jreturn (toRadians (JR.send this jm_number_1 _arg))) (jcase31))]
            [jcase31 (lambda () (void)
                    (jreturn (toDegrees (JR.send this jm_number_1 _arg))) (jcase32))]
            [jcase32 (lambda () (void)
                    (jreturn (cos (JR.send this jm_number_1 _arg))) (jcase33))]
            [jcase33 (lambda () (void)
                    (jreturn (signum (JR.send this jm_number_1 _arg))) (jcase34))]
            [jcase34 (lambda () (void)
                    (jreturn (sin (JR.send this jm_number_1 _arg))) (jcase35))]
            [jcase35 (lambda () (void)
                    (set! _axes (GDInstructionOperands.jm_operator_2 _arg ","))
                    (jreturn (atan2 (JR.send this jm_number_1 (JR.substring _arg 0 _axes)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _axes 1)))))) (jcase36))]
            [jcase36 (lambda () (void)
                    (jreturn (JR.send this jm_betweenPositions_2 _arg #f)) (jcase37))]
            [jcase37 (lambda () (void)
                (void) (jcase38))]
            [jcase38 (lambda () (void)
                (void) (jcase39))]
            [jcase39 (lambda () (void)
                (void) (jcase40))]
            [jcase40 (lambda () (void)
                    (begin
                        (JR.send this jm_collect_2 (GDInstructionOperands.jm_path_1 _arg) (JR.get-field f_other this))
                        (set! _horizontal (JR.endsWith _function "X"))
                        (set! _min (Integer.jstatic_MAX_VALUE))
                        (set! _max (Integer.jstatic_MIN_VALUE))
                        (let/ec jbreak (JR.forEach (JR.get-field f_other this) (lambda (_item)
                                (let/ec jcontinue
                            (when (not (JR.send _item jm_isDestroyed_0))
                                (begin
                                (set! _min (min _min (if _horizontal (JR.send _item jm_getXP_0) (JR.send _item jm_getYP_0))))
                                (set! _max (max _max (if _horizontal (JR.send _item jm_getX2_0) (JR.send _item jm_getY2_0))))))))))
                        (when (< _max _min)
                            (begin
                            (jreturn (JR.toDouble (if _horizontal (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraLeft_1 "") (JR.idiv (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0) 2))) (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraTop_1 "") (JR.idiv (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0) 2))))))))
                        (jreturn (/ (+ (JR.toDouble _max) (JR.toDouble _min)) 2.0))) (jcase41))]
            [jcase41 (lambda () (void)
                (void) (jcase42))]
            [jcase42 (lambda () (void)
                (void) (jcase43))]
            [jcase43 (lambda () (void)
                (void) (jcase44))]
            [jcase44 (lambda () (void)
                    (JR.send this jm_collect_2 (GDInstructionOperands.jm_path_1 _arg) (JR.get-field f_other this))
                    (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) (JR.toDouble 0) (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))) (if (JR.endsWith _function "RoomID") "__DungeonGenerator.RoomID" "__DungeonGenerator.Neighbors")))) (jcase45))]
            [jcase45 (lambda () (void)
                (void) (jcase46))]
            [jcase46 (lambda () (void)
                    (JR.send this jm_collect_2 (GDInstructionOperands.jm_path_1 _arg) (JR.get-field f_other this))
                    (jreturn (if (JR.send (JR.get-field f_other this) jm_isEmpty_0) (JR.toDouble 0) (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))) (GDInstructionOperands.jstatic_GRID_NEIGHBORS)))) (jcase47))]
            [jcase47 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send this jm_countInstances_2 (GDInstructionOperands.jm_path_1 _arg) #t))) (jcase48))]
            [jcase48 (lambda () (void)
                (void) (jcase49))]
            [jcase49 (lambda () (void)
                (void) (jcase50))]
            [jcase50 (lambda () (void)
                    (when (or (or (or (JR.contains _arg "][") (JR.contains _arg "].")) (JR.contains _arg ".VariableString(")) (JR.contains _arg "[\""))
                        (begin
                        (jreturn (JR.send this jm_numericVariable_2 (JR.send this jm_scope_1 _arg) (JR.send this jm_structurePath_1 _arg)))))
                    (jreturn (JR.send this jm_number_1 _arg)) (jcase51))]
            [jcase51 (lambda () (void)
                    (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_game this) (GDInstructionOperands.jm_path_1 _arg))) (jcase52))]
            [jcase52 (lambda () (void)
                    (begin
                        (set! _argument (JR.trim (JR.toString (JR.send (JR.get-field f_arguments this) jm_getOrDefault_2 (GDInstructionOperands.jm_unquote_1 _arg) 0))))
                        (jreturn (if (= (string-length _argument) 0) 0.0 (Double.jm_parseDouble_1 _argument)))) (jcase53))]
            [jcase53 (lambda () (void)
                (void) (jcase54))]
            [jcase54 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))) (jcase55))]
            [jcase55 (lambda () (void)
                (void) (jcase56))]
            [jcase56 (lambda () (void)
                (void) (jcase57))]
            [jcase57 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))) (jcase58))]
            [jcase58 (lambda () (void)
                (void) (jcase59))]
            [jcase59 (lambda () (void)
                    (set! _centerX (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0)) 2.0))
                    (set! _mouseLayerX (JR.send this jm_cameraLayer_1 _arg))
                    (jreturn (+ (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_projectedOrigin_2 _mouseLayerX #t)) _centerX) (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_util this) jm_MouseX_0)) _centerX) (JR.send (JR.get-field f_state this) jm_cameraZoom_1 _mouseLayerX)))) (jcase60))]
            [jcase60 (lambda () (void)
                (void) (jcase61))]
            [jcase61 (lambda () (void)
                    (set! _centerY (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0)) 2.0))
                    (set! _mouseLayerY (JR.send this jm_cameraLayer_1 _arg))
                    (jreturn (+ (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_projectedOrigin_2 _mouseLayerY #f)) _centerY) (JR.fdiv (- (JR.toDouble (JR.send (JR.get-field f_util this) jm_MouseY_0)) _centerY) (JR.send (JR.get-field f_state this) jm_cameraZoom_1 _mouseLayerY)))) (jcase62))]
            [jcase62 (lambda () (void)
                (void) (jcase63))]
            [jcase63 (lambda () (void)
                    (set! _divider (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _lhs (JR.send this jm_number_1 (JR.substring _arg 0 _divider)))
                    (set! _rhs (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _divider 1)))))
                    (jreturn (if (equal? "min" _function) (min _lhs _rhs) (max _lhs _rhs))) (jcase64))]
            [jcase64 (lambda () (void)
                    (set! _weight (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _boundary (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _weight) ","))
                    (set! _from (JR.send this jm_number_1 (JR.substring _arg 0 _boundary)))
                    (jreturn (+ _from (* (- (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _boundary 1)) _weight)) _from) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _weight 1))))))) (jcase65))]
            [jcase65 (lambda () (void)
                    (set! _last (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _first (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _last) ","))
                    (jreturn (max (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _first 1)) _last)) (min (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _last 1)))) (JR.send this jm_number_1 (JR.substring _arg 0 _first))))) (jcase66))]
            [jcase66 (lambda () (void)
                (void) (jcase67))]
            [jcase67 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_pinchCenter_2 #t (JR.send this jm_text_1 _arg))) (jcase68))]
            [jcase68 (lambda () (void)
                (void) (jcase69))]
            [jcase69 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_pinchCenter_2 #f (JR.send this jm_text_1 _arg))) (jcase70))]
            [jcase70 (lambda () (void)
                (void) (jcase71))]
            [jcase71 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_startedTouches_0))) (jcase72))]
            [jcase72 (lambda () (void)
                (void) (jcase73))]
            [jcase73 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_startedId_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))) (jcase74))]
            [jcase74 (lambda () (void)
                (void) (jcase75))]
            [jcase75 (lambda () (void)
                    (set! _idExpression _arg)
                    (set! _touchSeparator (GDInstructionOperands.jm_operator_2 _idExpression ","))
                    (let/ec jbreak (let jloop () (when (>= _touchSeparator 0)
                            (let/ec jcontinue
                        (set! _idExpression (JR.substring _idExpression 0 _touchSeparator))
                        (set! _touchSeparator (GDInstructionOperands.jm_operator_2 _idExpression ","))) (jloop))))
                    (set! _touchId (JR.castIntegral 'INT (JR.send this jm_number_1 _idExpression)))
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 _touchId (equal? "TouchX" _function)))) (jcase76))]
            [jcase76 (lambda () (void)
                    (with-handlers ([(lambda (jerror) (JR.catches? jerror "NumberFormatException")) (lambda (jerror) (let ([_invalid (JR.caughtThrowable jerror)])
                        (jreturn 0.0)))])
                        (jreturn (Double.jm_parseDouble_1 (JR.send this jm_text_1 _arg)))) (jcase77))]
            [jcase77 (lambda () (void)
                    (jreturn (sqrt (JR.send this jm_number_1 _arg))) (jcase78))]
            [jcase78 (lambda () (void)
                    (set! _moduloComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _divisor (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _moduloComma 1)))))
                    (jreturn (if (= _divisor 0.0) (JR.toDouble 0) (JR.frem (JR.send this jm_number_1 (JR.substring _arg 0 _moduloComma)) _divisor))) (jcase79))]
            [jcase79 (lambda () (void)
                    (set! _powerComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (jreturn (pow (JR.send this jm_number_1 (JR.substring _arg 0 _powerComma)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _powerComma 1)))))) (jcase80))]
            [jcase80 (lambda () (void)
                    (jreturn (floor (JR.send this jm_number_1 _arg))) (jcase81))]
            [jcase81 (lambda () (void)
                (void) (jcase82))]
            [jcase82 (lambda () (void)
                (void) (jcase83))]
            [jcase83 (lambda () (void)
                (void) (jcase84))]
            [jcase84 (lambda () (void)
                (void) (jcase85))]
            [jcase85 (lambda () (void)
                (void) (jcase86))]
            [jcase86 (lambda () (void)
                (void) (jcase87))]
            [jcase87 (lambda () (void)
                (void) (jcase88))]
            [jcase88 (lambda () (void)
                    (set! _pixelComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _px (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _pixelComma))))
                    (set! _py (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _pixelComma 1))))))
                    (jreturn (JR.send (JR.get-field f_state this) jm_channel_3 _function _px _py)) (jcase89))]
            [jcase89 (lambda () (void)
                    (set! _roundSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _precision (pow 10 (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _roundSeparator 1))))))
                    (jreturn (JR.fdiv (floor (+ (* (JR.send this jm_number_1 (JR.substring _arg 0 _roundSeparator)) _precision) 0.5)) _precision)) (jcase90))]
            [jcase90 (lambda () (void)
                    (jreturn (floor (+ (JR.send this jm_number_1 _arg) 0.5))) (jcase91))]
            [jcase91 (lambda () (void)
                    (jreturn (ceil (JR.send this jm_number_1 _arg))) (jcase92))]
            [jcase92 (lambda () (void)
                (void) (jcase93))]
            [jcase93 (lambda () (void)
                (void) (jcase94))]
            [jcase94 (lambda () (void)
                (void) (jcase95))]
            [jcase95 (lambda () (void)
                    (jreturn (JR.send this jm_groupCenter_2 _arg (JR.endsWith _function "X"))) (jcase96))]
            [jcase96 (lambda () (void)
                (void) (jcase97))]
            [jcase97 (lambda () (void)
                (void) (jcase98))]
            [jcase98 (lambda () (void)
                (void) (jcase99))]
            [jcase99 (lambda () (void)
                    (jreturn (GDInstructionOperands.jm_cardNumber_2 (JR.send this jm_number_1 _arg) (JR.replace (JR.substring _function (JR.i32 (+ (JR.lastIndexOf _function "::") 2))) "this.gdUtil." ""))) (jcase100))]
            [jcase100 (lambda () (void)
                (void) (jcase101))]
            [jcase101 (lambda () (void)
                    (jreturn (JR.toDouble (JR.i32 (* (GDInstructionOperands.jstatic_RANKS_PER_SUIT) (GDInstructionOperands.jstatic_SUITS))))) (jcase102))]
            [jcase102 (lambda () (void)
                (void) (jcase103))]
            [jcase103 (lambda () (void)
                    (begin
                        (set! _edgeSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (when (< _edgeSeparator 0)
                            (begin
                            (jreturn 0.0)))
                        (JR.send this jm_rectangleObjects_1 (JR.trim (JR.substring _arg 0 _edgeSeparator)))
                        (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                            (begin
                            (jreturn 0.0)))
                        (set! _center (JR.send this jm_sourceLayer_1 (JR.get-field f_other this)))
                        (JR.send this jm_rectangleObjects_1 (JR.trim (JR.substring _arg (JR.i32 (+ _edgeSeparator 1)))))
                        (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                            (begin
                            (jreturn 0.0)))
                        (jreturn (GDInstructionOperands.jm_distanceToClosestEdge_2 _center (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))) (jcase104))]
            [jcase104 (lambda () (void)
                (void) (jcase105))]
            [jcase105 (lambda () (void)
                    (jreturn (JR.toDouble (JR.i32 (- (GDInstructionOperands.jstatic_RANKS_PER_SUIT) 1)))) (jcase106))]
            [jcase106 (lambda () (void)
                (void) (jcase107))]
            [jcase107 (lambda () (void)
                (void) (jcase108))]
            [jcase108 (lambda () (void)
                (void) (jcase109))]
            [jcase109 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_endpoint_2 (JR.send this jm_text_1 _arg) (JR.endsWith _function "X"))) (jcase110))]
            [jcase110 (lambda () (void)
                (void) (jcase111))]
            [jcase111 (lambda () (void)
                    (begin
                        (set! _splitAt (GDInstructionOperands.jm_operator_2 _arg ","))
                        (when (< _splitAt 0)
                            (begin
                            (raise (JR.newException "IllegalArgumentException" "Expected angle and distance"))))
                        (set! _radians (toRadians (JR.send this jm_number_1 (JR.substring _arg 0 _splitAt))))
                        (set! _distance (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _splitAt 1)))))
                        (jreturn (* _distance (if (JR.startsWith _function "X") (cos _radians) (sin _radians))))) (jcase112))]
            [jcase112 (lambda () (void)
                (void) (jcase113))]
            [jcase113 (lambda () (void)
                    (jreturn (GDInstructionOperands.jm_parseChoice_1 (JR.send this jm_choose_1 _arg))) (jcase114))]
            [jcase114 (lambda () (void)
                    (set! _stepSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (set! _limitSeparator (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _stepSeparator) ","))
                    (jreturn (JR.send (JR.get-field f_util this) jm_RandomWithStep_3 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _limitSeparator))) (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _limitSeparator 1)) _stepSeparator))) (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _stepSeparator 1))))))) (jcase115))]
            [jcase115 (lambda () (void)
                (void) (jcase116))]
            [jcase116 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_noise (JR.get-field f_state this)) jm_seed_0))) (jcase117))]
            [jcase117 (lambda () (void)
                (void) (jcase118))]
            [jcase118 (lambda () (void)
                    (begin
                        (set! _noiseSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                        (jreturn (JR.send (JR.get-field f_state this) jm_noise2d_3 "" (JR.send this jm_number_1 (JR.substring _arg 0 _noiseSeparator)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _noiseSeparator 1))))))) (jcase119))]
            [jcase119 (lambda () (void)
                (void) (jcase120))]
            [jcase120 (lambda () (void)
                    (begin
                        (set! _noiseSecondComma (GDInstructionOperands.jm_operator_2 _arg ","))
                        (set! _noiseFirstComma (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _noiseSecondComma) ","))
                        (set! _generator (JR.send this jm_text_1 (JR.substring _arg 0 _noiseFirstComma)))
                        (jreturn (JR.send (JR.get-field f_state this) jm_noise2d_3 _generator (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _noiseFirstComma 1)) _noiseSecondComma)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _noiseSecondComma 1))))))) (jcase121))]
            [jcase121 (lambda () (void)
                (void) (jcase122))]
            [jcase122 (lambda () (void)
                    (begin
                        (set! _numbers (JR.newTypedArray #\D 0.0 5))
                        (set! _end (string-length _arg))
                        (begin
                            (set! _index 4)
                            (let/ec jbreak (let jloop () (when (>= _index 0)
                                (let/ec jcontinue
                            (set! _start (GDInstructionOperands.jm_operator_2 (JR.substring _arg 0 _end) ","))
                            (vector-set! _numbers _index (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _start 1)) _end)))
                            (set! _end _start))
                                (set! _index (JR.i32 (- _index 1))) (jloop)))))
                        (when (= (vector-ref _numbers 2) (vector-ref _numbers 1))
                            (begin
                            (jreturn (vector-ref _numbers 3))))
                        (jreturn (+ (vector-ref _numbers 3) (JR.fdiv (* (- (vector-ref _numbers 0) (vector-ref _numbers 1)) (- (vector-ref _numbers 4) (vector-ref _numbers 3))) (- (vector-ref _numbers 2) (vector-ref _numbers 1)))))) (jcase123))]
            [jcase123 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_util this) jm_RandomFloat_1 (JR.send this jm_number_1 _arg))) (jcase124))]
            [jcase124 (lambda () (void)
                    (set! _floatComma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (jreturn (JR.send (JR.get-field f_util this) jm_RandomFloatInRange_2 (JR.send this jm_number_1 (JR.substring _arg 0 _floatComma)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _floatComma 1)))))) (jcase125))]
            [jcase125 (lambda () (void)
                    (set! _comma (GDInstructionOperands.jm_operator_2 _arg ","))
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_util this) jm_RandomInRange_2 (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg 0 _comma))) (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _comma 1)))))))) (jcase126))]
            [jcase126 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_util this) jm_Random_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg)))) (jcase127))]
            [jcase127 (lambda () (void)
                (void) (jcase128))]
            [jcase128 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_dialogue (JR.get-field f_state this)) jm_optionCount_0))) (jcase129))]
            [jcase129 (lambda () (void)
                    (set! _angleSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (jreturn (IEEEremainder (- (JR.send this jm_number_1 (JR.substring _arg 0 _angleSeparator)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _angleSeparator 1))))) 360.0)) (jcase130))]
            [jcase130 (lambda () (void)
                    (jreturn (exp (JR.send this jm_number_1 _arg))) (jcase131))]
            [jcase131 (lambda () (void)
                    (jreturn (abs (JR.send this jm_number_1 _arg))) (jcase132))]
            [jcase132 (lambda () (void)
                (void) (jcase133))]
            [jcase133 (lambda () (void)
                (void) (jcase134))]
            [jcase134 (lambda () (void)
                (void) (jcase135))]
            [jcase135 (lambda () (void)
                    (JR.send (JR.get-field f_relativePointer (JR.get-field f_state this)) jm_hover_2 (JR.send (JR.get-field f_util this) jm_MouseX_0) (JR.send (JR.get-field f_util this) jm_MouseY_0))
                    (jreturn (if (JR.endsWith _function "MovementX") (JR.get-field f_dx (JR.get-field f_relativePointer (JR.get-field f_state this))) (JR.get-field f_dy (JR.get-field f_relativePointer (JR.get-field f_state this))))) (jcase136))]
            [jcase136 (lambda () (void)
                (void) (jcase137))]
            [jcase137 (lambda () (void)
                    (jreturn (JR.get-field f_touchSpeed (JR.get-field f_relativePointer (JR.get-field f_state this)))) (jcase138))]
            [jcase138 (lambda () (void)
                (void) (jcase139))]
            [jcase139 (lambda () (void)
                (void) (jcase140))]
            [jcase140 (lambda () (void)
                (void) (jcase141))]
            [jcase141 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_touchCoordinate_2 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg)) (JR.endsWith _function "TouchX")))) (jcase142))]
            [jcase142 (lambda () (void)
                    (set! _axis (JR.send this jm_text_1 _arg))
                    (when (equal? "X" _axis)
                        (begin
                        (jreturn (JR.i32 (- (IEEEremainder (JR.get-field f_cameraPitch (JR.get-field f_state this)) 360))))))
                    (when (equal? "Y" _axis)
                        (begin
                        (jreturn (IEEEremainder (JR.get-field f_cameraYaw (JR.get-field f_state this)) 360))))
                    (raise (JR.newException "UnsupportedOperationException" (JR.concat "Camera axis " _axis))) (jcase143))]
            [jcase143 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_timerSeconds_1 (JR.send this jm_text_1 _arg))) (jcase144))]
            [jcase144 (lambda () (void)
                (void) (jcase145))]
            [jcase145 (lambda () (void)
                    (jreturn (JR.get-field f_intersectionX (JR.get-field f_state this))) (jcase146))]
            [jcase146 (lambda () (void)
                (void) (jcase147))]
            [jcase147 (lambda () (void)
                    (jreturn (JR.get-field f_intersectionY (JR.get-field f_state this))) (jcase148))]
            [jcase148 (lambda () (void)
                (void) (jcase149))]
            [jcase149 (lambda () (void)
                    (jreturn (* (JR.get-field f_hue (GDRecolorizer_Hsl.jnew_1 (GDInstruction.jm_tintColor_1 (JR.send this jm_text_1 _arg)))) 360.0)) (jcase150))]
            [jcase150 (lambda () (void)
                (void) (jcase151))]
            [jcase151 (lambda () (void)
                    (jreturn (* (JR.get-field f_saturation (GDRecolorizer_Hsl.jnew_1 (GDInstruction.jm_tintColor_1 (JR.send this jm_text_1 _arg)))) 100.0)) (jcase152))]
            [jcase152 (lambda () (void)
                (void) (jcase153))]
            [jcase153 (lambda () (void)
                    (jreturn (* (JR.get-field f_lightness (GDRecolorizer_Hsl.jnew_1 (GDInstruction.jm_tintColor_1 (JR.send this jm_text_1 _arg)))) 100.0)) (jcase154))]
            [jcase154 (lambda () (void)
                (void) (jcase155))]
            [jcase155 (lambda () (void)
                    (JR.send this jm_collect_2 (JR.trim _arg) (JR.get-field f_other this))
                    (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                        (begin
                        (jreturn 0.0)))
                    (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))) (GDLinkedGrid.jstatic_DISTANCE))) (jcase156))]
            [jcase156 (lambda () (void)
                (void) (jcase157))]
            [jcase157 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_frameRate_0)) (jcase158))]
            [jcase158 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_util this) jm_TimeDelta_0)) (jcase159))]
            [jcase159 (lambda () (void)
                (void) (jcase160))]
            [jcase160 (lambda () (void)
                    (begin
                        (set! _volumeChannel (JR.send (if (equal? "SoundChannelVolume" _function) (JR.get-field f_soundChannels (JR.get-field f_game this)) (JR.get-field f_musicChannels (JR.get-field f_game this))) jm_get_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))
                        (jreturn (if (JR.null? _volumeChannel) 0 (+ (JR.get-field f_volume _volumeChannel) (JR.get-field f_volumeFraction _volumeChannel))))) (jcase161))]
            [jcase161 (lambda () (void)
                    (set! _music (JR.send (JR.get-field f_musicChannels (JR.get-field f_game this)) jm_get_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))
                    (jreturn (if (JR.null? _music) (JR.toDouble 0) (/ (JR.toDouble (JR.send (JR.get-field f_player _music) jm_getMediaTime_0)) 1000000.0))) (jcase162))]
            [jcase162 (lambda () (void)
                    (jreturn (* (JR.toDouble (JR.send (JR.get-field f_state this) jm_sceneTime_0)) 0.001)) (jcase163))]
            [jcase163 (lambda () (void)
                    (jreturn (JR.get-field f_timeScale (JR.get-field f_state this))) (jcase164))]
            [jcase164 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_layerTimeScale (JR.get-field f_state this)) jm_getOrDefault_2 (JR.send this jm_text_1 _arg) 1.0)) (jcase165))]
            [jcase165 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_util this) jm_Time_1 (JR.send this jm_text_1 _arg)))) (jcase166))]
            [jcase166 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_state this) jm_cameraZoom_1 (JR.send this jm_cameraLayer_1 _arg))) (jcase167))]
            [jcase167 (lambda () (void)
                (void) (jcase168))]
            [jcase168 (lambda () (void)
                    (jreturn (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_cameraLayer_1 _arg))) (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0)) 2.0))) (jcase169))]
            [jcase169 (lambda () (void)
                (void) (jcase170))]
            [jcase170 (lambda () (void)
                    (jreturn (+ (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_cameraLayer_1 _arg))) (/ (JR.toDouble (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0)) 2.0))) (jcase171))]
            [jcase171 (lambda () (void)
                (void) (jcase172))]
            [jcase172 (lambda () (void)
                (void) (jcase173))]
            [jcase173 (lambda () (void)
                    (jreturn (JR.send (JR.get-field f_cameraAngles (JR.get-field f_state this)) jm_getOrDefault_2 (JR.send this jm_cameraLayer_1 _arg) 0.0)) (jcase174))]
            [jcase174 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_cameraLayer_1 _arg)))) (jcase175))]
            [jcase175 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_cameraLayer_1 _arg)))) (jcase176))]
            [jcase176 (lambda () (void)
                    (jreturn (JR.toDouble (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraLeft_1 (JR.send this jm_cameraLayer_1 _arg)) (JR.send (JR.get-field f_util this) jm_SceneWindowWidth_0))))) (jcase177))]
            [jcase177 (lambda () (void)
                    (jreturn (JR.toDouble (JR.i32 (+ (JR.send (JR.get-field f_state this) jm_cameraTop_1 (JR.send this jm_cameraLayer_1 _arg)) (JR.send (JR.get-field f_util this) jm_SceneWindowHeight_0))))) (jcase178))]
            [jcase178 (lambda () (void)
                (void) (jcase179))]
            [jcase179 (lambda () (void)
                    (set! _splitAt (GDInstructionOperands.jm_operator_2 _arg ","))
                    (when (< _splitAt 0)
                        (begin
                        (jreturn (JR.toDouble (JR.i32 (- 1))))))
                    (set! _sourceName (GDInstructionOperands.jm_path_1 (JR.trim (JR.substring _arg 0 _splitAt))))
                    (set! _items (JR.send (JR.get-field f_variables this) jm_get_2 (JR.send this jm_scope_1 _sourceName) _sourceName))
                    (when (not (JR.send (JR.javaClass _items) jm_isArray_0))
                        (begin
                        (jreturn (JR.toDouble (JR.i32 (- 1))))))
                    (set! _sought (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _splitAt 1)))))
                    (begin
                        (set! _at 0)
                        (let/ec jbreak (let jloop () (when (< _at (Array.jm_getLength_1 _items))
                            (let/ec jcontinue
                        (set! _item (Array.jm_get_2 _items _at))
                        (when (and (real? _item) (eq? (JR.toDouble _item) _sought))
                            (begin
                            (jreturn (JR.toDouble _at)))))
                            (set! _at (JR.i32 (+ _at 1))) (jloop)))))
                    (jreturn (JR.toDouble (JR.i32 (- 1)))) (jcase180))]
            [jcase180 (lambda () (void)
                (void) (jcase181))]
            [jcase181 (lambda () (void)
                (void) (jcase182))]
            [jcase182 (lambda () (void)
                (void) (jcase183))]
            [jcase183 (lambda () (void)
                (void) (jcase184))]
            [jcase184 (lambda () (void)
                    (set! _separator (GDInstructionOperands.jm_operator_2 _arg ","))
                    (when (< _separator 0)
                        (begin
                        (jreturn 0.0)))
                    (set! _inventoryName (JR.send this jm_text_1 (JR.substring _arg 0 _separator)))
                    (set! _itemName (JR.send this jm_text_1 (JR.substring _arg (JR.i32 (+ _separator 1)))))
                    (when (= (string-length _itemName) 0)
                        (begin
                        (jreturn 0.0)))
                    (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_scene this) (JR.concat (JR.concat (JR.concat (JR.concat "Inventories." _inventoryName) ".") _itemName) (JR.str (if (JR.endsWith _function "ItemCapacity") ".Capacity" ".Count"))))) (jcase185))]
            [jcase185 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send this jm_countInstances_2 (GDInstructionOperands.jm_path_1 _arg) #f))) (jcase186))]
            [jcase186 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send this jm_countInstances_2 (GDInstructionOperands.jm_path_1 _arg) #t))) (jcase187))]
            [jcase187 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_variables this) jm_count_2 (JR.send this jm_scope_1 _arg) (if (JR.contains _arg "][") (JR.send this jm_structurePath_1 _arg) (GDInstructionOperands.jm_path_1 _arg))))) (jcase188))]
            [jcase188 (lambda () (void)
                    (jreturn (JR.toDouble (JR.send (JR.get-field f_variables this) jm_count_2 (JR.get-field f_game this) (GDInstructionOperands.jm_path_1 _arg)))) (jcase189))]
            [jcase189 (lambda () (void)
                    (set! _dot (JR.indexOf _function (char->integer #\.)))
                    (when (> _dot 0)
                        (begin
                        (set! _name (JR.substring _function 0 _dot))
                        (set! _method (JR.substring _function (JR.i32 (+ _dot 1))))
                        (set! _layer JR.null)
                        (if (and (< (JR.get-field f_selected this) (JR.send (JR.get-field f_selection this) jm_size_0)) (equal? _name (JR.get-field f_name (JR.get-field f_gdObject (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))))
                            (begin
                            (set! _layer (JR.send (JR.get-field f_selection this) jm_get_1 (JR.get-field f_selected this))))
                            (begin
                            (JR.send this jm_collect_2 _name (JR.get-field f_other this))
                            (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                                (begin
                                (jreturn 0.0)))
                            (set! _layer (JR.send this jm_sourceLayer_1 (JR.get-field f_other this)))))
                        (set! _behaviorSeparator (JR.indexOf _method "::"))
                        (when (not (eq? (JR.get-field f_dialogueBox _layer) (GDDialogueBox.jstatic_EMPTY)))
                            (begin
                            (when (equal? _method "LineCount")
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_dialogueBox _layer) jm_lineCount_0)))))
                            (when (equal? _method "CurrentLineIndex")
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_dialogueBox _layer) jm_lineIndex_0)))))))
                        (when (and (not (eq? (JR.get-field f_weaponHud _layer) (GDWeaponHud.jstatic_EMPTY))) (equal? _method "ActiveSlot"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_weaponHud _layer) jm_selected_0))))
                        (when (JR.startsWith _method "FireBullet::")
                            (begin
                            (set! _stat (GDInstructionOperands.jm_term_1 (JR.substring _method (string-length "FireBullet::"))))
                            (when (equal? _stat "ReloadTimeLeft")
                                (begin
                                (jreturn (max 0 (- (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) "__behavior.FireBullet.ReloadDuration") (JR.send (JR.get-field f_state this) jm_readObjectTimer_2 _layer "__FireBullet.ReloadingTimer"))))))
                            (when (or (or (or (equal? _stat "ShotsPerReload") (equal? _stat "ShotsBeforeNextReload")) (equal? _stat "AmmoQuantity")) (equal? _stat "ReloadDuration"))
                                (begin
                                (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) (JR.concat "__behavior.FireBullet." _stat)))))))
                        (when (not (eq? (JR.get-field f_upgradePicker _layer) (GDUpgradePicker.jstatic_EMPTY)))
                            (begin
                            (when (or (equal? _method "RerollCount") (equal? _method "this.gdUtil.RerollCount"))
                                (begin
                                (jreturn (JR.toDouble (JR.get-field f_rerolls (JR.get-field f_upgradePicker _layer))))))
                            (when (or (equal? _method "CardCount") (equal? _method "this.gdUtil.CardCount"))
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_upgradePicker _layer) jm_count_0)))))))
                        (when (JR.startsWith _method "PlayingCard::")
                            (begin
                            (jreturn (JR.send this jm_behaviorValue_3 _layer _function _arg))))
                        (when (and (and (> _behaviorSeparator 0) (JR.endsWith _method "Id")) (= (string-length _arg) 0))
                            (begin
                            (set! _behavior (JR.substring _method 0 (JR.i32 (+ _behaviorSeparator 2))))
                            (set! _property (GDInstructionOperands.jm_term_1 (JR.substring _method (JR.i32 (+ _behaviorSeparator 2)))))
                            (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) (JR.concat _behavior _property)))))
                        (when (or (equal? _method "TweenBehavior::Progress") (equal? _method "TweenBehavior::this.gdUtil.Progress"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_tweens (JR.get-field f_state this)) jm_progress_3 _layer (JR.send this jm_text_1 _arg) (JR.send (JR.get-field f_state this) jm_sceneTime_0)))))
                        (when (or (or (equal? "JoystickAngle" _method) (equal? "JoystickForce" _method)) (equal? "StickAngle" _method))
                            (begin
                            (jreturn (JR.send (JR.get-field f_state this) jm_joystick_2 _layer (not (equal? "JoystickForce" _method))))))
                        (when (and (equal? "StickForce" _method) (is-a? (JR.get-field f_gdObject _layer) (SoftJoystickInterface.jclassValue)))
                            (begin
                            (jreturn (JR.send (JR.get-field f_state this) jm_joystick_2 _layer #f))))
                        (when (or (equal? _method "PlatformerObject::MaxSpeed") (equal? _method "PlatformerObject::this.gdUtil.MaxSpeed"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_maximumSpeed_1 _layer))))
                        (when (JR.startsWith _method "PlatformerObject::")
                            (begin
                            (set! _setting (JR.replace (JR.substring _method (JR.i32 (+ _behaviorSeparator 2))) "this.gdUtil." ""))
                            (let ([jswitch _setting]) (let/ec jbreak (letrec (
                            [jcase1 (lambda () (void)
                                    (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_gravity_1 _layer)) (jcase2))]
                            [jcase2 (lambda () (void)
                                    (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_maxFall_1 _layer)) (jcase3))]
                            [jcase3 (lambda () (void)
                                    (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_sustain_1 _layer)) (jcase4))]
                            [jcase4 (lambda () (void)
                                    (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_jumpSpeed_1 _layer)))]) (cond
                            [(or (equal? jswitch "Gravity")) (jcase1)]
                            [(or (equal? jswitch "MaxFallingSpeed")) (jcase2)]
                            [(or (equal? jswitch "JumpSustainTime")) (jcase3)]
                            [(or (equal? jswitch "JumpSpeed")) (jcase4)] [else (void)]))))))
                        (when (JR.startsWith _method "PlatformerEvaluator::")
                            (begin
                            (set! _measurement (JR.replace (JR.substring _method (JR.i32 (+ _behaviorSeparator 2))) "this.gdUtil." ""))
                            (set! _jumpSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                            (when (or (equal? _measurement "JumpPeakY") (equal? _measurement "JumpPeakTime"))
                                (begin
                                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_evaluateJump_4 _layer _measurement 0 (JR.send this jm_number_1 _arg)))))
                            (when (and (>= _jumpSeparator 0) (or (or (equal? _measurement "JumpY") (equal? _measurement "JumpUpTime")) (equal? _measurement "JumpDownTime")))
                                (begin
                                (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_evaluateJump_4 _layer _measurement (JR.send this jm_number_1 (JR.substring _arg 0 _jumpSeparator)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _jumpSeparator 1))))))))))
                        (when (or (JR.endsWith _method "::CurrentSpeed") (JR.endsWith _method "::this.gdUtil.CurrentSpeed"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_horizontalSpeed_1 _layer))))
                        (when (or (JR.startsWith _method "Physics2::") (JR.startsWith _method "Physics2Behavior::"))
                            (begin
                            (set! _property (JR.replace (JR.substring _method (JR.i32 (+ (JR.indexOf _method "::") 2))) "this.gdUtil." ""))
                            (when (equal? _property "TimeScale")
                                (begin
                                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_timeScale_0))))
                            (when (and (JR.contains _property "Joint") (not (equal? _property "JointReactionForce")))
                                (begin
                                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_jointValue_2 _property (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))))
                            (when (equal? _property "Mass")
                                (begin
                                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_mass_1 _layer))))
                            (when (equal? _property "MassCenterX")
                                (begin
                                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_massCenter_2 _layer #t))))
                            (when (equal? _property "MassCenterY")
                                (begin
                                (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_massCenter_2 _layer #f))))
                            (when (equal? _property "LinearVelocityAngle")
                                (begin
                                (when (not (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_ready_0))
                                    (begin
                                    (jreturn 0.0)))
                                (jreturn (toDegrees (atan2 (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer #f) (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer #t))))))
                            (when (or (equal? _property "LinearVelocity") (equal? _property "LinearVelocityLength"))
                                (begin
                                (when (not (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_ready_0))
                                    (begin
                                    (jreturn 0.0)))
                                (jreturn (hypot (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer #t) (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer #f)))))
                            (when (or (equal? _property "LinearVelocityX") (equal? _property "LinearVelocityY"))
                                (begin
                                (when (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_ready_0)
                                    (begin
                                    (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_velocity_2 _layer (JR.endsWith _property "X")))))))))
                        (when (or (JR.endsWith _method "::JointReactionForce") (JR.endsWith _method "::this.gdUtil.JointReactionForce"))
                            (begin
                            (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_reactionForce_1 (JR.castIntegral 'INT (JR.send this jm_number_1 _arg))))))
                        (when (JR.startsWith _method "RectangleMovement::")
                            (begin
                            (jreturn (JR.send (JR.get-field f_rectanglePath _layer) jm_value_1 (JR.replace (JR.substring _method (JR.i32 (+ (JR.lastIndexOf _method (char->integer #\:)) 1))) "this.gdUtil." "")))))
                        (when (and (JR.startsWith _method "SpeedPathMovement::") (JR.endsWith _method "MovementAngle"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_angle_1 _layer))))
                        (when (and (JR.startsWith _method "SpeedPathMovement::") (JR.endsWith _method "Speed"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_curves (JR.get-field f_state this)) jm_speed_1 _layer))))
                        (when (or (equal? "TopDownMovement::Angle" _method) (equal? "TopDownMovement::this.gdUtil.Angle" _method))
                            (begin
                            (jreturn (JR.send (JR.get-field f_topDown (JR.get-field f_state this)) jm_angle_1 _layer))))
                        (when (or (equal? _method "Territory::Completion") (equal? _method "Territory::this.gdUtil.Completion"))
                            (begin
                            (jreturn (JR.toDouble (JR.send (JR.get-field f_field _layer) jm_completion_0)))))
                        (when (JR.startsWith _method "MarchingSquaresBehavior::")
                            (begin
                            (set! _fieldMethod (GDInstructionOperands.jm_term_1 (JR.substring _method (JR.i32 (+ (JR.indexOf _method "::") 2)))))
                            (when (equal? "CellWidth" _fieldMethod)
                                (begin
                                (jreturn (JR.send (JR.get-field f_field _layer) jm_cellWidth_0))))
                            (when (equal? "CellHeight" _fieldMethod)
                                (begin
                                (jreturn (JR.send (JR.get-field f_field _layer) jm_cellHeight_0))))
                            (when (equal? "ContourThreshold" _fieldMethod)
                                (begin
                                (jreturn (JR.send (JR.get-field f_field _layer) jm_threshold_0))))
                            (when (equal? "DimensionX" _fieldMethod)
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_field _layer) jm_columns_0)))))
                            (when (equal? "DimensionY" _fieldMethod)
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_field _layer) jm_rows_0)))))
                            (when (or (equal? "AreaLeft" _fieldMethod) (equal? "AreaTop" _fieldMethod))
                                (begin
                                (jreturn 0.0)))
                            (when (equal? "AreaRight" _fieldMethod)
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_field _layer) jm_width_0)))))
                            (when (equal? "AreaBottom" _fieldMethod)
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_field _layer) jm_height_0)))))
                            (when (or (or (equal? "NormalX" _fieldMethod) (equal? "NormalY" _fieldMethod)) (equal? "NormalZ" _fieldMethod))
                                (begin
                                (set! _normalSeparator (GDInstructionOperands.jm_operator_2 _arg ","))
                                (jreturn (JR.send (JR.get-field f_field _layer) jm_normal_3 (JR.send this jm_number_1 (JR.substring _arg 0 _normalSeparator)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _normalSeparator 1)))) (JR.i32 (- (JR.charAt _fieldMethod 6) (char->integer #\X)))))))
                            (when (equal? "FieldValue" _fieldMethod)
                                (begin
                                (set! _pointComma (GDInstructionOperands.jm_operator_2 _arg ","))
                                (jreturn (JR.send (JR.get-field f_field _layer) jm_valueAt_2 (JR.send this jm_number_1 (JR.substring _arg 0 _pointComma)) (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _pointComma 1))))))))))
                        (when (and (and (JR.contains _method "::") (not (JR.startsWith _method "DraggableSliderControl::"))) (not (JR.startsWith _method "Physics2::this.gdUtil.LinearVelocity")))
                            (begin
                            (jreturn (JR.send this jm_behaviorValue_3 _layer _function _arg))))
                        (when (or (equal? _method "Charges") (equal? _method "this.gdUtil.Charges"))
                            (begin
                            (jreturn (JR.toDouble (JR.send (JR.get-field f_abilities _layer) jm_charges_1 (JR.send this jm_text_1 _arg))))))
                        (when (equal? _method "ForceLength")
                            (begin
                            (jreturn (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_speed_1 _layer))))
                        (when (or (equal? _method "ForceX") (equal? _method "ForceY"))
                            (begin
                            (jreturn (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_component_3 _layer (equal? _method "ForceX") (JR.send (JR.get-field f_state this) jm_frameIndex_0)))))
                        (when (equal? _method "ForceAngle")
                            (begin
                            (jreturn (JR.send (JR.get-field f_eventForces (JR.get-field f_state this)) jm_angle_1 _layer))))
                        (when (equal? _method "ObjectTimerElapsedTime")
                            (begin
                            (jreturn (JR.send (JR.get-field f_state this) jm_readObjectTimer_2 _layer (JR.send this jm_text_1 _arg)))))
                        (when (equal? _method "AngleToObject")
                            (begin
                            (JR.send this jm_collect_2 (JR.trim _arg) (JR.get-field f_other this))
                            (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                                (begin
                                (jreturn 0.0)))
                            (set! _center (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                            (jreturn (toDegrees (atan2 (JR.i32 (- (JR.send _center jm_CenterY_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))) (JR.i32 (- (JR.send _center jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))))))))
                        (when (equal? _method "AngleToPosition")
                            (begin
                            (set! _angleSeparatorForPoint (GDInstructionOperands.jm_operator_2 _arg ","))
                            (jreturn (toDegrees (atan2 (- (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _angleSeparatorForPoint 1)))) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0))) (- (JR.send this jm_number_1 (JR.substring _arg 0 _angleSeparatorForPoint)) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))))))))
                        (when (equal? _method "VariableChildCount")
                            (begin
                            (jreturn (JR.toDouble (JR.send (JR.get-field f_variables this) jm_count_2 (JR.get-field f_gdObject _layer) (GDInstructionOperands.jm_path_1 _arg))))))
                        (when (equal? _method "Sprite")
                            (begin
                            (jreturn (JR.send (JR.send _layer jm_getIndexedAnimationInterface_0) jm_getFrame_0))))
                        (when (equal? _method "XOffset")
                            (begin
                            (jreturn (JR.get-field f_textureOffsetX _layer))))
                        (when (equal? _method "YOffset")
                            (begin
                            (jreturn (JR.get-field f_textureOffsetY _layer))))
                        (when (equal? _method "ClaimedReward")
                            (begin
                            (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) "ClaimedAmount"))))
                        (when (equal? _method "ActiveSlot")
                            (begin
                            (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) "ActiveSlotNum"))))
                        (when (equal? _method "Variable")
                            (begin
                            (jreturn (JR.send this jm_numericVariable_2 (JR.get-field f_gdObject _layer) _arg))))
                        (when (equal? "Physics2::this.gdUtil.LinearVelocityX" _method)
                            (begin
                            (jreturn (JR.toDouble (JR.send _layer jm_isMovingX_0)))))
                        (when (equal? "Physics2::this.gdUtil.LinearVelocityY" _method)
                            (begin
                            (jreturn (JR.toDouble (JR.send _layer jm_isMovingY_0)))))
                        (when (equal? "DistanceToPosition" _method)
                            (begin
                            (set! _distanceComma (GDInstructionOperands.jm_operator_2 _arg ","))
                            (jreturn (hypot (- (JR.send this jm_number_1 (JR.substring _arg 0 _distanceComma)) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))) (- (JR.send this jm_number_1 (JR.substring _arg (JR.i32 (+ _distanceComma 1)))) (JR.toDouble (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0)))))))
                        (when (equal? "Distance" _method)
                            (begin
                            (JR.send this jm_collect_2 _arg (JR.get-field f_other this))
                            (when (JR.send (JR.get-field f_other this) jm_isEmpty_0)
                                (begin
                                (jreturn 0.0)))
                            (set! _target (JR.get-field f_gdObject (JR.send (JR.get-field f_other this) jm_get_1 0)))
                            (jreturn (hypot (JR.i32 (- (JR.send _target jm_CenterX_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterX_0))) (JR.i32 (- (JR.send _target jm_CenterY_0) (JR.send (JR.get-field f_gdObject _layer) jm_CenterY_0)))))))
                        (when (equal? "ChosenLevel" _method)
                            (begin
                            (jreturn (JR.toDouble (JR.get-field f_chosen (JR.get-field f_selector _layer))))))
                        (when (equal? "ItemLevel" _method)
                            (begin
                            (jreturn (JR.toDouble (JR.send (JR.get-field f_shop _layer) jm_level_1 (JR.send this jm_text_1 _arg))))))
                        (when (equal? "Money" _method)
                            (begin
                            (jreturn (JR.toDouble (JR.send (JR.get-field f_shop _layer) jm_money_1 (JR.send this jm_text_1 _arg))))))
                        (when (or (equal? "Scale::Value" _method) (equal? "Scale::this.gdUtil.Value" _method))
                            (begin
                            (jreturn (JR.get-field f_scaleX (JR.get-field f_gdObject _layer)))))
                        (when (or (equal? "Value" _method) (equal? "this.gdUtil.Value" _method))
                            (begin
                            (jreturn (JR.send (JR.get-field f_panelControls (JR.get-field f_state this)) jm_get_1 _layer))))
                        (when (or (equal? "DraggableSliderControl::this.gdUtil.Value" _method) (equal? "DraggableSliderControl::Value" _method))
                            (begin
                            (jreturn (JR.send (JR.get-field f_sliderValues (JR.get-field f_state this)) jm_getOrDefault_2 _layer 0.0))))
                        (when (and (and (or (equal? "PointX" _method) (equal? "PointY" _method)) (JR.send (JR.get-field f_state this) jm_hasPhysics_0)) (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_hasAnchor_2 _layer (GDInstructionOperands.jm_path_1 (GDInstructionOperands.jm_unquote_1 _arg))))
                            (begin
                            (jreturn (JR.send (JR.send (JR.get-field f_state this) jm_physics_0) jm_anchorValue_3 _layer (GDInstructionOperands.jm_path_1 (GDInstructionOperands.jm_unquote_1 _arg)) (equal? "PointX" _method)))))
                        (when (or (equal? "PointX" _method) (equal? "PointY" _method))
                            (begin
                            (set! _horizontal (equal? "PointX" _method))
                            (set! _point (GDInstructionOperands.jm_path_1 (GDInstructionOperands.jm_unquote_1 _arg)))
                            (when (and (JR.send (JR.get-field f_state this) jm_hasOffsetOrigin_2 (JR.get-field f_gdObject _layer) _point) (not (JR.send (JR.get-field f_platforms (JR.get-field f_state this)) jm_usesLayerBounds_1 _layer)))
                                (begin
                                (jreturn (JR.toDouble (JR.send (JR.get-field f_state this) jm_spriteWorldPoint_3 (JR.get-field f_gdObject _layer) _point _horizontal)))))
                            (set! _coordinate (JR.send (JR.get-field f_state this) jm_pointOffset_4 _layer _point (if _horizontal 0 1) (if _horizontal (JR.get-field f_pointOffsetX this) (JR.get-field f_pointOffsetY this))))
                            (set! _scale (if _horizontal (JR.get-field f_scaleX (JR.get-field f_gdObject _layer)) (JR.get-field f_scaleY (JR.get-field f_gdObject _layer))))
                            (set! _offset (JR.round JR.d2i (JR.i32 (* (abs _scale) _coordinate))))
                            (set! _dimension (if _horizontal (JR.get-field f_width (JR.get-field f_gdObject _layer)) (JR.get-field f_height (JR.get-field f_gdObject _layer))))
                            (jreturn (JR.toDouble (JR.i32 (+ (if _horizontal (JR.send _layer jm_getXP_0) (JR.send _layer jm_getYP_0)) (if (< _scale 0.0) (JR.i32 (- _dimension _offset)) _offset)))))))
                        (jreturn (JR.send this jm_expressionProperty_2 (JR.get-field f_gdObject _layer) _method)))))]) (cond
            [(or (equal? jswitch "Gamepads::GamepadCount")) (jcase1)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.GamepadCount")) (jcase2)]
            [(or (equal? jswitch "SpriteMultitouchJoystick::StickAngle")) (jcase3)]
            [(or (equal? jswitch "SpriteMultitouchJoystick::this.gdUtil.StickAngle")) (jcase4)]
            [(or (equal? jswitch "SpriteMultitouchJoystick::StickForce")) (jcase5)]
            [(or (equal? jswitch "SpriteMultitouchJoystick::this.gdUtil.StickForce")) (jcase6)]
            [(or (equal? jswitch "Gamepads::StickAngle")) (jcase7)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.StickAngle")) (jcase8)]
            [(or (equal? jswitch "Gamepads::StickForce")) (jcase9)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.StickForce")) (jcase10)]
            [(or (equal? jswitch "Gamepads::LastButtonID")) (jcase11)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.LastButtonID")) (jcase12)]
            [(or (equal? jswitch "Gamepads::AxisValue")) (jcase13)]
            [(or (equal? jswitch "Gamepads::this.gdUtil.AxisValue")) (jcase14)]
            [(or (equal? jswitch "SettingsDialog::NumberValue")) (jcase15)]
            [(or (equal? jswitch "SettingsDialog::this.gdUtil.NumberValue")) (jcase16)]
            [(or (equal? jswitch "StrFind")) (jcase17)]
            [(or (equal? jswitch "StrLength")) (jcase18)]
            [(or (equal? jswitch "DistanceBetweenPositions")) (jcase19)]
            [(or (equal? jswitch "DeviceSensors::OrientationAlpha")) (jcase20)]
            [(or (equal? jswitch "DeviceSensors::this.gdUtil.OrientationAlpha")) (jcase21)]
            [(or (equal? jswitch "DeviceSensors::OrientationBeta")) (jcase22)]
            [(or (equal? jswitch "DeviceSensors::this.gdUtil.OrientationBeta")) (jcase23)]
            [(or (equal? jswitch "DeviceSensors::OrientationGamma")) (jcase24)]
            [(or (equal? jswitch "DeviceSensors::this.gdUtil.OrientationGamma")) (jcase25)]
            [(or (equal? jswitch "SaveState::TimeSinceLastSave")) (jcase26)]
            [(or (equal? jswitch "SaveState::this.gdUtil.TimeSinceLastSave")) (jcase27)]
            [(or (equal? jswitch "SaveState::TimeSinceLastLoad")) (jcase28)]
            [(or (equal? jswitch "SaveState::this.gdUtil.TimeSinceLastLoad")) (jcase29)]
            [(or (equal? jswitch "ToRad")) (jcase30)]
            [(or (equal? jswitch "ToDeg")) (jcase31)]
            [(or (equal? jswitch "cos")) (jcase32)]
            [(or (equal? jswitch "sign")) (jcase33)]
            [(or (equal? jswitch "sin")) (jcase34)]
            [(or (equal? jswitch "atan2")) (jcase35)]
            [(or (equal? jswitch "AngleBetweenPositions")) (jcase36)]
            [(or (equal? jswitch "FindCenterOfObjects::CenterOfObjectsX")) (jcase37)]
            [(or (equal? jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")) (jcase38)]
            [(or (equal? jswitch "FindCenterOfObjects::CenterOfObjectsY")) (jcase39)]
            [(or (equal? jswitch "FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) (jcase40)]
            [(or (equal? jswitch "DungeonGenerator::RoomID")) (jcase41)]
            [(or (equal? jswitch "DungeonGenerator::this.gdUtil.RoomID")) (jcase42)]
            [(or (equal? jswitch "DungeonGenerator::NeighborCount")) (jcase43)]
            [(or (equal? jswitch "DungeonGenerator::this.gdUtil.NeighborCount")) (jcase44)]
            [(or (equal? jswitch "MinesweeperFunctions::NeighborCount")) (jcase45)]
            [(or (equal? jswitch "MinesweeperFunctions::this.gdUtil.NeighborCount")) (jcase46)]
            [(or (equal? jswitch "Count")) (jcase47)]
            [(or (equal? jswitch "")) (jcase48)]
            [(or (equal? jswitch "Variable")) (jcase49)]
            [(or (equal? jswitch "VariableNumber")) (jcase50)]
            [(or (equal? jswitch "GlobalVariable")) (jcase51)]
            [(or (equal? jswitch "GetArgumentAsNumber")) (jcase52)]
            [(or (equal? jswitch "SceneWindowWidth")) (jcase53)]
            [(or (equal? jswitch "CameraWidth")) (jcase54)]
            [(or (equal? jswitch "ScreenHeight")) (jcase55)]
            [(or (equal? jswitch "SceneWindowHeight")) (jcase56)]
            [(or (equal? jswitch "CameraHeight")) (jcase57)]
            [(or (equal? jswitch "MouseX")) (jcase58)]
            [(or (equal? jswitch "CursorX")) (jcase59)]
            [(or (equal? jswitch "MouseY")) (jcase60)]
            [(or (equal? jswitch "CursorY")) (jcase61)]
            [(or (equal? jswitch "min")) (jcase62)]
            [(or (equal? jswitch "max")) (jcase63)]
            [(or (equal? jswitch "lerp")) (jcase64)]
            [(or (equal? jswitch "clamp")) (jcase65)]
            [(or (equal? jswitch "PinchGesture::CurrentCenterX")) (jcase66)]
            [(or (equal? jswitch "PinchGesture::this.gdUtil.CurrentCenterX")) (jcase67)]
            [(or (equal? jswitch "PinchGesture::CurrentCenterY")) (jcase68)]
            [(or (equal? jswitch "PinchGesture::this.gdUtil.CurrentCenterY")) (jcase69)]
            [(or (equal? jswitch "StartedTouchOrMouseCount")) (jcase70)]
            [(or (equal? jswitch "StartedTouchCount")) (jcase71)]
            [(or (equal? jswitch "StartedTouchOrMouseId")) (jcase72)]
            [(or (equal? jswitch "StartedTouchId")) (jcase73)]
            [(or (equal? jswitch "TouchX")) (jcase74)]
            [(or (equal? jswitch "TouchY")) (jcase75)]
            [(or (equal? jswitch "ToNumber")) (jcase76)]
            [(or (equal? jswitch "sqrt")) (jcase77)]
            [(or (equal? jswitch "mod")) (jcase78)]
            [(or (equal? jswitch "pow")) (jcase79)]
            [(or (equal? jswitch "floor")) (jcase80)]
            [(or (equal? jswitch "ReadPixels::this.gdUtil.ReadPixelRed")) (jcase81)]
            [(or (equal? jswitch "ReadPixels::this.gdUtil.ReadPixelGreen")) (jcase82)]
            [(or (equal? jswitch "ReadPixels::this.gdUtil.ReadPixelBlue")) (jcase83)]
            [(or (equal? jswitch "ReadPixels::this.gdUtil.ReadPixelAlpha")) (jcase84)]
            [(or (equal? jswitch "ReadPixels::ReadPixelRed")) (jcase85)]
            [(or (equal? jswitch "ReadPixels::ReadPixelGreen")) (jcase86)]
            [(or (equal? jswitch "ReadPixels::ReadPixelBlue")) (jcase87)]
            [(or (equal? jswitch "ReadPixels::ReadPixelAlpha")) (jcase88)]
            [(or (equal? jswitch "roundTo")) (jcase89)]
            [(or (equal? jswitch "round")) (jcase90)]
            [(or (equal? jswitch "ceil")) (jcase91)]
            [(or (equal? jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")) (jcase92)]
            [(or (equal? jswitch "ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")) (jcase93)]
            [(or (equal? jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")) (jcase94)]
            [(or (equal? jswitch "ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) (jcase95)]
            [(or (equal? jswitch "PlayingCard::Value")) (jcase96)]
            [(or (equal? jswitch "PlayingCard::this.gdUtil.Value")) (jcase97)]
            [(or (equal? jswitch "PlayingCard::SuiteId")) (jcase98)]
            [(or (equal? jswitch "PlayingCard::this.gdUtil.SuiteId")) (jcase99)]
            [(or (equal? jswitch "PlayingCard::Count")) (jcase100)]
            [(or (equal? jswitch "PlayingCard::this.gdUtil.Count")) (jcase101)]
            [(or (equal? jswitch "RectangleMovement::DistanceToClosestEdge")) (jcase102)]
            [(or (equal? jswitch "RectangleMovement::this.gdUtil.DistanceToClosestEdge")) (jcase103)]
            [(or (equal? jswitch "PlayingCard::MaxValue")) (jcase104)]
            [(or (equal? jswitch "PlayingCard::this.gdUtil.MaxValue")) (jcase105)]
            [(or (equal? jswitch "CurvedMovement::PathEndX")) (jcase106)]
            [(or (equal? jswitch "CurvedMovement::PathEndY")) (jcase107)]
            [(or (equal? jswitch "CurvedMovement::this.gdUtil.PathEndX")) (jcase108)]
            [(or (equal? jswitch "CurvedMovement::this.gdUtil.PathEndY")) (jcase109)]
            [(or (equal? jswitch "XFromAngleAndDistance")) (jcase110)]
            [(or (equal? jswitch "YFromAngleAndDistance")) (jcase111)]
            [(or (equal? jswitch "Choose::RandomNumber")) (jcase112)]
            [(or (equal? jswitch "Choose::this.gdUtil.RandomNumber")) (jcase113)]
            [(or (equal? jswitch "RandomWithStep")) (jcase114)]
            [(or (equal? jswitch "Noise::Seed")) (jcase115)]
            [(or (equal? jswitch "Noise::this.gdUtil.Seed")) (jcase116)]
            [(or (equal? jswitch "Noise::Simplex2")) (jcase117)]
            [(or (equal? jswitch "Noise::this.gdUtil.Simplex2")) (jcase118)]
            [(or (equal? jswitch "Noise::Noise2d")) (jcase119)]
            [(or (equal? jswitch "Noise::this.gdUtil.Noise2d")) (jcase120)]
            [(or (equal? jswitch "ExtendedMath::Map")) (jcase121)]
            [(or (equal? jswitch "ExtendedMath::this.gdUtil.Map")) (jcase122)]
            [(or (equal? jswitch "RandomFloat")) (jcase123)]
            [(or (equal? jswitch "RandomFloatInRange")) (jcase124)]
            [(or (equal? jswitch "RandomInRange")) (jcase125)]
            [(or (equal? jswitch "Random")) (jcase126)]
            [(or (equal? jswitch "DialogueTree::OptionsCount")) (jcase127)]
            [(or (equal? jswitch "DialogueTree::this.gdUtil.OptionsCount")) (jcase128)]
            [(or (equal? jswitch "AngleDifference")) (jcase129)]
            [(or (equal? jswitch "exp")) (jcase130)]
            [(or (equal? jswitch "abs")) (jcase131)]
            [(or (equal? jswitch "MousePointerLock::MovementX")) (jcase132)]
            [(or (equal? jswitch "MousePointerLock::this.gdUtil.MovementX")) (jcase133)]
            [(or (equal? jswitch "MousePointerLock::MovementY")) (jcase134)]
            [(or (equal? jswitch "MousePointerLock::this.gdUtil.MovementY")) (jcase135)]
            [(or (equal? jswitch "MousePointerLock::TouchSpeedFactor")) (jcase136)]
            [(or (equal? jswitch "MousePointerLock::this.gdUtil.TouchSpeedFactor")) (jcase137)]
            [(or (equal? jswitch "MousePointerLock::TouchX")) (jcase138)]
            [(or (equal? jswitch "MousePointerLock::this.gdUtil.TouchX")) (jcase139)]
            [(or (equal? jswitch "MousePointerLock::TouchY")) (jcase140)]
            [(or (equal? jswitch "MousePointerLock::this.gdUtil.TouchY")) (jcase141)]
            [(or (equal? jswitch "WithThreeJS::this.gdUtil.CameraAngle")) (jcase142)]
            [(or (equal? jswitch "TimerElapsedTime")) (jcase143)]
            [(or (equal? jswitch "Raycaster3D::IntersectionX")) (jcase144)]
            [(or (equal? jswitch "Raycaster3D::this.gdUtil.IntersectionX")) (jcase145)]
            [(or (equal? jswitch "Raycaster3D::IntersectionY")) (jcase146)]
            [(or (equal? jswitch "Raycaster3D::this.gdUtil.IntersectionY")) (jcase147)]
            [(or (equal? jswitch "ColorConversion::Hue")) (jcase148)]
            [(or (equal? jswitch "ColorConversion::this.gdUtil.Hue")) (jcase149)]
            [(or (equal? jswitch "ColorConversion::Saturation")) (jcase150)]
            [(or (equal? jswitch "ColorConversion::this.gdUtil.Saturation")) (jcase151)]
            [(or (equal? jswitch "ColorConversion::Lightness")) (jcase152)]
            [(or (equal? jswitch "ColorConversion::this.gdUtil.Lightness")) (jcase153)]
            [(or (equal? jswitch "LinkTools::CostSum")) (jcase154)]
            [(or (equal? jswitch "LinkTools::this.gdUtil.CostSum")) (jcase155)]
            [(or (equal? jswitch "FPS::FPS")) (jcase156)]
            [(or (equal? jswitch "FPS::PreciseFPS")) (jcase157)]
            [(or (equal? jswitch "TimeDelta")) (jcase158)]
            [(or (equal? jswitch "SoundChannelVolume")) (jcase159)]
            [(or (equal? jswitch "MusicChannelVolume")) (jcase160)]
            [(or (equal? jswitch "MusicChannelPlayingOffset")) (jcase161)]
            [(or (equal? jswitch "TimeFromStart")) (jcase162)]
            [(or (equal? jswitch "TimeScale")) (jcase163)]
            [(or (equal? jswitch "LayerTimeScale")) (jcase164)]
            [(or (equal? jswitch "Time")) (jcase165)]
            [(or (equal? jswitch "CameraZoom")) (jcase166)]
            [(or (equal? jswitch "CameraX")) (jcase167)]
            [(or (equal? jswitch "CameraCenterX")) (jcase168)]
            [(or (equal? jswitch "CameraY")) (jcase169)]
            [(or (equal? jswitch "CameraCenterY")) (jcase170)]
            [(or (equal? jswitch "CameraRotation")) (jcase171)]
            [(or (equal? jswitch "VueRotation")) (jcase172)]
            [(or (equal? jswitch "CameraAngle")) (jcase173)]
            [(or (equal? jswitch "CameraBorderLeft")) (jcase174)]
            [(or (equal? jswitch "CameraBorderTop")) (jcase175)]
            [(or (equal? jswitch "CameraBorderRight")) (jcase176)]
            [(or (equal? jswitch "CameraBorderBottom")) (jcase177)]
            [(or (equal? jswitch "ArrayTools::IndexOf")) (jcase178)]
            [(or (equal? jswitch "ArrayTools::this.gdUtil.IndexOf")) (jcase179)]
            [(or (equal? jswitch "Inventory::Count")) (jcase180)]
            [(or (equal? jswitch "Inventories::ItemCount")) (jcase181)]
            [(or (equal? jswitch "Inventories::this.gdUtil.ItemCount")) (jcase182)]
            [(or (equal? jswitch "Inventories::ItemCapacity")) (jcase183)]
            [(or (equal? jswitch "Inventories::this.gdUtil.ItemCapacity")) (jcase184)]
            [(or (equal? jswitch "SceneInstancesCount")) (jcase185)]
            [(or (equal? jswitch "PickedInstancesCount")) (jcase186)]
            [(or (equal? jswitch "VariableChildCount")) (jcase187)]
            [(or (equal? jswitch "GlobalVariableChildCount")) (jcase188)] [else (jcase189)]))))
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Unsupported numeric expression " _expression)))))
        (when (JR.send (JR.get-field f_arguments this) jm_containsKey_1 _expression)
            (begin
            (jreturn (Double.jm_parseDouble_1 (JR.toString (JR.send (JR.get-field f_arguments this) jm_get_1 _expression))))))
        (when (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_containsKey_1 _expression)
            (begin
            (jreturn (JR.send (JR.get-field f_eventNumbers (JR.get-field f_state this)) jm_get_1 _expression))))
        (set! _arrayStart (JR.indexOf _expression (char->integer #\[)))
        (set! _arrayEnd (JR.indexOf _expression "]." (JR.i32 (+ _arrayStart 1))))
        (when (and (and (> _arrayStart 0) (> _arrayEnd _arrayStart)) (not (JR.send (JR.get-field f_structureStrings (JR.get-field f_state this)) jm_isEmpty_0)))
            (begin
            (set! _arrayName (GDInstructionOperands.jm_path_1 (JR.substring _expression 0 _arrayStart)))
            (set! _item (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _expression (JR.i32 (+ _arrayStart 1)) _arrayEnd))))
            (set! _key (JR.concat (JR.concat (JR.concat _arrayName (JR.charString (char->integer #\[))) (JR.str _item)) (JR.substring _expression _arrayEnd)))
            (when (JR.send (JR.get-field f_structureStrings (JR.get-field f_state this)) jm_containsKey_1 _key)
                (begin
                (set! _valueText (JR.send (JR.get-field f_structureStrings (JR.get-field f_state this)) jm_get_1 _key))
                (jreturn (if (= (string-length _valueText) 0) 0 (Double.jm_parseDouble_1 _valueText)))))))
        (set! _dot (JR.indexOf _expression (char->integer #\.)))
        (when (and (> _dot 0) (not (JR.startsWith _expression "this.")))
            (begin
            (JR.send this jm_collect_2 (JR.substring _expression 0 _dot) (JR.get-field f_other this))
            (when (not (JR.send (JR.get-field f_other this) jm_isEmpty_0))
                (begin
                (set! _owner (JR.get-field f_gdObject (JR.send this jm_sourceLayer_1 (JR.get-field f_other this))))
                (set! _path (JR.substring _expression (JR.i32 (+ _dot 1))))
                (set! _bracket (JR.indexOf _path (char->integer #\[)))
                (when (and (> _bracket 0) (JR.endsWith _path "]"))
                    (begin
                    (set! _fieldName (JR.substring _path 0 _bracket))
                    (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _owner _fieldName))
                        (begin
                        (jreturn 0.0)))
                    (set! _array (JR.send (JR.get-field f_variables this) jm_get_2 _owner _fieldName))
                    (set! _index (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _path (JR.i32 (+ _bracket 1)) (JR.i32 (- (string-length _path) 1))))))
                    (when (or (or (not (JR.send (JR.javaClass _array) jm_isArray_0)) (< _index 0)) (>= _index (Array.jm_getLength_1 _array)))
                        (begin
                        (jreturn 0.0)))
                    (jreturn (Double.jm_parseDouble_1 (JR.toString (Array.jm_get_2 _array _index))))))
                (jreturn (JR.send this jm_numericVariable_2 _owner _path))))))
        (set! _bracketStart (JR.indexOf _expression (char->integer #\[)))
        (when (and (> _bracketStart 0) (JR.endsWith _expression "]"))
            (begin
            (set! _container (JR.substring _expression 0 _bracketStart))
            (set! _parent (JR.send this jm_scope_1 _container))
            (set! _field (GDInstructionOperands.jm_path_1 _container))
            (when (not (JR.send (JR.get-field f_variables this) jm_has_2 _parent _field))
                (begin
                (jreturn 0.0)))
            (set! _values (JR.send (JR.get-field f_variables this) jm_get_2 _parent _field))
            (when (and (not (JR.send (JR.javaClass _values) jm_isArray_0)) (JR.contains (JR.substring _expression _bracketStart) "."))
                (begin
                (jreturn (JR.send this jm_numericVariable_2 _parent (JR.send this jm_structurePath_1 _expression)))))
            (set! _nested (JR.indexOf _expression "][" (JR.i32 (+ _bracketStart 1))))
            (when (and (> _nested 0) (vector? _values))
                (begin
                (set! _row (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _expression (JR.i32 (+ _bracketStart 1)) _nested))))
                (set! _col (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _expression (JR.i32 (+ _nested 2)) (JR.i32 (- (string-length _expression) 1))))))
                (set! _rows _values)
                (when (or (or (or (< _row 0) (>= _row (JR.length _rows))) (< _col 0)) (>= _col (JR.length (vector-ref _rows _row))))
                    (begin
                    (jreturn 0.0)))
                (jreturn (Double.jm_parseDouble_1 (vector-ref (vector-ref _rows _row) _col)))))
            (set! _index (JR.castIntegral 'INT (JR.send this jm_number_1 (JR.substring _expression (JR.i32 (+ _bracketStart 1)) (JR.i32 (- (string-length _expression) 1))))))
            (when (or (or (not (JR.send (JR.javaClass _values) jm_isArray_0)) (< _index 0)) (>= _index (Array.jm_getLength_1 _values)))
                (begin
                (jreturn 0.0)))
            (set! _entry (Array.jm_get_2 _values _index))
            (when (JR.null? _entry)
                (begin
                (jreturn 0.0)))
            (when (real? _entry)
                (begin
                (jreturn (JR.toDouble _entry))))
            (jreturn (Double.jm_parseDouble_1 (JR.toString _entry)))))
        (jreturn (JR.send this jm_numericVariable_2 (JR.send this jm_scope_1 _expression) (GDInstructionOperands.jm_path_1 _expression))))))))
(define (GDInstructionOperands.jclassValue) GDInstructionOperands%)
(JR.registerType "GDInstructionOperands" GDInstructionOperands%)

(define GDInstructionOperands.jcell_RANKS_PER_SUIT 'jnone)
(define (GDInstructionOperands.jstatic_RANKS_PER_SUIT)
  (when (eq? GDInstructionOperands.jcell_RANKS_PER_SUIT 'jnone) (set! GDInstructionOperands.jcell_RANKS_PER_SUIT 13))
  GDInstructionOperands.jcell_RANKS_PER_SUIT)
(define (GDInstructionOperands.jsetstatic_RANKS_PER_SUIT value) (set! GDInstructionOperands.jcell_RANKS_PER_SUIT value))

(define GDInstructionOperands.jcell_SUITS 'jnone)
(define (GDInstructionOperands.jstatic_SUITS)
  (when (eq? GDInstructionOperands.jcell_SUITS 'jnone) (set! GDInstructionOperands.jcell_SUITS 4))
  GDInstructionOperands.jcell_SUITS)
(define (GDInstructionOperands.jsetstatic_SUITS value) (set! GDInstructionOperands.jcell_SUITS value))

(define GDInstructionOperands.jcell_GRID_NEIGHBORS 'jnone)
(define (GDInstructionOperands.jstatic_GRID_NEIGHBORS)
  (when (eq? GDInstructionOperands.jcell_GRID_NEIGHBORS 'jnone) (set! GDInstructionOperands.jcell_GRID_NEIGHBORS "__Minesweeper.Neighbors"))
  GDInstructionOperands.jcell_GRID_NEIGHBORS)
(define (GDInstructionOperands.jsetstatic_GRID_NEIGHBORS value) (set! GDInstructionOperands.jcell_GRID_NEIGHBORS value))

(define GDInstructionOperands.jcell_NO_FILTERS 'jnone)
(define (GDInstructionOperands.jstatic_NO_FILTERS)
  (when (eq? GDInstructionOperands.jcell_NO_FILTERS 'jnone) (set! GDInstructionOperands.jcell_NO_FILTERS (JR.newTypedArray #\I 0 0)))
  GDInstructionOperands.jcell_NO_FILTERS)
(define (GDInstructionOperands.jsetstatic_NO_FILTERS value) (set! GDInstructionOperands.jcell_NO_FILTERS value))

(define (GDInstructionOperands.jinit_2 this _scene _game)
    
    
    
    
    (set-field! f_util this (GDUtil.jm_getInstance_0))
    (set-field! f_arguments this (HashMap.jnew_0))
    (set-field! f_selection this (ArrayList.jnew_0))
    (set-field! f_other this (ArrayList.jnew_0))
    (set-field! f_context this (JR.newArray JR.null 0))
    
    (set-field! f_nearestNode this (JR.i32 (- 1)))
    (set-field! f_instanceFilters this (GDInstructionOperands.jstatic_NO_FILTERS))
    
    (set-field! f_pointerSelection this "")
    (set-field! f_countLayers this (ArrayList.jnew_0))
    (set-field! f_positionFilters this (ArrayList.jnew_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scene this _scene)
        (JR.set-field! f_game this _game)
        (JR.set-field! f_state this (JR.get-field f_instructions _scene))
        (JR.set-field! f_variables this (JR.get-field f_variables (JR.get-field f_state this))))))
(define (GDInstructionOperands.jnew_2 _scene _game)
  (define this (new GDInstructionOperands% [jclass "GDInstructionOperands"]))
  (GDInstructionOperands.jinit_2 this _scene _game)
  this)

(define (GDInstructionOperands.jm_cardColor_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (if (<= _id (JR.toDouble (JR.i32 (- (JR.i32 (* 2 (GDInstructionOperands.jstatic_RANKS_PER_SUIT))) 1)))) "Red" "Black")))))

(define (GDInstructionOperands.jm_cardNumber_2 _id _member)
    (let ()
      (let/ec jreturn
        (when (equal? "Value" _member)
            (begin
            (jreturn (JR.frem _id (JR.toDouble (GDInstructionOperands.jstatic_RANKS_PER_SUIT))))))
        (when (equal? "SuiteId" _member)
            (begin
            (jreturn (floor (JR.fdiv _id (JR.toDouble (GDInstructionOperands.jstatic_RANKS_PER_SUIT)))))))
        (when (equal? "Id" _member)
            (begin
            (jreturn _id)))
        (raise (JR.newException "IllegalArgumentException" (JR.concat "Unknown card property " _member))))))

(define (GDInstructionOperands.jm_unquote_1 _value)
    (let ([_literal JR.null][_text JR.null][_ch JR.null][_escaped JR.null][_i JR.null])
      (let/ec jreturn
        (when (and (and (>= (string-length _value) 2) (JR.startsWith _value "\"")) (JR.endsWith _value "\""))
            (begin
            (set! _literal (JR.substring _value 1 (JR.i32 (- (string-length _value) 1))))
            (when (< (JR.indexOf _literal 92) 0)
                (begin
                (jreturn _literal)))
            (set! _text (StringBuilder.jnew_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (string-length _literal))
                    (let/ec jcontinue
                (set! _ch (JR.charAt _literal _i))
                (if (and (= _ch 92) (< (JR.i32 (+ _i 1)) (string-length _literal)))
                    (begin
                    (set! _escaped (JR.charAt _literal (let ([jvalue (JR.i32 (+ _i 1))]) (set! _i jvalue) jvalue)))
                    (when (and (not (= _escaped 92)) (not (= _escaped (char->integer #\"))))
                        (begin
                        (send _text jm_append_1 (JR.charString 92))))
                    (send _text jm_append_1 (JR.charString _escaped)))
                    (begin
                    (send _text jm_append_1 (JR.charString _ch)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn (JR.send _text jm_toString_0))))
        (jreturn _value))))

(define (GDInstructionOperands.jm_compare_3 _left _op _right)
    (let ()
      (let/ec jreturn
        (let ([jswitch _op]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
            (void) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (= _left _right)) (jcase3))]
        [jcase3 (lambda () (void)
            (void) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (not (= _left _right))) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn (< _left _right)) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (<= _left _right)) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn (> _left _right)) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn (>= _left _right)) (jcase9))]
        [jcase9 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" (JR.concat "Comparison " _op))))]) (cond
        [(or (equal? jswitch "=")) (jcase1)]
        [(or (equal? jswitch "==")) (jcase2)]
        [(or (equal? jswitch "!=")) (jcase3)]
        [(or (equal? jswitch "<>")) (jcase4)]
        [(or (equal? jswitch "<")) (jcase5)]
        [(or (equal? jswitch "<=")) (jcase6)]
        [(or (equal? jswitch ">")) (jcase7)]
        [(or (equal? jswitch ">=")) (jcase8)] [else (jcase9)])))))))

(define (GDInstructionOperands.jm_halfExtent_2 _anyType _horizontal)
    (let ([_width JR.null][_height JR.null][_angle JR.null][_radians JR.null])
      (let/ec jreturn
        (set! _width (JR.toDouble (if _horizontal (JR.get-field f_width _anyType) (JR.get-field f_height _anyType))))
        (set! _height (JR.toDouble (if _horizontal (JR.get-field f_height _anyType) (JR.get-field f_width _anyType))))
        (set! _angle (remainder (JR.send _anyType jm_Angle_0) 180))
        (when (= _angle 0)
            (begin
            (jreturn (* _width 0.5))))
        (when (eq? (JR.i32 (abs _angle)) 90)
            (begin
            (jreturn (* _height 0.5))))
        (set! _radians (toRadians _angle))
        (jreturn (* (JR.i32 (+ (* (abs (cos _radians)) _width) (* (abs (sin _radians)) _height))) 0.5)))))

(define (GDInstructionOperands.jm_edgeCoordinate_2 _layer _side)
    (let ([_horizontal JR.null])
      (let/ec jreturn
        (set! _horizontal (or (equal? "BoundingBoxLeft" _side) (equal? "BoundingBoxRight" _side)))
        (jreturn (JR.i32 (- (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _layer) _side) (if _horizontal (JR.send _layer jm_spriteOriginX_0) (JR.send _layer jm_spriteOriginY_0))))))))

(define (GDInstructionOperands.jm_movingCenter_2 _layer _horizontal)
    (let ([_origin JR.null])
      (let/ec jreturn
        (set! _origin (if _horizontal (JR.send _layer jm_spriteOriginX_0) (JR.send _layer jm_spriteOriginY_0)))
        (when (= _origin 0)
            (begin
            (jreturn (GDInstructionOperands.jm_property_2 (JR.get-field f_gdObject _layer) (if _horizontal "BoundingBoxCenterX" "BoundingBoxCenterY")))))
        (jreturn (JR.i32 (- (if _horizontal (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_X_0) (* (JR.get-field f_width (JR.get-field f_gdObject _layer)) 0.5))) (JR.i32 (+ (JR.send (JR.get-field f_gdObject _layer) jm_Y_0) (* (JR.get-field f_height (JR.get-field f_gdObject _layer)) 0.5)))) _origin))))))

(define (GDInstructionOperands.jm_distanceToClosestEdge_2 _center _moving)
    (let ([_x JR.null][_y JR.null][_left JR.null][_right JR.null][_top JR.null][_bottom JR.null])
      (let/ec jreturn
        (set! _x (GDInstructionOperands.jm_movingCenter_2 _moving #t))
        (set! _y (GDInstructionOperands.jm_movingCenter_2 _moving #f))
        (set! _left (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxLeft"))
        (set! _right (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxRight"))
        (set! _top (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxTop"))
        (set! _bottom (GDInstructionOperands.jm_edgeCoordinate_2 _center "BoundingBoxBottom"))
        (when (and (and (and (>= _x _left) (<= _x _right)) (>= _y _top)) (<= _y _bottom))
            (begin
            (jreturn (min (min (- _x _left) (- _right _x)) (min (- _y _top) (- _bottom _y))))))
        (jreturn (hypot (- _x (max _left (min _right _x))) (- _y (max _top (min _bottom _y))))))))

(define (GDInstructionOperands.jm_property_2 _anyType _name)
    (let ()
      (let/ec jreturn
        (let ([jswitch _name]) (let/ec jbreak (letrec (
        [jcase1 (lambda () (void)
                (jreturn (JR.get-field f_opacity _anyType)) (jcase2))]
        [jcase2 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_time_0)) (jcase3))]
        [jcase3 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_duration_0)) (jcase4))]
        [jcase4 (lambda () (void)
                (jreturn (JR.send (JR.get-field f_video _anyType) jm_volume_0)) (jcase5))]
        [jcase5 (lambda () (void)
                (jreturn 1.0) (jcase6))]
        [jcase6 (lambda () (void)
                (jreturn (JR.toDouble (JR.get-field f_width _anyType))) (jcase7))]
        [jcase7 (lambda () (void)
                (jreturn (JR.toDouble (JR.get-field f_height _anyType))) (jcase8))]
        [jcase8 (lambda () (void)
                (jreturn (JR.toDouble (JR.send _anyType jm_X_0))) (jcase9))]
        [jcase9 (lambda () (void)
                (jreturn (JR.toDouble (JR.send _anyType jm_Y_0))) (jcase10))]
        [jcase10 (lambda () (void)
                (jreturn (- (+ (JR.toDouble (JR.send _anyType jm_X_0)) (* (JR.toDouble (JR.get-field f_width _anyType)) 0.5)) (GDInstructionOperands.jm_halfExtent_2 _anyType #t))) (jcase11))]
        [jcase11 (lambda () (void)
                (jreturn (- (+ (JR.toDouble (JR.send _anyType jm_Y_0)) (* (JR.toDouble (JR.get-field f_height _anyType)) 0.5)) (GDInstructionOperands.jm_halfExtent_2 _anyType #f))) (jcase12))]
        [jcase12 (lambda () (void)
            (void) (jcase13))]
        [jcase13 (lambda () (void)
                (jreturn (+ (JR.toDouble (JR.send _anyType jm_X_0)) (* (JR.toDouble (JR.get-field f_width _anyType)) (- 0.5 (JR.get-field f_maskAnchorX _anyType))))) (jcase14))]
        [jcase14 (lambda () (void)
            (void) (jcase15))]
        [jcase15 (lambda () (void)
                (jreturn (+ (JR.toDouble (JR.send _anyType jm_Y_0)) (* (JR.toDouble (JR.get-field f_height _anyType)) (- 0.5 (JR.get-field f_maskAnchorY _anyType))))) (jcase16))]
        [jcase16 (lambda () (void)
                (jreturn (+ (+ (JR.toDouble (JR.send _anyType jm_X_0)) (* (JR.toDouble (JR.get-field f_width _anyType)) 0.5)) (GDInstructionOperands.jm_halfExtent_2 _anyType #t))) (jcase17))]
        [jcase17 (lambda () (void)
                (jreturn (+ (+ (JR.toDouble (JR.send _anyType jm_Y_0)) (* (JR.toDouble (JR.get-field f_height _anyType)) 0.5)) (GDInstructionOperands.jm_halfExtent_2 _anyType #f))) (jcase18))]
        [jcase18 (lambda () (void)
                (jreturn (JR.toDouble (JR.get-field f_animation _anyType))) (jcase19))]
        [jcase19 (lambda () (void)
                (jreturn (JR.get-field f_timeScale _anyType)) (jcase20))]
        [jcase20 (lambda () (void)
            (void) (jcase21))]
        [jcase21 (lambda () (void)
                (jreturn (JR.get-field f_animationMixingDuration _anyType)) (jcase22))]
        [jcase22 (lambda () (void)
                (jreturn (JR.toDouble (JR.i32 (- (JR.get-field f_zOrder _anyType) (JR.get-field f_placementDepthBase _anyType))))) (jcase23))]
        [jcase23 (lambda () (void)
                (jreturn (JR.toDouble (JR.send _anyType jm_directionOrAngle_0))) (jcase24))]
        [jcase24 (lambda () (void)
                (jreturn (JR.get-field f_scaleX _anyType)) (jcase25))]
        [jcase25 (lambda () (void)
                (jreturn (JR.get-field f_scaleY _anyType)) (jcase26))]
        [jcase26 (lambda () (void)
                (jreturn (JR.toDouble (JR.send _anyType jm_Angle_0))) (jcase27))]
        [jcase27 (lambda () (void)
                (raise (JR.newException "IllegalArgumentException" (JR.concat "Object property " _name))))]) (cond
        [(or (equal? jswitch "Opacity")) (jcase1)]
        [(or (equal? jswitch "CurrentTime")) (jcase2)]
        [(or (equal? jswitch "Duration")) (jcase3)]
        [(or (equal? jswitch "Volume")) (jcase4)]
        [(or (equal? jswitch "PlaybackSpeed")) (jcase5)]
        [(or (equal? jswitch "Width")) (jcase6)]
        [(or (equal? jswitch "Height")) (jcase7)]
        [(or (equal? jswitch "X")) (jcase8)]
        [(or (equal? jswitch "Y")) (jcase9)]
        [(or (equal? jswitch "BoundingBoxLeft")) (jcase10)]
        [(or (equal? jswitch "BoundingBoxTop")) (jcase11)]
        [(or (equal? jswitch "CenterX")) (jcase12)]
        [(or (equal? jswitch "BoundingBoxCenterX")) (jcase13)]
        [(or (equal? jswitch "CenterY")) (jcase14)]
        [(or (equal? jswitch "BoundingBoxCenterY")) (jcase15)]
        [(or (equal? jswitch "BoundingBoxRight")) (jcase16)]
        [(or (equal? jswitch "BoundingBoxBottom")) (jcase17)]
        [(or (equal? jswitch "Animation")) (jcase18)]
        [(or (equal? jswitch "AnimationSpeedScale")) (jcase19)]
        [(or (equal? jswitch "SpineObject::Animation")) (jcase20)]
        [(or (equal? jswitch "SpineObject::SpineObject::Animation")) (jcase21)]
        [(or (equal? jswitch "ZOrder")) (jcase22)]
        [(or (equal? jswitch "Direction")) (jcase23)]
        [(or (equal? jswitch "ScaleX")) (jcase24)]
        [(or (equal? jswitch "ScaleY")) (jcase25)]
        [(or (equal? jswitch "Angle")) (jcase26)] [else (jcase27)])))))))

(define (GDInstructionOperands.jm_operator_2 _expression _operators)
    (let ([_depth JR.null][_last JR.null][_quoted JR.null][_ch JR.null][_previous JR.null][_i JR.null])
      (let/ec jreturn
        (set! _depth 0)
        (set! _last (JR.i32 (- 1)))
        (set! _quoted #f)
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (string-length _expression))
                (let/ec jcontinue
            (set! _ch (JR.charAt _expression _i))
            (when (and _quoted (= _ch 92))
                (begin
                (set! _i (JR.i32 (+ _i 1)))
                (jcontinue (void))))
            (when (= _ch (char->integer #\"))
                (begin
                (set! _quoted (not _quoted))))
            (when _quoted
                (begin
                (jcontinue (void))))
            (when (or (= _ch (char->integer #\()) (= _ch (char->integer #\[)))
                (begin
                (set! _depth (JR.i32 (+ _depth 1)))))
            (when (or (= _ch (char->integer #\))) (= _ch (char->integer #\])))
                (begin
                (set! _depth (JR.i32 (- _depth 1)))))
            (when (< _depth 0)
                (begin
                (raise (JR.newException "IllegalArgumentException" (JR.concat "Unbalanced expression " _expression)))))
            (when (and (= _depth 0) (>= (JR.indexOf _operators _ch) 0))
                (begin
                (set! _previous (JR.i32 (- _i 1)))
                (let/ec jbreak (let jloop () (when (and (>= _previous 0) (Character.jm_isWhitespace_1 (JR.charAt _expression _previous)))
                        (let/ec jcontinue
                    (set! _previous (JR.i32 (- _previous 1)))) (jloop))))
                (when (or (< _previous 0) (>= (JR.indexOf "+-*/(" (JR.charAt _expression _previous)) 0))
                    (begin
                    (jcontinue (void))))
                (when (and (and (and (> _previous 0) (>= (JR.indexOf "eE" (JR.charAt _expression _previous)) 0)) (Character.jm_isDigit_1 (JR.charAt _expression (JR.i32 (- _previous 1))))) (or (= _ch (char->integer #\+)) (= _ch (char->integer #\-))))
                    (begin
                    (jcontinue (void))))
                (set! _last _i))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (when (or (not (= _depth 0)) _quoted)
            (begin
            (raise (JR.newException "IllegalArgumentException" (JR.concat "Unbalanced expression " _expression)))))
        (jreturn _last))))

(define (GDInstructionOperands.jm_term_1 _value)
    (let ([_term JR.null])
      (let/ec jreturn
        (set! _term (JR.trim _value))
        (when (JR.startsWith _term "this.gdUtil.")
            (begin
            (jreturn (JR.substring _term (string-length "this.gdUtil.")))))
        (when (JR.startsWith _term "gdUtil.")
            (begin
            (jreturn (JR.substring _term (string-length "gdUtil.")))))
        (jreturn _term))))

(define (GDInstructionOperands.jm_path_1 _value)
    (let ([_name JR.null])
      (let/ec jreturn
        (set! _name (JR.trim _value))
        (when (JR.startsWith _name "this.globals.")
            (begin
            (jreturn (JR.substring _name (string-length "this.globals.")))))
        (when (JR.startsWith _name "this.gameGlobals.")
            (begin
            (jreturn (JR.substring _name (string-length "this.gameGlobals.")))))
        (when (JR.startsWith _name "globals.")
            (begin
            (jreturn (JR.substring _name (string-length "globals.")))))
        (when (JR.startsWith _name "gameGlobals.")
            (begin
            (jreturn (JR.substring _name (string-length "gameGlobals.")))))
        (when (JR.startsWith _name "this.")
            (begin
            (jreturn (JR.substring _name (string-length "this.")))))
        (jreturn _name))))

(define (GDInstructionOperands.jm_stringValue_1 _value)
    (let ([_number JR.null])
      (let/ec jreturn
        (when (real? _value)
            (begin
            (set! _number _value)
            (when (eq? (JR.toDouble _number) (JR.i64 (JR.toIntegral _number)))
                (begin
                (jreturn (JR.str (JR.i64 (JR.toIntegral _number))))))))
        (jreturn (JR.str _value)))))

(define (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness _offset)
    (let ([_k JR.null][_amplitude JR.null][_factor JR.null])
      (let/ec jreturn
        (set! _k (JR.frem (+ (JR.toDouble _offset) (/ _hue 30.0)) 12.0))
        (set! _amplitude (* _saturation (min _lightness (- 1.0 _lightness))))
        (set! _factor (max (JR.i32 (- 1)) (min 1 (min (- _k 3.0) (- 9.0 _k)))))
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2l (* 255.0 (- _lightness (* _amplitude _factor)))))))))

(define (GDInstructionOperands.jm_parseChoice_1 _raw)
    (let ([_value JR.null][_index JR.null][_start JR.null][_digits JR.null][_exp JR.null][_after JR.null])
      (let/ec jreturn
        (set! _value (JR.trim _raw))
        (set! _index (if (or (JR.startsWith _value "+") (JR.startsWith _value "-")) 1 0))
        (set! _start _index)
        (let/ec jbreak (let jloop () (when (and (and (< _index (string-length _value)) (>= (JR.charAt _value _index) (char->integer #\0))) (<= (JR.charAt _value _index) (char->integer #\9)))
                (let/ec jcontinue
            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
        (set! _digits (JR.i32 (- _index _start)))
        (when (and (< _index (string-length _value)) (eq? (JR.charAt _value _index) (char->integer #\.)))
            (begin
            (set! _index (JR.i32 (+ _index 1)))
            (let/ec jbreak (let jloop () (when (and (and (< _index (string-length _value)) (>= (JR.charAt _value _index) (char->integer #\0))) (<= (JR.charAt _value _index) (char->integer #\9)))
                    (let/ec jcontinue
                (set! _index (JR.i32 (+ _index 1)))
                (set! _digits (JR.i32 (+ _digits 1)))) (jloop))))))
        (when (= _digits 0)
            (begin
            (jreturn (Double.jstatic_NaN))))
        (when (and (< _index (string-length _value)) (or (eq? (JR.charAt _value _index) (char->integer #\E)) (eq? (JR.charAt _value _index) (char->integer #\e))))
            (begin
            (set! _exp (let ([jvalue _index]) (set! _index (JR.i32 (+ _index 1))) jvalue))
            (when (and (< _index (string-length _value)) (or (eq? (JR.charAt _value _index) (char->integer #\-)) (eq? (JR.charAt _value _index) (char->integer #\+))))
                (begin
                (set! _index (JR.i32 (+ _index 1)))))
            (set! _after _index)
            (let/ec jbreak (let jloop () (when (and (and (< _index (string-length _value)) (>= (JR.charAt _value _index) (char->integer #\0))) (<= (JR.charAt _value _index) (char->integer #\9)))
                    (let/ec jcontinue
                (set! _index (JR.i32 (+ _index 1)))) (jloop))))
            (when (= _index _after)
                (begin
                (set! _index _exp)))))
        (jreturn (Double.jm_parseDouble_1 (JR.substring _value 0 _index))))))

(define GDInstructionOperands_PositionFilter%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDInstructionOperands_PositionFilter")
    (field [f_target JR.null])
    (field [f_horizontal #f])
    (field [f_op JR.null])
    (field [f_threshold JR.null])
    (field [f_inverted #f])))
(define (GDInstructionOperands_PositionFilter.jclassValue) GDInstructionOperands_PositionFilter%)
(JR.registerType "GDInstructionOperands_PositionFilter" GDInstructionOperands_PositionFilter%)

(define (GDInstructionOperands_PositionFilter.jinit_5 this _target _horizontal _op _threshold _inverted)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_target this _target)
            (JR.set-field! f_horizontal this _horizontal)
            (JR.set-field! f_op this _op)
            (JR.set-field! f_threshold this _threshold)
            (JR.set-field! f_inverted this _inverted))))
(define (GDInstructionOperands_PositionFilter.jnew_5 _target _horizontal _op _threshold _inverted)
  (define this (new GDInstructionOperands_PositionFilter% [jclass "GDInstructionOperands_PositionFilter"]))
  (GDInstructionOperands_PositionFilter.jinit_5 this _target _horizontal _op _threshold _inverted)
  this)




