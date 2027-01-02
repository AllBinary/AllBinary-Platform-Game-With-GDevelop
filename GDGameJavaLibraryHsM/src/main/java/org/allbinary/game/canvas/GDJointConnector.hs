{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDJointConnector where

import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified JavaForEach
import qualified GDInstruction -- same package or java.lang
import qualified GDPhysicsJoints -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDInstructionVariables -- same package or java.lang
import qualified GDPhysicsWorld -- same package or java.lang
import qualified GDInstructionOperands -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data GDJointConnector = GDJointConnector
    { header_ :: JavaHeader
    , joint :: IORef (Int)
    , distance :: IORef (Double)
    , frequency :: IORef (Double)
    , damping :: IORef (Double)
    , breakingForce :: IORef (Double)
    , motor :: IORef (Bool)
    , speed :: IORef (Double)
    , torque :: IORef (Double)
    , limits :: IORef (Bool)
    , lower :: IORef (Double)
    , upper :: IORef (Double)
    }

instance JavaNull GDJointConnector where
    javaNull = javaNullRecord "GDJointConnector"

instance JavaEquals GDJointConnector where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDJointConnector where
    (==) = jrecordEquals

instance JavaObjectClass GDJointConnector where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDJointConnector"

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "joint" GDJointConnector a where
    jfieldOf object = object.joint

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "distance" GDJointConnector a where
    jfieldOf object = object.distance

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "frequency" GDJointConnector a where
    jfieldOf object = object.frequency

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "damping" GDJointConnector a where
    jfieldOf object = object.damping

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "breakingForce" GDJointConnector a where
    jfieldOf object = object.breakingForce

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "motor" GDJointConnector a where
    jfieldOf object = object.motor

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "speed" GDJointConnector a where
    jfieldOf object = object.speed

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "torque" GDJointConnector a where
    jfieldOf object = object.torque

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "limits" GDJointConnector a where
    jfieldOf object = object.limits

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "lower" GDJointConnector a where
    jfieldOf object = object.lower

instance (a ~ (Double)) => JavaFieldOf.JFieldOf "upper" GDJointConnector a where
    jfieldOf object = object.upper

iD :: String
iD = "JointID"

wELD_FREQUENCY :: Double
wELD_FREQUENCY = (30 :: Double)

wELD_DAMPING :: Double
wELD_DAMPING = (1 :: Double)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDJointConnector
newRecord_ = do
    header_ <- newJavaHeader
    joint <- newIORef 0
    distance <- newIORef 0.0
    frequency <- newIORef 0.0
    damping <- newIORef 0.0
    breakingForce <- newIORef 0.0
    motor <- newIORef False
    speed <- newIORef 0.0
    torque <- newIORef 0.0
    limits <- newIORef False
    lower <- newIORef 0.0
    upper <- newIORef 0.0
    let this = GDJointConnector header_ joint distance frequency damping breakingForce motor speed torque limits lower upper
    jregisterLevel header_ this
    jregisterMethod header_ "configure" (\() -> configure_impl this)
    jregisterMethod header_ "create" (\() -> create_impl this)
    jregisterMethod header_ "connect" (\() -> connect_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: GDJointConnector -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDJointConnector
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDJointConnector -> IO ()
init_ this = do
    initFields_ this


configure :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Bool -> Double -> Double -> Bool -> Double -> Double -> IO (())
configure object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = jmethod object_ "configure" (\() -> (configure_impl (javaCast object_ :: GDJointConnector))) () a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

configure_super :: (JavaObjectClass this_) => this_ -> Double -> Double -> Double -> Double -> Bool -> Double -> Double -> Bool -> Double -> Double -> IO (())
configure_super object_ a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 = (configure_impl (javaCast object_ :: GDJointConnector)) a1 a2 a3 a4 a5 a6 a7 a8 a9 a10

configure_impl :: GDJointConnector -> Double -> Double -> Double -> Double -> Bool -> Double -> Double -> Bool -> Double -> Double -> IO (())
configure_impl this !distance !frequency !damping !breakingForce !motor !speed !torque !limits !lower !upper = do
        jset (this).distance (distance)
        jset (this).frequency (frequency)
        jset (this).damping (damping)
        jset (this).breakingForce (breakingForce)
        jset (this).motor (motor)
        jset (this).speed (speed)
        jset (this).torque (torque)
        jset (this).limits (limits)
        jset (this).lower (lower)
        jset (this).upper (upper)
        pure ()


contains :: GDObject.GDObject -> GDObject.GDObject -> IO (Bool)
contains area point = do
        hoisted_N66734 <- (GDObject.angle_j0 area)
        angle <- jpure (((Prelude.fromIntegral hoisted_N66734) * pi / 180))
        cos <- jpure ((Prelude.cos angle))
        sin <- jpure ((Prelude.sin angle))
        hoisted_N66913 <- (GDObject.centerX point)
        hoisted_N66932 <- (GDObject.centerX area)
        dx <- jpure ((Prelude.fromIntegral (jint (hoisted_N66913 - hoisted_N66932))))
        hoisted_N66992 <- (GDObject.centerY point)
        hoisted_N67011 <- (GDObject.centerY area)
        dy <- jpure ((Prelude.fromIntegral (jint (hoisted_N66992 - hoisted_N67011))))
        hoisted_N67142 <- jpure ((jget (area).width))
        jpure ((((Prelude.abs ((dx * cos) + (dy * sin))) <= (((Prelude.fromIntegral hoisted_N67142)) * 0.5)) && ((Prelude.abs ((dy * cos) - (dx * sin))) <= (((Prelude.fromIntegral (jget (area).height))) * 0.5))))


number :: Double -> IO (String)
number !value = do
        jpure ((javaToString value))


-- throws Exception
create :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Bool -> IO (Int)
create object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "create" (\() -> (create_impl (javaCast object_ :: GDJointConnector))) () a1 a2 a3 a4 a5 a6

create_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Bool -> IO (Int)
create_super object_ a1 a2 a3 a4 a5 a6 = (create_impl (javaCast object_ :: GDJointConnector)) a1 a2 a3 a4 a5 a6

create_impl :: GDJointConnector -> GDInstruction.GDInstruction -> String -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> GDGameLayer.GDGameLayer -> Bool -> IO (Int)
create_impl this data_ !operation marker first second !commonAnchor = do
    javaCatchReturn $ do
        a <- jpure ((if commonAnchor then (jget (marker).gdObject) else (jget (first).gdObject)))
        b <- jpure ((if commonAnchor then (jget (marker).gdObject) else (jget (second).gdObject)))
        hoisted_N67679 <- (GDObject.centerX a)
        x1 <- jpure ((javaToString (hoisted_N67679)))
        hoisted_N67753 <- (GDObject.centerY a)
        y1 <- jpure ((javaToString (hoisted_N67753)))
        hoisted_N67827 <- (GDObject.centerX b)
        x2 <- jpure ((javaToString (hoisted_N67827)))
        hoisted_N67901 <- (GDObject.centerY b)
        y2 <- jpure ((javaToString (hoisted_N67901)))
        hoisted_N67984 <- (GDObject.angle_j0 ((jget (second).gdObject)))
        hoisted_N68021 <- (GDObject.angle_j0 ((jget (first).gdObject)))
        angle <- jpure ((javaToString (jint (((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N67984 :: Int))) - ((Prelude.fromIntegral (Prelude.fromIntegral hoisted_N68021 :: Int)))))))
        args <- newIORef =<< jpure (javaNull)
        type_ <- newIORef =<< jpure ("")
        case operation of
            switchValue | switchValue == "CreateRevoluteJoints" -> do
                jset type_ (jforceString ("Physics2::AddRevoluteJointBetweenTwoBodies"))
                hoisted_N68320 <- jpure ((jget (this).limits))
                hoisted_N68368 <- jpure ((jget (this).lower))
                hoisted_N68347 <- (GDJointConnector.number (hoisted_N68368))
                hoisted_N68409 <- jpure ((jget (this).upper))
                hoisted_N68388 <- (GDJointConnector.number (hoisted_N68409))
                hoisted_N68448 <- jpure ((jget (this).motor))
                hoisted_N68486 <- jpure ((jget (this).speed))
                hoisted_N68465 <- (GDJointConnector.number (hoisted_N68486))
                hoisted_N68506 <- (GDJointConnector.number (jget (this).torque))
                jset args ((jarrayFromList ["", "", x1, y1, "", x2, y2, (javaToString hoisted_N68320), angle, hoisted_N68347, hoisted_N68388, (javaToString hoisted_N68448), hoisted_N68465, hoisted_N68506, "no", ""]))
                pure ()
            switchValue | switchValue == "CreateWeldJoints" -> do
                jset type_ (jforceString ("Physics2::AddWeldJoint"))
                hoisted_N68725 <- (GDJointConnector.number (GDJointConnector.wELD_FREQUENCY))
                hoisted_N68768 <- (GDJointConnector.number (GDJointConnector.wELD_DAMPING))
                jset args ((jarrayFromList ["", "", x1, y1, "", x2, y2, angle, hoisted_N68725, hoisted_N68768, "no", ""]))
                pure ()
            switchValue | switchValue == "CreateDistanceJoints" -> do
                jset type_ (jforceString ("Physics2::AddDistanceJoint"))
                hoisted_N69004 <- jpure ((jget (this).distance))
                hoisted_N68983 <- (GDJointConnector.number (hoisted_N69004))
                hoisted_N69045 <- jpure ((jget (this).frequency))
                hoisted_N69024 <- (GDJointConnector.number (hoisted_N69045))
                hoisted_N69065 <- (GDJointConnector.number (jget (this).damping))
                jset args ((jarrayFromList ["", "", x1, y1, "", x2, y2, hoisted_N68983, hoisted_N69024, hoisted_N69065, "no", ""]))
                pure ()
            switchValue | switchValue == "CreateRopeJoints" -> do
                jset type_ (jforceString ("Physics2::AddRopeJoint"))
                hoisted_N69274 <- (GDJointConnector.number (jget (this).distance))
                jset args ((jarrayFromList ["", "", x1, y1, "", x2, y2, hoisted_N69274, "no", ""]))
                pure ()
            _ -> do
                javaReturn ((Prelude.fromIntegral (Prelude.fromIntegral (0) :: Int32) :: Int) :: Int)
        action <- (GDInstruction.new_6 (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).scene) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).game) (jnewArray (0) javaNull) (jget type_) False (jget args))
        (GDPhysicsWorld.connect ((jio (GDInstructionState.physics ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state))))) (jget type_) first second action)


