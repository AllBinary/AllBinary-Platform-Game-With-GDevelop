# Generated Code Do Not Modify
# package org.allbinary.game.canvas

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/util/ArrayList :as ArrayList)
(defn- Font/jm_getFont [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jm_getFont" args))
(defn- Font/jstatic_STYLE_PLAIN [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_PLAIN" args))
(defn- Font/jstatic_FACE_SYSTEM [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_FACE_SYSTEM" args))
(defn- Font/jstatic_STYLE_BOLD [& args] (JR/call jfile "../../../../javax/microedition/lcdui/Font" "jstatic_STYLE_BOLD" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Math :as Math)
(defn- GDSettingsDialog/jm_text [& args] (JR/call jfile "./GDSettingsDialog" "jm_text" args))
(defn- GDSettingsDialog/jm_box [& args] (JR/call jfile "./GDSettingsDialog" "jm_box" args))
(defn- GDSettingsDialog/jm_center [& args] (JR/call jfile "./GDSettingsDialog" "jm_center" args))

# Local queued dialogue and choices. The event sheet owns the results of each choice. 
# Java class GDDialogueBox
(var jproto nil)
(var jcell_EMPTY :jnone)
(var jstatic_EMPTY nil)
(var jsetstatic_EMPTY nil)
(var jcell_WIDTH :jnone)
(var jstatic_WIDTH nil)
(var jsetstatic_WIDTH nil)
(var jcell_HEIGHT :jnone)
(var jstatic_HEIGHT nil)
(var jsetstatic_HEIGHT nil)
(var jcell_BODY_LEFT :jnone)
(var jstatic_BODY_LEFT nil)
(var jsetstatic_BODY_LEFT nil)
(var jcell_BODY_TOP :jnone)
(var jstatic_BODY_TOP nil)
(var jsetstatic_BODY_TOP nil)
(var jcell_BODY_WIDTH :jnone)
(var jstatic_BODY_WIDTH nil)
(var jsetstatic_BODY_WIDTH nil)
(var jcell_FULL_LEFT :jnone)
(var jstatic_FULL_LEFT nil)
(var jsetstatic_FULL_LEFT nil)
(var jcell_BUTTON_WIDTH :jnone)
(var jstatic_BUTTON_WIDTH nil)
(var jsetstatic_BUTTON_WIDTH nil)
(var jcell_BUTTON_HEIGHT :jnone)
(var jstatic_BUTTON_HEIGHT nil)
(var jsetstatic_BUTTON_HEIGHT nil)
(var jcell_SIDE_MARGIN :jnone)
(var jstatic_SIDE_MARGIN nil)
(var jsetstatic_SIDE_MARGIN nil)
(var jcell_MINIMUM_WIDTH :jnone)
(var jstatic_MINIMUM_WIDTH nil)
(var jsetstatic_MINIMUM_WIDTH nil)
(var jcell_GAP :jnone)
(var jstatic_GAP nil)
(var jsetstatic_GAP nil)
(var jnew_11 nil)
(var jm_reset nil)
(var jm_clear nil)
(var jm_setPause nil)
(var jm_setPortrait nil)
(var jm_setSpeed nil)
(var jm_open nil)
(var jm_close nil)
(var jm_addLine nil)
(var jm_addChoice nil)
(var jm_loadLine nil)
(var jm_skip nil)
(var jm_typing nil)
(var jm_waiting nil)
(var jm_isOpen nil)
(var jm_finished nil)
(var jm_advanced nil)
(var jm_typed nil)
(var jm_chose nil)
(var jm_picked nil)
(var jm_focusedChoice nil)
(var jm_speaker nil)
(var jm_portrait nil)
(var jm_lineIndex nil)
(var jm_lineCount nil)
(var jm_advance nil)
(var jm_input nil)
(var jm_choiceBounds nil)
(var jm_layoutBodyText nil)
(var jm_paint nil)
(JR/aliasClass (curenv) "GDDialogueBox/")
(var Line/jproto nil)
(var Line/jnew_3 nil)

# Java member class Line
(def- jenv_Line (make-env (curenv)))
(each jform '[
# Java class Line
(var jproto nil)
(var jnew_3 nil)

        
(set jnew_3 (fn jnew_3 [_speaker _body _portrait]
    (var this (JR/constructorTable @{:jclass "Line" :jname "org.allbinary.game.canvas.Line" :f_speaker nil :f_body nil :f_portrait nil} jproto))
        
        
        
            (set (this :f_speaker) _speaker)
            (set (this :f_body) _body)
            (set (this :f_portrait) _portrait)
    this))

(set jproto @{:java-type "Line" :java-interfaces [] })

] (eval jform jenv_Line))
(JR/mergeClass (curenv) jenv_Line "Line/")

(set jstatic_EMPTY (fn jstatic_EMPTY []
  (when (= jcell_EMPTY :jnone) (set jcell_EMPTY (jnew_11 0 false false false false false false false "" 0 (JR/tagArray "I" (array/new-filled 0 0)))))
  jcell_EMPTY))
(set jsetstatic_EMPTY (fn jsetstatic_EMPTY [value] (set jcell_EMPTY value)))

(set jstatic_WIDTH (fn jstatic_WIDTH []
  (when (= jcell_WIDTH :jnone) (set jcell_WIDTH 0))
  jcell_WIDTH))
(set jsetstatic_WIDTH (fn jsetstatic_WIDTH [value] (set jcell_WIDTH value)))

(set jstatic_HEIGHT (fn jstatic_HEIGHT []
  (when (= jcell_HEIGHT :jnone) (set jcell_HEIGHT 1))
  jcell_HEIGHT))
(set jsetstatic_HEIGHT (fn jsetstatic_HEIGHT [value] (set jcell_HEIGHT value)))

(set jstatic_BODY_LEFT (fn jstatic_BODY_LEFT []
  (when (= jcell_BODY_LEFT :jnone) (set jcell_BODY_LEFT 2))
  jcell_BODY_LEFT))
(set jsetstatic_BODY_LEFT (fn jsetstatic_BODY_LEFT [value] (set jcell_BODY_LEFT value)))

(set jstatic_BODY_TOP (fn jstatic_BODY_TOP []
  (when (= jcell_BODY_TOP :jnone) (set jcell_BODY_TOP 3))
  jcell_BODY_TOP))
(set jsetstatic_BODY_TOP (fn jsetstatic_BODY_TOP [value] (set jcell_BODY_TOP value)))

(set jstatic_BODY_WIDTH (fn jstatic_BODY_WIDTH []
  (when (= jcell_BODY_WIDTH :jnone) (set jcell_BODY_WIDTH 4))
  jcell_BODY_WIDTH))
(set jsetstatic_BODY_WIDTH (fn jsetstatic_BODY_WIDTH [value] (set jcell_BODY_WIDTH value)))

(set jstatic_FULL_LEFT (fn jstatic_FULL_LEFT []
  (when (= jcell_FULL_LEFT :jnone) (set jcell_FULL_LEFT 5))
  jcell_FULL_LEFT))
(set jsetstatic_FULL_LEFT (fn jsetstatic_FULL_LEFT [value] (set jcell_FULL_LEFT value)))

(set jstatic_BUTTON_WIDTH (fn jstatic_BUTTON_WIDTH []
  (when (= jcell_BUTTON_WIDTH :jnone) (set jcell_BUTTON_WIDTH 6))
  jcell_BUTTON_WIDTH))
(set jsetstatic_BUTTON_WIDTH (fn jsetstatic_BUTTON_WIDTH [value] (set jcell_BUTTON_WIDTH value)))

(set jstatic_BUTTON_HEIGHT (fn jstatic_BUTTON_HEIGHT []
  (when (= jcell_BUTTON_HEIGHT :jnone) (set jcell_BUTTON_HEIGHT 7))
  jcell_BUTTON_HEIGHT))
(set jsetstatic_BUTTON_HEIGHT (fn jsetstatic_BUTTON_HEIGHT [value] (set jcell_BUTTON_HEIGHT value)))

(set jstatic_SIDE_MARGIN (fn jstatic_SIDE_MARGIN []
  (when (= jcell_SIDE_MARGIN :jnone) (set jcell_SIDE_MARGIN 8))
  jcell_SIDE_MARGIN))
(set jsetstatic_SIDE_MARGIN (fn jsetstatic_SIDE_MARGIN [value] (set jcell_SIDE_MARGIN value)))

(set jstatic_MINIMUM_WIDTH (fn jstatic_MINIMUM_WIDTH []
  (when (= jcell_MINIMUM_WIDTH :jnone) (set jcell_MINIMUM_WIDTH 9))
  jcell_MINIMUM_WIDTH))
(set jsetstatic_MINIMUM_WIDTH (fn jsetstatic_MINIMUM_WIDTH [value] (set jcell_MINIMUM_WIDTH value)))

(set jstatic_GAP (fn jstatic_GAP []
  (when (= jcell_GAP :jnone) (set jcell_GAP 10))
  jcell_GAP))
(set jsetstatic_GAP (fn jsetstatic_GAP [value] (set jcell_GAP value)))

    
(set jnew_11 (fn jnew_11 [_speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style]
    (var this (JR/constructorTable @{:jclass "GDDialogueBox" :jname "org.allbinary.game.canvas.GDDialogueBox" :f_lines nil :f_ids nil :f_labels nil :f_starts nil :f_ends nil :f_initialSpeed 0.0 :f_openOnAdd false :f_anywhere false :f_initialPause false :f_escape false :f_initialPortrait false :f_closeAtEnd false :f_controls false :f_widthMode nil :f_spacing 0 :f_style nil :f_bounds nil :f_current 0 :f_focused 0 :f_speed 0.0 :f_revealed 0.0 :f_priorScale 0.0 :f_open false :f_pause false :f_portrait false :f_pendingClose false :f_layoutDirty false :f_picked nil :f_inputFrame 0 :f_openedFrame 0 :f_pickedFrame 0 :f_advancedFrame 0 :f_typedFrame 0 :f_finishedFrame 0} jproto))
    (put this :f_lines (ArrayList/jnew_0))
    (put this :f_ids (ArrayList/jnew_0))
    (put this :f_labels (ArrayList/jnew_0))
    (put this :f_starts (ArrayList/jnew_0))
    (put this :f_ends (ArrayList/jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_bounds (JR/tagArray "I" (array/new-filled 0 0)))
    
    
    
    
    (put this :f_priorScale 1)
    
    
    
    
    
    (put this :f_picked "")
    (put this :f_inputFrame (JR/i32 (- 1)))
    (put this :f_openedFrame (JR/i32 (- 1)))
    (put this :f_pickedFrame (JR/i32 (- 1)))
    (put this :f_advancedFrame (JR/i32 (- 1)))
    (put this :f_typedFrame (JR/i32 (- 1)))
    (put this :f_finishedFrame (JR/i32 (- 1)))
        (set (this :f_initialSpeed) _speed)
        (set (this :f_openOnAdd) _openOnAdd)
        (set (this :f_anywhere) _anywhere)
        (set (this :f_initialPause) _pause)
        (set (this :f_escape) _escape)
        (set (this :f_initialPortrait) _portrait)
        (set (this :f_closeAtEnd) _closeAtEnd)
        (set (this :f_controls) _controls)
        (set (this :f_widthMode) _widthMode)
        (set (this :f_spacing) _spacing)
        (set (this :f_style) _style)
        (JR/invoke this :jm_reset)
    this))
    
(set jm_reset (fn jm_reset [this]
        (JR/invoke this :jm_clear)
        (set (this :f_open) false)
        (set (this :f_pause) (this :f_initialPause))
        (set (this :f_portrait) (this :f_initialPortrait))
        (set (this :f_speed) (this :f_initialSpeed))
        (set (this :f_inputFrame) (JR/i32 (- 1)))
        (set (this :f_openedFrame) (JR/i32 (- 1)))
        (set (this :f_pickedFrame) (JR/i32 (- 1)))
        (set (this :f_finishedFrame) (JR/i32 (- 1)))
        (set (this :f_advancedFrame) (JR/i32 (- 1)))
        (set (this :f_typedFrame) (JR/i32 (- 1)))
        (set (this :f_picked) "")))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_lines) :jm_clear)
        (JR/invoke (this :f_ids) :jm_clear)
        (JR/invoke (this :f_labels) :jm_clear)
        (set (this :f_current) 0)
        (set (this :f_focused) 0)
        (set (this :f_revealed) 0)
        (set (this :f_layoutDirty) true)
        (set (this :f_bounds) (JR/tagArray "I" (array/new-filled 0 0)))))
    
(set jm_setPause (fn jm_setPause [this _state _pause]
        (if (and (this :f_open) (not= (this :f_pause) _pause))
            (do
            (if _pause
                (do
                (set (this :f_priorScale) (_state :f_timeScale))
                (set (_state :f_timeScale) 0))
                (do
                (set (_state :f_timeScale) (this :f_priorScale))))))
        (set (this :f_pause) _pause)))
    
(set jm_setPortrait (fn jm_setPortrait [this _portrait]
        (set (this :f_portrait) _portrait)
        (set (this :f_layoutDirty) true)))
    
(set jm_setSpeed (fn jm_setSpeed [this _speed]
        (set (this :f_speed) _speed)
        (if (<= _speed 0)
            (do
            (JR/invoke this :jm_skip)))))
    
(set jm_open (fn jm_open [this _state]
        (if (and (not (this :f_open)) (this :f_pause))
            (do
            (set (this :f_priorScale) (_state :f_timeScale))
            (set (_state :f_timeScale) 0)))
        (set (this :f_open) true)
        (set (this :f_openedFrame) (JR/invoke _state :jm_frameIndex))
        (set (this :f_inputFrame) (this :f_openedFrame))
        (set (this :f_pendingClose) false)
        (set (this :f_current) 0)
        (JR/invoke this :jm_loadLine)))
    
(set jm_close (fn jm_close [this _state]
        (if (and (this :f_open) (this :f_pause))
            (do
            (set (_state :f_timeScale) (this :f_priorScale))))
        (set (this :f_open) false)
        (set (this :f_pendingClose) false)))
    
(set jm_addLine (fn jm_addLine [this _state _speaker _body _portrait _replace]
        (if _replace
            (do
            (JR/invoke this :jm_clear)))
        (JR/invoke (this :f_lines) :jm_add (Line/jnew_3 _speaker _body _portrait))
        (set (this :f_pendingClose) false)
        (if (and (not (this :f_open)) (or (this :f_openOnAdd) _replace))
            (do
            (JR/invoke this :jm_open _state))
            (if (= (JR/invoke (this :f_lines) :jm_size) 1)
            (do
            (JR/invoke this :jm_loadLine))))))
    
(set jm_addChoice (fn jm_addChoice [this _id _label]
        (JR/invoke (this :f_ids) :jm_add _id)
        (JR/invoke (this :f_labels) :jm_add _label)
        (set (this :f_layoutDirty) true)))
    
(set jm_loadLine (fn jm_loadLine [this]
        (set (this :f_focused) 0)
        (set (this :f_revealed) 0)
        (set (this :f_layoutDirty) true)
        (if (<= (this :f_speed) 0)
            (do
            (JR/invoke this :jm_skip)))))
    
(set jm_skip (fn jm_skip [this]
        (if (< (this :f_current) (JR/invoke (this :f_lines) :jm_size))
            (do
            (set (this :f_revealed) (JR/invoke ((JR/invoke (this :f_lines) :jm_get (this :f_current)) :f_body) :jm_length))))))
    
(set jm_typing (fn jm_typing [this]
        (and (and (this :f_open) (< (this :f_current) (JR/invoke (this :f_lines) :jm_size))) (< (this :f_revealed) (JR/invoke ((JR/invoke (this :f_lines) :jm_get (this :f_current)) :f_body) :jm_length)))))
    
(set jm_waiting (fn jm_waiting [this]
        (and (and (and (this :f_open) (not (JR/invoke this :jm_typing))) (= (JR/i32 (+ (this :f_current) 1)) (JR/invoke (this :f_lines) :jm_size))) (not (JR/invoke (this :f_ids) :jm_isEmpty)))))
    
(set jm_isOpen (fn jm_isOpen [this]
        (this :f_open)))
    
(set jm_finished (fn jm_finished [this _frame]
        (= (this :f_finishedFrame) _frame)))
    
(set jm_advanced (fn jm_advanced [this _frame]
        (= (this :f_advancedFrame) _frame)))
    
(set jm_typed (fn jm_typed [this _frame]
        (= (this :f_typedFrame) _frame)))
    
(set jm_chose (fn jm_chose [this _frame]
        (= (this :f_pickedFrame) _frame)))
    
(set jm_picked (fn jm_picked [this _frame]
        (if (JR/invoke this :jm_chose _frame) (this :f_picked) "")))
    
(set jm_focusedChoice (fn jm_focusedChoice [this]
        (if (JR/invoke this :jm_waiting) (JR/invoke (this :f_ids) :jm_get (this :f_focused)) "")))
    
(set jm_speaker (fn jm_speaker [this]
        (if (JR/invoke (this :f_lines) :jm_isEmpty) "" ((JR/invoke (this :f_lines) :jm_get (this :f_current)) :f_speaker))))
    
(set jm_portrait (fn jm_portrait [this]
        (if (JR/invoke (this :f_lines) :jm_isEmpty) "" ((JR/invoke (this :f_lines) :jm_get (this :f_current)) :f_portrait))))
    
(set jm_lineIndex (fn jm_lineIndex [this]
        (this :f_current)))
    
(set jm_lineCount (fn jm_lineCount [this]
        (JR/invoke (this :f_lines) :jm_size)))
    
(set jm_advance (fn jm_advance [this _state]
        (if (or (not (this :f_open)) (JR/invoke (this :f_lines) :jm_isEmpty))
            (do
            (break)))
        (if (JR/invoke this :jm_typing)
            (do
            (JR/invoke this :jm_skip))
            (if (JR/invoke this :jm_waiting)
            (do
            (set (this :f_picked) (JR/invoke (this :f_ids) :jm_get (this :f_focused)))
            (set (this :f_pickedFrame) (JR/invoke _state :jm_frameIndex))
            (JR/invoke this :jm_clear)
            (set (this :f_pendingClose) (this :f_closeAtEnd)))
            (if (< (JR/i32 (+ (this :f_current) 1)) (JR/invoke (this :f_lines) :jm_size))
            (do
            (set (this :f_current) (JR/i32 (+ (this :f_current) 1)))
            (set (this :f_advancedFrame) (JR/invoke _state :jm_frameIndex))
            (JR/invoke this :jm_loadLine))
            (do
            (set (this :f_finishedFrame) (JR/invoke _state :jm_frameIndex))
            (JR/invoke this :jm_clear)
            (if (this :f_closeAtEnd)
                (do
                (JR/invoke this :jm_close _state)))))))))
    
(set jm_input (fn jm_input [this _state _layer]
        (var _frame (JR/invoke _state :jm_frameIndex))
        (if (or (not (this :f_open)) (= (this :f_inputFrame) _frame))
            (do
            (break)))
        (set (this :f_inputFrame) _frame)
        (if (this :f_pendingClose)
            (do
            (JR/invoke this :jm_close _state)
            (break)))
        (if (JR/invoke this :jm_typing)
            (do
            (var _before (JR/d2i (this :f_revealed)))
            (set (this :f_revealed) (min (JR/invoke ((JR/invoke (this :f_lines) :jm_get (this :f_current)) :f_body) :jm_length) (+ (this :f_revealed) (* (this :f_speed) (_state :f_dialogueDelta)))))
            (if (> (JR/d2i (this :f_revealed)) _before)
                (do
                (set (this :f_typedFrame) _frame)))))
        (if (or (or (or (not (this :f_controls)) (not (JR/invoke _layer :jm_isVisible))) (not (JR/invoke _state :jm_layerVisible ((_layer :f_gdObject) :f_gdLayerName)))) (JR/llt (JR/lsub _frame (this :f_openedFrame)) 2))
            (do
            (break)))
        (if (and (this :f_escape) (JR/invoke _state :jm_justPressed "Escape"))
            (do
            (JR/invoke this :jm_close _state)
            (break)))
        (if (JR/invoke this :jm_waiting)
            (do
            (if (not= (length (this :f_bounds)) (JR/i32 (+ 2 (JR/i32 (* 4 (JR/invoke (this :f_ids) :jm_size))))))
                (do
                (JR/invoke this :jm_choiceBounds (JR/invoke _layer :jm_getYP) (JR/tagArray "I" (array/new-filled 0 0)))))
            (var _hit (JR/invoke _state :jm_titleHit _layer (this :f_bounds)))
            (if (>= _hit 0)
                (do
                (set (this :f_focused) _hit)
                (JR/invoke this :jm_advance _state)
                (break)))
            (if (or (JR/invoke _state :jm_justPressed "Up") (JR/invoke _state :jm_justPressed "w"))
                (do
                (set (this :f_focused) (JR/irem (JR/i32 (- (JR/i32 (+ (this :f_focused) (JR/invoke (this :f_ids) :jm_size))) 1)) (JR/invoke (this :f_ids) :jm_size))))
                (if (or (JR/invoke _state :jm_justPressed "Down") (JR/invoke _state :jm_justPressed "s"))
                (do
                (set (this :f_focused) (JR/irem (JR/i32 (+ (this :f_focused) 1)) (JR/invoke (this :f_ids) :jm_size)))))))
            (if (if (this :f_anywhere) (JR/invoke _state :jm_hasDialogueClick) (JR/invoke _state :jm_clicked _layer))
            (do
            (JR/invoke this :jm_advance _state)
            (break))))
        (if (or (JR/invoke _state :jm_justPressed "Space") (JR/invoke _state :jm_justPressed "Return"))
            (do
            (JR/invoke this :jm_advance _state)))))
    
(set jm_choiceBounds (fn jm_choiceBounds [this _originY _measured]
        (var _width ((this :f_style) (jstatic_WIDTH)))
        (var _height ((this :f_style) (jstatic_HEIGHT)))
        (var _margin ((this :f_style) (jstatic_SIDE_MARGIN)))
        (var _h ((this :f_style) (jstatic_BUTTON_HEIGHT)))
        (var _stack (JR/i32 (- (JR/imul (JR/invoke (this :f_ids) :jm_size) (JR/i32 (+ _h (this :f_spacing)))) (this :f_spacing))))
        (var _gap ((this :f_style) (jstatic_GAP)))
        (var _top (if (>= _originY (JR/i32 (+ (JR/i32 (+ _stack _gap)) 8))) (JR/i32 (- (JR/i32 (- _stack)) _gap)) (JR/i32 (+ _height _gap))))
        (var _shape (JR/tagArray "I" (array/new-filled (JR/i32 (+ 2 (JR/i32 (* 4 (JR/invoke (this :f_ids) :jm_size))))) 0)))
        (set (_shape 0) _width)
        (set (_shape 1) _height)
        (var _widest 0)
        (do (def jeach (JR/iterableValues _measured)) (var jindex 0)
            (while (< jindex (length jeach)) (var _label (jeach jindex)) (++ jindex)
                (do
            (set _widest (max _widest _label)))))
        (do
            (var _i 0)
            (while (< (let [jv _i] jv) (JR/invoke (this :f_ids) :jm_size))
                (do
            (var _w ((this :f_style) (jstatic_BUTTON_WIDTH)))
            (if (and (< _i (length _measured)) (JR/startsWith (this :f_widthMode) "Fit to"))
                (do
                (var _text (if (= (this :f_widthMode) "Fit to each label") (_measured _i) _widest))
                (set _w (min (JR/i32 (- _width (JR/i32 (* 2 _margin)))) (max ((this :f_style) (jstatic_MINIMUM_WIDTH)) (JR/i32 (+ _text _h)))))))
            (var _start (JR/i32 (+ 2 (JR/i32 (* _i 4)))))
            (set (_shape _start) (JR/i32 (- (JR/i32 (- _width _margin)) _w)))
            (set (_shape (JR/i32 (+ _start 1))) (JR/i32 (+ _top (JR/imul _i (JR/i32 (+ _h (this :f_spacing)))))))
            (set (_shape (JR/i32 (+ _start 2))) _w)
            (set (_shape (JR/i32 (+ _start 3))) _h))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set (this :f_bounds) _shape)))
    
(set jm_layoutBodyText (fn jm_layoutBodyText [this _text _font _width]
        (JR/invoke (this :f_starts) :jm_clear)
        (JR/invoke (this :f_ends) :jm_clear)
        (var _first 0)
        (do
            (while (< _first (length _text))
                (do
            (var _end _first)
            (var _space (JR/i32 (- 1)))
            (do
                (var jbreak false)
                (while (and (not jbreak) (and (< _end (length _text)) (not= (get _text _end) (get "\n" 0))))
                    (while true
                (if (and (> _end _first) (> (JR/invoke _font :jm_stringWidth (JR/substring _text _first (JR/i32 (+ _end 1)))) _width))
                    (do
                    (do (set jbreak true) (break))))
                (if (= (get _text _end) (get " " 0))
                    (do
                    (set _space _end)))
                (set _end (JR/i32 (+ _end 1))) (break))))
            (if (and (and (< _end (length _text)) (not= (get _text _end) (get "\n" 0))) (> _space _first))
                (do
                (set _end _space)))
            (JR/invoke (this :f_starts) :jm_add _first)
            (JR/invoke (this :f_ends) :jm_add _end)
            (set _first _end)
            (do
                (while (and (< _first (length _text)) (= (get _text _first) (get " " 0)))
                    (do
                (set _first (JR/i32 (+ _first 1))))))
            (if (and (< _first (length _text)) (= (get _text _first) (get "\n" 0)))
                (do
                (set _first (JR/i32 (+ _first 1))))))))))
    
(set jm_paint (fn jm_paint [this _graphics _x _y _width _height]
    (label jreturn
        (if (or (or (or (not (this :f_open)) (JR/invoke (this :f_lines) :jm_isEmpty)) (<= _width 0)) (<= _height 0))
            (do
            (return jreturn)))
        (var _line (JR/invoke (this :f_lines) :jm_get (this :f_current)))
        (var _previous (JR/invoke _graphics :jm_getFont))
        (var _color (JR/invoke _graphics :jm_getColor))
        (var _sx (/ _width ((this :f_style) (jstatic_WIDTH))))
        (var _sy (/ _height ((this :f_style) (jstatic_HEIGHT))))
        (var _hasPortrait (and (and (this :f_portrait) (not (JR/invoke (_line :f_portrait) :jm_isEmpty))) (< ((this :f_style) (jstatic_FULL_LEFT)) ((this :f_style) (jstatic_BODY_LEFT)))))
        (var _left (if _hasPortrait ((this :f_style) (jstatic_BODY_LEFT)) ((this :f_style) (jstatic_FULL_LEFT))))
        (var _textWidth (max 1 (JR/d2i (* (JR/i32 (- (JR/i32 (+ ((this :f_style) (jstatic_BODY_WIDTH)) ((this :f_style) (jstatic_BODY_LEFT)))) _left)) _sx))))
        (var _top (JR/i32 (+ _y (JR/d2i (* ((this :f_style) (jstatic_BODY_TOP)) _sy)))))
        (var _accent (if (> ((this :f_style) (jstatic_WIDTH)) 800) 0x296451 0x246181))
        (defer (do
            (JR/invoke _graphics :jm_setFont _previous)
            (JR/invoke _graphics :jm_setColor _color))
            (try
            (do
            (var _normal (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_PLAIN) (max 10 (JR/idiv _height 11))))
            (var _bold (Font/jm_getFont (Font/jstatic_FACE_SYSTEM) (Font/jstatic_STYLE_BOLD) (max 10 (JR/idiv _height 11))))
            (if (this :f_layoutDirty)
                (do
                (JR/invoke this :jm_layoutBodyText (_line :f_body) _normal _textWidth)
                (var _widths (JR/tagArray "I" (array/new-filled (JR/invoke (this :f_labels) :jm_size) 0)))
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (length _widths))
                        (do
                    (set (_widths _i) (JR/d2i (math/ceil (/ (JR/invoke _bold :jm_stringWidth (JR/invoke (this :f_labels) :jm_get _i)) _sx)))))
                        (do (set _i (JR/i32 (+ _i 1))))))
                (JR/invoke this :jm_choiceBounds (JR/d2i (/ _y _sy)) _widths)
                (set (this :f_layoutDirty) false)))
            (GDSettingsDialog/jm_box _graphics _x (JR/i32 (+ _y (JR/idiv _height 8))) _width (JR/idiv (JR/i32 (* _height 7)) 8) _accent)
            (GDSettingsDialog/jm_box _graphics (JR/i32 (+ _x 4)) (JR/i32 (+ (JR/i32 (+ _y (JR/idiv _height 8))) 4)) (JR/i32 (- _width 8)) (JR/i32 (- (JR/idiv (JR/i32 (* _height 7)) 8) 8)) 0x162338)
            (JR/invoke _graphics :jm_setFont _bold)
            (if (not (JR/invoke (_line :f_speaker) :jm_isEmpty))
                (do
                (var _plate (min (JR/idiv (JR/i32 (* _width 4)) 5) (max (JR/idiv _width 4) (JR/i32 (+ (JR/invoke _bold :jm_stringWidth (_line :f_speaker)) 40)))))
                (GDSettingsDialog/jm_box _graphics (JR/i32 (+ _x (JR/idiv _width 16))) _y _plate (JR/idiv _height 4) _accent)
                (GDSettingsDialog/jm_center _graphics (_line :f_speaker) (JR/i32 (+ (JR/i32 (+ _x (JR/idiv _width 16))) (JR/idiv _plate 2))) (JR/i32 (+ _y (JR/idiv _height 8))))))
            (if _hasPortrait
                (do
                (var _inset (JR/i32 (+ _x (JR/d2i (* ((this :f_style) (jstatic_FULL_LEFT)) _sx)))))
                (var _size (JR/i32 (- (JR/d2i (* (JR/i32 (- _left ((this :f_style) (jstatic_FULL_LEFT)))) _sx)) 14)))
                (GDSettingsDialog/jm_box _graphics _inset _top _size _size _accent)
                (GDSettingsDialog/jm_center _graphics (_line :f_portrait) (JR/i32 (+ _inset (JR/idiv _size 2))) (JR/i32 (+ _top (JR/idiv _size 2))))))
            (JR/invoke _graphics :jm_setFont _normal)
            (do
                (var _i 0)
                (while (< (let [jv _i] jv) (JR/invoke (this :f_starts) :jm_size))
                    (while true
                (var _start (JR/invoke (this :f_starts) :jm_get _i))
                (var _end (min (JR/invoke (this :f_ends) :jm_get _i) (JR/d2i (this :f_revealed))))
                (if (<= _end _start)
                    (do
                    (break)))
                (GDSettingsDialog/jm_text _graphics (JR/invoke (_line :f_body) :jm_substring _start _end) (JR/i32 (+ _x (JR/d2i (* _left _sx)))) (JR/i32 (+ (JR/i32 (+ _top (JR/imul _i (JR/invoke _normal :jm_getHeight)))) (JR/idiv (JR/invoke _normal :jm_getHeight) 2))) 0xffffff) (break))
                    (do (set _i (JR/i32 (+ _i 1))))))
            (if (JR/invoke this :jm_waiting)
                (do
                (JR/invoke _graphics :jm_setFont _bold)
                (do
                    (var _i 0)
                    (while (< (let [jv _i] jv) (JR/invoke (this :f_ids) :jm_size))
                        (do
                    (var _start (JR/i32 (+ 2 (JR/i32 (* 4 _i)))))
                    (var _bx (JR/i32 (+ _x (JR/d2i (* ((this :f_bounds) _start) _sx)))))
                    (var _by (JR/i32 (+ _y (JR/d2i (* ((this :f_bounds) (JR/i32 (+ _start 1))) _sy)))))
                    (var _w (JR/d2i (* ((this :f_bounds) (JR/i32 (+ _start 2))) _sx)))
                    (var _h (JR/d2i (* ((this :f_bounds) (JR/i32 (+ _start 3))) _sy)))
                    (GDSettingsDialog/jm_box _graphics _bx _by _w _h (if (= _i (this :f_focused)) 0x8c5b26 _accent))
                    (GDSettingsDialog/jm_center _graphics (JR/invoke (this :f_labels) :jm_get _i) (JR/i32 (+ _bx (JR/idiv _w 2))) (JR/i32 (+ _by (JR/idiv _h 2)))))
                        (do (set _i (JR/i32 (+ _i 1)))))))
                (if (not (JR/invoke this :jm_typing))
                (do
                (GDSettingsDialog/jm_text _graphics ">" (JR/i32 (- (JR/i32 (+ _x _width)) 46)) (JR/i32 (- (JR/i32 (+ _y _height)) 34)) 0xffdc84)))))
            ([jerror jfiber] (propagate jerror jfiber)))))))

