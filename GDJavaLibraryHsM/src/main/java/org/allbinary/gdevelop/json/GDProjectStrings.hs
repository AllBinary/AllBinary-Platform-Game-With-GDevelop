{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- GDevelop to AllBinary Core 
-- Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
-- reserved. This project is released under the MIT License.  
-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
module GDProjectStrings where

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

default (Int, Int64, Double)

data GDProjectStrings = GDProjectStrings
    { header_ :: JavaHeader
    , gAME :: IORef (String)
    , gD_VERSION :: IORef (String)
    , mAJOR :: IORef (String)
    , mINOR :: IORef (String)
    , bUILD :: IORef (String)
    , rEVISION :: IORef (String)
    , pROPERTIES :: IORef (String)
    , nAME :: IORef (String)
    , vERSION :: IORef (String)
    , wINDOW_WIDTH :: IORef (String)
    , wINDOW_HEIGHT :: IORef (String)
    , mAX_FPS :: IORef (String)
    , mIN_FPS :: IORef (String)
    , vERTICAL_SYNC :: IORef (String)
    , sCALE_MODE :: IORef (String)
    , aDAPT_GAME_RESOLUTION_AT_RUNTIME :: IORef (String)
    , sIZE_ON_STARTUP_MODE :: IORef (String)
    , pROJECT_UUID :: IORef (String)
    , aUTHOR :: IORef (String)
    , pACKAGE_NAME :: IORef (String)
    , oRIENTATION :: IORef (String)
    , fOLDER_PROJECT :: IORef (String)
    , lATEST_COMPILATION_DIRECTORY :: IORef (String)
    , pLATFORM_SPECIFIC_ASSETS :: IORef (String)
    , lOADING_SCREEN :: IORef (String)
    , uSE_EXTERNAL_SOURCE_FILES :: IORef (String)
    , uSE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER :: IORef (String)
    , eXTENSION_PROPERTIES :: IORef (String)
    , aD_MOB_APP_ID :: IORef (String)
    , cURRENT_PLATFORM :: IORef (String)
    , pLATFORMS :: IORef (String)
    , oBJECT_GROUPS :: IORef (String)
    , rESOURCES :: IORef (String)
    , oBJECTS :: IORef (String)
    , vARIABLES :: IORef (String)
    , lAYOUTS :: IORef (String)
    , eXTERNAL_EVENTS :: IORef (String)
    , eVENTS_FUNCTIONS_EXTENSIONS :: IORef (String)
    , eXTERNAL_LAYOUTS :: IORef (String)
    , eXTERNAL_SOURCE_FILES :: IORef (String)
    , aCTIONS :: IORef (String)
    , tYPE :: IORef (String)
    , vALUE :: IORef (String)
    , pARAMETERS :: IORef (String)
    , pLAY_SOUND :: IORef (String)
    , pLAY_SOUND_CANAL :: IORef (String)
    , dEFAULT :: IORef (String)
    , tAGS :: IORef (String)
    , eFFECTS :: IORef (String)
    , bEHAVIORS :: IORef (String)
    , cOLOR :: IORef (String)
    , r :: IORef (String)
    , g :: IORef (String)
    , g_V :: IORef (String)
    , b :: IORef (String)
    , tEXT_R :: IORef (String)
    , tEXT_G :: IORef (String)
    , tEXT_B :: IORef (String)
    , cOLOR_R :: IORef (String)
    , cOLOR_G :: IORef (String)
    , cOLOR_B :: IORef (String)
    , cOMMENT :: IORef (String)
    , cOMMENT2 :: IORef (String)
    , tITLE :: IORef (String)
    , mANGLED_NAME :: IORef (String)
    , gRID :: IORef (String)
    , gRID_ALPHA :: IORef (String)
    , gRID_COLOR :: IORef (String)
    , gRID_HEIGHT :: IORef (String)
    , gRID_OFFSET_X :: IORef (String)
    , gRID_OFFSET_Y :: IORef (String)
    , gRID_TYPE :: IORef (String)
    , gRID_WIDTH :: IORef (String)
    , sNAP :: IORef (String)
    , wINDOW_MASK :: IORef (String)
    , zOOM_FACTOR :: IORef (String)
    , sTANDARD_SORT_METHOD :: IORef (String)
    , sTOP_SOUNDS_ON_STARTUP :: IORef (String)
    , dISABLE_INPUT_WHEN_NOT_FOCUSED :: IORef (String)
    , eDITOR_SETTINGS :: IORef (String)
    , eVENTS :: IORef (String)
    , iNSTANCES :: IORef (String)
    , lAYERS :: IORef (String)
    , vISIBILITY :: IORef (String)
    , iS_LIGHTING_LAYER :: IORef (String)
    , fOLLOW_BASE_LAYER_CAMERA :: IORef (String)
    , aMBIENT_LIGHT_COLOR_R :: IORef (String)
    , aMBIENT_LIGHT_COLOR_G :: IORef (String)
    , aMBIENT_LIGHT_COLOR_B :: IORef (String)
    , cAMERAS :: IORef (String)
    , dEFAULT_SIZE :: IORef (String)
    , dEFAULT_VIEWPORT :: IORef (String)
    , wIDTH :: IORef (String)
    , hEIGHT :: IORef (String)
    , vIEWPORT_LEFT :: IORef (String)
    , vIEWPORT_TOP :: IORef (String)
    , vIEWPORT_RIGHT :: IORef (String)
    , vIEWPORT_BOTTOM :: IORef (String)
    , bEHAVIORS_SHARED_DATA :: IORef (String)
    , x :: IORef (String)
    , y :: IORef (String)
    , aNGLE :: IORef (String)
    , z_ORDER :: IORef (String)
    , lAYER :: IORef (String)
    , cUSTOM_SIZE :: IORef (String)
    , pERSISTED_UUID :: IORef (String)
    , iNITIAL_VARIABLE :: IORef (String)
    , nUMBER_PROPERTIES :: IORef (String)
    , sTRING_PROPERTIES :: IORef (String)
    , cHILDREN :: IORef (String)
    , iTERABLE_VARIABLE_NAME :: IORef (String)
    , vALUE_ITERATOR_VARIABLE_NAME :: IORef (String)
    , kEY_ITERATOR_VARIABLE_NAME :: IORef (String)
    , cONDITIIONS :: IORef (String)
    , sOURCE :: IORef (String)
    , cREATION_TIME :: IORef (String)
    , rEPEAT_EXPRESSION :: IORef (String)
    , tARGET :: IORef (String)
    , iNCLUDE :: IORef (String)
    , iNCLUDE_CONFIG :: IORef (String)
    , eVENTS_GROUP :: IORef (String)
    , iNFINITE_LOOP_WARNING :: IORef (String)
    , wHILE_CONDITIONS :: IORef (String)
    , eFFECT_TYPE :: IORef (String)
    , dOUBLE_PARAMETERS :: IORef (String)
    , sTRING_PARAMETERS :: IORef (String)
    , bOOLEAN_PARAMETERS :: IORef (String)
    , aSSOCIATED_LAYOUT :: IORef (String)
    , rESOURCE_FOLDERS :: IORef (String)
    , mETADATA :: IORef (String)
    , oRIGIN :: IORef (String)
    , iDENTIFIER :: IORef (String)
    , uSER_ADDED :: IORef (String)
    , fILE :: IORef (String)
    , dISABLE_PRELOAD :: IORef (String)
    , pRELOAD_AS_MUSIC :: IORef (String)
    , pRELOAD_AS_SOUND :: IORef (String)
    , aLWAYS_LOADED :: IORef (String)
    , sMOOTHED :: IORef (String)
    , tEXTURE :: IORef (String)
    , aNIMATIONS :: IORef (String)
    , uSE_MULTIPLE_DIRECTIONS :: IORef (String)
    , cONTENT :: IORef (String)
    , tILEMAP_JSON_FILE :: IORef (String)
    , tILESET_JSON_FILE :: IORef (String)
    , tILEMAP_ATLAS_IMAGE :: IORef (String)
    , dISPLAY_MODE :: IORef (String)
    , lAYER_INDEX :: IORef (String)
    , lEVEL_INDEX :: IORef (String)
    , aNIMATION_SPEED_SCALE :: IORef (String)
    , aNIMATION_FPS :: IORef (String)
    , dIRECTIONS :: IORef (String)
    , lOOPING :: IORef (String)
    , tIME_BETWEEN_FRAMES :: IORef (String)
    , hAS_CUSTOM_COLLISION_MASK :: IORef (String)
    , iMAGE :: IORef (String)
    , pOINTS :: IORef (String)
    , oRIGIN_POINTS :: IORef (String)
    , cENTER_POINTS :: IORef (String)
    , cUSTOM_COLLISION_MASK :: IORef (String)
    , sPRITE :: IORef (String)
    , sPRITES :: IORef (String)
    , aUTOMATIC :: IORef (String)
    }

instance JavaNull GDProjectStrings where
    javaNull = javaNullRecord "GDProjectStrings"

instance JavaEquals GDProjectStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDProjectStrings where
    (==) = jrecordEquals

instance JavaObjectClass GDProjectStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.gdevelop.json.GDProjectStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gAME" GDProjectStrings a where
    jfieldOf object = object.gAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gD_VERSION" GDProjectStrings a where
    jfieldOf object = object.gD_VERSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mAJOR" GDProjectStrings a where
    jfieldOf object = object.mAJOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mINOR" GDProjectStrings a where
    jfieldOf object = object.mINOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bUILD" GDProjectStrings a where
    jfieldOf object = object.bUILD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rEVISION" GDProjectStrings a where
    jfieldOf object = object.rEVISION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pROPERTIES" GDProjectStrings a where
    jfieldOf object = object.pROPERTIES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nAME" GDProjectStrings a where
    jfieldOf object = object.nAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vERSION" GDProjectStrings a where
    jfieldOf object = object.vERSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wINDOW_WIDTH" GDProjectStrings a where
    jfieldOf object = object.wINDOW_WIDTH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wINDOW_HEIGHT" GDProjectStrings a where
    jfieldOf object = object.wINDOW_HEIGHT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mAX_FPS" GDProjectStrings a where
    jfieldOf object = object.mAX_FPS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mIN_FPS" GDProjectStrings a where
    jfieldOf object = object.mIN_FPS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vERTICAL_SYNC" GDProjectStrings a where
    jfieldOf object = object.vERTICAL_SYNC

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCALE_MODE" GDProjectStrings a where
    jfieldOf object = object.sCALE_MODE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDAPT_GAME_RESOLUTION_AT_RUNTIME" GDProjectStrings a where
    jfieldOf object = object.aDAPT_GAME_RESOLUTION_AT_RUNTIME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sIZE_ON_STARTUP_MODE" GDProjectStrings a where
    jfieldOf object = object.sIZE_ON_STARTUP_MODE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pROJECT_UUID" GDProjectStrings a where
    jfieldOf object = object.pROJECT_UUID

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aUTHOR" GDProjectStrings a where
    jfieldOf object = object.aUTHOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pACKAGE_NAME" GDProjectStrings a where
    jfieldOf object = object.pACKAGE_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oRIENTATION" GDProjectStrings a where
    jfieldOf object = object.oRIENTATION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fOLDER_PROJECT" GDProjectStrings a where
    jfieldOf object = object.fOLDER_PROJECT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lATEST_COMPILATION_DIRECTORY" GDProjectStrings a where
    jfieldOf object = object.lATEST_COMPILATION_DIRECTORY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pLATFORM_SPECIFIC_ASSETS" GDProjectStrings a where
    jfieldOf object = object.pLATFORM_SPECIFIC_ASSETS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOADING_SCREEN" GDProjectStrings a where
    jfieldOf object = object.lOADING_SCREEN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uSE_EXTERNAL_SOURCE_FILES" GDProjectStrings a where
    jfieldOf object = object.uSE_EXTERNAL_SOURCE_FILES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uSE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER" GDProjectStrings a where
    jfieldOf object = object.uSE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXTENSION_PROPERTIES" GDProjectStrings a where
    jfieldOf object = object.eXTENSION_PROPERTIES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aD_MOB_APP_ID" GDProjectStrings a where
    jfieldOf object = object.aD_MOB_APP_ID

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cURRENT_PLATFORM" GDProjectStrings a where
    jfieldOf object = object.cURRENT_PLATFORM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pLATFORMS" GDProjectStrings a where
    jfieldOf object = object.pLATFORMS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_GROUPS" GDProjectStrings a where
    jfieldOf object = object.oBJECT_GROUPS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rESOURCES" GDProjectStrings a where
    jfieldOf object = object.rESOURCES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECTS" GDProjectStrings a where
    jfieldOf object = object.oBJECTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vARIABLES" GDProjectStrings a where
    jfieldOf object = object.vARIABLES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lAYOUTS" GDProjectStrings a where
    jfieldOf object = object.lAYOUTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXTERNAL_EVENTS" GDProjectStrings a where
    jfieldOf object = object.eXTERNAL_EVENTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eVENTS_FUNCTIONS_EXTENSIONS" GDProjectStrings a where
    jfieldOf object = object.eVENTS_FUNCTIONS_EXTENSIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXTERNAL_LAYOUTS" GDProjectStrings a where
    jfieldOf object = object.eXTERNAL_LAYOUTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXTERNAL_SOURCE_FILES" GDProjectStrings a where
    jfieldOf object = object.eXTERNAL_SOURCE_FILES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aCTIONS" GDProjectStrings a where
    jfieldOf object = object.aCTIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tYPE" GDProjectStrings a where
    jfieldOf object = object.tYPE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vALUE" GDProjectStrings a where
    jfieldOf object = object.vALUE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pARAMETERS" GDProjectStrings a where
    jfieldOf object = object.pARAMETERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pLAY_SOUND" GDProjectStrings a where
    jfieldOf object = object.pLAY_SOUND

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pLAY_SOUND_CANAL" GDProjectStrings a where
    jfieldOf object = object.pLAY_SOUND_CANAL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dEFAULT" GDProjectStrings a where
    jfieldOf object = object.dEFAULT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tAGS" GDProjectStrings a where
    jfieldOf object = object.tAGS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eFFECTS" GDProjectStrings a where
    jfieldOf object = object.eFFECTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bEHAVIORS" GDProjectStrings a where
    jfieldOf object = object.bEHAVIORS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLOR" GDProjectStrings a where
    jfieldOf object = object.cOLOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "r" GDProjectStrings a where
    jfieldOf object = object.r

instance (a ~ (String)) => JavaFieldOf.JFieldOf "g" GDProjectStrings a where
    jfieldOf object = object.g

instance (a ~ (String)) => JavaFieldOf.JFieldOf "g_V" GDProjectStrings a where
    jfieldOf object = object.g_V

instance (a ~ (String)) => JavaFieldOf.JFieldOf "b" GDProjectStrings a where
    jfieldOf object = object.b

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tEXT_R" GDProjectStrings a where
    jfieldOf object = object.tEXT_R

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tEXT_G" GDProjectStrings a where
    jfieldOf object = object.tEXT_G

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tEXT_B" GDProjectStrings a where
    jfieldOf object = object.tEXT_B

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLOR_R" GDProjectStrings a where
    jfieldOf object = object.cOLOR_R

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLOR_G" GDProjectStrings a where
    jfieldOf object = object.cOLOR_G

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOLOR_B" GDProjectStrings a where
    jfieldOf object = object.cOLOR_B

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOMMENT" GDProjectStrings a where
    jfieldOf object = object.cOMMENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOMMENT2" GDProjectStrings a where
    jfieldOf object = object.cOMMENT2

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tITLE" GDProjectStrings a where
    jfieldOf object = object.tITLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mANGLED_NAME" GDProjectStrings a where
    jfieldOf object = object.mANGLED_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID" GDProjectStrings a where
    jfieldOf object = object.gRID

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_ALPHA" GDProjectStrings a where
    jfieldOf object = object.gRID_ALPHA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_COLOR" GDProjectStrings a where
    jfieldOf object = object.gRID_COLOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_HEIGHT" GDProjectStrings a where
    jfieldOf object = object.gRID_HEIGHT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_OFFSET_X" GDProjectStrings a where
    jfieldOf object = object.gRID_OFFSET_X

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_OFFSET_Y" GDProjectStrings a where
    jfieldOf object = object.gRID_OFFSET_Y

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_TYPE" GDProjectStrings a where
    jfieldOf object = object.gRID_TYPE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRID_WIDTH" GDProjectStrings a where
    jfieldOf object = object.gRID_WIDTH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sNAP" GDProjectStrings a where
    jfieldOf object = object.sNAP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wINDOW_MASK" GDProjectStrings a where
    jfieldOf object = object.wINDOW_MASK

instance (a ~ (String)) => JavaFieldOf.JFieldOf "zOOM_FACTOR" GDProjectStrings a where
    jfieldOf object = object.zOOM_FACTOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTANDARD_SORT_METHOD" GDProjectStrings a where
    jfieldOf object = object.sTANDARD_SORT_METHOD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTOP_SOUNDS_ON_STARTUP" GDProjectStrings a where
    jfieldOf object = object.sTOP_SOUNDS_ON_STARTUP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dISABLE_INPUT_WHEN_NOT_FOCUSED" GDProjectStrings a where
    jfieldOf object = object.dISABLE_INPUT_WHEN_NOT_FOCUSED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eDITOR_SETTINGS" GDProjectStrings a where
    jfieldOf object = object.eDITOR_SETTINGS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eVENTS" GDProjectStrings a where
    jfieldOf object = object.eVENTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNSTANCES" GDProjectStrings a where
    jfieldOf object = object.iNSTANCES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lAYERS" GDProjectStrings a where
    jfieldOf object = object.lAYERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vISIBILITY" GDProjectStrings a where
    jfieldOf object = object.vISIBILITY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iS_LIGHTING_LAYER" GDProjectStrings a where
    jfieldOf object = object.iS_LIGHTING_LAYER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fOLLOW_BASE_LAYER_CAMERA" GDProjectStrings a where
    jfieldOf object = object.fOLLOW_BASE_LAYER_CAMERA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aMBIENT_LIGHT_COLOR_R" GDProjectStrings a where
    jfieldOf object = object.aMBIENT_LIGHT_COLOR_R

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aMBIENT_LIGHT_COLOR_G" GDProjectStrings a where
    jfieldOf object = object.aMBIENT_LIGHT_COLOR_G

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aMBIENT_LIGHT_COLOR_B" GDProjectStrings a where
    jfieldOf object = object.aMBIENT_LIGHT_COLOR_B

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cAMERAS" GDProjectStrings a where
    jfieldOf object = object.cAMERAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dEFAULT_SIZE" GDProjectStrings a where
    jfieldOf object = object.dEFAULT_SIZE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dEFAULT_VIEWPORT" GDProjectStrings a where
    jfieldOf object = object.dEFAULT_VIEWPORT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wIDTH" GDProjectStrings a where
    jfieldOf object = object.wIDTH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hEIGHT" GDProjectStrings a where
    jfieldOf object = object.hEIGHT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vIEWPORT_LEFT" GDProjectStrings a where
    jfieldOf object = object.vIEWPORT_LEFT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vIEWPORT_TOP" GDProjectStrings a where
    jfieldOf object = object.vIEWPORT_TOP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vIEWPORT_RIGHT" GDProjectStrings a where
    jfieldOf object = object.vIEWPORT_RIGHT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vIEWPORT_BOTTOM" GDProjectStrings a where
    jfieldOf object = object.vIEWPORT_BOTTOM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bEHAVIORS_SHARED_DATA" GDProjectStrings a where
    jfieldOf object = object.bEHAVIORS_SHARED_DATA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "x" GDProjectStrings a where
    jfieldOf object = object.x

instance (a ~ (String)) => JavaFieldOf.JFieldOf "y" GDProjectStrings a where
    jfieldOf object = object.y

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aNGLE" GDProjectStrings a where
    jfieldOf object = object.aNGLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "z_ORDER" GDProjectStrings a where
    jfieldOf object = object.z_ORDER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lAYER" GDProjectStrings a where
    jfieldOf object = object.lAYER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOM_SIZE" GDProjectStrings a where
    jfieldOf object = object.cUSTOM_SIZE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pERSISTED_UUID" GDProjectStrings a where
    jfieldOf object = object.pERSISTED_UUID

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNITIAL_VARIABLE" GDProjectStrings a where
    jfieldOf object = object.iNITIAL_VARIABLE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nUMBER_PROPERTIES" GDProjectStrings a where
    jfieldOf object = object.nUMBER_PROPERTIES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTRING_PROPERTIES" GDProjectStrings a where
    jfieldOf object = object.sTRING_PROPERTIES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cHILDREN" GDProjectStrings a where
    jfieldOf object = object.cHILDREN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iTERABLE_VARIABLE_NAME" GDProjectStrings a where
    jfieldOf object = object.iTERABLE_VARIABLE_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vALUE_ITERATOR_VARIABLE_NAME" GDProjectStrings a where
    jfieldOf object = object.vALUE_ITERATOR_VARIABLE_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kEY_ITERATOR_VARIABLE_NAME" GDProjectStrings a where
    jfieldOf object = object.kEY_ITERATOR_VARIABLE_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cONDITIIONS" GDProjectStrings a where
    jfieldOf object = object.cONDITIIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sOURCE" GDProjectStrings a where
    jfieldOf object = object.sOURCE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cREATION_TIME" GDProjectStrings a where
    jfieldOf object = object.cREATION_TIME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rEPEAT_EXPRESSION" GDProjectStrings a where
    jfieldOf object = object.rEPEAT_EXPRESSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tARGET" GDProjectStrings a where
    jfieldOf object = object.tARGET

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNCLUDE" GDProjectStrings a where
    jfieldOf object = object.iNCLUDE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNCLUDE_CONFIG" GDProjectStrings a where
    jfieldOf object = object.iNCLUDE_CONFIG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eVENTS_GROUP" GDProjectStrings a where
    jfieldOf object = object.eVENTS_GROUP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iNFINITE_LOOP_WARNING" GDProjectStrings a where
    jfieldOf object = object.iNFINITE_LOOP_WARNING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wHILE_CONDITIONS" GDProjectStrings a where
    jfieldOf object = object.wHILE_CONDITIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eFFECT_TYPE" GDProjectStrings a where
    jfieldOf object = object.eFFECT_TYPE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dOUBLE_PARAMETERS" GDProjectStrings a where
    jfieldOf object = object.dOUBLE_PARAMETERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sTRING_PARAMETERS" GDProjectStrings a where
    jfieldOf object = object.sTRING_PARAMETERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "bOOLEAN_PARAMETERS" GDProjectStrings a where
    jfieldOf object = object.bOOLEAN_PARAMETERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aSSOCIATED_LAYOUT" GDProjectStrings a where
    jfieldOf object = object.aSSOCIATED_LAYOUT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rESOURCE_FOLDERS" GDProjectStrings a where
    jfieldOf object = object.rESOURCE_FOLDERS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mETADATA" GDProjectStrings a where
    jfieldOf object = object.mETADATA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oRIGIN" GDProjectStrings a where
    jfieldOf object = object.oRIGIN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iDENTIFIER" GDProjectStrings a where
    jfieldOf object = object.iDENTIFIER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uSER_ADDED" GDProjectStrings a where
    jfieldOf object = object.uSER_ADDED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fILE" GDProjectStrings a where
    jfieldOf object = object.fILE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dISABLE_PRELOAD" GDProjectStrings a where
    jfieldOf object = object.dISABLE_PRELOAD

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pRELOAD_AS_MUSIC" GDProjectStrings a where
    jfieldOf object = object.pRELOAD_AS_MUSIC

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pRELOAD_AS_SOUND" GDProjectStrings a where
    jfieldOf object = object.pRELOAD_AS_SOUND

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aLWAYS_LOADED" GDProjectStrings a where
    jfieldOf object = object.aLWAYS_LOADED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sMOOTHED" GDProjectStrings a where
    jfieldOf object = object.sMOOTHED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tEXTURE" GDProjectStrings a where
    jfieldOf object = object.tEXTURE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aNIMATIONS" GDProjectStrings a where
    jfieldOf object = object.aNIMATIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uSE_MULTIPLE_DIRECTIONS" GDProjectStrings a where
    jfieldOf object = object.uSE_MULTIPLE_DIRECTIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cONTENT" GDProjectStrings a where
    jfieldOf object = object.cONTENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tILEMAP_JSON_FILE" GDProjectStrings a where
    jfieldOf object = object.tILEMAP_JSON_FILE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tILESET_JSON_FILE" GDProjectStrings a where
    jfieldOf object = object.tILESET_JSON_FILE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tILEMAP_ATLAS_IMAGE" GDProjectStrings a where
    jfieldOf object = object.tILEMAP_ATLAS_IMAGE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dISPLAY_MODE" GDProjectStrings a where
    jfieldOf object = object.dISPLAY_MODE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lAYER_INDEX" GDProjectStrings a where
    jfieldOf object = object.lAYER_INDEX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lEVEL_INDEX" GDProjectStrings a where
    jfieldOf object = object.lEVEL_INDEX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aNIMATION_SPEED_SCALE" GDProjectStrings a where
    jfieldOf object = object.aNIMATION_SPEED_SCALE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aNIMATION_FPS" GDProjectStrings a where
    jfieldOf object = object.aNIMATION_FPS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dIRECTIONS" GDProjectStrings a where
    jfieldOf object = object.dIRECTIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOOPING" GDProjectStrings a where
    jfieldOf object = object.lOOPING

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tIME_BETWEEN_FRAMES" GDProjectStrings a where
    jfieldOf object = object.tIME_BETWEEN_FRAMES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hAS_CUSTOM_COLLISION_MASK" GDProjectStrings a where
    jfieldOf object = object.hAS_CUSTOM_COLLISION_MASK

instance (a ~ (String)) => JavaFieldOf.JFieldOf "iMAGE" GDProjectStrings a where
    jfieldOf object = object.iMAGE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pOINTS" GDProjectStrings a where
    jfieldOf object = object.pOINTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oRIGIN_POINTS" GDProjectStrings a where
    jfieldOf object = object.oRIGIN_POINTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cENTER_POINTS" GDProjectStrings a where
    jfieldOf object = object.cENTER_POINTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cUSTOM_COLLISION_MASK" GDProjectStrings a where
    jfieldOf object = object.cUSTOM_COLLISION_MASK

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sPRITE" GDProjectStrings a where
    jfieldOf object = object.sPRITE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sPRITES" GDProjectStrings a where
    jfieldOf object = object.sPRITES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aUTOMATIC" GDProjectStrings a where
    jfieldOf object = object.aUTOMATIC

instance_ :: GDProjectStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDProjectStrings
newRecord_ = do
    header_ <- newJavaHeader
    gAME <- newIORef ""
    gD_VERSION <- newIORef ""
    mAJOR <- newIORef ""
    mINOR <- newIORef ""
    bUILD <- newIORef ""
    rEVISION <- newIORef ""
    pROPERTIES <- newIORef ""
    nAME <- newIORef ""
    vERSION <- newIORef ""
    wINDOW_WIDTH <- newIORef ""
    wINDOW_HEIGHT <- newIORef ""
    mAX_FPS <- newIORef ""
    mIN_FPS <- newIORef ""
    vERTICAL_SYNC <- newIORef ""
    sCALE_MODE <- newIORef ""
    aDAPT_GAME_RESOLUTION_AT_RUNTIME <- newIORef ""
    sIZE_ON_STARTUP_MODE <- newIORef ""
    pROJECT_UUID <- newIORef ""
    aUTHOR <- newIORef ""
    pACKAGE_NAME <- newIORef ""
    oRIENTATION <- newIORef ""
    fOLDER_PROJECT <- newIORef ""
    lATEST_COMPILATION_DIRECTORY <- newIORef ""
    pLATFORM_SPECIFIC_ASSETS <- newIORef ""
    lOADING_SCREEN <- newIORef ""
    uSE_EXTERNAL_SOURCE_FILES <- newIORef ""
    uSE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER <- newIORef ""
    eXTENSION_PROPERTIES <- newIORef ""
    aD_MOB_APP_ID <- newIORef ""
    cURRENT_PLATFORM <- newIORef ""
    pLATFORMS <- newIORef ""
    oBJECT_GROUPS <- newIORef ""
    rESOURCES <- newIORef ""
    oBJECTS <- newIORef ""
    vARIABLES <- newIORef ""
    lAYOUTS <- newIORef ""
    eXTERNAL_EVENTS <- newIORef ""
    eVENTS_FUNCTIONS_EXTENSIONS <- newIORef ""
    eXTERNAL_LAYOUTS <- newIORef ""
    eXTERNAL_SOURCE_FILES <- newIORef ""
    aCTIONS <- newIORef ""
    tYPE <- newIORef ""
    vALUE <- newIORef ""
    pARAMETERS <- newIORef ""
    pLAY_SOUND <- newIORef ""
    pLAY_SOUND_CANAL <- newIORef ""
    dEFAULT <- newIORef ""
    tAGS <- newIORef ""
    eFFECTS <- newIORef ""
    bEHAVIORS <- newIORef ""
    cOLOR <- newIORef ""
    r <- newIORef ""
    g <- newIORef ""
    g_V <- newIORef ""
    b <- newIORef ""
    tEXT_R <- newIORef ""
    tEXT_G <- newIORef ""
    tEXT_B <- newIORef ""
    cOLOR_R <- newIORef ""
    cOLOR_G <- newIORef ""
    cOLOR_B <- newIORef ""
    cOMMENT <- newIORef ""
    cOMMENT2 <- newIORef ""
    tITLE <- newIORef ""
    mANGLED_NAME <- newIORef ""
    gRID <- newIORef ""
    gRID_ALPHA <- newIORef ""
    gRID_COLOR <- newIORef ""
    gRID_HEIGHT <- newIORef ""
    gRID_OFFSET_X <- newIORef ""
    gRID_OFFSET_Y <- newIORef ""
    gRID_TYPE <- newIORef ""
    gRID_WIDTH <- newIORef ""
    sNAP <- newIORef ""
    wINDOW_MASK <- newIORef ""
    zOOM_FACTOR <- newIORef ""
    sTANDARD_SORT_METHOD <- newIORef ""
    sTOP_SOUNDS_ON_STARTUP <- newIORef ""
    dISABLE_INPUT_WHEN_NOT_FOCUSED <- newIORef ""
    eDITOR_SETTINGS <- newIORef ""
    eVENTS <- newIORef ""
    iNSTANCES <- newIORef ""
    lAYERS <- newIORef ""
    vISIBILITY <- newIORef ""
    iS_LIGHTING_LAYER <- newIORef ""
    fOLLOW_BASE_LAYER_CAMERA <- newIORef ""
    aMBIENT_LIGHT_COLOR_R <- newIORef ""
    aMBIENT_LIGHT_COLOR_G <- newIORef ""
    aMBIENT_LIGHT_COLOR_B <- newIORef ""
    cAMERAS <- newIORef ""
    dEFAULT_SIZE <- newIORef ""
    dEFAULT_VIEWPORT <- newIORef ""
    wIDTH <- newIORef ""
    hEIGHT <- newIORef ""
    vIEWPORT_LEFT <- newIORef ""
    vIEWPORT_TOP <- newIORef ""
    vIEWPORT_RIGHT <- newIORef ""
    vIEWPORT_BOTTOM <- newIORef ""
    bEHAVIORS_SHARED_DATA <- newIORef ""
    x <- newIORef ""
    y <- newIORef ""
    aNGLE <- newIORef ""
    z_ORDER <- newIORef ""
    lAYER <- newIORef ""
    cUSTOM_SIZE <- newIORef ""
    pERSISTED_UUID <- newIORef ""
    iNITIAL_VARIABLE <- newIORef ""
    nUMBER_PROPERTIES <- newIORef ""
    sTRING_PROPERTIES <- newIORef ""
    cHILDREN <- newIORef ""
    iTERABLE_VARIABLE_NAME <- newIORef ""
    vALUE_ITERATOR_VARIABLE_NAME <- newIORef ""
    kEY_ITERATOR_VARIABLE_NAME <- newIORef ""
    cONDITIIONS <- newIORef ""
    sOURCE <- newIORef ""
    cREATION_TIME <- newIORef ""
    rEPEAT_EXPRESSION <- newIORef ""
    tARGET <- newIORef ""
    iNCLUDE <- newIORef ""
    iNCLUDE_CONFIG <- newIORef ""
    eVENTS_GROUP <- newIORef ""
    iNFINITE_LOOP_WARNING <- newIORef ""
    wHILE_CONDITIONS <- newIORef ""
    eFFECT_TYPE <- newIORef ""
    dOUBLE_PARAMETERS <- newIORef ""
    sTRING_PARAMETERS <- newIORef ""
    bOOLEAN_PARAMETERS <- newIORef ""
    aSSOCIATED_LAYOUT <- newIORef ""
    rESOURCE_FOLDERS <- newIORef ""
    mETADATA <- newIORef ""
    oRIGIN <- newIORef ""
    iDENTIFIER <- newIORef ""
    uSER_ADDED <- newIORef ""
    fILE <- newIORef ""
    dISABLE_PRELOAD <- newIORef ""
    pRELOAD_AS_MUSIC <- newIORef ""
    pRELOAD_AS_SOUND <- newIORef ""
    aLWAYS_LOADED <- newIORef ""
    sMOOTHED <- newIORef ""
    tEXTURE <- newIORef ""
    aNIMATIONS <- newIORef ""
    uSE_MULTIPLE_DIRECTIONS <- newIORef ""
    cONTENT <- newIORef ""
    tILEMAP_JSON_FILE <- newIORef ""
    tILESET_JSON_FILE <- newIORef ""
    tILEMAP_ATLAS_IMAGE <- newIORef ""
    dISPLAY_MODE <- newIORef ""
    lAYER_INDEX <- newIORef ""
    lEVEL_INDEX <- newIORef ""
    aNIMATION_SPEED_SCALE <- newIORef ""
    aNIMATION_FPS <- newIORef ""
    dIRECTIONS <- newIORef ""
    lOOPING <- newIORef ""
    tIME_BETWEEN_FRAMES <- newIORef ""
    hAS_CUSTOM_COLLISION_MASK <- newIORef ""
    iMAGE <- newIORef ""
    pOINTS <- newIORef ""
    oRIGIN_POINTS <- newIORef ""
    cENTER_POINTS <- newIORef ""
    cUSTOM_COLLISION_MASK <- newIORef ""
    sPRITE <- newIORef ""
    sPRITES <- newIORef ""
    aUTOMATIC <- newIORef ""
    let this = GDProjectStrings header_ gAME gD_VERSION mAJOR mINOR bUILD rEVISION pROPERTIES nAME vERSION wINDOW_WIDTH wINDOW_HEIGHT mAX_FPS mIN_FPS vERTICAL_SYNC sCALE_MODE aDAPT_GAME_RESOLUTION_AT_RUNTIME sIZE_ON_STARTUP_MODE pROJECT_UUID aUTHOR pACKAGE_NAME oRIENTATION fOLDER_PROJECT lATEST_COMPILATION_DIRECTORY pLATFORM_SPECIFIC_ASSETS lOADING_SCREEN uSE_EXTERNAL_SOURCE_FILES uSE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER eXTENSION_PROPERTIES aD_MOB_APP_ID cURRENT_PLATFORM pLATFORMS oBJECT_GROUPS rESOURCES oBJECTS vARIABLES lAYOUTS eXTERNAL_EVENTS eVENTS_FUNCTIONS_EXTENSIONS eXTERNAL_LAYOUTS eXTERNAL_SOURCE_FILES aCTIONS tYPE vALUE pARAMETERS pLAY_SOUND pLAY_SOUND_CANAL dEFAULT tAGS eFFECTS bEHAVIORS cOLOR r g g_V b tEXT_R tEXT_G tEXT_B cOLOR_R cOLOR_G cOLOR_B cOMMENT cOMMENT2 tITLE mANGLED_NAME gRID gRID_ALPHA gRID_COLOR gRID_HEIGHT gRID_OFFSET_X gRID_OFFSET_Y gRID_TYPE gRID_WIDTH sNAP wINDOW_MASK zOOM_FACTOR sTANDARD_SORT_METHOD sTOP_SOUNDS_ON_STARTUP dISABLE_INPUT_WHEN_NOT_FOCUSED eDITOR_SETTINGS eVENTS iNSTANCES lAYERS vISIBILITY iS_LIGHTING_LAYER fOLLOW_BASE_LAYER_CAMERA aMBIENT_LIGHT_COLOR_R aMBIENT_LIGHT_COLOR_G aMBIENT_LIGHT_COLOR_B cAMERAS dEFAULT_SIZE dEFAULT_VIEWPORT wIDTH hEIGHT vIEWPORT_LEFT vIEWPORT_TOP vIEWPORT_RIGHT vIEWPORT_BOTTOM bEHAVIORS_SHARED_DATA x y aNGLE z_ORDER lAYER cUSTOM_SIZE pERSISTED_UUID iNITIAL_VARIABLE nUMBER_PROPERTIES sTRING_PROPERTIES cHILDREN iTERABLE_VARIABLE_NAME vALUE_ITERATOR_VARIABLE_NAME kEY_ITERATOR_VARIABLE_NAME cONDITIIONS sOURCE cREATION_TIME rEPEAT_EXPRESSION tARGET iNCLUDE iNCLUDE_CONFIG eVENTS_GROUP iNFINITE_LOOP_WARNING wHILE_CONDITIONS eFFECT_TYPE dOUBLE_PARAMETERS sTRING_PARAMETERS bOOLEAN_PARAMETERS aSSOCIATED_LAYOUT rESOURCE_FOLDERS mETADATA oRIGIN iDENTIFIER uSER_ADDED fILE dISABLE_PRELOAD pRELOAD_AS_MUSIC pRELOAD_AS_SOUND aLWAYS_LOADED sMOOTHED tEXTURE aNIMATIONS uSE_MULTIPLE_DIRECTIONS cONTENT tILEMAP_JSON_FILE tILESET_JSON_FILE tILEMAP_ATLAS_IMAGE dISPLAY_MODE lAYER_INDEX lEVEL_INDEX aNIMATION_SPEED_SCALE aNIMATION_FPS dIRECTIONS lOOPING tIME_BETWEEN_FRAMES hAS_CUSTOM_COLLISION_MASK iMAGE pOINTS oRIGIN_POINTS cENTER_POINTS cUSTOM_COLLISION_MASK sPRITE sPRITES aUTOMATIC
    jregisterLevel header_ this
    pure this

initFields_ :: GDProjectStrings -> IO ()
initFields_ this = do
    jset this.gAME ("game")
    jset this.gD_VERSION ("gdVersion")
    jset this.mAJOR ("major")
    jset this.mINOR ("minor")
    jset this.bUILD ("build")
    jset this.rEVISION ("revision")
    jset this.pROPERTIES ("properties")
    jset this.nAME ("name")
    jset this.vERSION ("version")
    jset this.wINDOW_WIDTH ("windowWidth")
    jset this.wINDOW_HEIGHT ("windowHeight")
    jset this.mAX_FPS ("maxFPS")
    jset this.mIN_FPS ("minFPS")
    jset this.vERTICAL_SYNC ("verticalSync")
    jset this.sCALE_MODE ("scaleMode")
    jset this.aDAPT_GAME_RESOLUTION_AT_RUNTIME ("adaptGameResolutionAtRuntime")
    jset this.sIZE_ON_STARTUP_MODE ("sizeOnStartupMode")
    jset this.pROJECT_UUID ("projectUuid")
    jset this.aUTHOR ("author")
    jset this.pACKAGE_NAME ("packageName")
    jset this.oRIENTATION ("orientation")
    jset this.fOLDER_PROJECT ("folderProject")
    jset this.lATEST_COMPILATION_DIRECTORY ("latestCompilationDirectory")
    jset this.pLATFORM_SPECIFIC_ASSETS ("platformSpecificAssets")
    jset this.lOADING_SCREEN ("loadingScreen")
    jset this.uSE_EXTERNAL_SOURCE_FILES ("useExternalSourceFiles")
    jset this.uSE_DEPRECATED_ZERO_AS_DEFAULT_Z_ORDER ("useDeprecatedZeroAsDefaultZOrder")
    jset this.eXTENSION_PROPERTIES ("extensionProperties")
    jset this.aD_MOB_APP_ID ("adMobAppId")
    jset this.cURRENT_PLATFORM ("currentPlatform")
    jset this.pLATFORMS ("platforms")
    jset this.oBJECT_GROUPS ("objectsGroups")
    jset this.rESOURCES ("resources")
    jset this.oBJECTS ("objects")
    jset this.vARIABLES ("variables")
    jset this.lAYOUTS ("layouts")
    jset this.eXTERNAL_EVENTS ("externalEvents")
    jset this.eVENTS_FUNCTIONS_EXTENSIONS ("eventsFunctionsExtensions")
    jset this.eXTERNAL_LAYOUTS ("externalLayouts")
    jset this.eXTERNAL_SOURCE_FILES ("externalSourceFiles")
    jset this.aCTIONS ("actions")
    jset this.tYPE ("type")
    jset this.vALUE ("value")
    jset this.pARAMETERS ("parameters")
    jset this.pLAY_SOUND ("PlaySound")
    jset this.pLAY_SOUND_CANAL ("PlaySoundCanal")
    jset this.dEFAULT ("default")
    jset this.tAGS ("tags")
    jset this.eFFECTS ("effects")
    jset this.bEHAVIORS ("behaviors")
    jset this.cOLOR ("color")
    jset this.r ("r")
    jset this.g ("g")
    jset this.g_V ("v")
    jset this.b ("b")
    jset this.tEXT_R ("textR")
    jset this.tEXT_G ("textG")
    jset this.tEXT_B ("textB")
    jset this.cOLOR_R ("colorR")
    jset this.cOLOR_G ("colorG")
    jset this.cOLOR_B ("colorB")
    jset this.cOMMENT ("comment")
    jset this.cOMMENT2 ("comment2")
    jset this.tITLE ("title")
    jset this.mANGLED_NAME ("mangledName")
    jset this.gRID ("grid")
    jset this.gRID_ALPHA ("gridAlpha")
    jset this.gRID_COLOR ("gridColor")
    jset this.gRID_HEIGHT ("gridHeight")
    jset this.gRID_OFFSET_X ("gridOffsetX")
    jset this.gRID_OFFSET_Y ("gridOffsetY")
    jset this.gRID_TYPE ("gridType")
    jset this.gRID_WIDTH ("gridWidth")
    jset this.sNAP ("snap")
    jset this.wINDOW_MASK ("windowMask")
    jset this.zOOM_FACTOR ("zoomFactor")
    jset this.sTANDARD_SORT_METHOD ("standardSortMethod")
    jset this.sTOP_SOUNDS_ON_STARTUP ("stopSoundsOnStartup")
    jset this.dISABLE_INPUT_WHEN_NOT_FOCUSED ("disableInputWhenNotFocused")
    jset this.eDITOR_SETTINGS ("uiSettings")
    jset this.eVENTS ("events")
    jset this.iNSTANCES ("instances")
    jset this.lAYERS ("layers")
    jset this.vISIBILITY ("visibility")
    jset this.iS_LIGHTING_LAYER ("isLightingLayer")
    jset this.fOLLOW_BASE_LAYER_CAMERA ("followBaseLayerCamera")
    jset this.aMBIENT_LIGHT_COLOR_R ("ambientLightColorR")
    jset this.aMBIENT_LIGHT_COLOR_G ("ambientLightColorG")
    jset this.aMBIENT_LIGHT_COLOR_B ("ambientLightColorB")
    jset this.cAMERAS ("cameras")
    jset this.dEFAULT_SIZE ("defaultSize")
    jset this.dEFAULT_VIEWPORT ("defaultViewport")
    jset this.wIDTH ("width")
    jset this.hEIGHT ("height")
    jset this.vIEWPORT_LEFT ("viewportLeft")
    jset this.vIEWPORT_TOP ("viewportTop")
    jset this.vIEWPORT_RIGHT ("viewportRight")
    jset this.vIEWPORT_BOTTOM ("viewportBottom")
    jset this.bEHAVIORS_SHARED_DATA ("behaviorsSharedData")
    jset this.x ("x")
    jset this.y ("y")
    jset this.aNGLE ("angle")
    jset this.z_ORDER ("zOrder")
    jset this.lAYER ("layer")
    jset this.cUSTOM_SIZE ("customSize")
    jset this.pERSISTED_UUID ("persistentUuid")
    jset this.iNITIAL_VARIABLE ("initialVariables")
    jset this.nUMBER_PROPERTIES ("numberProperties")
    jset this.sTRING_PROPERTIES ("stringProperties")
    jset this.cHILDREN ("children")
    jset this.iTERABLE_VARIABLE_NAME ("iterableVariableName")
    jset this.vALUE_ITERATOR_VARIABLE_NAME ("valueIteratorVariableName")
    jset this.kEY_ITERATOR_VARIABLE_NAME ("keyIteratorVariableName")
    jset this.cONDITIIONS ("conditions")
    jset this.sOURCE ("source")
    jset this.cREATION_TIME ("creationTime")
    jset this.rEPEAT_EXPRESSION ("repeatExpression")
    jset this.tARGET ("target")
    jset this.iNCLUDE ("include")
    jset this.iNCLUDE_CONFIG ("includeConfig")
    jset this.eVENTS_GROUP ("eventsGroup")
    jset this.iNFINITE_LOOP_WARNING ("infiniteLoopWarning")
    jset this.wHILE_CONDITIONS ("whileConditions")
    jset this.eFFECT_TYPE ("effectType")
    jset this.dOUBLE_PARAMETERS ("doubleParameters")
    jset this.sTRING_PARAMETERS ("stringParameters")
    jset this.bOOLEAN_PARAMETERS ("booleanParameters")
    jset this.aSSOCIATED_LAYOUT ("associatedLayout")
    jset this.rESOURCE_FOLDERS ("resourceFolders")
    jset this.mETADATA ("metadata")
    jset this.oRIGIN ("origin")
    jset this.iDENTIFIER ("identifier")
    jset this.uSER_ADDED ("userAdded")
    jset this.fILE ("file")
    jset this.dISABLE_PRELOAD ("disablePreload")
    jset this.pRELOAD_AS_MUSIC ("preloadAsMusic")
    jset this.pRELOAD_AS_SOUND ("preloadAsSound")
    jset this.aLWAYS_LOADED ("alwaysLoaded")
    jset this.sMOOTHED ("smoothed")
    jset this.tEXTURE ("texture")
    jset this.aNIMATIONS ("animations")
    jset this.uSE_MULTIPLE_DIRECTIONS ("useMultipleDirections")
    jset this.cONTENT ("content")
    jset this.tILEMAP_JSON_FILE ("tilemapJsonFile")
    jset this.tILESET_JSON_FILE ("tilesetJsonFile")
    jset this.tILEMAP_ATLAS_IMAGE ("tilemapAtlasImage")
    jset this.dISPLAY_MODE ("displayMode")
    jset this.lAYER_INDEX ("layerIndex")
    jset this.lEVEL_INDEX ("levelIndex")
    jset this.aNIMATION_SPEED_SCALE ("animationSpeedScale")
    jset this.aNIMATION_FPS ("animationFps")
    jset this.dIRECTIONS ("directions")
    jset this.lOOPING ("looping")
    jset this.tIME_BETWEEN_FRAMES ("timeBetweenFrames")
    jset this.hAS_CUSTOM_COLLISION_MASK ("hasCustomCollisionMask")
    jset this.iMAGE ("image")
    jset this.pOINTS ("points")
    jset this.oRIGIN_POINTS ("originPoint")
    jset this.cENTER_POINTS ("centerPoint")
    jset this.cUSTOM_COLLISION_MASK ("customCollisionMask")
    jset this.sPRITE ("Sprite")
    jset this.sPRITES ("sprites")
    jset this.aUTOMATIC ("automatic")
    pure ()

new_ :: IO GDProjectStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: GDProjectStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (GDProjectStrings)
getInstance = do
        jpure (GDProjectStrings.instance_)


