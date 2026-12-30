#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.game.canvas

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/ArrayList.rkt"
  "../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Font.rkt" (Font.jm_getFont_3 Font.jstatic_STYLE_PLAIN Font.jstatic_FACE_SYSTEM Font.jstatic_STYLE_BOLD)])
(lazy-require ["./GDSettingsDialog.rkt" (GDSettingsDialog.jm_text_5 GDSettingsDialog.jm_box_6 GDSettingsDialog.jm_center_4)])
(provide (all-defined-out))

; Local queued dialogue and choices. The event sheet owns the results of each choice. 
(define GDDialogueBox%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDialogueBox")
    (field [f_lines JR.null])
    (field [f_ids JR.null])
    (field [f_labels JR.null])
    (field [f_starts JR.null])
    (field [f_ends JR.null])
    (field [f_initialSpeed 0.0])
    (field [f_openOnAdd #f])
    (field [f_anywhere #f])
    (field [f_initialPause #f])
    (field [f_escape #f])
    (field [f_initialPortrait #f])
    (field [f_closeAtEnd #f])
    (field [f_controls #f])
    (field [f_widthMode JR.null])
    (field [f_spacing 0])
    (field [f_style JR.null])
    (field [f_bounds JR.null])
    (field [f_current 0])
    (field [f_focused 0])
    (field [f_speed 0.0])
    (field [f_revealed 0.0])
    (field [f_priorScale 0.0])
    (field [f_open #f])
    (field [f_pause #f])
    (field [f_portrait #f])
    (field [f_pendingClose #f])
    (field [f_layoutDirty #f])
    (field [f_picked JR.null])
    (field [f_inputFrame 0])
    (field [f_openedFrame 0])
    (field [f_pickedFrame 0])
    (field [f_advancedFrame 0])
    (field [f_typedFrame 0])
    (field [f_finishedFrame 0])
    (define/public (jm_reset_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_clear_0)
        (JR.set-field! f_open this #f)
        (JR.set-field! f_pause this (JR.get-field f_initialPause this))
        (JR.set-field! f_portrait this (JR.get-field f_initialPortrait this))
        (JR.set-field! f_speed this (JR.get-field f_initialSpeed this))
        (JR.set-field! f_inputFrame this (JR.i32 (- 1)))
        (JR.set-field! f_openedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_pickedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_finishedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_advancedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_typedFrame this (JR.i32 (- 1)))
        (JR.set-field! f_picked this ""))))
    (define/public (jm_clear_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_lines this) jm_clear_0)
        (JR.send (JR.get-field f_ids this) jm_clear_0)
        (JR.send (JR.get-field f_labels this) jm_clear_0)
        (JR.set-field! f_current this 0)
        (JR.set-field! f_focused this 0)
        (JR.set-field! f_revealed this 0.0)
        (JR.set-field! f_layoutDirty this #t)
        (JR.set-field! f_bounds this (JR.newTypedArray #\I 0 0)))))
    (define/public (jm_setPause_2 _state _pause)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_open this) (not (eq? (JR.get-field f_pause this) _pause)))
            (begin
            (if _pause
                (begin
                (JR.set-field! f_priorScale this (JR.get-field f_timeScale _state))
                (JR.set-field! f_timeScale _state 0.0))
                (begin
                (JR.set-field! f_timeScale _state (JR.get-field f_priorScale this))))))
        (JR.set-field! f_pause this _pause))))
    (define/public (jm_setPortrait_1 _portrait)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_portrait this _portrait)
        (JR.set-field! f_layoutDirty this #t))))
    (define/public (jm_setSpeed_1 _speed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_speed this _speed)
        (when (<= _speed 0.0)
            (begin
            (JR.send this jm_skip_0))))))
    (define/public (jm_open_1 _state)
    (let ()
      (let/ec jreturn
        (when (and (not (JR.get-field f_open this)) (JR.get-field f_pause this))
            (begin
            (JR.set-field! f_priorScale this (JR.get-field f_timeScale _state))
            (JR.set-field! f_timeScale _state 0.0)))
        (JR.set-field! f_open this #t)
        (JR.set-field! f_openedFrame this (JR.send _state jm_frameIndex_0))
        (JR.set-field! f_inputFrame this (JR.get-field f_openedFrame this))
        (JR.set-field! f_pendingClose this #f)
        (JR.set-field! f_current this 0)
        (JR.send this jm_loadLine_0))))
    (define/public (jm_close_1 _state)
    (let ()
      (let/ec jreturn
        (when (and (JR.get-field f_open this) (JR.get-field f_pause this))
            (begin
            (JR.set-field! f_timeScale _state (JR.get-field f_priorScale this))))
        (JR.set-field! f_open this #f)
        (JR.set-field! f_pendingClose this #f))))
    (define/public (jm_addLine_5 _state _speaker _body _portrait _replace)
    (let ()
      (let/ec jreturn
        (when _replace
            (begin
            (JR.send this jm_clear_0)))
        (JR.send (JR.get-field f_lines this) jm_add_1 (GDDialogueBox_Line.jnew_3 _speaker _body _portrait))
        (JR.set-field! f_pendingClose this #f)
        (if (and (not (JR.get-field f_open this)) (or (JR.get-field f_openOnAdd this) _replace))
            (begin
            (JR.send this jm_open_1 _state))
            (when (= (JR.send (JR.get-field f_lines this) jm_size_0) 1)
            (begin
            (JR.send this jm_loadLine_0)))))))
    (define/public (jm_addChoice_2 _id _label)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_ids this) jm_add_1 _id)
        (JR.send (JR.get-field f_labels this) jm_add_1 _label)
        (JR.set-field! f_layoutDirty this #t))))
    (define/public (jm_loadLine_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_focused this 0)
        (JR.set-field! f_revealed this 0.0)
        (JR.set-field! f_layoutDirty this #t)
        (when (<= (JR.get-field f_speed this) 0.0)
            (begin
            (JR.send this jm_skip_0))))))
    (define/public (jm_skip_0)
    (let ()
      (let/ec jreturn
        (when (< (JR.get-field f_current this) (JR.send (JR.get-field f_lines this) jm_size_0))
            (begin
            (JR.set-field! f_revealed this (JR.toDouble (JR.valueCall (JR.get-field f_body (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_current this))) 'jm_length_0))))))))
    (define/public (jm_typing_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (JR.get-field f_open this) (< (JR.get-field f_current this) (JR.send (JR.get-field f_lines this) jm_size_0))) (< (JR.get-field f_revealed this) (JR.toDouble (JR.valueCall (JR.get-field f_body (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_current this))) 'jm_length_0))))))))
    (define/public (jm_waiting_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (and (JR.get-field f_open this) (not (JR.send this jm_typing_0))) (= (JR.i32 (+ (JR.get-field f_current this) 1)) (JR.send (JR.get-field f_lines this) jm_size_0))) (not (JR.send (JR.get-field f_ids this) jm_isEmpty_0)))))))
    (define/public (jm_isOpen_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_open this)))))
    (define/public (jm_finished_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_finishedFrame this) _frame)))))
    (define/public (jm_advanced_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_advancedFrame this) _frame)))))
    (define/public (jm_typed_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_typedFrame this) _frame)))))
    (define/public (jm_chose_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (= (JR.get-field f_pickedFrame this) _frame)))))
    (define/public (jm_picked_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send this jm_chose_1 _frame) (JR.get-field f_picked this) "")))))
    (define/public (jm_focusedChoice_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send this jm_waiting_0) (JR.send (JR.get-field f_ids this) jm_get_1 (JR.get-field f_focused this)) "")))))
    (define/public (jm_speaker_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_lines this) jm_isEmpty_0) "" (JR.get-field f_speaker (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_current this))))))))
    (define/public (jm_portrait_0)
    (let ()
      (let/ec jreturn
        (jreturn (if (JR.send (JR.get-field f_lines this) jm_isEmpty_0) "" (JR.get-field f_portrait (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_current this))))))))
    (define/public (jm_lineIndex_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_current this)))))
    (define/public (jm_lineCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_lines this) jm_size_0)))))
    (define/public (jm_advance_1 _state)
    (let ()
      (let/ec jreturn
        (when (or (not (JR.get-field f_open this)) (JR.send (JR.get-field f_lines this) jm_isEmpty_0))
            (begin
            (jreturn (void))))
        (if (JR.send this jm_typing_0)
            (begin
            (JR.send this jm_skip_0))
            (if (JR.send this jm_waiting_0)
            (begin
            (JR.set-field! f_picked this (JR.send (JR.get-field f_ids this) jm_get_1 (JR.get-field f_focused this)))
            (JR.set-field! f_pickedFrame this (JR.send _state jm_frameIndex_0))
            (JR.send this jm_clear_0)
            (JR.set-field! f_pendingClose this (JR.get-field f_closeAtEnd this)))
            (if (< (JR.i32 (+ (JR.get-field f_current this) 1)) (JR.send (JR.get-field f_lines this) jm_size_0))
            (begin
            (JR.update! (JR.get-field f_current this) jold (JR.i32 (+ jold 1)))
            (JR.set-field! f_advancedFrame this (JR.send _state jm_frameIndex_0))
            (JR.send this jm_loadLine_0))
            (begin
            (JR.set-field! f_finishedFrame this (JR.send _state jm_frameIndex_0))
            (JR.send this jm_clear_0)
            (when (JR.get-field f_closeAtEnd this)
                (begin
                (JR.send this jm_close_1 _state))))))))))
    (define/public (jm_input_2 _state _layer)
    (let ([_frame JR.null][_before JR.null][_hit JR.null])
      (let/ec jreturn
        (set! _frame (JR.send _state jm_frameIndex_0))
        (when (or (not (JR.get-field f_open this)) (= (JR.get-field f_inputFrame this) _frame))
            (begin
            (jreturn (void))))
        (JR.set-field! f_inputFrame this _frame)
        (when (JR.get-field f_pendingClose this)
            (begin
            (JR.send this jm_close_1 _state)
            (jreturn (void))))
        (when (JR.send this jm_typing_0)
            (begin
            (set! _before (JR.castIntegral 'INT (JR.get-field f_revealed this)))
            (JR.set-field! f_revealed this (min (JR.valueCall (JR.get-field f_body (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_current this))) 'jm_length_0) (+ (JR.get-field f_revealed this) (* (JR.get-field f_speed this) (JR.get-field f_dialogueDelta _state)))))
            (when (> (JR.castIntegral 'INT (JR.get-field f_revealed this)) _before)
                (begin
                (JR.set-field! f_typedFrame this _frame)))))
        (when (or (or (or (not (JR.get-field f_controls this)) (not (JR.send _layer jm_isVisible_0))) (not (JR.send _state jm_layerVisible_1 (JR.get-field f_gdLayerName (JR.get-field f_gdObject _layer))))) (< (JR.i64 (- _frame (JR.get-field f_openedFrame this))) 2))
            (begin
            (jreturn (void))))
        (when (and (JR.get-field f_escape this) (JR.send _state jm_justPressed_1 "Escape"))
            (begin
            (JR.send this jm_close_1 _state)
            (jreturn (void))))
        (if (JR.send this jm_waiting_0)
            (begin
            (when (not (= (JR.length (JR.get-field f_bounds this)) (JR.i32 (+ 2 (JR.i32 (* 4 (JR.send (JR.get-field f_ids this) jm_size_0)))))))
                (begin
                (JR.send this jm_choiceBounds_2 (JR.send _layer jm_getYP_0) (JR.newTypedArray #\I 0 0))))
            (set! _hit (JR.send _state jm_titleHit_2 _layer (JR.get-field f_bounds this)))
            (when (>= _hit 0)
                (begin
                (JR.set-field! f_focused this _hit)
                (JR.send this jm_advance_1 _state)
                (jreturn (void))))
            (if (or (JR.send _state jm_justPressed_1 "Up") (JR.send _state jm_justPressed_1 "w"))
                (begin
                (JR.set-field! f_focused this (JR.irem (JR.i32 (- (JR.i32 (+ (JR.get-field f_focused this) (JR.send (JR.get-field f_ids this) jm_size_0))) 1)) (JR.send (JR.get-field f_ids this) jm_size_0))))
                (when (or (JR.send _state jm_justPressed_1 "Down") (JR.send _state jm_justPressed_1 "s"))
                (begin
                (JR.set-field! f_focused this (JR.irem (JR.i32 (+ (JR.get-field f_focused this) 1)) (JR.send (JR.get-field f_ids this) jm_size_0)))))))
            (when (if (JR.get-field f_anywhere this) (JR.send _state jm_hasDialogueClick_0) (JR.send _state jm_clicked_1 _layer))
            (begin
            (JR.send this jm_advance_1 _state)
            (jreturn (void)))))
        (when (or (JR.send _state jm_justPressed_1 "Space") (JR.send _state jm_justPressed_1 "Return"))
            (begin
            (JR.send this jm_advance_1 _state))))))
    (define/public (jm_choiceBounds_2 _originY _measured)
    (let ([_width JR.null][_height JR.null][_margin JR.null][_h JR.null][_stack JR.null][_gap JR.null][_top JR.null][_shape JR.null][_widest JR.null][_label JR.null][_w JR.null][_text JR.null][_start JR.null][_i JR.null])
      (let/ec jreturn
        (set! _width (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_WIDTH)))
        (set! _height (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_HEIGHT)))
        (set! _margin (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_SIDE_MARGIN)))
        (set! _h (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BUTTON_HEIGHT)))
        (set! _stack (JR.i32 (- (JR.i32 (* (JR.send (JR.get-field f_ids this) jm_size_0) (JR.i32 (+ _h (JR.get-field f_spacing this))))) (JR.get-field f_spacing this))))
        (set! _gap (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_GAP)))
        (set! _top (if (>= _originY (JR.i32 (+ (JR.i32 (+ _stack _gap)) 8))) (JR.i32 (- (JR.i32 (- _stack)) _gap)) (JR.i32 (+ _height _gap))))
        (set! _shape (JR.newTypedArray #\I 0 (JR.i32 (+ 2 (JR.i32 (* 4 (JR.send (JR.get-field f_ids this) jm_size_0)))))))
        (vector-set! _shape 0 _width)
        (vector-set! _shape 1 _height)
        (set! _widest 0)
        (let/ec jbreak (JR.forEach _measured (lambda (_label)
                (let/ec jcontinue
            (set! _widest (max _widest _label))))))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_ids this) jm_size_0))
                (let/ec jcontinue
            (set! _w (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BUTTON_WIDTH)))
            (when (and (< _i (JR.length _measured)) (JR.startsWith (JR.get-field f_widthMode this) "Fit to"))
                (begin
                (set! _text (if (equal? (JR.get-field f_widthMode this) "Fit to each label") (vector-ref _measured _i) _widest))
                (set! _w (min (JR.i32 (- _width (JR.i32 (* 2 _margin)))) (max (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_MINIMUM_WIDTH)) (JR.i32 (+ _text _h)))))))
            (set! _start (JR.i32 (+ 2 (JR.i32 (* _i 4)))))
            (vector-set! _shape _start (JR.i32 (- (JR.i32 (- _width _margin)) _w)))
            (vector-set! _shape (JR.i32 (+ _start 1)) (JR.i32 (+ _top (JR.i32 (* _i (JR.i32 (+ _h (JR.get-field f_spacing this))))))))
            (vector-set! _shape (JR.i32 (+ _start 2)) _w)
            (vector-set! _shape (JR.i32 (+ _start 3)) _h))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (JR.set-field! f_bounds this _shape))))
    (define/public (jm_layoutBodyText_3 _text _font _width)
    (let ([_first JR.null][_end JR.null][_space JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_starts this) jm_clear_0)
        (JR.send (JR.get-field f_ends this) jm_clear_0)
        (set! _first 0)
        (let/ec jbreak (let jloop () (when (< _first (string-length _text))
                (let/ec jcontinue
            (set! _end _first)
            (set! _space (JR.i32 (- 1)))
            (let/ec jbreak (let jloop () (when (and (< _end (string-length _text)) (not (eq? (JR.charAt _text _end) 10)))
                    (let/ec jcontinue
                (when (and (> _end _first) (> (JR.send _font jm_stringWidth_1 (JR.substring _text _first (JR.i32 (+ _end 1)))) _width))
                    (begin
                    (jbreak (void))))
                (when (eq? (JR.charAt _text _end) 32)
                    (begin
                    (set! _space _end)))
                (set! _end (JR.i32 (+ _end 1)))) (jloop))))
            (when (and (and (< _end (string-length _text)) (not (eq? (JR.charAt _text _end) 10))) (> _space _first))
                (begin
                (set! _end _space)))
            (JR.send (JR.get-field f_starts this) jm_add_1 _first)
            (JR.send (JR.get-field f_ends this) jm_add_1 _end)
            (set! _first _end)
            (let/ec jbreak (let jloop () (when (and (< _first (string-length _text)) (eq? (JR.charAt _text _first) 32))
                    (let/ec jcontinue
                (set! _first (JR.i32 (+ _first 1)))) (jloop))))
            (when (and (< _first (string-length _text)) (eq? (JR.charAt _text _first) 10))
                (begin
                (set! _first (JR.i32 (+ _first 1)))))) (jloop)))))))
    (define/public (jm_paint_5 _graphics _x _y _width _height)
    (let ([_line JR.null][_previous JR.null][_color JR.null][_sx JR.null][_sy JR.null][_hasPortrait JR.null][_left JR.null][_textWidth JR.null][_top JR.null][_accent JR.null][_normal JR.null][_bold JR.null][_widths JR.null][_i JR.null][_plate JR.null][_inset JR.null][_size JR.null][_start JR.null][_end JR.null][_bx JR.null][_by JR.null][_w JR.null][_h JR.null])
      (let/ec jreturn
        (when (or (or (or (not (JR.get-field f_open this)) (JR.send (JR.get-field f_lines this) jm_isEmpty_0)) (<= _width 0)) (<= _height 0))
            (begin
            (jreturn (void))))
        (set! _line (JR.send (JR.get-field f_lines this) jm_get_1 (JR.get-field f_current this)))
        (set! _previous (JR.send _graphics jm_getFont_0))
        (set! _color (JR.send _graphics jm_getColor_0))
        (set! _sx (JR.fdiv (JR.toDouble _width) (JR.toDouble (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_WIDTH)))))
        (set! _sy (JR.fdiv (JR.toDouble _height) (JR.toDouble (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_HEIGHT)))))
        (set! _hasPortrait (and (and (JR.get-field f_portrait this) (not (JR.send (JR.get-field f_portrait _line) jm_isEmpty_0))) (< (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_FULL_LEFT)) (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BODY_LEFT)))))
        (set! _left (if _hasPortrait (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BODY_LEFT)) (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_FULL_LEFT))))
        (set! _textWidth (max 1 (JR.castIntegral 'INT (* (JR.toDouble (JR.i32 (- (JR.i32 (+ (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BODY_WIDTH)) (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BODY_LEFT)))) _left))) _sx))))
        (set! _top (JR.i32 (+ _y (JR.castIntegral 'INT (* (JR.toDouble (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_BODY_TOP))) _sy)))))
        (set! _accent (if (> (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_WIDTH)) 800) #x296451 #x246181))
        (dynamic-wind void (lambda () (begin
            (set! _normal (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 10 (JR.idiv _height 11))))
            (set! _bold (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 10 (JR.idiv _height 11))))
            (when (JR.get-field f_layoutDirty this)
                (begin
                (JR.send this jm_layoutBodyText_3 (JR.get-field f_body _line) _normal _textWidth)
                (set! _widths (JR.newTypedArray #\I 0 (JR.send (JR.get-field f_labels this) jm_size_0)))
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.length _widths))
                        (let/ec jcontinue
                    (vector-set! _widths _i (JR.castIntegral 'INT (ceil (JR.fdiv (JR.toDouble (JR.send _bold jm_stringWidth_1 (JR.send (JR.get-field f_labels this) jm_get_1 _i))) _sx)))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop)))))
                (JR.send this jm_choiceBounds_2 (JR.castIntegral 'INT (JR.fdiv (JR.toDouble _y) _sy)) _widths)
                (JR.set-field! f_layoutDirty this #f)))
            (GDSettingsDialog.jm_box_6 _graphics _x (JR.i32 (+ _y (JR.idiv _height 8))) _width (JR.idiv (JR.i32 (* _height 7)) 8) _accent)
            (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x 4)) (JR.i32 (+ (JR.i32 (+ _y (JR.idiv _height 8))) 4)) (JR.i32 (- _width 8)) (JR.i32 (- (JR.idiv (JR.i32 (* _height 7)) 8) 8)) #x162338)
            (JR.send _graphics jm_setFont_1 _bold)
            (when (not (JR.send (JR.get-field f_speaker _line) jm_isEmpty_0))
                (begin
                (set! _plate (min (JR.idiv (JR.i32 (* _width 4)) 5) (max (JR.idiv _width 4) (JR.i32 (+ (JR.send _bold jm_stringWidth_1 (JR.get-field f_speaker _line)) 40)))))
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (JR.idiv _width 16))) _y _plate (JR.idiv _height 4) _accent)
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_speaker _line) (JR.i32 (+ (JR.i32 (+ _x (JR.idiv _width 16))) (JR.idiv _plate 2))) (JR.i32 (+ _y (JR.idiv _height 8))))))
            (when _hasPortrait
                (begin
                (set! _inset (JR.i32 (+ _x (JR.castIntegral 'INT (* (JR.toDouble (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_FULL_LEFT))) _sx)))))
                (set! _size (JR.i32 (- (JR.castIntegral 'INT (* (JR.toDouble (JR.i32 (- _left (vector-ref (JR.get-field f_style this) (GDDialogueBox.jstatic_FULL_LEFT))))) _sx)) 14)))
                (GDSettingsDialog.jm_box_6 _graphics _inset _top _size _size _accent)
                (GDSettingsDialog.jm_center_4 _graphics (JR.get-field f_portrait _line) (JR.i32 (+ _inset (JR.idiv _size 2))) (JR.i32 (+ _top (JR.idiv _size 2))))))
            (JR.send _graphics jm_setFont_1 _normal)
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_starts this) jm_size_0))
                    (let/ec jcontinue
                (set! _start (JR.send (JR.get-field f_starts this) jm_get_1 _i))
                (set! _end (min (JR.send (JR.get-field f_ends this) jm_get_1 _i) (JR.castIntegral 'INT (JR.get-field f_revealed this))))
                (when (<= _end _start)
                    (begin
                    (jcontinue (void))))
                (GDSettingsDialog.jm_text_5 _graphics (JR.send (JR.get-field f_body _line) jm_substring_2 _start _end) (JR.i32 (+ _x (JR.castIntegral 'INT (* (JR.toDouble _left) _sx)))) (JR.i32 (+ (JR.i32 (+ _top (JR.i32 (* _i (JR.send _normal jm_getHeight_0))))) (JR.idiv (JR.send _normal jm_getHeight_0) 2))) #xffffff))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (if (JR.send this jm_waiting_0)
                (begin
                (JR.send _graphics jm_setFont_1 _bold)
                (begin
                    (set! _i 0)
                    (let/ec jbreak (let jloop () (when (< _i (JR.send (JR.get-field f_ids this) jm_size_0))
                        (let/ec jcontinue
                    (set! _start (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
                    (set! _bx (JR.i32 (+ _x (JR.castIntegral 'INT (* (JR.toDouble (vector-ref (JR.get-field f_bounds this) _start)) _sx)))))
                    (set! _by (JR.i32 (+ _y (JR.castIntegral 'INT (* (JR.toDouble (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _start 1)))) _sy)))))
                    (set! _w (JR.castIntegral 'INT (* (JR.toDouble (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _start 2)))) _sx)))
                    (set! _h (JR.castIntegral 'INT (* (JR.toDouble (vector-ref (JR.get-field f_bounds this) (JR.i32 (+ _start 3)))) _sy)))
                    (GDSettingsDialog.jm_box_6 _graphics _bx _by _w _h (if (= _i (JR.get-field f_focused this)) #x8c5b26 _accent))
                    (GDSettingsDialog.jm_center_4 _graphics (JR.send (JR.get-field f_labels this) jm_get_1 _i) (JR.i32 (+ _bx (JR.idiv _w 2))) (JR.i32 (+ _by (JR.idiv _h 2)))))
                        (set! _i (JR.i32 (+ _i 1))) (jloop))))))
                (when (not (JR.send this jm_typing_0))
                (begin
                (GDSettingsDialog.jm_text_5 _graphics ">" (JR.i32 (- (JR.i32 (+ _x _width)) 46)) (JR.i32 (- (JR.i32 (+ _y _height)) 34)) #xffdc84))))))
            (lambda ()
            (JR.send _graphics jm_setFont_1 _previous)
            (JR.send _graphics jm_setColor_1 _color))))))))
(define (GDDialogueBox.jclassValue) GDDialogueBox%)
(JR.registerType "GDDialogueBox" GDDialogueBox%)

(define GDDialogueBox.jcell_EMPTY 'jnone)
(define (GDDialogueBox.jstatic_EMPTY)
  (when (eq? GDDialogueBox.jcell_EMPTY 'jnone) (set! GDDialogueBox.jcell_EMPTY (GDDialogueBox.jnew_11 0 #f #f #f #f #f #f #f "" 0 (JR.newTypedArray #\I 0 0))))
  GDDialogueBox.jcell_EMPTY)
(define (GDDialogueBox.jsetstatic_EMPTY value) (set! GDDialogueBox.jcell_EMPTY value))

(define GDDialogueBox.jcell_WIDTH 'jnone)
(define (GDDialogueBox.jstatic_WIDTH)
  (when (eq? GDDialogueBox.jcell_WIDTH 'jnone) (set! GDDialogueBox.jcell_WIDTH 0))
  GDDialogueBox.jcell_WIDTH)
(define (GDDialogueBox.jsetstatic_WIDTH value) (set! GDDialogueBox.jcell_WIDTH value))

(define GDDialogueBox.jcell_HEIGHT 'jnone)
(define (GDDialogueBox.jstatic_HEIGHT)
  (when (eq? GDDialogueBox.jcell_HEIGHT 'jnone) (set! GDDialogueBox.jcell_HEIGHT 1))
  GDDialogueBox.jcell_HEIGHT)
(define (GDDialogueBox.jsetstatic_HEIGHT value) (set! GDDialogueBox.jcell_HEIGHT value))

(define GDDialogueBox.jcell_BODY_LEFT 'jnone)
(define (GDDialogueBox.jstatic_BODY_LEFT)
  (when (eq? GDDialogueBox.jcell_BODY_LEFT 'jnone) (set! GDDialogueBox.jcell_BODY_LEFT 2))
  GDDialogueBox.jcell_BODY_LEFT)
(define (GDDialogueBox.jsetstatic_BODY_LEFT value) (set! GDDialogueBox.jcell_BODY_LEFT value))

(define GDDialogueBox.jcell_BODY_TOP 'jnone)
(define (GDDialogueBox.jstatic_BODY_TOP)
  (when (eq? GDDialogueBox.jcell_BODY_TOP 'jnone) (set! GDDialogueBox.jcell_BODY_TOP 3))
  GDDialogueBox.jcell_BODY_TOP)
(define (GDDialogueBox.jsetstatic_BODY_TOP value) (set! GDDialogueBox.jcell_BODY_TOP value))

(define GDDialogueBox.jcell_BODY_WIDTH 'jnone)
(define (GDDialogueBox.jstatic_BODY_WIDTH)
  (when (eq? GDDialogueBox.jcell_BODY_WIDTH 'jnone) (set! GDDialogueBox.jcell_BODY_WIDTH 4))
  GDDialogueBox.jcell_BODY_WIDTH)
(define (GDDialogueBox.jsetstatic_BODY_WIDTH value) (set! GDDialogueBox.jcell_BODY_WIDTH value))

(define GDDialogueBox.jcell_FULL_LEFT 'jnone)
(define (GDDialogueBox.jstatic_FULL_LEFT)
  (when (eq? GDDialogueBox.jcell_FULL_LEFT 'jnone) (set! GDDialogueBox.jcell_FULL_LEFT 5))
  GDDialogueBox.jcell_FULL_LEFT)
(define (GDDialogueBox.jsetstatic_FULL_LEFT value) (set! GDDialogueBox.jcell_FULL_LEFT value))

(define GDDialogueBox.jcell_BUTTON_WIDTH 'jnone)
(define (GDDialogueBox.jstatic_BUTTON_WIDTH)
  (when (eq? GDDialogueBox.jcell_BUTTON_WIDTH 'jnone) (set! GDDialogueBox.jcell_BUTTON_WIDTH 6))
  GDDialogueBox.jcell_BUTTON_WIDTH)
(define (GDDialogueBox.jsetstatic_BUTTON_WIDTH value) (set! GDDialogueBox.jcell_BUTTON_WIDTH value))

(define GDDialogueBox.jcell_BUTTON_HEIGHT 'jnone)
(define (GDDialogueBox.jstatic_BUTTON_HEIGHT)
  (when (eq? GDDialogueBox.jcell_BUTTON_HEIGHT 'jnone) (set! GDDialogueBox.jcell_BUTTON_HEIGHT 7))
  GDDialogueBox.jcell_BUTTON_HEIGHT)
(define (GDDialogueBox.jsetstatic_BUTTON_HEIGHT value) (set! GDDialogueBox.jcell_BUTTON_HEIGHT value))

(define GDDialogueBox.jcell_SIDE_MARGIN 'jnone)
(define (GDDialogueBox.jstatic_SIDE_MARGIN)
  (when (eq? GDDialogueBox.jcell_SIDE_MARGIN 'jnone) (set! GDDialogueBox.jcell_SIDE_MARGIN 8))
  GDDialogueBox.jcell_SIDE_MARGIN)
(define (GDDialogueBox.jsetstatic_SIDE_MARGIN value) (set! GDDialogueBox.jcell_SIDE_MARGIN value))

(define GDDialogueBox.jcell_MINIMUM_WIDTH 'jnone)
(define (GDDialogueBox.jstatic_MINIMUM_WIDTH)
  (when (eq? GDDialogueBox.jcell_MINIMUM_WIDTH 'jnone) (set! GDDialogueBox.jcell_MINIMUM_WIDTH 9))
  GDDialogueBox.jcell_MINIMUM_WIDTH)
(define (GDDialogueBox.jsetstatic_MINIMUM_WIDTH value) (set! GDDialogueBox.jcell_MINIMUM_WIDTH value))

(define GDDialogueBox.jcell_GAP 'jnone)
(define (GDDialogueBox.jstatic_GAP)
  (when (eq? GDDialogueBox.jcell_GAP 'jnone) (set! GDDialogueBox.jcell_GAP 10))
  GDDialogueBox.jcell_GAP)
(define (GDDialogueBox.jsetstatic_GAP value) (set! GDDialogueBox.jcell_GAP value))

(define (GDDialogueBox.jinit_11 this _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style)
    (set-field! f_lines this (ArrayList.jnew_0))
    (set-field! f_ids this (ArrayList.jnew_0))
    (set-field! f_labels this (ArrayList.jnew_0))
    (set-field! f_starts this (ArrayList.jnew_0))
    (set-field! f_ends this (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    (set-field! f_bounds this (JR.newTypedArray #\I 0 0))
    
    
    
    
    (set-field! f_priorScale this 1.0)
    
    
    
    
    
    (set-field! f_picked this "")
    (set-field! f_inputFrame this (JR.i32 (- 1)))
    (set-field! f_openedFrame this (JR.i32 (- 1)))
    (set-field! f_pickedFrame this (JR.i32 (- 1)))
    (set-field! f_advancedFrame this (JR.i32 (- 1)))
    (set-field! f_typedFrame this (JR.i32 (- 1)))
    (set-field! f_finishedFrame this (JR.i32 (- 1)))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_initialSpeed this _speed)
        (JR.set-field! f_openOnAdd this _openOnAdd)
        (JR.set-field! f_anywhere this _anywhere)
        (JR.set-field! f_initialPause this _pause)
        (JR.set-field! f_escape this _escape)
        (JR.set-field! f_initialPortrait this _portrait)
        (JR.set-field! f_closeAtEnd this _closeAtEnd)
        (JR.set-field! f_controls this _controls)
        (JR.set-field! f_widthMode this _widthMode)
        (JR.set-field! f_spacing this _spacing)
        (JR.set-field! f_style this _style)
        (JR.send this jm_reset_0))))
(define (GDDialogueBox.jnew_11 _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style)
  (define this (new GDDialogueBox% [jclass "GDDialogueBox"]))
  (GDDialogueBox.jinit_11 this _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style)
  this)

(define GDDialogueBox_Line%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.canvas.GDDialogueBox_Line")
    (field [f_speaker JR.null])
    (field [f_body JR.null])
    (field [f_portrait JR.null])))
(define (GDDialogueBox_Line.jclassValue) GDDialogueBox_Line%)
(JR.registerType "GDDialogueBox_Line" GDDialogueBox_Line%)

(define (GDDialogueBox_Line.jinit_3 this _speaker _body _portrait)
        
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_speaker this _speaker)
            (JR.set-field! f_body this _body)
            (JR.set-field! f_portrait this _portrait))))
(define (GDDialogueBox_Line.jnew_3 _speaker _body _portrait)
  (define this (new GDDialogueBox_Line% [jclass "GDDialogueBox_Line"]))
  (GDDialogueBox_Line.jinit_3 this _speaker _body _portrait)
  this)




