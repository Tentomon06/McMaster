{-|
Module      : 1JC3-Assign4.Assign_4.hs
Copyright   :  (c) Curtis D'Alves 2021
License     :  GPL (see the LICENSE file)
Maintainer  :  none
Stability   :  experimental
Portability :  portable

Description:
  Assignment 4 - McMaster CS 1JC3 2021
-}
module Assign_4 where

import Test.QuickCheck

-----------------------------------------------------------------------------------------------------------
-- INSTRUCTIONS              README!!!
-----------------------------------------------------------------------------------------------------------
-- 1) DO NOT DELETE/ALTER ANY CODE ABOVE THESE INSTRUCTIONS
-- 2) DO NOT REMOVE / ALTER TYPE DECLERATIONS (I.E THE LINE WITH THE :: ABOUT THE FUNCTION DECLERATION)
--    IF YOU ARE UNABLE TO COMPLETE A FUNCTION, LEAVE IT'S ORIGINAL IMPLEMENTATION (I.E. THROW AN ERROR)
-- 3) MAKE SURE THE PROJECT COMPILES (I.E. RUN STACK BUILD AND MAKE SURE THERE ARE NO ERRORS) BEFORE
--    SUBMITTING, FAILURE TO DO SO WILL RESULT IN A MARK OF 0
-- 4) REPLACE macid = "TODO" WITH YOUR ACTUAL MACID (EX. IF YOUR MACID IS jim THEN macid = "jim")
-----------------------------------------------------------------------------------------------------------

-- Name: Matthew Lindo-Diogo
-- Date: April 9th 2025
macid :: String
macid = "lindodim"

{- --------------------------------------------------------------------
 - Datatype: MathExpr
 - --------------------------------------------------------------------
 - Description: An Abstract Syntax Tree (AST) for encoding mathematical
 -              expressions
 - Example: The expression
 -                (abs (2*X + 1)) ^ 3
 -          can be encoded as
 -                Power 3 (Func1 Abs
 -                              (Func2 Add (Func2 Mult (Coef 2) X)
 -                                         (Coef 1)))
 - --------------------------------------------------------------------
 -}
data MathExpr a =
    X
  | Coef a
  | Add (MathExpr a) (MathExpr a)
  | Mult (MathExpr a) (MathExpr a)
  | Power (MathExpr a) Int
  | Cos (MathExpr a)
  | Sin (MathExpr a)
  | Abs (MathExpr a)
  deriving (Eq,Show,Read)

{- -----------------------------------------------------------------
 - eval
 - -----------------------------------------------------------------
 - Description:
 -    Eval is used to evaluate a mathemtical expression
 -}
eval :: (Floating a, Eq a) => MathExpr a -> a -> a
 eval expr v = case expr of
   X              -> v
   Coef c         -> c
   Add e1 e2      -> eval e1 v + eval e2 v
   Mult e1 e2     -> eval e1 v * eval e2 v
   Power e n      -> eval e v ^^ n
   Cos e          -> cos (eval e v)
   Sin e          -> sin (eval e v)
   Abs e          -> abs (eval e v)
{- -----------------------------------------------------------------
 - instance Num a => Num (MathExpr a)
 - -----------------------------------------------------------------
 - Description:
 -    This changes the type class of an expression to Num to analyze how the function works.
 -}
instance Num a => Num (MathExpr a) where
  x + y         = Add x y
  x * y         = Mult x y
  negate x      = Mult (Coef (fromInteger (-1))) x
  abs x         = Abs x
  fromInteger i = Coef (fromInteger i)
  signum _      = error "signum is left un-implemented"

{- -----------------------------------------------------------------
 - instance Fractional a => Fractional (MathExpr a)
 - -----------------------------------------------------------------
 - Description:
 -    TODO add comments
 -}
instance Fractional a => Fractional (MathExpr a) where
  recip e        = Power e (-1)
  fromRational r = Coef (fromRational r)

{- -----------------------------------------------------------------
 - instance Floating a => Floating (MathExpr a)
 - -----------------------------------------------------------------
 - Description:
 -    This changes functions to the float type clas which allows functions like pi sin and cos to work
 -}
instance Floating a => Floating (MathExpr a) where
  pi      = Coef pi
  sin     = Sin
  cos     = Cos
  log     = error "log is left un-implemented"
  asin _  = error "asin is left un-implemented"
  acos _  = error "acos is left un-implemented"
  atan _  = error "atan is left un-implemented"
  sinh _  = error "sinh is left un-implemented"
  cosh _  = error "cosh is left un-implemented"
  tanh _  = error "tanh is left un-implemented"
  asinh _ = error "asinh is left un-implemented"
  acosh _ = error "acosh is left un-implemented"
  atanh _ = error "atanh is left un-implemented"
  exp _   = error "exp is left un-implemented"
  sqrt _  = error "sqrt is left un-implemented"

