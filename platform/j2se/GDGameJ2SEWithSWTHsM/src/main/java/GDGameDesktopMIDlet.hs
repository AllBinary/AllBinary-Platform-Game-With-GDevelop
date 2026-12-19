{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
module GDGameDesktopMIDlet (module GDGameDesktopMIDlet, module GDGameMIDlet) where

import GDGameMIDlet hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, init, init_super, init_impl, stopAll, stopAll_super, stopAll_impl, mouseClicked, mouseClicked_super, mouseClicked_impl, mousePressed, mousePressed_super, mousePressed_impl, mouseReleased, mouseReleased_super, mouseReleased_impl, mouseMoved, mouseMoved_super, mouseMoved_impl, mouseDragged, mouseDragged_super, mouseDragged_impl, mouseWheelMoved, mouseWheelMoved_super, mouseWheelMoved_impl, dEVICE_ID, motionRecognizer, dragged)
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
import qualified Class -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified GameConfiguration -- same package or java.lang
import qualified ClientInformationFactory -- same package or java.lang
import qualified MotionGestureRecognizer -- same package or java.lang
import qualified SpecialDemoGameMidlet -- same package or java.lang
import qualified DemoGameMidlet -- same package or java.lang
import qualified GameMidlet -- same package or java.lang
import qualified ProgressMidlet -- same package or java.lang
import qualified AllBinaryMidlet -- same package or java.lang
import qualified BasicEventHandler -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified MyCanvas -- same package or java.lang
import qualified GameInput -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified PaintableForm -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified GDGameSoftwareInfo -- org.allbinary.game.canvas.GDGameSoftwareInfo
import qualified GameConfigurationCentral -- org.allbinary.game.configuration.GameConfigurationCentral
import qualified Features -- org.allbinary.game.configuration.feature.Features
import qualified GameFeatureFactory -- org.allbinary.game.configuration.feature.GameFeatureFactory
import qualified GraphicsFeatureFactory -- org.allbinary.game.configuration.feature.GraphicsFeatureFactory
import qualified InputFeatureFactory -- org.allbinary.game.configuration.feature.InputFeatureFactory
import qualified SensorFeatureFactory -- org.allbinary.game.configuration.feature.SensorFeatureFactory
import qualified AllMotionRecognizer -- org.allbinary.input.motion.AllMotionRecognizer
import qualified BasicMotionGesturesHandler -- org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
import qualified GDGameMotionGestureListener -- org.allbinary.input.motion.gesture.observer.GDGameMotionGestureListener
import qualified MotionGestureReceiveInterfaceFactory -- org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified EarlySoundsFactory -- org.allbinary.media.audio.EarlySoundsFactory
import qualified Sounds -- org.allbinary.media.audio.Sounds
import qualified DefaultGameInitializationListener -- org.allbinary.game.init.DefaultGameInitializationListener
import qualified GameMotionGestureListener -- org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
import qualified GDGameClientInformationInterfaceFactory -- org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory
import qualified GDGameSoundsFactory -- org.allbinary.media.audio.GDGameSoundsFactory
import qualified MidletJOGLInterface -- org.microemu.app.MidletJOGLInterface
import qualified GDGameMIDlet -- org.allbinary.game.GDGameMIDlet

default (Int, Int64, Double)

-- implements MidletJOGLInterface
data GDGameDesktopMIDlet = GDGameDesktopMIDlet
    { header_ :: JavaHeader
    , base :: GDGameMIDlet.GDGameMIDlet
    , dEVICE_ID :: IORef (Int)
    , motionRecognizer :: IORef (AllMotionRecognizer.AllMotionRecognizer)
    , dragged :: IORef (Bool)
    }

instance JavaNull GDGameDesktopMIDlet where
    javaNull = javaNullRecord "GDGameDesktopMIDlet"

instance JavaEquals GDGameDesktopMIDlet where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDGameDesktopMIDlet where
    (==) = jrecordEquals

instance JavaObjectClass GDGameDesktopMIDlet where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDGameMIDlet.GDGameMIDlet) a => JavaFieldOf.JFieldOf n GDGameDesktopMIDlet a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "dEVICE_ID" GDGameDesktopMIDlet a where
    jfieldOf object = object.dEVICE_ID

