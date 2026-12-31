;;;; Generated Code Do Not Modify

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameDesktopMIDlet (GDGameMIDlet)
  ((f_DEVICE_ID :initform 0)
   (f_motionRecognizer :initform nil)
   (f_dragged :initform nil)))

(JR.registerInterfaces (quote GDGameDesktopMIDlet) (quote (MidletJOGLInterface )))

    
(defun GDGameDesktopMIDlet.jnew_0 ()
  (let ((this (make-instance 'GDGameDesktopMIDlet)))
    (GDGameDesktopMIDlet.jinit_0 this)
    this))

(defun GDGameDesktopMIDlet.jinit_0 (this)
  (declare (ignorable this))
  (let (_motionGesturesHandler)
  (declare (ignorable _motionGesturesHandler))
    (block jreturn
        (progn (JR.superInit "GDGameMIDlet" 1 this (GDGameClientInformationInterfaceFactory.jm_getFactoryInstance_0))
    (setf (slot-value this 'f_DEVICE_ID) 0)
    (setf (slot-value this 'f_motionRecognizer) (AllMotionRecognizer.jnew_0))
    (setf (slot-value this 'f_dragged) nil) nil)
        (GDGameSoftwareInfo.jm_setTempClientInformation_1 (jm_getInstance_0 (GDGameClientInformationInterfaceFactory.jm_getFactoryInstance_0)))
        (setf _motionGesturesHandler (jm_getMotionGesturesHandler_0 (jm_getMotionGestureRecognizer_0 (JR.lexicalField this 'f_motionRecognizer))))
        (jm_addListenerInterface_1 _motionGesturesHandler (GameMotionGestureListener.jnew_1 (MotionGestureReceiveInterfaceFactory.jm_getInstance_0)))
        (jm_addListenerInterface_1 _motionGesturesHandler (GDGameMotionGestureListener.jnew_0))
        (DefaultGameInitializationListener.jnew_0)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this GDGameDesktopMIDlet))
  (declare (ignorable this))
  (let (_logUtil _features _gameFeatureFactory _inputFeatureFactory _graphicsFeatureFactory _sensorFeatureFactory _gameConfigurationCentral _smallIntegerSingletonFactory)
  (declare (ignorable _logUtil _features _gameFeatureFactory _inputFeatureFactory _graphicsFeatureFactory _sensorFeatureFactory _gameConfigurationCentral _smallIntegerSingletonFactory))
    (block jreturn
        (handler-case (progn
            (setf _logUtil (LogUtil.jm_getInstance_0))
            (jm_putF_3 _logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT))
            (jm_setClassLoader_1 (ResourceUtil.jm_getInstance_0) (jm_getClassLoader_0 (JR.className this)))
            (setf _features (Features.jm_getInstance_0))
            (setf _gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
            (setf _inputFeatureFactory (InputFeatureFactory.jm_getInstance_0))
            (setf _graphicsFeatureFactory (GraphicsFeatureFactory.jm_getInstance_0))
            (setf _sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
            (jm_removeDefault_1 _features (slot-value _sensorFeatureFactory 'f_ORIENTATION_SENSORS))
            (jm_addDefault_1 _features (slot-value _sensorFeatureFactory 'f_NO_ORIENTATION))
            (jm_addDefault_1 _features (slot-value _graphicsFeatureFactory 'f_IMAGE_GRAPHICS))
            (jm_addDefault_1 _features (slot-value _graphicsFeatureFactory 'f_SPRITE_FULL_GRAPHICS))
            (jm_addDefault_1 _features (slot-value _gameFeatureFactory 'f_HEALTH_BARS))
            (jm_addDefault_1 _features (slot-value _gameFeatureFactory 'f_DAMAGE_FLOATERS))
            (jm_addDefault_1 _features (slot-value _gameFeatureFactory 'f_DROPPED_ITEMS))
            (jm_addDefault_1 _features (slot-value _gameFeatureFactory 'f_SOUND))
            (jm_addDefault_1 _features (slot-value _inputFeatureFactory 'f_MULTI_KEY_PRESS))
            (jm_addDefault_1 _features (slot-value _inputFeatureFactory 'f_REMOVE_DUPLICATE_KEY_PRESSES))
            (setf _gameConfigurationCentral (GameConfigurationCentral.jm_getInstance_0))
            (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
            (jm_setDefaultValue_1 (slot-value _gameConfigurationCentral 'f_VIBRATION) (jm_getAt_1 _smallIntegerSingletonFactory 0))
            (jm_setDefault_0 (slot-value _gameConfigurationCentral 'f_VIBRATION))
            (jm_setDefaultValue_1 (slot-value _gameConfigurationCentral 'f_SPEED_CHALLENGE_LEVEL) (jm_getAt_1 _smallIntegerSingletonFactory 4))
            (jm_setDefault_0 (slot-value _gameConfigurationCentral 'f_SPEED_CHALLENGE_LEVEL))
            (jm_setDefaultValue_1 (slot-value _gameConfigurationCentral 'f_SPEED) (jm_getAt_1 _smallIntegerSingletonFactory 9))
            (jm_setDefault_0 (slot-value _gameConfigurationCentral 'f_SPEED))
            (jm_setDefaultValue_1 (slot-value _gameConfigurationCentral 'f_PLAYER_INPUT_WAIT) (jm_getAt_1 _smallIntegerSingletonFactory 0))
            (jm_setDefault_0 (slot-value _gameConfigurationCentral 'f_PLAYER_INPUT_WAIT))
            (jm_setDefaultValue_1 (slot-value _gameConfigurationCentral 'f_SCALE) (jm_getAt_1 _smallIntegerSingletonFactory 3))
            (jm_setDefault_0 (slot-value _gameConfigurationCentral 'f_SCALE))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_stopAll_0) (defgeneric jm_stopAll_0 (this)))
(defmethod jm_stopAll_0 ((this GDGameDesktopMIDlet))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_stopAll_0 (Sounds.jnew_1 (EarlySoundsFactory.jm_getInstance_0)))
            (jm_stopAll_0 (Sounds.jnew_1 (GDGameSoundsFactory.jm_getInstance_0)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "stopAll" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_mouseClicked_3) (defgeneric jm_mouseClicked_3 (this p1 p2 p3)))
(defmethod jm_mouseClicked_3 ((this GDGameDesktopMIDlet) _x _y _button)
  (declare (ignorable this _x _y _button))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_mousePressed_3) (defgeneric jm_mousePressed_3 (this p1 p2 p3)))
(defmethod jm_mousePressed_3 ((this GDGameDesktopMIDlet) _x _y _button)
  (declare (ignorable this _x _y _button))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_processStartMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) _x _y (JR.lexicalField this 'f_DEVICE_ID) _button)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mousePressed" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_mouseReleased_3) (defgeneric jm_mouseReleased_3 (this p1 p2 p3)))
(defmethod jm_mouseReleased_3 ((this GDGameDesktopMIDlet) _x _y _button)
  (declare (ignorable this _x _y _button))
  (let ()
    (block jreturn
        (handler-case (progn
            (setf (JR.lexicalField this 'f_dragged) nil)
            (jm_processEndMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) _x _y (JR.lexicalField this 'f_DEVICE_ID) _button)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseReleased" _e))) (t (error jcaught))))))))

    
(defun GDGameDesktopMIDlet.jinitializer ()
  (let ()
    (block jreturn nil)))

    
(defun GDGameDesktopMIDlet.jinitializer_2 ()
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_mouseMoved_3) (defgeneric jm_mouseMoved_3 (this p1 p2 p3)))
(defmethod jm_mouseMoved_3 ((this GDGameDesktopMIDlet) _x _y _button)
  (declare (ignorable this _x _y _button))
  (let ()
    (block jreturn
        (handler-case (progn
            (if (JR.lexicalField this 'f_dragged)
                (progn
                (jm_processDraggedMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) _x _y (JR.lexicalField this 'f_DEVICE_ID) _button))
                (progn
                (jm_processMovedMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) _x _y (JR.lexicalField this 'f_DEVICE_ID) _button)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseMoved" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_mouseDragged_3) (defgeneric jm_mouseDragged_3 (this p1 p2 p3)))
(defmethod jm_mouseDragged_3 ((this GDGameDesktopMIDlet) _x _y _button)
  (declare (ignorable this _x _y _button))
  (let ()
    (block jreturn
        (handler-case (progn
            (setf (JR.lexicalField this 'f_dragged) t)
            (jm_processDraggedMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) _x _y (JR.lexicalField this 'f_DEVICE_ID) _button)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseDragged" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_mouseWheelMoved_3) (defgeneric jm_mouseWheelMoved_3 (this p1 p2 p3)))
(defmethod jm_mouseWheelMoved_3 ((this GDGameDesktopMIDlet) _x _y _button)
  (declare (ignorable this _x _y _button))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_processScrolledMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) _x _y (JR.lexicalField this 'f_DEVICE_ID) _button)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "mouseWheelMoved" _e))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameDesktopMIDlet" "GDGameMIDlet")
(JR.inheritStatics "GDGameDesktopMIDlet" "MidletJOGLInterface")



