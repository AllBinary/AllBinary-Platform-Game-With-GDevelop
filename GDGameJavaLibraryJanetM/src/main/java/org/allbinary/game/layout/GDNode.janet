#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- NullRunnable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/thread/NullRunnable" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(import ../../../../java/lang/Runnable :as Runnable)
(defn- GDNodeStatsFactory/jm_getInstance [& args] (JR/call jfile "./GDNodeStatsFactory" "jm_getInstance" args))

# Java class GDNode
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_reset nil)
(var jm_process nil)
(var jm_processExtensionParams nil)
(var jm_processStats nil)
(var jm_processStatsE nil)
(var jm_processReleased_0 nil)
(var jm_processReleasedStats_0 nil)
(var jm_processGameKey nil)
(var jm_processReleased_1 nil)
(var jm_processKeyAsInteger nil)
(var jm_processReleased_1 nil)
(var jm_processMotion nil)
(var jm_processScrolling nil)
(var jm_processMotionStats nil)
(var jm_processIndex nil)
(var jm_processIndexStats nil)
(var jm_processEnd nil)
(var jm_processIndexEnd nil)
(var jm_processEndStats nil)
(var jm_processCreate nil)
(var jm_processCreateWithGDObject nil)
(var jm_processCreateByName nil)
(var jm_processCreateGD nil)
(var jm_processCreateStats nil)
(var jm_processReleasedStats_1 nil)
(var jm_processGD nil)
(var jm_processGDStats nil)
(var jm_processGDGameLayer nil)
(var jm_processGDObject nil)
(var jm_processSub nil)
(var jm_processMotionSub nil)
(var jm_processArraySub nil)
(var jm_processC nil)
(var jm_getReturnValue nil)
(var jm_getName nil)

    
(set jnew_1 (fn jnew_1 [_name]
    (var this (JR/constructorTable @{:jclass "GDNode" :jname "org.allbinary.game.layout.GDNode" :f_logUtil nil :f_commonStrings nil :f_nodeStatsFactory nil :f_currentRunnable nil :f_matchedForElse false :f_name 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_nodeStatsFactory (GDNodeStatsFactory/jm_getInstance))
    (put this :f_currentRunnable (NullRunnable/jm_getInstance))
    
    
        (set (this :f_name) _name)
        (JR/invoke this :jm_init)
    this))
    
(set jm_init (fn jm_init [this]
    nil))
    
(set jm_reset (fn jm_reset [this]
        (set (this :f_currentRunnable) (NullRunnable/jm_getInstance))))
    
(set jm_process (fn jm_process [this]
        true))
    
(set jm_processExtensionParams (fn jm_processExtensionParams [this _objecArray _intArray _longArray _floatArray]
        true))
    
(set jm_processStats (fn jm_processStats [this]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 2 (this :f_name))))
    
(set jm_processStatsE (fn jm_processStatsE [this]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 3 (this :f_name))))
    
(set jm_processReleased_0 (fn jm_processReleased_0 [this]
        (JR/invoke this :jm_processReleasedStats)
        true))
    
(set jm_processReleasedStats_0 (fn jm_processReleasedStats_0 [this]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 4 (this :f_name))))
    
(set jm_processGameKey (fn jm_processGameKey [this _gameKeyEvent]
        false))
    
(set jm_processReleased_1 (JR/overload jm_processReleased_1 ["Any" "GameKeyEvent" ] (fn  [this _gameKeyEvent]
        false)))
    
(set jm_processKeyAsInteger (fn jm_processKeyAsInteger [this _keyAsInteger]
        false))
    
(set jm_processReleased_1 (JR/overload jm_processReleased_1 ["Any" "Integer" ] (fn  [this _keyAsInteger]
        false)))
    
(set jm_processMotion (fn jm_processMotion [this _motionGestureEvent _lastMotionGestureInput]
        false))
    
(set jm_processScrolling (fn jm_processScrolling [this _motionGestureEvent _lastMotionGestureInput]
        false))
    
(set jm_processMotionStats (fn jm_processMotionStats [this _motionGestureEvent]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 5 (this :f_name))))
    
(set jm_processIndex (fn jm_processIndex [this _index]
        false))
    
(set jm_processIndexStats (fn jm_processIndexStats [this _index]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 6 (this :f_name))))
    
(set jm_processEnd (fn jm_processEnd [this]
    nil))
    
(set jm_processIndexEnd (fn jm_processIndexEnd [this _index _createIndex]
    nil))
    
(set jm_processEndStats (fn jm_processEndStats [this]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 7 (this :f_name))))
    
(set jm_processCreate (fn jm_processCreate [this]
        (if true
            (do
            (error (JR/newException "RuntimeException"))))
        true))
    
(set jm_processCreateWithGDObject (fn jm_processCreateWithGDObject [this _gdObject]
        (if true
            (do
            (error (JR/newException "RuntimeException"))))
        true))
    
(set jm_processCreateByName (fn jm_processCreateByName [this _gdObject _createString _createIndex]
        (if true
            (do
            (error (JR/newException "RuntimeException"))))
        true))
    
(set jm_processCreateGD (fn jm_processCreateGD [this _gameLayerArray]
        (if true
            (do
            (error (JR/newException "RuntimeException"))))
        true))
    
