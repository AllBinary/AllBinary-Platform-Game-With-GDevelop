<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;;;;objectsGroupsAsString=,Enemy,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutGDObjects name=Phase1
(defclass GD0GDObjectsFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_basicColorUtil :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_Invader1GDObjectFactory :initform nil)
   (f_Invader2GDObjectFactory :initform nil)
   (f_Invader3GDObjectFactory :initform nil)
   (f_ShipGDObjectFactory :initform nil)
   (f_BackgroundGDObjectFactory :initform nil)
   (f_BulletGDObjectFactory :initform nil)
   (f_LeftGDObjectFactory :initform nil)
   (f_RightGDObjectFactory :initform nil)
   (f_FireGDObjectFactory :initform nil)
   (f_ScoreTEXTGDObjectFactory :initform nil)
   (f_ScoreNUMGDObjectFactory :initform nil)
   (f_UFOGDObjectFactory :initform nil)
   (f_BombGDObjectFactory :initform nil)
   (f_CountGDObjectFactory :initform nil)
   (f_BombTextNUMGDObjectFactory :initform nil)
   (f_BaseGDObjectFactory :initform nil)
   (f_EnemyGDObjectFactoryList :initform nil)))

;ObjectsGroups - GDObject
(defclass GD0GDObjectsFactory_Enemy (GDObject)
  ((f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(defun GD0GDObjectsFactory_Enemy.jnew_4 (_width _height _name _type)
  (declare (ignorable _width _height _name _type))
  (let ((this (make-instance 'GD0GDObjectsFactory_Enemy)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Enemy.jinit_4 this _width _height _name _type)
    this))

(defun GD0GDObjectsFactory_Enemy.jinit_4 (this _width _height _name _type)
  (declare (ignorable this _width _height _name _type))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name _type)
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Enemy))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))
(JR.inheritStatics "GD0GDObjectsFactory_Enemy" "GDObject")


;Generic GDObject
(defclass GD0GDObjectsFactory_Invader1 (GD0GDObjectsFactory_Enemy)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(defun GD0GDObjectsFactory_Invader1.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Invader1)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Invader1.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Invader1.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GD0GDObjectsFactory_Enemy" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER))) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Invader1) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Invader1) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Invader1) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Invader1" "GD0GDObjectsFactory_Enemy")


(defclass GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Invader1.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Invader2 (GD0GDObjectsFactory_Enemy)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(defun GD0GDObjectsFactory_Invader2.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Invader2)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Invader2.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Invader2.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GD0GDObjectsFactory_Enemy" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Invader2) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Invader2) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Invader2) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Invader2" "GD0GDObjectsFactory_Enemy")


(defclass GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Invader2.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Invader3 (GD0GDObjectsFactory_Enemy)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(defun GD0GDObjectsFactory_Invader3.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Invader3)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Invader3.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Invader3.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GD0GDObjectsFactory_Enemy" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Invader3) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Invader3) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Invader3) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Invader3" "GD0GDObjectsFactory_Enemy")


(defclass GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Invader3.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Ship (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Ship))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Ship.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Ship)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Ship.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Ship.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector (slot-value (JR.lexicalField this 'f_globals) 'f_SHIP))) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Ship) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Ship) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Ship) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Ship" "GDObject")


(defclass GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Ship.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Background (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Background))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Background.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Background)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Background.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Background.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Background) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Background) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Background) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Background" "GDObject")


(defclass GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Background.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Bullet (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Bullet))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Bullet.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Bullet)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Bullet.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Bullet.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Bullet) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Bullet) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Bullet) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Bullet" "GDObject")


(defclass GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Bullet.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Left (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Left))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Left.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Left)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Left.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Left.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Left) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Left) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Left) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Left" "GDObject")


(defclass GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Left.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Right (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Right))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Right.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Right)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Right.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Right.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Right) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Right) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Right) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Right" "GDObject")


(defclass GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    (JR.rememberOuter this)
    (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Right.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Fire (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Fire))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Fire.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Fire)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Fire.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Fire.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Fire) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Fire) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Fire) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Fire" "GDObject")


(defclass GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Fire.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_ScoreTEXT (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_ScoreTEXT))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_ScoreTEXT.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_ScoreTEXT)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_ScoreTEXT.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_ScoreTEXT.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0GDObjectsFactory_ScoreTEXT" "GDObject")


(defclass GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_ScoreTEXT.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_ScoreNUM (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_ScoreNUM))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_ScoreNUM.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_ScoreNUM)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_ScoreNUM.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_ScoreNUM.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0GDObjectsFactory_ScoreNUM" "GDObject")


