{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.audio.music
module MusicService (module MusicService, module BaseMusicService) where

import BaseMusicService hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20)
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
import qualified BaseMusicService

default (Int, Int64, Double)

data MusicService = MusicService
    { header_ :: JavaHeader
    , base :: BaseMusicService.BaseMusicService
    }

instance JavaNull MusicService where
    javaNull = javaNullRecord "MusicService"

instance JavaEquals MusicService where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MusicService where
    (==) = jrecordEquals

instance JavaObjectClass MusicService where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.audio.music.MusicService"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseMusicService.BaseMusicService) a => JavaFieldOf.JFieldOf n MusicService a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO MusicService
newRecord_ = do
    base <- BaseMusicService.newRecord_
    let header_ = base.header_
    let this = MusicService header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: MusicService -> IO ()
initFields_ this = do
    pure ()

new_ :: IO MusicService
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MusicService -> IO ()
init_ this = do
    BaseMusicService.init_ this.base
    initFields_ this


