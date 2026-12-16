{-|
Module      : 1JC3-Assign2.Assign_2.hs
Copyright   :  (c) William M. Farmer 2024
License     :  GPL (see the LICENSE file)
Maintainer  :  none
Stability   :  experimental
Portability :  portable

Description:
  Assignment 2 - McMaster CS 1JC3 2025
-}
module Assign_2 where
import qualified GHC.TypeLits as List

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

-- Name: TODO add name
-- Date: TODO add date
macid :: String
macid = "lindodim"

type GaussianInt = (Integer,Integer)

{- -----------------------------------------------------------------
 - gaussReal
 - -----------------------------------------------------------------
 - Description:
 -   This line of code takes the real value of a given gausian integer and returns it
 -}
gaussReal :: GaussianInt -> Integer
gaussReal (x,y) = x 

{- -----------------------------------------------------------------
 - gaussImag
 - -----------------------------------------------------------------
 - Description:
 -   This code takes the imaginary value of a given gausian integer and returns
 -}
gaussImag :: GaussianInt -> Integer
gaussImag (x,y) = y

{- -----------------------------------------------------------------
 - gaussConj
 - -----------------------------------------------------------------
 - Description:
 -   This code gives you the conjucate of a given gausian integer, as the form of the conjucate is one in which the middle operation has been swaped from either addition to subtraction
 -   or subtraction to addition it takes the negative multiple of the imaginary value which is where the addition or subtraction needs to be flipped
 -}
gaussConj :: GaussianInt -> GaussianInt
gaussConj (x,y) = (x,-y)

{- -----------------------------------------------------------------
 - gaussAdd
 - -----------------------------------------------------------------
 - Description:
 -   This code follows the rules of gaussian integer addition adding the individual real number and individual imaginary numbers and not allowing them to interact, as they occupy differnt
 -   sets and would not be able to interact
 -}
gaussAdd :: GaussianInt -> GaussianInt -> GaussianInt
gaussAdd (x1,y1) (x2,y2) = (x1+x2, y1+y2)


{- -----------------------------------------------------------------
 - gaussMul
 - -----------------------------------------------------------------
 - Description:
 -  This code follows the rules of gaussian integer multiplication multiplying the individual real number and individual imaginary numbers and not allowing them to interact, as they occupy differnt
 -  sets and would not be able to interact
 -}
gaussMul :: GaussianInt -> GaussianInt -> GaussianInt
gaussMul (x1,y1) (x2,y2) = (x1*x2-y1*y2, x1*y2+y1*x2)


{- -----------------------------------------------------------------
 - gaussNorm
 - -----------------------------------------------------------------
 -- Description:
 -   This code follows the definition of normalization that it is equivalent to the sum of the both values squared. and so it takes the first value multiples it by itself and does the same for the second value
 -   and then adds them resulting in an integer value.
 -}
gaussNorm :: GaussianInt -> Integer
gaussNorm (x,y) = x*x + y*y

{- -----------------------------------------------------------------
 - gaussAddList
 - -----------------------------------------------------------------
 - Description:
 -   This function is applied to three seperate cases in the case of an empty list the function results in a gausian integer of (0,0) the case is then tested on a list of guasian integers
 -   that contains only one integer and that results in the gausian integer being retured. The final case is a list with multiple gausian integers which is a recursive case in which the list
 -   will first take the head and then it will take the head of the tail etc... and then all of the values will be added using the gausian addition function previously defined.
 -}
gaussAddList :: [GaussianInt] -> GaussianInt
gaussAddList [] = (0,0)
gaussAddList [x] = x
gaussAddList (x:xs) = gaussAdd x (gaussAddList xs)

{- -----------------------------------------------------------------
 - gaussMulList
 - -----------------------------------------------------------------
 - Description:
 -   This function follows all of the same principles as the prior GaussAddList function but instead when the funciton is applied to an empty list its results in a gausian integer of (1,0)
 -   being retured and aswell in the last step instead of using the gaussAddList function it uses the gaussMullist function and multiplies all the values together.
 -}
