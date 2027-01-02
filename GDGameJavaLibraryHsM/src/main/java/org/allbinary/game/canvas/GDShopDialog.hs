{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules, BangPatterns #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GDShopDialog where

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
import qualified GDShopDialogItem -- same package or java.lang
import qualified GDInstructionState -- same package or java.lang
import qualified GDSettingsDialog -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified ArrayList -- java.util.ArrayList
import qualified HashMap -- java.util.HashMap
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDWorldImage -- org.allbinary.game.layer.GDWorldImage
import qualified JSONObject -- org.json.me.JSONObject

default (Int, Int64, Double)

data GDShopDialog = GDShopDialog
    { header_ :: JavaHeader
    , items :: IORef (ArrayList.ArrayList)
    , groups :: IORef (ArrayList.ArrayList)
    , byId :: IORef (HashMap.HashMap)
    , equippedField :: IORef (HashMap.HashMap)
    , balances :: IORef (HashMap.HashMap)
    , icons :: IORef (HashMap.HashMap)
    , bounds :: IORef (JavaArray (Int))
    , title :: IORef (String)
    , counter :: IORef (Bool)
    , autoEquip :: IORef (Bool)
    , page :: IORef (Int)
    , offset :: IORef (Int)
    , amountField :: IORef (Int)
    , last :: IORef (Int64)
    , closedField :: IORef (Int64)
    , boughtField :: IORef (String)
    , failureField :: IORef (String)
    }

instance JavaNull GDShopDialog where
    javaNull = javaNullRecord "GDShopDialog"

instance JavaEquals GDShopDialog where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GDShopDialog where
    (==) = jrecordEquals

instance JavaObjectClass GDShopDialog where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GDShopDialog"

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "items" GDShopDialog a where
    jfieldOf object = object.items

instance (a ~ (ArrayList.ArrayList)) => JavaFieldOf.JFieldOf "groups" GDShopDialog a where
    jfieldOf object = object.groups

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "byId" GDShopDialog a where
    jfieldOf object = object.byId

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "equippedField" GDShopDialog a where
    jfieldOf object = object.equippedField

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "balances" GDShopDialog a where
    jfieldOf object = object.balances

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "icons" GDShopDialog a where
    jfieldOf object = object.icons

instance (a ~ (JavaArray (Int))) => JavaFieldOf.JFieldOf "bounds" GDShopDialog a where
    jfieldOf object = object.bounds

instance (a ~ (String)) => JavaFieldOf.JFieldOf "title" GDShopDialog a where
    jfieldOf object = object.title

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "counter" GDShopDialog a where
    jfieldOf object = object.counter

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "autoEquip" GDShopDialog a where
    jfieldOf object = object.autoEquip

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "page" GDShopDialog a where
    jfieldOf object = object.page

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "offset" GDShopDialog a where
    jfieldOf object = object.offset

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "amountField" GDShopDialog a where
    jfieldOf object = object.amountField

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "last" GDShopDialog a where
    jfieldOf object = object.last

instance (a ~ (Int64)) => JavaFieldOf.JFieldOf "closedField" GDShopDialog a where
    jfieldOf object = object.closedField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "boughtField" GDShopDialog a where
    jfieldOf object = object.boughtField

instance (a ~ (String)) => JavaFieldOf.JFieldOf "failureField" GDShopDialog a where
    jfieldOf object = object.failureField

eMPTY :: GDShopDialog
{-# NOINLINE eMPTY #-}
eMPTY = unsafePerformIO ((new_4 "" False False (jnewArray (0) 0 :: JavaArray (Int))))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO GDShopDialog
newRecord_ = do
    header_ <- newJavaHeader
    items <- newIORef javaNull
    groups <- newIORef javaNull
    byId <- newIORef javaNull
    equippedField <- newIORef javaNull
    balances <- newIORef javaNull
    icons <- newIORef javaNull
    bounds <- newIORef javaNull
    title <- newIORef ""
    counter <- newIORef False
    autoEquip <- newIORef False
    page <- newIORef 0
    offset <- newIORef 0
    amountField <- newIORef 0
    last <- newIORef 0
    closedField <- newIORef 0
    boughtField <- newIORef ""
    failureField <- newIORef ""
    let this = GDShopDialog header_ items groups byId equippedField balances icons bounds title counter autoEquip page offset amountField last closedField boughtField failureField
    jregisterLevel header_ this
    jregisterMethod header_ "icon" (\() -> icon_impl this)
    jregisterMethod header_ "money" (\() -> money_j1_impl this)
    jregisterMethod header_ "amount" (\() -> amount_j0_impl this)
    jregisterMethod header_ "count" (\() -> count_impl this)
    jregisterMethod header_ "level" (\() -> level_impl this)
    jregisterMethod header_ "image" (\() -> image_impl this)
    jregisterMethod header_ "equipped" (\() -> equipped_impl this)
    jregisterMethod header_ "failure" (\() -> failure_impl this)
    jregisterMethod header_ "bought" (\() -> bought_impl this)
    jregisterMethod header_ "closed" (\() -> closed_impl this)
    jregisterMethod header_ "known" (\() -> known_impl this)
    jregisterMethod header_ "item" (\() -> item_impl this)
    jregisterMethod header_ "money_2" (\() -> money_j2_impl this)
    jregisterMethod header_ "amount_1" (\() -> amount_j1_impl this)
    jregisterMethod header_ "reset" (\() -> reset_impl this)
    jregisterMethod header_ "add" (\() -> add_impl this)
    jregisterMethod header_ "equip" (\() -> equip_impl this)
    jregisterMethod header_ "save" (\() -> save_impl this)
    jregisterMethod header_ "load" (\() -> load_impl this)
    jregisterMethod header_ "open" (\() -> open_impl this)
    jregisterMethod header_ "spendTokens" (\() -> spendTokens_impl this)
    jregisterMethod header_ "current" (\() -> current_impl this)
    jregisterMethod header_ "columns" (\() -> columns_impl this)
    jregisterMethod header_ "rowHeight" (\() -> rowHeight_impl this)
    jregisterMethod header_ "capacity" (\() -> capacity_impl this)
    jregisterMethod header_ "left" (\() -> left_impl this)
    jregisterMethod header_ "top" (\() -> top_impl this)
    jregisterMethod header_ "visibleCount" (\() -> visibleCount_impl this)
    jregisterMethod header_ "input" (\() -> input_impl this)
    jregisterMethod header_ "glyph" (\() -> glyph_impl this)
    jregisterMethod header_ "paintRow" (\() -> paintRow_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: GDShopDialog -> IO ()
initFields_ this = do
    jset this.items =<< (ArrayList.new_)
    jset this.groups =<< (ArrayList.new_)
    jset this.byId =<< (HashMap.new_)
    jset this.equippedField =<< (HashMap.new_)
    jset this.balances =<< (HashMap.new_)
    jset this.icons =<< (HashMap.new_)
    jset this.last ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.closedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
    jset this.boughtField ("")
    jset this.failureField ("")
    pure ()

new_4 :: String -> Bool -> Bool -> JavaArray (Int) -> IO GDShopDialog
new_4 title counter autoEquip bounds = do
    this <- newRecord_
    init_4 this title counter autoEquip bounds
    pure this

init_4 :: GDShopDialog -> String -> Bool -> Bool -> JavaArray (Int) -> IO ()
init_4 this title counter autoEquip bounds = do
        initFields_ this
        jset (this).title (jforceString (title))
        jset (this).counter (counter)
        jset (this).autoEquip (autoEquip)
        jset (this).bounds (bounds)
        pure ()


icon :: (JavaObjectClass this_) => this_ -> String -> JavaArray (GDWorldImage.GDWorldImage) -> IO (())
icon object_ a1 a2 = jmethod object_ "icon" (\() -> (icon_impl (javaCast object_ :: GDShopDialog))) () a1 a2

icon_super :: (JavaObjectClass this_) => this_ -> String -> JavaArray (GDWorldImage.GDWorldImage) -> IO (())
icon_super object_ a1 a2 = (icon_impl (javaCast object_ :: GDShopDialog)) a1 a2

icon_impl :: GDShopDialog -> String -> JavaArray (GDWorldImage.GDWorldImage) -> IO (())
icon_impl this !key texture = do
        Control.Monad.void (HashMap.put ((jget (this).icons)) key texture)
        pure ()


money_j1 :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
money_j1 object_ a1 = jmethod object_ "money" (\() -> (money_j1_impl (javaCast object_ :: GDShopDialog))) () a1

money_j1_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
money_j1_super object_ a1 = (money_j1_impl (javaCast object_ :: GDShopDialog)) a1

money_j1_impl :: GDShopDialog -> String -> IO (Int)
money_j1_impl this !currency = do
        hoisted_N68096 <- (HashMap.getOrDefault ((jget (this).balances)) currency (0))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral (((javaCast hoisted_N68096 :: Int))) :: Int32) :: Int))


