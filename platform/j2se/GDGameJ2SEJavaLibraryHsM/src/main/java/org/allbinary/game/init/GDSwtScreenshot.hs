{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.init
module GDSwtScreenshot (module GDSwtScreenshot, module GDScreenshot) where

import GDScreenshot hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, save, save_super, save_impl)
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
import qualified Runnable -- same package or java.lang
import qualified EclipseImage -- same package or java.lang
import qualified Device -- same package or java.lang
import qualified Resource -- same package or java.lang
import qualified Widget -- same package or java.lang
import qualified Item -- same package or java.lang
import qualified Decorations -- same package or java.lang
import qualified Files -- java.nio.file.Files
import qualified FilePath -- java.nio.file.FilePath
import qualified Paths -- java.nio.file.Paths
import qualified GDScreenshot -- org.allbinary.game.layout.GDScreenshot
import qualified SWT -- org.eclipse.swt.SWT
import qualified ImageData -- org.eclipse.swt.graphics.ImageData
import qualified ImageLoader -- org.eclipse.swt.graphics.ImageLoader
import qualified EclipseDisplay -- org.eclipse.swt.widgets.EclipseDisplay
import qualified DeviceFactory -- org.microemu.device.DeviceFactory
import qualified SwtDeviceDisplay -- org.microemu.device.swt.SwtDeviceDisplay
import qualified SwtMutableImage -- org.microemu.device.swt.SwtMutableImage

default (Int, Int64, Double)

data GDSwtScreenshot = GDSwtScreenshot
    { header_ :: JavaHeader
    , base :: GDScreenshot.GDScreenshot
    }

instance JavaNull GDSwtScreenshot where
    javaNull = javaNullRecord "GDSwtScreenshot"

instance JavaEquals GDSwtScreenshot where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDSwtScreenshot where
    (==) = jrecordEquals

instance JavaObjectClass GDSwtScreenshot where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.init.GDSwtScreenshot"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (GDScreenshot.GDScreenshot) a => JavaFieldOf.JFieldOf n GDSwtScreenshot a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO GDSwtScreenshot
newRecord_ = do
    base <- GDScreenshot.newRecord_
    let header_ = base.header_
    let this = GDSwtScreenshot header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "save" (\() -> save_impl this)
    pure this

initFields_ :: GDSwtScreenshot -> IO ()
initFields_ this = do
    pure ()

new_ :: IO GDSwtScreenshot
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDSwtScreenshot -> IO ()
init_ this = do
    GDScreenshot.init_ this.base
    initFields_ this


-- throws Exception
save :: (JavaObjectClass this_) => this_ -> String -> IO (())
save object_ a1 = jmethod object_ "save" (\() -> (save_impl (javaCast object_ :: GDSwtScreenshot))) () a1

save_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
save_super object_ a1 = (save_impl (javaCast object_ :: GDSwtScreenshot)) a1

save_impl :: GDSwtScreenshot -> String -> IO (())
save_impl this !filename = do
        target <- (FilePath.normalize ((jio (FilePath.toAbsolutePath ((jio (Paths.get filename)))))))
        display <- (EclipseDisplay.getDefault)
        loader <- (ImageLoader.new_)
        Control.Monad.void (EclipseDisplay.syncExec display (jio (jnewInterfaceObject Runnable.registerInterface_ Runnable.fromHeader_ >>= anonymousGDSwtScreenshot0_ this loader)))
        hoisted_N66508 <- (FilePath.getParent target)
        Control.Monad.void (Files.createDirectories (hoisted_N66508))
        hoisted_N66553 <- (FilePath.toString target)
        Control.Monad.void (ImageLoader.save loader (hoisted_N66553) (SWT.iMAGE_PNG))
        pure ()


-- Java anonymous class new Runnable() {...}
anonymousGDSwtScreenshot0_ (this :: GDSwtScreenshot) (loader :: ImageLoader.ImageLoader) (anonymous_ :: Runnable.Runnable) = do
    jregisterMethod (jheaderOf anonymous_) "run" (\() -> anonymousGDSwtScreenshot0_run this loader anonymous_)
    pure anonymous_

anonymousGDSwtScreenshot0_run (this :: GDSwtScreenshot) (loader :: ImageLoader.ImageLoader) (anonymous_ :: Runnable.Runnable) = ( do
                hoisted_N66156 <- (Device.getDeviceDisplay ((jio (DeviceFactory.getDevice))))
                device <- jpure ((javaCast hoisted_N66156 :: SwtDeviceDisplay.SwtDeviceDisplay))
                frame <- (SwtDeviceDisplay.getDisplayImage device)
                when ((frame == javaNull) || (jio (EclipseImage.isDisposed ((jget (frame).image))))) $ do
                    javaThrow ((JavaException "IllegalStateException" "No game frame available"))
                hoisted_N66406 <- (EclipseImage.getImageData ((jget (frame).image)))
                jset (loader).data_ ((jarrayFromList [hoisted_N66406]))
                pure ()
 ) :: IO (())