-- throws Exception
connect :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> IO (())
connect object_ a1 a2 a3 a4 = jmethod object_ "connect" (\() -> (connect_impl (javaCast object_ :: GDJointConnector))) () a1 a2 a3 a4

connect_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> IO (())
connect_super object_ a1 a2 a3 a4 = (connect_impl (javaCast object_ :: GDJointConnector)) a1 a2 a3 a4

connect_impl :: GDJointConnector -> GDInstruction.GDInstruction -> String -> GDGameLayer.GDGameLayer -> ArrayList.ArrayList -> IO (())
connect_impl this data_ !operation marker bodies = do
    javaCatchReturn $ do
        when (((jget (this).joint) /= 0) || (jio (GDGameLayer.isDestroyed marker))) $ do
            javaReturn (())
        common <- jpure (((operation == "CreateWeldJoints") || (operation == "CreateRevoluteJoints")))
        first <- newIORef =<< jpure (marker)
        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure (bodies) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \candidate -> javaIteration (pure ()) $ do
            when ((((jget candidate) == (jget first)) || ((jget candidate) == marker)) || (jio (GDGameLayer.isDestroyed ((jget candidate))))) $ do
                throwIO JavaContinue
            when (Prelude.not ((if common then (jio (GDJointConnector.contains (jget ((jget candidate)).gdObject) (jget (marker).gdObject))) else (jio (GDJointConnector.contains (jget (marker).gdObject) (jget ((jget candidate)).gdObject)))))) $ do
                throwIO JavaContinue
            readIORef first >>= \javaGuardValue_ -> if (javaGuardValue_ == marker) then do
                jset first ((jget candidate))
                Control.Monad.void (GDInstruction.link (jget first) marker)
            else do
                assignedValue <- (GDJointConnector.create this data_ operation marker (jget first) (jget candidate) common)
                jset (this).joint (assignedValue)
                readIORef (this).joint >>= \javaGuardValue_ -> when (javaGuardValue_ /= 0) $ do
                    Control.Monad.void (GDInstruction.link (jget candidate) marker)
                    hoisted_N70481 <- jpure ((jget (marker).gdObject))
                    Control.Monad.void (GDInstructionVariables.set ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).variables)) (hoisted_N70481) (GDJointConnector.iD) ((jget (this).joint)))
                throwIO JavaBreak
    pure ()