instance (a ~ (AllMotionRecognizer.AllMotionRecognizer)) => JavaFieldOf.JFieldOf "motionRecognizer" GDGameDesktopMIDlet a where
    jfieldOf object = object.motionRecognizer

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "dragged" GDGameDesktopMIDlet a where
    jfieldOf object = object.dragged

newRecord_ :: IO GDGameDesktopMIDlet
newRecord_ = do
    base <- GDGameMIDlet.newRecord_
    let header_ = base.header_
    dEVICE_ID <- newIORef 0
    motionRecognizer <- newIORef javaNull
    dragged <- newIORef False
    let this = GDGameDesktopMIDlet header_ base dEVICE_ID motionRecognizer dragged
    jregisterLevel header_ this
    MidletJOGLInterface.registerInterface_ header_
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "stopAll" (\() -> stopAll_impl this)
    jregisterMethod header_ "mouseClicked" (\() -> mouseClicked_impl this)
    jregisterMethod header_ "mousePressed" (\() -> mousePressed_impl this)
    jregisterMethod header_ "mouseReleased" (\() -> mouseReleased_impl this)
    jregisterMethod header_ "mouseMoved" (\() -> mouseMoved_impl this)
    jregisterMethod header_ "mouseDragged" (\() -> mouseDragged_impl this)
    jregisterMethod header_ "mouseWheelMoved" (\() -> mouseWheelMoved_impl this)
    pure this

initFields_ :: GDGameDesktopMIDlet -> IO ()
initFields_ this = do
    jset this.dEVICE_ID (0)
    jset this.motionRecognizer =<< (AllMotionRecognizer.new_)
    jset this.dragged (False)
    pure ()

new_ :: IO GDGameDesktopMIDlet
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDGameDesktopMIDlet -> IO ()
init_ this = do
        GDGameMIDlet.init_1 this.base (jio (GDGameClientInformationInterfaceFactory.getFactoryInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (GDGameSoftwareInfo.setTempClientInformation (jio (ClientInformationFactory.getInstance ((jio (GDGameClientInformationInterfaceFactory.getFactoryInstance))))))
        motionGesturesHandler <- (MotionGestureRecognizer.getMotionGesturesHandler ((jio (AllMotionRecognizer.getMotionGestureRecognizer ((jget (this).motionRecognizer))))))
        Control.Monad.void (BasicMotionGesturesHandler.addListenerInterface motionGesturesHandler (javaCast (jio (GameMotionGestureListener.new_1 (jio (MotionGestureReceiveInterfaceFactory.getInstance))))))
        Control.Monad.void (BasicMotionGesturesHandler.addListenerInterface motionGesturesHandler (javaCast (jio (GDGameMotionGestureListener.new_))))
        Control.Monad.void (DefaultGameInitializationListener.new_)
        pure ()


init :: (JavaObjectClass this_) => this_ -> IO (())
init object_ = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: GDGameDesktopMIDlet))) ()

init_super :: (JavaObjectClass this_) => this_ -> IO (())
init_super object_ = (init_impl (javaCast object_ :: GDGameDesktopMIDlet))