amount_j0 :: (JavaObjectClass this_) => this_ -> IO (Int)
amount_j0 object_ = jmethod object_ "amount" (\() -> (amount_j0_impl (javaCast object_ :: GDShopDialog))) ()

amount_j0_super :: (JavaObjectClass this_) => this_ -> IO (Int)
amount_j0_super object_ = (amount_j0_impl (javaCast object_ :: GDShopDialog))

amount_j0_impl :: GDShopDialog -> IO (Int)
amount_j0_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget (this).amountField)) :: Int32) :: Int))


count :: (JavaObjectClass this_) => this_ -> IO (Int)
count object_ = jmethod object_ "count" (\() -> (count_impl (javaCast object_ :: GDShopDialog))) ()

count_super :: (JavaObjectClass this_) => this_ -> IO (Int)
count_super object_ = (count_impl (javaCast object_ :: GDShopDialog))

count_impl :: GDShopDialog -> IO (Int)
count_impl this = do
        (ArrayList.size ((jget (this).items)))


level :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
level object_ a1 = jmethod object_ "level" (\() -> (level_impl (javaCast object_ :: GDShopDialog))) () a1

level_super :: (JavaObjectClass this_) => this_ -> String -> IO (Int)
level_super object_ a1 = (level_impl (javaCast object_ :: GDShopDialog)) a1

level_impl :: GDShopDialog -> String -> IO (Int)
level_impl this !id = do
        hoisted_N68317 <- (HashMap.containsKey ((jget (this).byId)) id)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if hoisted_N68317 then (jget (((javaCast (jio (HashMap.get ((jget (this).byId)) id)) :: GDShopDialogItem.GDShopDialogItem))).level) else 0)) :: Int32) :: Int))


image :: (JavaObjectClass this_) => this_ -> String -> IO (String)
image object_ a1 = jmethod object_ "image" (\() -> (image_impl (javaCast object_ :: GDShopDialog))) () a1

image_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
image_super object_ a1 = (image_impl (javaCast object_ :: GDShopDialog)) a1

image_impl :: GDShopDialog -> String -> IO (String)
image_impl this !id = do
        hoisted_N68485 <- (HashMap.containsKey ((jget (this).byId)) id)
        jpure ((if hoisted_N68485 then (jget (((javaCast (jio (HashMap.get ((jget (this).byId)) id)) :: GDShopDialogItem.GDShopDialogItem))).icon) else ""))


equipped :: (JavaObjectClass this_) => this_ -> String -> IO (String)
equipped object_ a1 = jmethod object_ "equipped" (\() -> (equipped_impl (javaCast object_ :: GDShopDialog))) () a1

equipped_super :: (JavaObjectClass this_) => this_ -> String -> IO (String)
equipped_super object_ a1 = (equipped_impl (javaCast object_ :: GDShopDialog)) a1

equipped_impl :: GDShopDialog -> String -> IO (String)
equipped_impl this !group = do
        hoisted_N68656 <- (HashMap.getOrDefault ((jget (this).equippedField)) group "")
        jpure ((javaCast hoisted_N68656 :: String))