-- throws Exception
update :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> IO (Bool)
update object_ a1 a2 = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: GDJointConnector))) () a1 a2

update_super :: (JavaObjectClass this_) => this_ -> GDInstruction.GDInstruction -> String -> IO (Bool)
update_super object_ a1 a2 = (update_impl (javaCast object_ :: GDJointConnector)) a1 a2

update_impl :: GDJointConnector -> GDInstruction.GDInstruction -> String -> IO (Bool)
update_impl this data_ !operation = do
    javaCatchReturn $ do
        case operation of
            switchValue | switchValue == "SetBreakingForce" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).breakingForce (assignedValue)
                pure ()
            switchValue | switchValue == "SetEnableMotor" || switchValue == "SetMotorEnabled" -> do
                hoisted_N70988 <- (GDInstruction.p data_ 2)
                assignedValue <- (GDPhysicsJoints.enabled (hoisted_N70988))
                jset (this).motor (assignedValue)
                pure ()
            switchValue | switchValue == "SetMotorStrength" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).torque (assignedValue)
                pure ()
            switchValue | switchValue == "SetMotorSpeed" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).speed (assignedValue)
                pure ()
            switchValue | switchValue == "SetEnableAngleLimits" -> do
                hoisted_N71228 <- (GDInstruction.p data_ 2)
                assignedValue <- (GDPhysicsJoints.enabled (hoisted_N71228))
                jset (this).limits (assignedValue)
                pure ()
            switchValue | switchValue == "SetClockwiseAngleLimit" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).upper (assignedValue)
                pure ()
            switchValue | switchValue == "SetCounterClockwiseAngleLimit" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).lower (assignedValue)
                pure ()
            switchValue | switchValue == "SetFrequency" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).frequency (assignedValue)
                pure ()
            switchValue | switchValue == "SetDampingRatio" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).damping (assignedValue)
                pure ()
            switchValue | switchValue == "SetMaxDistance" -> do
                assignedValue <- (GDInstruction.n data_ 2)
                jset (this).distance (assignedValue)
                pure ()
            switchValue | switchValue == "BreakJointIfNeeded" -> do
                when (((jget (this).joint) > 0) && ((jio (GDPhysicsWorld.reactionForce ((jio (GDInstructionState.physics ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state))))) (jget (this).joint))) >= (jget (this).breakingForce))) $ do
                    Control.Monad.void (GDPhysicsWorld.remove ((jio (GDInstructionState.physics ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state))))) (jget (this).joint))
                    jset (this).joint ((Prelude.negate 1))
                pure ()
            _ -> do
                javaReturn (False :: Bool)
        jpure (True)