init_impl :: GDGameDesktopMIDlet -> IO (())
init_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            logUtil <- (LogUtil.getInstance)
            Control.Monad.void (LogUtil.putF logUtil (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
            Control.Monad.void (ResourceUtil.setClassLoader ((jio (ResourceUtil.getInstance))) (jio (Class.getClassLoader ((jio (jobjectGetClass this))))))
            features <- (Features.getInstance)
            gameFeatureFactory <- (GameFeatureFactory.getInstance)
            inputFeatureFactory <- (InputFeatureFactory.getInstance)
            graphicsFeatureFactory <- (GraphicsFeatureFactory.getInstance)
            sensorFeatureFactory <- (SensorFeatureFactory.getInstance)
            Control.Monad.void (Features.removeDefault features (javaCast (jget (sensorFeatureFactory).oRIENTATION_SENSORS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (sensorFeatureFactory).nO_ORIENTATION)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (graphicsFeatureFactory).iMAGE_GRAPHICS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (graphicsFeatureFactory).sPRITE_FULL_GRAPHICS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (gameFeatureFactory).hEALTH_BARS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (gameFeatureFactory).dAMAGE_FLOATERS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (gameFeatureFactory).dROPPED_ITEMS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (gameFeatureFactory).sOUND)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (inputFeatureFactory).mULTI_KEY_PRESS)))
            Control.Monad.void (Features.addDefault features (javaCast (jget (inputFeatureFactory).rEMOVE_DUPLICATE_KEY_PRESSES)))
            gameConfigurationCentral <- (GameConfigurationCentral.getInstance)
            smallIntegerSingletonFactory <- (SmallIntegerSingletonFactory.getInstance)
            Control.Monad.void (GameConfiguration.setDefaultValue ((jget (gameConfigurationCentral).vIBRATION)) (jio (SmallIntegerSingletonFactory.getAt smallIntegerSingletonFactory 0)))
            Control.Monad.void (GameConfiguration.setDefault ((jget (gameConfigurationCentral).vIBRATION)))
            Control.Monad.void (GameConfiguration.setDefaultValue ((jget (gameConfigurationCentral).sPEED_CHALLENGE_LEVEL)) (jio (SmallIntegerSingletonFactory.getAt smallIntegerSingletonFactory 4)))
            Control.Monad.void (GameConfiguration.setDefault ((jget (gameConfigurationCentral).sPEED_CHALLENGE_LEVEL)))
            Control.Monad.void (GameConfiguration.setDefaultValue ((jget (gameConfigurationCentral).sPEED)) (jio (SmallIntegerSingletonFactory.getAt smallIntegerSingletonFactory 9)))
            Control.Monad.void (GameConfiguration.setDefault ((jget (gameConfigurationCentral).sPEED)))
            Control.Monad.void (GameConfiguration.setDefaultValue ((jget (gameConfigurationCentral).pLAYER_INPUT_WAIT)) (jio (SmallIntegerSingletonFactory.getAt smallIntegerSingletonFactory 0)))
            Control.Monad.void (GameConfiguration.setDefault ((jget (gameConfigurationCentral).pLAYER_INPUT_WAIT)))
            Control.Monad.void (GameConfiguration.setDefaultValue ((jget (gameConfigurationCentral).sCALE)) (jio (SmallIntegerSingletonFactory.getAt smallIntegerSingletonFactory 3)))
            Control.Monad.void (GameConfiguration.setDefault ((jget (gameConfigurationCentral).sCALE)))
        pure ()


stopAll :: (JavaObjectClass this_) => this_ -> IO (())
stopAll object_ = jmethod object_ "stopAll" (\() -> (stopAll_impl (javaCast object_ :: GDGameDesktopMIDlet))) ()

stopAll_super :: (JavaObjectClass this_) => this_ -> IO (())
stopAll_super object_ = (stopAll_impl (javaCast object_ :: GDGameDesktopMIDlet))

stopAll_impl :: GDGameDesktopMIDlet -> IO (())
stopAll_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "stopAll" e)
            ) $ do
            Control.Monad.void (Sounds.stopAll ((jio (Sounds.new_1 (javaCast (jio (EarlySoundsFactory.getInstance)))))))
            Control.Monad.void (Sounds.stopAll ((jio (Sounds.new_1 (jio (GDGameSoundsFactory.getInstance))))))
        pure ()


mouseClicked :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseClicked object_ a1 a2 a3 = jmethod object_ "mouseClicked" (\() -> (mouseClicked_impl (javaCast object_ :: GDGameDesktopMIDlet))) () a1 a2 a3

mouseClicked_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseClicked_super object_ a1 a2 a3 = (mouseClicked_impl (javaCast object_ :: GDGameDesktopMIDlet)) a1 a2 a3

mouseClicked_impl :: GDGameDesktopMIDlet -> Int -> Int -> Int -> IO (())
mouseClicked_impl this x y button = do
        pure ()


mousePressed :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mousePressed object_ a1 a2 a3 = jmethod object_ "mousePressed" (\() -> (mousePressed_impl (javaCast object_ :: GDGameDesktopMIDlet))) () a1 a2 a3