failure :: (JavaObjectClass this_) => this_ -> IO (String)
failure object_ = jmethod object_ "failure" (\() -> (failure_impl (javaCast object_ :: GDShopDialog))) ()

failure_super :: (JavaObjectClass this_) => this_ -> IO (String)
failure_super object_ = (failure_impl (javaCast object_ :: GDShopDialog))

failure_impl :: GDShopDialog -> IO (String)
failure_impl this = do
        jpure ((jget (this).failureField))


bought :: (JavaObjectClass this_) => this_ -> IO (String)
bought object_ = jmethod object_ "bought" (\() -> (bought_impl (javaCast object_ :: GDShopDialog))) ()

bought_super :: (JavaObjectClass this_) => this_ -> IO (String)
bought_super object_ = (bought_impl (javaCast object_ :: GDShopDialog))

bought_impl :: GDShopDialog -> IO (String)
bought_impl this = do
        jpure ((jget (this).boughtField))


closed :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
closed object_ a1 = jmethod object_ "closed" (\() -> (closed_impl (javaCast object_ :: GDShopDialog))) () a1

closed_super :: (JavaObjectClass this_) => this_ -> Int64 -> IO (Bool)
closed_super object_ a1 = (closed_impl (javaCast object_ :: GDShopDialog)) a1

closed_impl :: GDShopDialog -> Int64 -> IO (Bool)
closed_impl this !frame = do
        jpure (((jget (this).closedField) == frame))


known :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
known object_ a1 = jmethod object_ "known" (\() -> (known_impl (javaCast object_ :: GDShopDialog))) () a1

known_super :: (JavaObjectClass this_) => this_ -> String -> IO (Bool)
known_super object_ a1 = (known_impl (javaCast object_ :: GDShopDialog)) a1

known_impl :: GDShopDialog -> String -> IO (Bool)
known_impl this !id = do
        (HashMap.containsKey ((jget (this).byId)) id)


item :: (JavaObjectClass this_) => this_ -> String -> IO (GDShopDialogItem.GDShopDialogItem)
item object_ a1 = jmethod object_ "item" (\() -> (item_impl (javaCast object_ :: GDShopDialog))) () a1

item_super :: (JavaObjectClass this_) => this_ -> String -> IO (GDShopDialogItem.GDShopDialogItem)
item_super object_ a1 = (item_impl (javaCast object_ :: GDShopDialog)) a1

item_impl :: GDShopDialog -> String -> IO (GDShopDialogItem.GDShopDialogItem)
item_impl this !id = do
        hoisted_N69026 <- (HashMap.get ((jget (this).byId)) id)
        jpure ((javaCast hoisted_N69026 :: GDShopDialogItem.GDShopDialogItem))


money_j2 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
money_j2 object_ a1 a2 = jmethod object_ "money_2" (\() -> (money_j2_impl (javaCast object_ :: GDShopDialog))) () a1 a2

money_j2_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (())
money_j2_super object_ a1 a2 = (money_j2_impl (javaCast object_ :: GDShopDialog)) a1 a2

money_j2_impl :: GDShopDialog -> String -> Int -> IO (())
money_j2_impl this !currency !total = do
        Control.Monad.void (HashMap.put ((jget (this).balances)) currency ((jmax (0) (total))))
        pure ()

-- The Java overloads of money by their parameter count
class JArity_GDShopDialog_money f_ where
    money :: f_
instance (JavaObjectClass this_, a1 ~ (String), r_ ~ (Int)) => JArity_GDShopDialog_money (this_ -> a1 -> IO r_) where
    money = money_j1
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), r_ ~ (())) => JArity_GDShopDialog_money (this_ -> a1 -> a2 -> IO r_) where
    money = money_j2


amount_j1 :: (JavaObjectClass this_) => this_ -> Int -> IO (())
amount_j1 object_ a1 = jmethod object_ "amount_1" (\() -> (amount_j1_impl (javaCast object_ :: GDShopDialog))) () a1

amount_j1_super :: (JavaObjectClass this_) => this_ -> Int -> IO (())
amount_j1_super object_ a1 = (amount_j1_impl (javaCast object_ :: GDShopDialog)) a1

amount_j1_impl :: GDShopDialog -> Int -> IO (())
amount_j1_impl this !total = do
        jset (this).amountField ((jmax (0) (total)))
        pure ()

-- The Java overloads of amount by their parameter count
class JArity_GDShopDialog_amount f_ where
    amount :: f_
instance (JavaObjectClass this_, r_ ~ (Int)) => JArity_GDShopDialog_amount (this_ -> IO r_) where
    amount = amount_j0
instance (JavaObjectClass this_, a1 ~ (Int), r_ ~ (())) => JArity_GDShopDialog_amount (this_ -> a1 -> IO r_) where
    amount = amount_j1


reset :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
reset object_ a1 = jmethod object_ "reset" (\() -> (reset_impl (javaCast object_ :: GDShopDialog))) () a1

reset_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> IO (())
reset_super object_ a1 = (reset_impl (javaCast object_ :: GDShopDialog)) a1

reset_impl :: GDShopDialog -> GDGameLayer.GDGameLayer -> IO (())
reset_impl this layer = do
        Control.Monad.void (ArrayList.clear ((jget (this).items)))
        Control.Monad.void (ArrayList.clear ((jget (this).groups)))
        Control.Monad.void (HashMap.clear ((jget (this).byId)))
        Control.Monad.void (HashMap.clear ((jget (this).equippedField)))
        Control.Monad.void (HashMap.clear ((jget (this).balances)))
        jset (this).amountField (0)
        jset (this).closedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).last ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        jset (this).boughtField (jforceString (""))
        jset (this).failureField (jforceString (""))
        Control.Monad.void (GDGameLayer.setVisible layer (jget (this).counter))
        pure ()