(defclass GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_ScoreNUM.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_UFO (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_UFO))
  (declare (ignorable this))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_UFO.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_UFO)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_UFO.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_UFO.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_UFO) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_UFO) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_UFO) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_UFO" "GDObject")


(defclass GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_UFO.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Bomb (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Bomb))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Bomb.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Bomb)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Bomb.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Bomb.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Bomb) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Bomb) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Bomb) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Bomb" "GDObject")


(defclass GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Bomb.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Count (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Count))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Count.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Count)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Count.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Count.jinit_3 (this _width _height _name)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0GDObjectsFactory_Count" "GDObject")


(defclass GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Count.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_BombTextNUM (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_BombTextNUM))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_BombTextNUM.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_BombTextNUM)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_BombTextNUM.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_BombTextNUM.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD0GDObjectsFactory_BombTextNUM" "GDObject")


(defclass GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_BombTextNUM.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD0GDObjectsFactory_Base (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD0GDObjectsFactory_Base))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD0GDObjectsFactory_Base.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD0GDObjectsFactory_Base)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_Base.jinit_3 this _width _height _name)
    this))

(defun GD0GDObjectsFactory_Base.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD0SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD0GDObjectsFactory_Base) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD0GDObjectsFactory_Base) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD0GDObjectsFactory_Base) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD0GDObjectsFactory_Base" "GDObject")


(defclass GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Base.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory" "GDObjectFactory")


(defvar GD0GDObjectsFactory.jcell_instance :jnone)
(defun GD0GDObjectsFactory.jstatic_instance ()
  (when (eq GD0GDObjectsFactory.jcell_instance :jnone) (setf GD0GDObjectsFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD0GDObjectsFactory.jcell_instance)
(defun (setf GD0GDObjectsFactory.jstatic_instance) (value) (setf GD0GDObjectsFactory.jcell_instance value))

    
(defun GD0GDObjectsFactory.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD0GDObjectsFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD0GDObjectsFactory.jstatic_instance) (GD0GDObjectsFactory.jnew_0))))
        (return-from jreturn (GD0GDObjectsFactory.jstatic_instance)))))

    
(defun GD0GDObjectsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD0GDObjectsFactory.jstatic_instance)))))

    
(defun GD0GDObjectsFactory.jnew_0 ()
  (let ((this (make-instance 'GD0GDObjectsFactory)))
    (GD0GDObjectsFactory.jinit_0 this)
    this))

(defun GD0GDObjectsFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD0SpecialAnimationGlobals.jm_getInstance_0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    (setf (slot-value this 'f_Invader1GDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Invader1GDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_Invader2GDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Invader2GDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_Invader3GDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_Invader3GDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_ShipGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_ShipGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_BackgroundGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_BulletGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_BulletGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_LeftGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_LeftGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_RightGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_RightGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_FireGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_FireGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_ScoreTEXTGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_ScoreTEXTGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_ScoreNUMGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_ScoreNUMGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_UFOGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_UFOGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_BombGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_BombGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_CountGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_CountGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_BombTextNUMGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_BombTextNUMGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_BaseGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD0GDObjectsFactory_BaseGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_EnemyGDObjectFactoryList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDObjectFactoryList) (JR.lexicalField this 'f_Invader1GDObjectFactory))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDObjectFactoryList) (JR.lexicalField this 'f_Invader2GDObjectFactory))
        (jm_add_1 (JR.lexicalField this 'f_EnemyGDObjectFactoryList) (JR.lexicalField this 'f_Invader3GDObjectFactory))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_getEnemyIndex_1) (defgeneric jm_getEnemyIndex_1 (this p1)))
(defmethod jm_getEnemyIndex_1 ((this GD0GDObjectsFactory) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (if (eq _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER1_OBJECT_NAME))
            (progn
            (return-from jreturn 0))
            (if (eq _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER2_OBJECT_NAME))
            (progn
            (return-from jreturn 1))
            (if (eq _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER3_OBJECT_NAME))
            (progn
            (return-from jreturn 2)))))
        (JR.throw (JR.newException "RuntimeException" (JR.concat "Missing index for Name: " _name))))))

    