(set jm_processCreateStats (fn jm_processCreateStats [this _gdObject]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 10 (this :f_name))))
    
(set jm_processReleasedStats_1 (fn jm_processReleasedStats_1 [this _gdObject]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 11 (this :f_name))))
    
(set jm_processGD (fn jm_processGD [this _gameLayerArray]
        (JR/invoke this :jm_processGDStats _gameLayerArray)
        false))
    
(set jm_processGDStats (fn jm_processGDStats [this _gameLayerArray]
        (JR/invoke (this :f_nodeStatsFactory) :jm_push 14 (this :f_name))))
    
(set jm_processGDGameLayer (fn jm_processGDGameLayer [this _gameLayer _x _y]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processGDObject (fn jm_processGDObject [this _gdObject _x _y]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processSub (fn jm_processSub [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processMotionSub (fn jm_processMotionSub [this _motionGestureEvent _lastMotionGestureInput]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processArraySub (fn jm_processArraySub [this _gameLayerArray]
        (error (JR/newException "RuntimeException"))))
    
(set jm_processC (fn jm_processC [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getReturnValue (fn jm_getReturnValue [this]
        ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))

(set jproto @{:java-type "GDNode" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_reset jm_reset :jm_reset_0 jm_reset :jm_process jm_process :jm_process_0 jm_process :jm_processExtensionParams jm_processExtensionParams :jm_processExtensionParams_4 jm_processExtensionParams :jm_processStats jm_processStats :jm_processStats_0 jm_processStats :jm_processStatsE jm_processStatsE :jm_processStatsE_0 jm_processStatsE :jm_processReleased_0 jm_processReleased_0 :jm_processReleasedStats_0 jm_processReleasedStats_0 :jm_processGameKey jm_processGameKey :types_jm_processGameKey_1 ["Any" "GameKeyEvent" ]  :jm_processGameKey_1 jm_processGameKey :jm_processReleased_1 jm_processReleased_1 :jm_processKeyAsInteger jm_processKeyAsInteger :types_jm_processKeyAsInteger_1 ["Any" "Integer" ]  :jm_processKeyAsInteger_1 jm_processKeyAsInteger :jm_processReleased_1 jm_processReleased_1 :jm_processMotion jm_processMotion :types_jm_processMotion_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processMotion_2 jm_processMotion :jm_processScrolling jm_processScrolling :types_jm_processScrolling_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processScrolling_2 jm_processScrolling :jm_processMotionStats jm_processMotionStats :types_jm_processMotionStats_1 ["Any" "MotionGestureEvent" ]  :jm_processMotionStats_1 jm_processMotionStats :jm_processIndex jm_processIndex :jm_processIndex_1 jm_processIndex :jm_processIndexStats jm_processIndexStats :jm_processIndexStats_1 jm_processIndexStats :jm_processEnd jm_processEnd :jm_processEnd_0 jm_processEnd :jm_processIndexEnd jm_processIndexEnd :jm_processIndexEnd_2 jm_processIndexEnd :jm_processEndStats jm_processEndStats :jm_processEndStats_0 jm_processEndStats :jm_processCreate jm_processCreate :jm_processCreate_0 jm_processCreate :jm_processCreateWithGDObject jm_processCreateWithGDObject :types_jm_processCreateWithGDObject_1 ["Any" "GDObject" ]  :jm_processCreateWithGDObject_1 jm_processCreateWithGDObject :jm_processCreateByName jm_processCreateByName :types_jm_processCreateByName_3 ["Any" "GDObject" "String" "INT" ]  :jm_processCreateByName_3 jm_processCreateByName :jm_processCreateGD jm_processCreateGD :jm_processCreateGD_1 jm_processCreateGD :jm_processCreateStats jm_processCreateStats :types_jm_processCreateStats_1 ["Any" "GDObject" ]  :jm_processCreateStats_1 jm_processCreateStats :jm_processReleasedStats_1 jm_processReleasedStats_1 :types_jm_processReleasedStats_1 ["Any" "GDObject" ]  :jm_processGD jm_processGD :jm_processGD_1 jm_processGD :jm_processGDStats jm_processGDStats :jm_processGDStats_1 jm_processGDStats :jm_processGDGameLayer jm_processGDGameLayer :types_jm_processGDGameLayer_3 ["Any" "GDGameLayer" "INT" "INT" ]  :jm_processGDGameLayer_3 jm_processGDGameLayer :jm_processGDObject jm_processGDObject :types_jm_processGDObject_3 ["Any" "GDObject" "INT" "INT" ]  :jm_processGDObject_3 jm_processGDObject :jm_processSub jm_processSub :jm_processSub_0 jm_processSub :jm_processMotionSub jm_processMotionSub :types_jm_processMotionSub_2 ["Any" "MotionGestureEvent" "MotionGestureInput" ]  :jm_processMotionSub_2 jm_processMotionSub :jm_processArraySub jm_processArraySub :jm_processArraySub_1 jm_processArraySub :jm_processC jm_processC :jm_processC_0 jm_processC :jm_getReturnValue jm_getReturnValue :jm_getReturnValue_0 jm_getReturnValue :jm_getName jm_getName :jm_getName_0 jm_getName})


