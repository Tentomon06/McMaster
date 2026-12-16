{-|
Module      : 1JC3-Assign1.Assign_1.hs
Copyright   :  (c) Curtis D'Alves 2022
License     :  GPL (see the LICENSE file)
Maintainer  :  none
Stability   :  experimental
Portability :  portable

Description:
  Assignment 1 - McMaster CS 1JC3 2025.

  Modified by I. Dema 19-JAN-2025.
-}
module Assign_1 where

-----------------------------------------------------------------------------------------------------------
-- INSTRUCTIONS              README!!!
-----------------------------------------------------------------------------------------------------------
-- 1) DO NOT DELETE/ALTER ANY CODE ABOVE THESE INSTRUCTIONS AND DO NOT ADD ANY IMPORTS
-- 2) DO NOT REMOVE / ALTER TYPE DECLERATIONS (I.E THE LINE WITH THE :: ABOUT THE FUNCTION DECLERATION)
--    IF YOU ARE UNABLE TO COMPLETE A FUNCTION, LEAVE IT'S ORIGINAL IMPLEMENTATION (I.E. THROW AN ERROR)
-- 3) MAKE SURE THE PROJECT COMPILES (I.E. RUN STACK BUILD AND MAKE SURE THERE ARE NO ERRORS) BEFORE
--    SUBMITTING, FAILURE TO DO SO WILL RESULT IN A MARK OF 0
-- 4) REPLACE macid = "TODO" WITH YOUR ACTUAL MACID (EX. IF YOUR MACID IS jim THEN macid = "jim")
-----------------------------------------------------------------------------------------------------------

-- Name: Matthew Lindo-Diogo
-- Date: Febuary 2nd 2025
macid :: String
macid = "lindodim"

(***) :: Double -> Double -> Double
x *** y = if x >= 0 then x ** y else -( (-x) ** y)

{- -----------------------------------------------------------------
 - cubicQ
 - -----------------------------------------------------------------
 - Description:
 -  This is a function following the given formula from the equation taking in the three first values of a cubic function to produce a portion of its discriminant.
 -}
cubicQ :: Double -> Double -> Double -> Double
cubicQ a b c = (3*a*c-b**2)/(9*(a**2))

q :: Double -> Double -> Double -> Double
q = cubicQ

{- -----------------------------------------------------------------
 - cubicR
 - -----------------------------------------------------------------
 - Description:
 -   This is a function following the given formula from the equation taking in the four values of a cubic function to produce the second portion of its discriminant.
 -}
cubicR :: Double -> Double -> Double -> Double -> Double
cubicR a b c d = (9*a*b*c-27*(a**2)*d-2*(b***3))/(54*(a**3))

r :: Double -> Double -> Double -> Double -> Double
r = cubicR

{- -----------------------------------------------------------------
 - cubicDiscSign
 - -----------------------------------------------------------------
 - Description:
 -   This is a fucntion which calculates the value of the discriminant of a cubic function and then, determines if it positive negative or zero. prodcuing a value of negative one for negative zero for zero and positive for positive.
 -}
cubicDiscSign :: Double -> Double -> Int
cubicDiscSign q r
  | (q**3+r**2) < 0 = -1
  | (q**3+r**2) == 0 = 0
  | (q**3+r**2) > 0 = 1

{- -----------------------------------------------------------------
 - cubicQ
 - -----------------------------------------------------------------
 - Description:
 -   This is a function which takes the two values used to find the discrimant of a cubic and finds a porition of the root solutions to the the cubic
 -}
cubicS :: Double -> Double -> Double
cubicS q r = (r + (((q *** 3) + (r ** 2)) ** 1/2)) *** (1/3)

s :: Double -> Double -> Double
s = cubicS

{- -----------------------------------------------------------------
 - cubicQ
 - -----------------------------------------------------------------
 - Description:
 -   This is a function which takes the two values used to find the discrimant of a cubic and finds a seperate porition of the root solutions to the the cubic
 -}
cubicT :: Double -> Double -> Double
cubicT q r = (r-(q***3+r**2)**1/2) *** (1/3)

t :: Double -> Double -> Double
t = cubicT

{- -----------------------------------------------------------------
 - cubicRealSolutions
 - -----------------------------------------------------------------
 - Description:
 -   This function first takes the value of the discrimanant that was perivously calculated and depending on if the result was positive zero or negative you will have get a different result. First if the function has a leading coefficent of zero you are automatically returned an empty set. If the function is negative you also are returned an empty set. If it is zero you are returened the three roots of the cubic function. If the value is positive you are returend the two positive roots of the cubic. These roots are defined as x(1-3) these roots are calcuated using the cubic(S,T) functions defined earlier. There are cases which can be imaginary but that secion of the code is excluded as a note.
 -}
cubicRealSolutions :: Double -> Double -> Double -> Double -> [Double]
cubicRealSolutions a b c d
  | a == 0      = []
  | sign == -1  = []
  | sign ==  0  = [x1, x2, x3]
  | sign ==  1  = [x1, x2]
  | otherwise   = []
  where
    sign = cubicDiscSign q r
    s    = cubicS q r
    t    = cubicT q r
    q    = cubicQ a b c
    r    = cubicR a b c d
    x1 = s+t-(b/3*a)
    x2 = (-(s+t)/2)-(b/(3*a)) -- (((-1)**1/2)*(3**1/2)/2)*(s-t)
    x3 = (-(s+t)/2)-(b/(3*a)) -- (((-1)**1/2)*(3**1/2)/2)*(s-t)




(===) :: Double -> Double -> Bool
x === y = let
  tol = 1e-3
  in abs (x-y) <= tol

{- -----------------------------------------------------------------
 - Test Cases
 - -----------------------------------------------------------------
 -}

-- TODO Add Test Cases for each of your functions below here


-- cubicRealSolutions:
-- cubicRealSolutions (1) (0) (-3) (0)
-- returns [] (correct)

-- cubicRealSolutions (1) (-3) (3) (-1)
-- returns [1.0,1.0,1.0] (correct)

-- cubicRealSolutions (1) (4) (-3) (1) 
-- returns [-1.8635677887870956,0.7841645776555832] (correct)

-- cubicQ:
-- cubicQ (1) (-7) (3)
-- returns (-4.444444444444445) (correct)

-- cubicQ (2) (0) (-13)
-- returns (-2.1666666666666665) (correct)

-- cubicQ (1) (0) (0)
--returns (0) (correct)

-- cubicR:
-- cubicR (1) (-4) (2) (12)
-- returns (-4.962962962962963) (correct)

-- cubicR (1) (0) (-2) (0)
-- returns (0) (correct)

-- cubicR (7) (13) (-2) (-1)
-- returns (-0.25423820321779506) (correct)

-- cubicS:
-- cubicS (0) (0) 
-- returns (0) (correct)

-- cubicT:
-- cubicT (1) (2.5)
-- returns -1.040041911525952