add :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> String -> String -> IO (())
add object_ a1 a2 a3 a4 a5 a6 = jmethod object_ "add" (\() -> (add_impl (javaCast object_ :: GDShopDialog))) () a1 a2 a3 a4 a5 a6

add_super :: (JavaObjectClass this_) => this_ -> String -> String -> String -> Int -> String -> String -> IO (())
add_super object_ a1 a2 a3 a4 a5 a6 = (add_impl (javaCast object_ :: GDShopDialog)) a1 a2 a3 a4 a5 a6

add_impl :: GDShopDialog -> String -> String -> String -> Int -> String -> String -> IO (())
add_impl this !id !title !description !price !icon !category = do
    javaCatchReturn $ do
        when ((Prelude.null id) || (jio (HashMap.containsKey ((jget (this).byId)) id))) $ do
            javaReturn (())
        item <- (GDShopDialogItem.new_6 id title description price icon category)
        Control.Monad.void (ArrayList.add ((jget (this).items)) item)
        Control.Monad.void (HashMap.put ((jget (this).byId)) id item)
        (ArrayList.contains ((jget (this).groups)) category) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            Control.Monad.void (ArrayList.add ((jget (this).groups)) category)
    pure ()


equip :: (JavaObjectClass this_) => this_ -> GDShopDialogItem.GDShopDialogItem -> IO (())
equip object_ a1 = jmethod object_ "equip" (\() -> (equip_impl (javaCast object_ :: GDShopDialog))) () a1

equip_super :: (JavaObjectClass this_) => this_ -> GDShopDialogItem.GDShopDialogItem -> IO (())
equip_super object_ a1 = (equip_impl (javaCast object_ :: GDShopDialog)) a1

equip_impl :: GDShopDialog -> GDShopDialogItem.GDShopDialogItem -> IO (())
equip_impl this item = do
        readIORef (item).equip >>= \javaGuardValue_ -> when (javaGuardValue_ && ((jget (item).level) > 0)) $ do
            Control.Monad.void (HashMap.put ((jget (this).equippedField)) (jget (item).category) (jget (item).id))
        pure ()


-- throws Exception
save :: (JavaObjectClass this_) => this_ -> IO (String)
save object_ = jmethod object_ "save" (\() -> (save_impl (javaCast object_ :: GDShopDialog))) ()

save_super :: (JavaObjectClass this_) => this_ -> IO (String)
save_super object_ = (save_impl (javaCast object_ :: GDShopDialog))

save_impl :: GDShopDialog -> IO (String)
save_impl this = do
        data_ <- (JSONObject.new_)
        jpure ((jget (this).items)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDShopDialogItem.GDShopDialogItem) >>= \item -> javaIteration (pure ()) $ do
            readIORef ((jget item)).level >>= \javaGuardValue_ -> when (javaGuardValue_ <= 0) $ do
                throwIO JavaContinue
            state <- (JSONObject.new_)
            Control.Monad.void (JSONObject.put state "level" (jget ((jget item)).level))
            hoisted_N70775 <- (GDShopDialog.equipped this (jget ((jget item)).category))
            Control.Monad.void (JSONObject.put state "equipped" ((jget ((jget item)).id) == (hoisted_N70775)))
            Control.Monad.void (JSONObject.put data_ (jget ((jget item)).id) state)
        (JSONObject.toString_j0 data_)


-- throws Exception
load :: (JavaObjectClass this_) => this_ -> String -> IO (())
load object_ a1 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: GDShopDialog))) () a1

load_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
load_super object_ a1 = (load_impl (javaCast object_ :: GDShopDialog)) a1

load_impl :: GDShopDialog -> String -> IO (())
load_impl this !saved = do
    javaCatchReturn $ do
        when (Prelude.null saved) $ do
            javaReturn (())
        data_ <- (JSONObject.new_1 saved)
        jpure ((jget (this).items)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDShopDialogItem.GDShopDialogItem) >>= \item -> javaIteration (pure ()) $ do
            (JSONObject.has data_ (jget ((jget item)).id)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            fields <- (JSONObject.getJSONObject data_ (jget ((jget item)).id))
            hoisted_N71274 <- (JSONObject.getInt fields "level")
            jset ((jget item)).level ((jmax (0) (hoisted_N71274)))
            (JSONObject.getBoolean fields "equipped") >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDShopDialog.equip this (jget item))
    pure ()


open :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
open object_ a1 a2 = jmethod object_ "open" (\() -> (open_impl (javaCast object_ :: GDShopDialog))) () a1 a2

open_super :: (JavaObjectClass this_) => this_ -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
open_super object_ a1 a2 = (open_impl (javaCast object_ :: GDShopDialog)) a1 a2

open_impl :: GDShopDialog -> GDGameLayer.GDGameLayer -> Int64 -> IO (())
open_impl this layer !frame = do
        jset (this).page (0)
        jset (this).offset (0)
        jset (this).boughtField (jforceString (""))
        jset (this).failureField (jforceString (""))
        jset (this).last (frame)
        jset (this).closedField ((Prelude.fromIntegral ((Prelude.negate 1) :: Int)))
        Control.Monad.void (GDGameLayer.setVisible layer True)
        pure ()


spendTokens :: (JavaObjectClass this_) => this_ -> GDShopDialogItem.GDShopDialogItem -> IO (())
spendTokens object_ a1 = jmethod object_ "spendTokens" (\() -> (spendTokens_impl (javaCast object_ :: GDShopDialog))) () a1

spendTokens_super :: (JavaObjectClass this_) => this_ -> GDShopDialogItem.GDShopDialogItem -> IO (())
spendTokens_super object_ a1 = (spendTokens_impl (javaCast object_ :: GDShopDialog)) a1