(unless (fboundp 'jm_getEnemyName_1) (defgeneric jm_getEnemyName_1 (this p1)))
(defmethod jm_getEnemyName_1 ((this GD0GDObjectsFactory) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (if (eq _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER1_OBJECT_NAME))
            (progn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER1_OBJECT_NAME)))
            (if (eq _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER2_OBJECT_NAME))
            (progn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER2_OBJECT_NAME)))
            (if (eq _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER3_OBJECT_NAME))
            (progn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER3_OBJECT_NAME)))
            (if (equal _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER1_OBJECT_NAME))
            (progn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER1_OBJECT_NAME)))
            (if (equal _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER2_OBJECT_NAME))
            (progn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER2_OBJECT_NAME)))
            (if (equal _name (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER3_OBJECT_NAME))
            (progn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_globals) 'f_INVADER3_OBJECT_NAME)))))))))
        (JR.throw (JR.newException "RuntimeException" (JR.concat "Missing Name: " _name))))))


(JR.classPackage "GD0GDObjectsFactory" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>;;;;objectsGroupsAsString=,
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;LayoutGDObjects name=Title
(defclass GD1GDObjectsFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_pointFactory :initform nil)
   (f_basicColorUtil :initform nil)
   (f_gdBehaviorUtil :initform nil)
   (f_gdUtil :initform nil)
   (f_gameGlobals :initform nil)
   (f_gdExtensionGDNodes :initform nil)
   (f_globals :initform nil)
   (f_BackgroundGDObjectFactory :initform nil)
   (f_TitleGDObjectFactory :initform nil)
   (f_Instruction1GDObjectFactory :initform nil)
   (f_Instruction2GDObjectFactory :initform nil)
   (f_Instruction1bGDObjectFactory :initform nil)))

;ObjectsGroups - GDObject
(defclass GD1GDObjectsFactory_Enemy (GDObject)
  ((f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(defun GD1GDObjectsFactory_Enemy.jnew_4 (_width _height _name _type)
  (declare (ignorable _width _height _name _type))
  (let ((this (make-instance 'GD1GDObjectsFactory_Enemy)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Enemy.jinit_4 this _width _height _name _type)
    this))

(defun GD1GDObjectsFactory_Enemy.jinit_4 (this _width _height _name _type)
  (declare (ignorable this _width _height _name _type))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name _type)
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1GDObjectsFactory_Enemy))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))
(JR.inheritStatics "GD1GDObjectsFactory_Enemy" "GDObject")


;Generic GDObject
(defclass GD1GDObjectsFactory_Background (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)
   (f_ANIMATION_NAMES :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1GDObjectsFactory_Background))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD1GDObjectsFactory_Background.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD1GDObjectsFactory_Background)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Background.jinit_3 this _width _height _name)
    this))

(defun GD1GDObjectsFactory_Background.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (GD1SpecialAnimationGlobals.jm_getInstance_0) 'f_SPRITE))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
        (setf (slot-value this 'f_ANIMATION_NAMES) (vector)) nil)))
  this)

        
(unless (fboundp 'jm_getAnimationFromIndex_1) (defgeneric jm_getAnimationFromIndex_1 (this p1)))
(defmethod jm_getAnimationFromIndex_1 ((this GD1GDObjectsFactory_Background) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING)))))

        
(unless (fboundp 'jm_getAnimation_1) (defgeneric jm_getAnimation_1 (this p1)))
(defmethod jm_getAnimation_1 ((this GD1GDObjectsFactory_Background) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName) 0)
                    (progn
                    (return-from jreturn (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index)))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (JR.throw (JR.newException "RuntimeException" _animationName)))))

        
