{-# LANGUAGE ExistentialQuantification #-}
{-|
Module      : HaskellExercises02.Spec
Copyright   :  (c) Curtis D'Alves 2020
License     :  GPL (see the LICENSE file)
Maintainer  :  none
Stability   :  experimental
Portability :  portable

Description:
  Contains Quickcheck tests for Exercises01 and a main function that runs each tests and prints the results
-}
module Main where

import qualified Exercises02 as E2
import Test.QuickCheck (quickCheck
                       ,quickCheckResult
                       ,quickCheckWithResult
                       ,stdArgs
                       ,maxSuccess
                       ,Result(Success)
                       ,within
                       ,Testable)
import Test.Hspec
import Test.QuickCheck.Property (property)

-------------------------------------------------------------------------------------------
-- * QuickCheck Tests

-- | Existential type wrapper for QuickCheck propositions, allows @propList@ to essentially
--   act as a heterogeneous list that can hold any quickcheck propositions of any type
data QuickProp = forall prop . Testable prop =>
                 QuickProp { quickPropName :: String
                           , quickPropMark :: Int
                           , quickPropFunc :: prop
                           }
-- :set -package hspec
-- | Boolean implication
(==>) :: Bool -> Bool -> Bool
x ==> y = (not x) || y
infixr 4 ==>

-- | QuickCheck proposition for testing Exercises02.nor
norProp :: Bool -> Bool -> Bool
norProp a b = (E2.nor a b) == not (a || b)

-- | QuickCheck proposition for testing Exercises02.nand
nandProp :: Bool -> Bool -> Bool
nandProp a b = (E2.nand a b) == (not (a && b))

-- | QuickCheck proposition for testing Exercises02.<==>
equivProp :: Bool -> Bool -> Bool
equivProp a b = (a E2.<==> b ) == ((a <= b) && (b <= a))

-- | QuickCheck proposition for testing Exercises02.abs
absProp :: Int -> Bool
absProp x = (E2.abs x) == (abs x)

-- | QuickCheck proposition for testing Exercises02.=/=
floatNotEqualsProp :: Float -> Float -> Bool
floatNotEqualsProp x y = not (abs (x-y) > 1e-3) || (x E2.=/= y)

-- | QuickCheck proposition for testing Exercises02.insFront
insFrontProp :: [Int] -> Bool
insFrontProp (x:xs) = E2.insFront (x:xs) == ([x, x] ++ xs)
insFrontProp []     = True

-- | QuickCheck proposition for testing Exercises02.halves
mod3Prop :: [Int] -> Bool
mod3Prop xs = and [ y == (x `mod` 3) | (x,y) <- (zip xs $ E2.mod3 xs) ]

-------------------------------------------------------------------------------------------
-- * Run Tests
main :: IO ()
main = hspec $ do
  describe "nor" $ do
    it "should correspond to class defined nor" $ property $ norProp
  describe "&&" $ do
    it "should correspond to class defined nand" $ property $ nandProp
  describe "<==>" $ do
    it "a <==> b should correspond to a is logically equivalent to b" $ property $ equivProp
  describe "abs" $ do
    it "should correspond to Prelude.abs" $ property $ absProp
  describe "=." $ do
    it "should be correct when the inputs adistance is greater than 1e-43" $ property $ floatNotEqualsProp
  describe "stack" $ do
    it "insFront (x:xs) should put x twice to the front of xs" $ property $ insFrontProp
  describe "mod3" $ do
    it "computing mod 3 of each element should be the corresponding element" $ property $ mod3Prop