spendTokens_impl :: GDShopDialog -> GDShopDialogItem.GDShopDialogItem -> IO (())
spendTokens_impl this item = do
    javaCatchReturn $ do
        readIORef (item).locked >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            jset (this).failureField (jforceString ("Locked"))
            javaReturn (())
        (GDShopDialogItem.maxed item) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            readIORef (item).equip >>= \javaGuardValue_ -> if javaGuardValue_ then do
                Control.Monad.void (GDShopDialog.equip this item)
            else do
                jset (this).failureField (jforceString ("MaxLevel"))
            javaReturn (())
        funds <- (GDShopDialog.money_j1 this (jget (item).currency))
        price <- (GDShopDialogItem.price item)
        when (funds < price) $ do
            jset (this).failureField (jforceString ("NotEnoughMoney"))
            javaReturn (())
        Control.Monad.void (GDShopDialog.money_j2 this (jget (item).currency) (jint (funds - price)))
        jset (item).level (jint ((jget (item).level) + 1))
        readIORef (this).autoEquip >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            Control.Monad.void (GDShopDialog.equip this item)
        jset (this).boughtField (jforceString ((jget (item).id)))
    pure ()


current :: (JavaObjectClass this_) => this_ -> GDShopDialogItem.GDShopDialogItem -> IO (Bool)
current object_ a1 = jmethod object_ "current" (\() -> (current_impl (javaCast object_ :: GDShopDialog))) () a1

current_super :: (JavaObjectClass this_) => this_ -> GDShopDialogItem.GDShopDialogItem -> IO (Bool)
current_super object_ a1 = (current_impl (javaCast object_ :: GDShopDialog)) a1

current_impl :: GDShopDialog -> GDShopDialogItem.GDShopDialogItem -> IO (Bool)
current_impl this item = do
        hoisted_N72413 <- (ArrayList.isEmpty ((jget (this).groups)))
        jpure ((hoisted_N72413 || (((javaCast (jio (ArrayList.get ((jget (this).groups)) (jget (this).page))) :: String)) == (jget (item).category))))


columns :: (JavaObjectClass this_) => this_ -> IO (Int)
columns object_ = jmethod object_ "columns" (\() -> (columns_impl (javaCast object_ :: GDShopDialog))) ()

columns_super :: (JavaObjectClass this_) => this_ -> IO (Int)
columns_super object_ = (columns_impl (javaCast object_ :: GDShopDialog))

columns_impl :: GDShopDialog -> IO (Int)
columns_impl this = do
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jmax (1) (jindex ((jget (this).bounds)) (2)))) :: Int32) :: Int))


rowHeight :: (JavaObjectClass this_) => this_ -> IO (Int)
rowHeight object_ = jmethod object_ "rowHeight" (\() -> (rowHeight_impl (javaCast object_ :: GDShopDialog))) ()

rowHeight_super :: (JavaObjectClass this_) => this_ -> IO (Int)
rowHeight_super object_ = (rowHeight_impl (javaCast object_ :: GDShopDialog))

rowHeight_impl :: GDShopDialog -> IO (Int)
rowHeight_impl this = do
        hoisted_N72671 <- (GDShopDialog.columns this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((if (hoisted_N72671 > 1) then (jmin (jindex ((jget (this).bounds)) (8)) (jidiv ((jint ((jindex ((jget (this).bounds)) (20)) - (jindex ((jget (this).bounds)) (3))))) 2)) else (jindex ((jget (this).bounds)) (8)))) :: Int32) :: Int))


capacity :: (JavaObjectClass this_) => this_ -> IO (Int)
capacity object_ = jmethod object_ "capacity" (\() -> (capacity_impl (javaCast object_ :: GDShopDialog))) ()

capacity_super :: (JavaObjectClass this_) => this_ -> IO (Int)
capacity_super object_ = (capacity_impl (javaCast object_ :: GDShopDialog))

capacity_impl :: GDShopDialog -> IO (Int)
capacity_impl this = do
        hoisted_N72873 <- (GDShopDialog.columns this)
        hoisted_N72924 <- jpure ((jindex ((jget (this).bounds)) (20)))
        hoisted_N72950 <- jpure ((jindex ((jget (this).bounds)) (3)))
        hoisted_N72987 <- (GDShopDialog.rowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N72873 * (jmax (1) (jidiv ((jint (hoisted_N72924 + hoisted_N72950))) ((jint (hoisted_N72987 + (jindex ((jget (this).bounds)) (3)))))))))) :: Int32) :: Int))


left :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
left object_ a1 = jmethod object_ "left" (\() -> (left_impl (javaCast object_ :: GDShopDialog))) () a1

left_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
left_super object_ a1 = (left_impl (javaCast object_ :: GDShopDialog)) a1

left_impl :: GDShopDialog -> Int -> IO (Int)
left_impl this !index = do
        hoisted_N73068 <- jpure ((jindex ((jget (this).bounds)) (5)))
        hoisted_N73113 <- (GDShopDialog.columns this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N73068 + (jint ((jirem index hoisted_N73113) * ((jint ((jindex ((jget (this).bounds)) (7)) + (jindex ((jget (this).bounds)) (4)))))))))) :: Int32) :: Int))


top :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
top object_ a1 = jmethod object_ "top" (\() -> (top_impl (javaCast object_ :: GDShopDialog))) () a1

top_super :: (JavaObjectClass this_) => this_ -> Int -> IO (Int)
top_super object_ a1 = (top_impl (javaCast object_ :: GDShopDialog)) a1

top_impl :: GDShopDialog -> Int -> IO (Int)
top_impl this !index = do
        hoisted_N73251 <- jpure ((jindex ((jget (this).bounds)) (6)))
        hoisted_N73296 <- (GDShopDialog.columns this)
        hoisted_N73320 <- (GDShopDialog.rowHeight this)
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jint (hoisted_N73251 + (jint ((jidiv index hoisted_N73296) * ((jint (hoisted_N73320 + (jindex ((jget (this).bounds)) (3)))))))))) :: Int32) :: Int))


visibleCount :: (JavaObjectClass this_) => this_ -> IO (Int)
visibleCount object_ = jmethod object_ "visibleCount" (\() -> (visibleCount_impl (javaCast object_ :: GDShopDialog))) ()