(unless (fboundp 'jm_setAnimation_1) (defgeneric jm_setAnimation_1 (this p1)))
(defmethod jm_setAnimation_1 ((this GD1GDObjectsFactory_Background) _animationName)
  (declare (ignorable this _animationName))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
            (setf _size (length (JR.lexicalField this 'f_ANIMATION_NAMES)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (&lt; _index _size) do
                    (block jcontinue
                (if (eq (aref (JR.lexicalField this 'f_ANIMATION_NAMES) _index) _animationName)
                    (progn
                    (if (not (eq (JR.lexicalField this 'f_animation) _index))
                        (progn
                        (setf (JR.lexicalField this 'f_animation) _index)
                        (return-from jreturn t))
                        (if (= (length (JR.lexicalField this 'f_ANIMATION_NAMES)) 1)
                        (progn
                        (return-from jreturn t))
                        (progn
                        (return-from jreturn nil)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn nil))))
(JR.inheritStatics "GD1GDObjectsFactory_Background" "GDObject")


(defclass GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Background.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD1GDObjectsFactory_Title (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1GDObjectsFactory_Title))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD1GDObjectsFactory_Title.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD1GDObjectsFactory_Title)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Title.jinit_3 this _width _height _name)
    this))

(defun GD1GDObjectsFactory_Title.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD1GDObjectsFactory_Title" "GDObject")


(defclass GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Title.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD1GDObjectsFactory_Instruction1 (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1GDObjectsFactory_Instruction1))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD1GDObjectsFactory_Instruction1.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD1GDObjectsFactory_Instruction1)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Instruction1.jinit_3 this _width _height _name)
    this))

(defun GD1GDObjectsFactory_Instruction1.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(JR.inheritStatics "GD1GDObjectsFactory_Instruction1" "GDObject")


(defclass GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Instruction1.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD1GDObjectsFactory_Instruction2 (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1GDObjectsFactory_Instruction2))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD1GDObjectsFactory_Instruction2.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD1GDObjectsFactory_Instruction2)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Instruction2.jinit_3 this _width _height _name)
    this))

(defun GD1GDObjectsFactory_Instruction2.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD1GDObjectsFactory_Instruction2" "GDObject")


(defclass GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Instruction2.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory" "GDObjectFactory")


;Generic GDObject
(defclass GD1GDObjectsFactory_Instruction1b (GDObject)
  ((f_globals :initform nil)
   (f_stringUtil :initform nil)
   (f_tsUtil :initform nil)))

        
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GD1GDObjectsFactory_Instruction1b))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_reset_0 (JR.lexicalField this 'f_initialVariables)))))

        
(defun GD1GDObjectsFactory_Instruction1b.jnew_3 (_width _height _name)
  (declare (ignorable _width _height _name))
  (let ((this (make-instance 'GD1GDObjectsFactory_Instruction1b)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Instruction1b.jinit_3 this _width _height _name)
    this))

(defun GD1GDObjectsFactory_Instruction1b.jinit_3 (this _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (progn (JR.superInit "GDObject" 4 this _width _height _name (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
        (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
        (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0)) nil)))
  this)
(JR.inheritStatics "GD1GDObjectsFactory_Instruction1b" "GDObject")


(defclass GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory (GDObjectFactory)
  ())

(defun GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory)))
    (JR.rememberOuter this)
    (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jinit_0 this)
    this))

(defun GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jinit_0 (this)
  (JR.superInit "GDObjectFactory" 0 this)
  this)

        
(unless (fboundp 'jm_get_3) (defgeneric jm_get_3 (this p1 p2 p3)))
(defmethod jm_get_3 ((this GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory) _width _height _name)
  (declare (ignorable this _width _height _name))
  (let ()
    (block jreturn
            (return-from jreturn (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Instruction1b.jnew_3 _width _height _name))))))
(JR.inheritStatics "GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory" "GDObjectFactory")


(defvar GD1GDObjectsFactory.jcell_instance :jnone)
(defun GD1GDObjectsFactory.jstatic_instance ()
  (when (eq GD1GDObjectsFactory.jcell_instance :jnone) (setf GD1GDObjectsFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GD1GDObjectsFactory.jcell_instance)
(defun (setf GD1GDObjectsFactory.jstatic_instance) (value) (setf GD1GDObjectsFactory.jcell_instance value))

    
(defun GD1GDObjectsFactory.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (if (eq (GD1GDObjectsFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GD1GDObjectsFactory.jstatic_instance) (GD1GDObjectsFactory.jnew_0))))
        (return-from jreturn (GD1GDObjectsFactory.jstatic_instance)))))

    
(defun GD1GDObjectsFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GD1GDObjectsFactory.jstatic_instance)))))

    
(defun GD1GDObjectsFactory.jnew_0 ()
  (let ((this (make-instance 'GD1GDObjectsFactory)))
    (GD1GDObjectsFactory.jinit_0 this)
    this))

(defun GD1GDObjectsFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pointFactory) (PointFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorUtil) (BasicColorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdBehaviorUtil) (GDBehaviorUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gdUtil) (GDUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameGlobals) (GDGameGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_gdExtensionGDNodes) (GDExtensionGDNodes.jm_getInstance_0))
    (setf (slot-value this 'f_globals) (GD1SpecialAnimationGlobals.jm_getInstance_0))
    (setf (slot-value this 'f_BackgroundGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_TitleGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_TitleGDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_Instruction1GDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Instruction1GDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_Instruction2GDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Instruction2GDObjectClassGDObjectFactory.jnew_0)))
    (setf (slot-value this 'f_Instruction1bGDObjectFactory) (let ((*JR.enclosingInstance* this)) (GD1GDObjectsFactory_Instruction1bGDObjectClassGDObjectFactory.jnew_0)))
  (let ()
    (block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)


(JR.classPackage "GD1GDObjectsFactory" "org.allbinary.game.canvas")

</xsl:text>
</xsl:template>
</xsl:stylesheet>