(set jproto @{:java-type "GDDialogueBox" :java-interfaces [] :jm_reset jm_reset :jm_reset_0 jm_reset :jm_clear jm_clear :jm_clear_0 jm_clear :jm_setPause jm_setPause :types_jm_setPause_2 ["Any" "GDInstructionState" "BOOLEAN" ]  :jm_setPause_2 jm_setPause :jm_setPortrait jm_setPortrait :jm_setPortrait_1 jm_setPortrait :jm_setSpeed jm_setSpeed :jm_setSpeed_1 jm_setSpeed :jm_open jm_open :types_jm_open_1 ["Any" "GDInstructionState" ]  :jm_open_1 jm_open :jm_close jm_close :types_jm_close_1 ["Any" "GDInstructionState" ]  :jm_close_1 jm_close :jm_addLine jm_addLine :types_jm_addLine_5 ["Any" "GDInstructionState" "String" "String" "String" "BOOLEAN" ]  :jm_addLine_5 jm_addLine :jm_addChoice jm_addChoice :types_jm_addChoice_2 ["Any" "String" "String" ]  :jm_addChoice_2 jm_addChoice :jm_loadLine jm_loadLine :jm_loadLine_0 jm_loadLine :jm_skip jm_skip :jm_skip_0 jm_skip :jm_typing jm_typing :jm_typing_0 jm_typing :jm_waiting jm_waiting :jm_waiting_0 jm_waiting :jm_isOpen jm_isOpen :jm_isOpen_0 jm_isOpen :jm_finished jm_finished :jm_finished_1 jm_finished :jm_advanced jm_advanced :jm_advanced_1 jm_advanced :jm_typed jm_typed :jm_typed_1 jm_typed :jm_chose jm_chose :jm_chose_1 jm_chose :jm_picked jm_picked :jm_picked_1 jm_picked :jm_focusedChoice jm_focusedChoice :jm_focusedChoice_0 jm_focusedChoice :jm_speaker jm_speaker :jm_speaker_0 jm_speaker :jm_portrait jm_portrait :jm_portrait_0 jm_portrait :jm_lineIndex jm_lineIndex :jm_lineIndex_0 jm_lineIndex :jm_lineCount jm_lineCount :jm_lineCount_0 jm_lineCount :jm_advance jm_advance :types_jm_advance_1 ["Any" "GDInstructionState" ]  :jm_advance_1 jm_advance :jm_input jm_input :types_jm_input_2 ["Any" "GDInstructionState" "GDGameLayer" ]  :jm_input_2 jm_input :jm_choiceBounds jm_choiceBounds :jm_choiceBounds_2 jm_choiceBounds :jm_layoutBodyText jm_layoutBodyText :types_jm_layoutBodyText_3 ["Any" "String" "Font" "INT" ]  :jm_layoutBodyText_3 jm_layoutBodyText :jm_paint jm_paint :types_jm_paint_5 ["Any" "Graphics" "INT" "INT" "INT" "INT" ]  :jm_paint_5 jm_paint})