visibleCount_super :: (JavaObjectClass this_) => this_ -> IO (Int)
visibleCount_super object_ = (visibleCount_impl (javaCast object_ :: GDShopDialog))

visibleCount_impl :: GDShopDialog -> IO (Int)
visibleCount_impl this = do
        size <- newIORef =<< jpure (0 :: Int)
        jpure ((jget (this).items)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDShopDialogItem.GDShopDialogItem) >>= \item -> javaIteration (pure ()) $ do
            (GDShopDialog.current this (jget item)) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                jset size (jint ((jget size) + 1))
        jpure ((Prelude.fromIntegral (Prelude.fromIntegral ((jget size)) :: Int32) :: Int))


input :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input object_ a1 a2 = jmethod object_ "input" (\() -> (input_impl (javaCast object_ :: GDShopDialog))) () a1 a2

input_super :: (JavaObjectClass this_) => this_ -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_super object_ a1 a2 = (input_impl (javaCast object_ :: GDShopDialog)) a1 a2

input_impl :: GDShopDialog -> GDInstructionState.GDInstructionState -> GDGameLayer.GDGameLayer -> IO (())
input_impl this state layer = do
    javaCatchReturn $ do
        readIORef (this).counter >>= \javaGuardValue_ -> when (javaGuardValue_ || ((jget (this).last) == (jio (GDInstructionState.frameIndex state)))) $ do
            javaReturn (())
        assignedValue <- (GDInstructionState.frameIndex state)
        jset (this).last (assignedValue)
        jset (this).boughtField (jforceString (""))
        jset (this).failureField (jforceString (""))
        (GDGameLayer.isVisible layer) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
            javaReturn (())
        x <- (GDInstructionState.dialogCoordinate state layer True)
        y <- (GDInstructionState.dialogCoordinate state layer False)
        (GDInstructionState.justPressed state "Escape") >>= \javaGuardValue_ -> when (javaGuardValue_ || (((((x >= (jindex ((jget (this).bounds)) (13))) && (x < (jint ((jindex ((jget (this).bounds)) (13)) + (jindex ((jget (this).bounds)) (15)))))) && (y >= (jindex ((jget (this).bounds)) (14)))) && (y < (jint ((jindex ((jget (this).bounds)) (14)) + (jindex ((jget (this).bounds)) (16)))))))) $ do
            jset (this).closedField ((jget (this).last))
            Control.Monad.void (GDGameLayer.setVisible layer False)
            javaReturn (())
        when (((((jio (ArrayList.size ((jget (this).groups)))) > 1) && (x >= (jindex ((jget (this).bounds)) (9)))) && (y >= (jindex ((jget (this).bounds)) (10)))) && (y < (jint ((jindex ((jget (this).bounds)) (10)) + (jindex ((jget (this).bounds)) (12)))))) $ do
            tab <- jpure ((jidiv ((jint (x - (jindex ((jget (this).bounds)) (9))))) ((jint ((jindex ((jget (this).bounds)) (11)) + (jindex ((jget (this).bounds)) (4)))))))
            when (tab < (jio (ArrayList.size ((jget (this).groups))))) $ do
                jset (this).page (tab)
                jset (this).offset (0)
            javaReturn (())
        size <- (GDShopDialog.visibleCount this)
        when (size > (jio (GDShopDialog.capacity this))) $ do
            edge <- jpure ((((x >= (jint ((jindex ((jget (this).bounds)) (0)) - 66))) && (x < (jindex ((jget (this).bounds)) (0)))) && (y >= (jindex ((jget (this).bounds)) (6)))))
            (GDInstructionState.justPressed state "Up") >>= \javaGuardValue_ -> when (javaGuardValue_ || ((edge && (y < (jidiv (jindex ((jget (this).bounds)) (1)) 2))))) $ do
                hoisted_N75226 <- jpure ((jget (this).offset))
                hoisted_N75241 <- (GDShopDialog.columns this)
                jset (this).offset ((jmax (0) (jint (hoisted_N75226 - hoisted_N75241))))
                javaReturn (())
            (GDInstructionState.justPressed state "Down") >>= \javaGuardValue_ -> when (javaGuardValue_ || edge) $ do
                when ((jint ((jget (this).offset) + (jio (GDShopDialog.capacity this)))) < size) $ do
                    assignedValue <- (GDShopDialog.columns this)
                    jset (this).offset ((jint ((jget (this).offset) + assignedValue)))
                javaReturn (())
        when ((x < 0) || (y < 0)) $ do
            javaReturn (())
        available <- newIORef =<< jpure (0 :: Int)
        Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).items)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDShopDialogItem.GDShopDialogItem) >>= \item -> javaIteration (pure ()) $ do
            (GDShopDialog.current this (jget item)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                throwIO JavaContinue
            hoisted_N75591 <- jpure ((jpostIncrement available (jint . (+ 1))))
            index <- jpure ((jint (hoisted_N75591 - (jget (this).offset))))
            when (index < 0) $ do
                throwIO JavaContinue
            when (index >= (jio (GDShopDialog.capacity this))) $ do
                throwIO JavaBreak
            left <- (GDShopDialog.left this index)
            top <- (GDShopDialog.top this index)
            when ((((x >= left) && (x < (jint (left + (jindex ((jget (this).bounds)) (7)))))) && (y >= top)) && (y < (jint (top + (jio (GDShopDialog.rowHeight this)))))) $ do
                Control.Monad.void (GDShopDialog.spendTokens this (jget item))
                javaReturn (())
    pure ()


glyph :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
glyph object_ a1 a2 a3 a4 a5 = jmethod object_ "glyph" (\() -> (glyph_impl (javaCast object_ :: GDShopDialog))) () a1 a2 a3 a4 a5

glyph_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
glyph_super object_ a1 a2 a3 a4 a5 = (glyph_impl (javaCast object_ :: GDShopDialog)) a1 a2 a3 a4 a5

glyph_impl :: GDShopDialog -> Graphics.Graphics -> String -> Int -> Int -> Int -> IO (())
glyph_impl this g !key !x !y !size = do
        (HashMap.containsKey ((jget (this).icons)) key) >>= \javaGuardValue_ -> when javaGuardValue_ $ do
            hoisted_N76220 <- (HashMap.get ((jget (this).icons)) key)
            Control.Monad.void (GDWorldImage.draw_j6 ((jindex (((javaCast hoisted_N76220 :: JavaArray (GDWorldImage.GDWorldImage)))) (0))) g x y 0 size size)
        pure ()


paintRow :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDShopDialogItem.GDShopDialogItem -> Int -> Int -> IO (())
paintRow object_ a1 a2 a3 a4 = jmethod object_ "paintRow" (\() -> (paintRow_impl (javaCast object_ :: GDShopDialog))) () a1 a2 a3 a4

paintRow_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> GDShopDialogItem.GDShopDialogItem -> Int -> Int -> IO (())
paintRow_super object_ a1 a2 a3 a4 = (paintRow_impl (javaCast object_ :: GDShopDialog)) a1 a2 a3 a4

paintRow_impl :: GDShopDialog -> Graphics.Graphics -> GDShopDialogItem.GDShopDialogItem -> Int -> Int -> IO (())
paintRow_impl this g item !left !top = do
        w <- jpure ((jindex ((jget (this).bounds)) (7)))
        h <- (GDShopDialog.rowHeight this)
        Control.Monad.void (GDSettingsDialog.box g left top w h (if (jget (item).locked) then 0x503b54 else 0x283f5e))
        hoisted_N76688 <- jpure ((jget (item).locked))
        state <- jpure ((if hoisted_N76688 then (jget (item).lockReason) else (if (jio (GDShopDialogItem.maxed item)) then ((if ((jget (item).id) == (jio (GDShopDialog.equipped this (jget (item).category)))) then "Equipped" else (if (jget (item).equip) then "Equip" else "Owned"))) else (jconcatStrings [(javaToString (jio (GDShopDialogItem.price item))), (" "), ((jget (item).currency))]))))
        (GDShopDialog.columns this) >>= \javaGuardValue_ -> if (javaGuardValue_ == 1) then do
            Control.Monad.void (GDShopDialog.glyph this g (jget (item).icon) (jint (left + 14)) (jint (top + (jidiv ((jint (h - 54))) 2))) 54)
            Control.Monad.void (GDSettingsDialog.text g (jconcatStrings [((jget (item).title)), (((if ((jget (item).max) > 1) then (jconcatStrings [("   "), (javaToString (jget (item).level)), ("/"), (javaToString (jget (item).max))]) else "")))]) (jint (left + 86)) (jint (top + (jidiv h 3))) 0xffffff)
            Control.Monad.void (GDSettingsDialog.text g (jget (item).description) (jint (left + 86)) (jint (top + (jidiv (jint (2 * h)) 3))) 0x99c4ef)
            Control.Monad.void (GDSettingsDialog.box g (jint ((jint (left + w)) - 177)) (jint (top + 16)) 158 (jint (h - 32)) (if (jget (item).locked) then 0x7e4863 else 0x1b7260))
            Control.Monad.void (GDSettingsDialog.center g state (jint ((jint (left + w)) - 98)) (jint (top + (jidiv h 2))))
        else do
            center <- jpure ((jint (left + (jidiv w 2))))
            Control.Monad.void (GDShopDialog.glyph this g (jget (item).icon) (jint (center - 40)) (jint (top + 22)) 80)
            Control.Monad.void (GDSettingsDialog.center g (jget (item).title) center (jint (top + 122)))
            Control.Monad.void (GDSettingsDialog.box g (jint (left + 8)) (jint ((jint (top + h)) - 63)) (jint (w - 16)) 50 0x1b7260)
            Control.Monad.void (GDSettingsDialog.center g state center (jint ((jint (top + h)) - 38)))
        pure ()


paintNotice :: Graphics.Graphics -> Int -> Int -> String -> IO (())
paintNotice g !x !y !message = do
        font <- (Graphics.getFont g)
        color <- (Graphics.getColor g)
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont g font)
            Control.Monad.void (Graphics.setColor_j1 g color)
            ) $ do
            hoisted_N78515 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 26)
            Control.Monad.void (Graphics.setFont g (hoisted_N78515))
            hoisted_N78601 <- (Font.stringWidth ((jio (Graphics.getFont g))) message)
            w <- jpure ((jint (hoisted_N78601 + 22)))
            Control.Monad.void (GDSettingsDialog.box g (jint (x - (jidiv w 2))) (jint (y - 20)) w 40 0x18354e)
            Control.Monad.void (GDSettingsDialog.center g message x y)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint object_ a1 a2 a3 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: GDShopDialog))) () a1 a2 a3

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> Int -> Int -> IO (())
paint_super object_ a1 a2 a3 = (paint_impl (javaCast object_ :: GDShopDialog)) a1 a2 a3