mousePressed_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mousePressed_super object_ a1 a2 a3 = (mousePressed_impl (javaCast object_ :: GDGameDesktopMIDlet)) a1 a2 a3

mousePressed_impl :: GDGameDesktopMIDlet -> Int -> Int -> Int -> IO (())
mousePressed_impl this x y button = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "mousePressed" e)
            ) $ do
            Control.Monad.void (AllMotionRecognizer.processStartMotionEvent ((jget (this).motionRecognizer)) x y (jget (this).dEVICE_ID) button)
        pure ()


mouseReleased :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseReleased object_ a1 a2 a3 = jmethod object_ "mouseReleased" (\() -> (mouseReleased_impl (javaCast object_ :: GDGameDesktopMIDlet))) () a1 a2 a3

mouseReleased_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseReleased_super object_ a1 a2 a3 = (mouseReleased_impl (javaCast object_ :: GDGameDesktopMIDlet)) a1 a2 a3

mouseReleased_impl :: GDGameDesktopMIDlet -> Int -> Int -> Int -> IO (())
mouseReleased_impl this x y button = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "mouseReleased" e)
            ) $ do
            jset (this).dragged (False)
            Control.Monad.void (AllMotionRecognizer.processEndMotionEvent ((jget (this).motionRecognizer)) x y (jget (this).dEVICE_ID) button)
        pure ()


-- Java instance initializer: call this from init_
instanceInit_ this = do
        pure ()
        pure ()


-- Java instance initializer: call this from init_
instanceInit_ this = do
        pure ()
        pure ()


mouseMoved :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseMoved object_ a1 a2 a3 = jmethod object_ "mouseMoved" (\() -> (mouseMoved_impl (javaCast object_ :: GDGameDesktopMIDlet))) () a1 a2 a3

mouseMoved_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseMoved_super object_ a1 a2 a3 = (mouseMoved_impl (javaCast object_ :: GDGameDesktopMIDlet)) a1 a2 a3

mouseMoved_impl :: GDGameDesktopMIDlet -> Int -> Int -> Int -> IO (())
mouseMoved_impl this x y button = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "mouseMoved" e)
            ) $ do
            readIORef (this).dragged >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (AllMotionRecognizer.processDraggedMotionEvent ((jget (this).motionRecognizer)) x y (jget (this).dEVICE_ID) button)
            else do
                Control.Monad.void (AllMotionRecognizer.processMovedMotionEvent ((jget (this).motionRecognizer)) x y (jget (this).dEVICE_ID) button)
        pure ()


mouseDragged :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseDragged object_ a1 a2 a3 = jmethod object_ "mouseDragged" (\() -> (mouseDragged_impl (javaCast object_ :: GDGameDesktopMIDlet))) () a1 a2 a3

mouseDragged_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseDragged_super object_ a1 a2 a3 = (mouseDragged_impl (javaCast object_ :: GDGameDesktopMIDlet)) a1 a2 a3

mouseDragged_impl :: GDGameDesktopMIDlet -> Int -> Int -> Int -> IO (())
mouseDragged_impl this x y button = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "mouseDragged" e)
            ) $ do
            jset (this).dragged (True)
            Control.Monad.void (AllMotionRecognizer.processDraggedMotionEvent ((jget (this).motionRecognizer)) x y (jget (this).dEVICE_ID) button)
        pure ()


mouseWheelMoved :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseWheelMoved object_ a1 a2 a3 = jmethod object_ "mouseWheelMoved" (\() -> (mouseWheelMoved_impl (javaCast object_ :: GDGameDesktopMIDlet))) () a1 a2 a3

mouseWheelMoved_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> Int -> IO (())
mouseWheelMoved_super object_ a1 a2 a3 = (mouseWheelMoved_impl (javaCast object_ :: GDGameDesktopMIDlet)) a1 a2 a3

mouseWheelMoved_impl :: GDGameDesktopMIDlet -> Int -> Int -> Int -> IO (())
mouseWheelMoved_impl this x y button = do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "mouseWheelMoved" e)
            ) $ do
            Control.Monad.void (AllMotionRecognizer.processScrolledMotionEvent ((jget (this).motionRecognizer)) x y (jget (this).dEVICE_ID) button)
        pure ()