-- throws Exception
execute :: GDInstruction.GDInstruction -> String -> JavaArray (GDGameLayer.GDGameLayer) -> Int -> IO (Bool)
execute data_ !type_ picked !index = do
    javaCatchReturn $ do
        operation <- jpure ((Prelude.drop (jint ((jstringLastIndexOf type_ "::") + 2)) type_))
        when (Data.List.isPrefixOf "Create" operation) $ do
            bodies <- (ArrayList.new_)
            hoisted_N72206 <- (GDInstruction.p data_ 1)
            Control.Monad.void (GDInstruction.collect data_ (hoisted_N72206) bodies)
            hoisted_N72269 <- (GDInstruction.p data_ 3)
            Control.Monad.void (GDInstruction.collect data_ (hoisted_N72269) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))
            jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \marker -> javaIteration (pure ()) $ do
                Control.Monad.void (GDJointConnector.connect ((jio (GDInstructionState.jointConnector ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)) (jget marker)))) data_ operation (jget marker) bodies)
            javaReturn (True :: Bool)
        hoisted_N72516 <- (GDInstruction.p data_ 0)
        Control.Monad.void (GDInstruction.collect data_ (hoisted_N72516) (jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection))
        when (index >= 0) $ do
            hoisted_N72618 <- (ArrayList.size ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)))
            javaReturn (((index < hoisted_N72618) && (jio (GDJointConnector.update ((jio (GDInstructionState.jointConnector ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)) (javaCast (jio (ArrayList.get ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) index)) :: GDGameLayer.GDGameLayer)))) data_ operation))) :: Bool)
        jpure (picked) >>= \iterable_ -> jarrayToList iterable_ >>= \elements_ -> forM_ elements_ $ \element_ -> newIORef element_ >>= \marker -> javaIteration (pure ()) $ do
            when (((jget marker) /= javaNull) && (jio (ArrayList.contains ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) (jget marker)))) $ do
                javaReturn =<< (GDJointConnector.update ((jio (GDInstructionState.jointConnector ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)) (jget marker)))) data_ operation)
        jpure ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).selection)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDGameLayer.GDGameLayer) >>= \marker -> javaIteration (pure ()) $ do
            (GDJointConnector.update ((jio (GDInstructionState.jointConnector ((jget (javaCast (data_) :: GDInstructionOperands.GDInstructionOperands).state)) (jget marker)))) data_ operation) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                javaReturn (False :: Bool)
        jpure (True)