paint_impl :: GDShopDialog -> Graphics.Graphics -> Int -> Int -> IO (())
paint_impl this g !x !y = do
    javaCatchReturn $ do
        original <- (Graphics.getFont g)
        color <- (Graphics.getColor g)
        width <- jpure ((jindex ((jget (this).bounds)) (0)))
        height <- jpure ((jindex ((jget (this).bounds)) (1)))
        (\cleanup_ action_ -> Control.Exception.finally action_ cleanup_) (do
            Control.Monad.void (Graphics.setFont g original)
            Control.Monad.void (Graphics.setColor_j1 g color)
            ) $ do
            hoisted_N79273 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 22)
            Control.Monad.void (Graphics.setFont g (hoisted_N79273))
            readIORef (this).counter >>= \javaGuardValue_ -> when javaGuardValue_ $ do
                Control.Monad.void (GDSettingsDialog.box g (jint (x + 5)) (jint (y + 5)) (jint (width - 10)) (jint (height - 10)) 0x162944)
                Control.Monad.void (GDShopDialog.glyph this g (jget (this).title) (jint (x + 13)) (jint (y + 7)) 32)
                Control.Monad.void (GDSettingsDialog.text g (javaToString (jget (this).amountField)) (jint (x + 51)) (jint (y + (jidiv height 2))) 0xffffff)
                javaReturn (())
            Control.Monad.void (GDSettingsDialog.box g (jint (x + 15)) (jint (y + 15)) (jint (width - 30)) (jint (height - 30)) 0x18263a)
            hoisted_N79843 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 30)
            Control.Monad.void (Graphics.setFont g (hoisted_N79843))
            Control.Monad.void (GDSettingsDialog.text g (jget (this).title) (jint (x + (jindex ((jget (this).bounds)) (5)))) (jint (y + 64)) 0xffffff)
            hoisted_N80043 <- (Font.getFont (Font.fACE_SYSTEM) (Font.sTYLE_BOLD) 22)
            Control.Monad.void (Graphics.setFont g (hoisted_N80043))
            hoisted_N80160 <- (GDShopDialog.money_j1 this "Coins")
            hoisted_N80191 <- (GDShopDialog.money_j1 this "Gems")
            Control.Monad.void (GDSettingsDialog.text g (jconcatStrings [("Coins "), (javaToString hoisted_N80160), ("     Gems "), (javaToString hoisted_N80191)]) (jint (x + (jidiv width 2))) (jint (y + 64)) 0xfadb77)
            Control.Monad.void (GDSettingsDialog.box g (jint (x + (jindex ((jget (this).bounds)) (13)))) (jint (y + (jindex ((jget (this).bounds)) (14)))) (jindex ((jget (this).bounds)) (15)) (jindex ((jget (this).bounds)) (16)) 0x9b4564)
            Control.Monad.void (GDSettingsDialog.center g "X" (jint ((jint (x + (jindex ((jget (this).bounds)) (13)))) + (jidiv (jindex ((jget (this).bounds)) (15)) 2))) (jint ((jint (y + (jindex ((jget (this).bounds)) (14)))) + (jidiv (jindex ((jget (this).bounds)) (16)) 2))))
            (ArrayList.size ((jget (this).groups))) >>= \javaGuardValue_ -> when (javaGuardValue_ > 1) $ do
                forM_ [0 .. (jio (ArrayList.size ((jget (this).groups)))) - 1] $ \i -> javaIteration (pure ()) $ do
                    tab <- jpure ((jint ((jint (x + (jindex ((jget (this).bounds)) (9)))) + (jint (i * ((jint ((jindex ((jget (this).bounds)) (11)) + (jindex ((jget (this).bounds)) (4))))))))))
                    Control.Monad.void (GDSettingsDialog.box g tab (jint (y + (jindex ((jget (this).bounds)) (10)))) (jindex ((jget (this).bounds)) (11)) (jindex ((jget (this).bounds)) (12)) (if ((jget (this).page) == i) then 0x3574aa else 0x324763))
                    hoisted_N81076 <- (ArrayList.get ((jget (this).groups)) i)
                    Control.Monad.void (GDSettingsDialog.center g (javaCast hoisted_N81076 :: String) (jint (tab + (jidiv (jindex ((jget (this).bounds)) (11)) 2))) (jint ((jint (y + (jindex ((jget (this).bounds)) (10)))) + (jidiv (jindex ((jget (this).bounds)) (12)) 2))))
            available <- newIORef =<< jpure (0 :: Int)
            Control.Exception.handle (\JavaBreak -> pure ()) $ jpure ((jget (this).items)) >>= \iterable_ -> JavaForEach.jforEach iterable_ $ \element_ -> newIORef (javaCast element_ :: GDShopDialogItem.GDShopDialogItem) >>= \item -> javaIteration (pure ()) $ do
                (GDShopDialog.current this (jget item)) >>= \javaGuardValue_ -> when (Prelude.not javaGuardValue_) $ do
                    throwIO JavaContinue
                hoisted_N81454 <- jpure ((jpostIncrement available (jint . (+ 1))))
                index <- jpure ((jint (hoisted_N81454 - (jget (this).offset))))
                when (index < 0) $ do
                    throwIO JavaContinue
                when (index >= (jio (GDShopDialog.capacity this))) $ do
                    throwIO JavaBreak
                hoisted_N81624 <- (GDShopDialog.left this index)
                hoisted_N81665 <- (GDShopDialog.top this index)
                Control.Monad.void (GDShopDialog.paintRow this g (jget item) (jint (x + hoisted_N81624)) (jint (y + hoisted_N81665)))
            count <- (GDShopDialog.visibleCount this)
            when (count > (jio (GDShopDialog.capacity this))) $ do
                edge <- jpure ((jint ((jint (x + width)) - 61)))
                Control.Monad.void (GDSettingsDialog.box g edge (jint (y + (jindex ((jget (this).bounds)) (6)))) 39 50 0x316eaf)
                Control.Monad.void (GDSettingsDialog.center g "^" (jint (edge + 20)) (jint ((jint (y + (jindex ((jget (this).bounds)) (6)))) + 25)))
                Control.Monad.void (GDSettingsDialog.box g edge (jint ((jint (y + height)) - 89)) 39 50 0x316eaf)
                Control.Monad.void (GDSettingsDialog.center g "v" (jint (edge + 20)) (jint ((jint (y + height)) - 64)))
                hoisted_N82348 <- jpure ((jget (this).offset))
                hoisted_N82409 <- jpure ((jget (this).offset))
                hoisted_N82424 <- (GDShopDialog.capacity this)
                Control.Monad.void (GDSettingsDialog.text g (jconcatStrings [(javaToString ((jint (hoisted_N82348 + 1)))), (" - "), (javaToString (jmin (count) (jint (hoisted_N82409 + hoisted_N82424)))), (" / "), (javaToString count)]) (jint (x + (jindex ((jget (this).bounds)) (5)))) (jint (y + 139)) 0xb5deff)
    pure ()

-- Java nested class GDShopDialogItem: move it to its own module GDShopDialogItem