{- -----------------------------------------------------------------
 - diff
 - -----------------------------------------------------------------
 - Description:
 -    TODO add comments
 -}
diff :: (Floating a, Eq a) => MathExpr a -> MathExpr a
 diff expr = case expr of
   X              -> Coef 1
   Coef _         -> Coef 0
   Add u v        -> Add (diff u) (diff v)
   Mult u v       -> Add (Mult (diff u) v) (Mult u (diff v))
   Power u n
     | n == 0     -> Coef 0
     | otherwise  -> Mult (Mult (Coef (fromIntegral n)) (Power u (n - 1))) (diff u)
   Sin u          -> Mult (Cos u) (diff u)
   Cos u          -> Mult (Coef (-1)) (Mult (Sin u) (diff u))
   Abs u          -> error "Derivative of abs is not defined for symbolic differentiation"
 

{- -----------------------------------------------------------------
 - pretty
 - -----------------------------------------------------------------
 - Description:

 -}
-- NOTE: you'll have to test pretty yourself
pretty :: (Show a) => MathExpr a -> String
pretty expr = case expr of
  X             -> "x"
  Coef c        -> show c
  Add e1 e2     -> "(" ++ pretty e1 ++ " + " ++ pretty e2 ++ ")"
  Mult e1 e2    -> "(" ++ pretty e1 ++ " * " ++ pretty e2 ++ ")"
  Power e n     -> "(" ++ pretty e ++ " ^^ " ++ show n ++ ")"
  Sin e         -> "sin(" ++ pretty e ++ ")"
  Cos e         -> "cos(" ++ pretty e ++ ")"
  Abs e         -> "abs(" ++ pretty e ++ ")"


{- -----------------------------------------------------------------
 - Test Cases
 - -----------------------------------------------------------------
 -}
infix 4 =~
(=~) :: (Floating a,Ord a) => a -> a -> Bool
x =~ y = abs (x - y) <= 1e-4

{- EXAMPLE
 - Function: eval
 - Property: eval (Func2 Add (Coef x) X) y is correct for all x,y
 - Actual Test Result: Pass
 -}
evalProp0 :: (Float,Float) -> Bool
evalProp0 (x,y) = (x + y) =~ eval (Add (Coef x) X) y

runEvalProp0 :: IO ()
runEvalProp0 = quickCheck  evalProp0

-- TODO add more quickcheck test cases here
{- 
 - Function: eval
 - Property: eval (Func2 Mult (Coef x) X) y is correct for all x,y
 - Actual Test Result: Pass
 
 evalProp1 :: (Float,Float) -> Bool
 evalProp1 (x,y) = (x * y) =~ eval (Mult (Coef x) X) y
 
 runEvalProp1 :: IO ()
 runEvalProp1 = quickCheck evalProp1
-}

{- 
 - Function: eval
 - Property: eval (Power X n) x is equal to x raised to the power n
 - Actual Test Result: Pass

 evalProp2 :: (Float,Int) -> Bool
 evalProp2 (x,n) = 
   let safeN = abs (n `mod` 5)  -- restrict power to small positive number
   in x ^^ safeN =~ eval (Power X safeN) x
 
 runEvalProp2 :: IO ()
 runEvalProp2 = quickCheck evalProp2
-}

{- 
 - Function: eval
 - Property: eval (Cos X) x is equal to cos x
 - Actual Test Result: Pass
 
evalProp3 :: Float -> Bool
evalProp3 x = cos x =~ eval (Cos X) x

runEvalProp3 :: IO ()
runEvalProp3 = quickCheck evalProp3
-}

{- 
 - Function: eval
 - Property: eval (Sin X) x is equal to sin x
 - Actual Test Result: Pass
 
 evalProp4 :: Float -> Bool
 evalProp4 x = sin x =~ eval (Sin X) x
 
 runEvalProp4 :: IO ()
 runEvalProp4 = quickCheck evalProp4
 -}

{- 
 - Function: eval
 - Property: eval (Power (Abs (Add (Mult (Coef 2) X) (Coef 1))) 3) x is equal to (abs (2*x + 1))^3
 - Actual Test Result: Pass
 
 evalProp5 :: Float -> Bool
 evalProp5 x = (abs (2*x + 1))^^3 =~ eval (Power (Abs (Add (Mult (Coef 2) X) (Coef 1))) 3) x
 
 runEvalProp5 :: IO ()
 runEvalProp5 = quickCheck evalProp5
-}