gaussMulList :: [GaussianInt] -> GaussianInt
gaussMulList [] = (1,0)
gaussMulList [x] = x
gaussMulList (x:xs) = gaussMul x (gaussMulList xs)

{- ------------------------------------------------------------------------
 - gaussCircle
 - ------------------------------------------------------------------------
 - Description:
 -   This fcuntion first starts by testing if it is an empty list for any value of n and if it is an empty list automatically returing an empty list. Next the function tests the first case to see if the normalization of the first
 -   value of the list is less then n and if it is it then begins a recursive case in which the first value of the function is added to the list and the function is then applied to the tail of the list.
 -   But if the first value or the value being tested at the time is not less then n it is not included in the list and the recrusion continues skipping that value.
 -}
gaussCircle :: [GaussianInt] -> Integer -> [GaussianInt]
gaussCircle [] _ = []  
gaussCircle (x:xs) n
  | gaussNorm x < n  = x : gaussCircle xs n  
  | otherwise = gaussCircle xs n  






-- TEST CASES --
{- 
Function: gaussReal
Test Case Number: 4
Input: (−3,−3), (3,−4), (1,0), (6,0)
Expected Output: -3, 3, 1, 6
Actual Output: -3, 3, 1, 6

Function: gaussImag
Test Case Number: 4
Input: (−3,−3), (3,−4), (1,0), (0,−7)
Expected Output: -3, -4, 0, -7
Actual Output: -3, -4, 0, -7

Function: gaussConj
Test Case Number: 4
Input: (-9, 10), (-11, -12), (-13, -14), (15, 16)
Expected Output: (-9, -10), (-11,12), (-13, 14), (15, -16)
Actual Output: (-9, -10), (-11,12), (-13, 14), (15, -16)

Function: gaussAdd
Test Case Number: 4
Input: (1, 2) + (3, 4), (-1, 3) + (2, -1), (-4, 5) + (0, 7), (6, -2) + (-3, -1)
Expected Output: (4, 6), (1, 2), (-4, 12), (3,-3) 
Actual Output: (4, 6), (1, 2), (-4, 12), (3,-3) 

Function: gaussMul
Test Case Number: 4
Input: (1, 2) * (3, 4), (-1, 3) * (2, -1), (-4, 5) * (0, 7), (6, -2) * (-3, -1)
Expected Output: (-5, 10), (1,7), (-35, -28), (-20,0)
Actual Output: (-5, 10), (1,7), (-35, -28), (-20,0)

Function: gaussNorm
Test Case Number: 4
Input: (9, 10), (11, 12), (-13, -14), (-15, -16)
Expected Output: 181, 265, 365, 481
Actual Output: 181, 265, 365, 481

Function: gaussAddList
Test Case Number: 4
Input: [], [(-1,4)], [(-1,3), (-2,8), (6,7)], [(-9,8), (-2,7), (13,5), (8,9), (-7,9)]
Expected Output: (0,0), (-1,4), (3,18), (3,38)
Actual Output: (0,0), (-1,4), (3,18), (3,38)

Function: gaussMulList
Test Case Number: 4
Input: [], [(7,-11)], [(2, 5), (7, -4), (0, -3)], [(4, -6), (3, 1), (10, 2), (-5, 4), (6, 11)]
Expected Output: (1,0), (7,-11), (81, -102), (-18616, 1248)
Actual Output: (1,0), (7,-11), (81, -102), (-18616, 1248)

Function: gaussCircle
Test Case Number: 4
Input: [] 9, [(2, 3), (-1, 4), (5, -6)] 50, [(7, -1), (0, 2), (3, -3), (-5, 6), (8, -9)] 7, [(-4, 8), (2, -7)] 11
Expected Output: [], [(2, 3), (-1, 4)], [(0, 2)], []
Actual Output: [], [(2, 3), (-1, 4)], [(0, 2)], []
-}
