{-|
Module      : 1JC3-Assign3.Assign_3.hs
Copyright   :  (c) William M. Farmer 2024
License     :  GPL (see the LICENSE file)
Maintainer  :  none
Stability   :  experimental
Portability :  portable

Description:
  Assignment 3 - McMaster CS 1JC3 2024
-}
module Assign_3 where

-----------------------------------------------------------------------------------------------------------
-- INSTRUCTIONS              README!!!
-----------------------------------------------------------------------------------------------------------
-- 1) DO NOT DELETE/ALTER ANY CODE ABOVE THESE INSTRUCTIONS
-- 2) DO NOT REMOVE / ALTER TYPE DECLERATIONS (I.E., THE LINE WITH THE :: ABOUT THE FUNCTION DECLERATION)
--    IF YOU ARE UNABLE TO COMPLETE A FUNCTION, LEAVE IT'S ORIGINAL IMPLEMENTATION (I.E. THROW AN ERROR)
-- 3) MAKE SURE THE PROJECT COMPILES (I.E., RUN STACK BUILD AND MAKE SURE THERE ARE NO ERRORS) BEFORE
--    SUBMITTING, FAILURE TO DO SO WILL RESULT IN A MARK OF 0
-- 4) REPLACE macid = "TODO" WITH YOUR ACTUAL MACID (E.G., IF YOUR MACID IS jim THEN macid = "jim")
-----------------------------------------------------------------------------------------------------------

-- Name: Matthew Lindo-Diogo
-- Date: March 23rd 2025
macid :: String
macid = "lindodim"

{- -----------------------------------------------------------------
 - Datatypes
 - -----------------------------------------------------------------
 -}

data Poly a = 
    X
  | Coef a
  | Sum (Poly a) (Poly a)
  | Prod (Poly a) (Poly a)
  deriving Show

newtype PolyList a = PolyList [a]
  deriving Show

{- -----------------------------------------------------------------
 - polyFun
 - -----------------------------------------------------------------
 - Description:
 -    This function takes a given polynomial and then evaluates it at given X value.
 -} 
polyFun :: Num a => Poly a -> a -> a
polyFun X c = c
polyFun (Coef a) _ = a
polyFun (Sum p1 p2) c = polyFun p1 c + polyFun p2 c
polyFun (Prod p1 p2) c = polyFun p1 c * polyFun p2 c

{- -----------------------------------------------------------------
 - polyDegree
 - -----------------------------------------------------------------
 - Description:
 -    This function uses a recurive case to determine the highest exponent on the variable x in a given polynomial. if the degree is constant then it returns a zero if it zero then it is undefined
 -    so a -1 is returned. If not the max degree is returned.
 -}
polyDegree :: (Num a,Eq a) => Poly a -> Int
polyDegree X = 1
polyDegree (Coef a) = if a == 0 then -1 else 0
polyDegree (Sum p1 p2) = max (polyDegree p1) (polyDegree p2)
polyDegree (Prod p1 p2) = polyDegree p1 + polyDegree p2

{- -----------------------------------------------------------------
 - polyListFun
 - -----------------------------------------------------------------
 - Description: 
 -    This fcuntion evalutes a polynomial using horners method. The process it calculates from left to right by using the "foldr" function.
 -    
 -}
polyListFun :: Num a => PolyList a -> a -> a
polyListFun (PolyList coeffs) c =
  foldr (\a acc -> a + c * acc) 0 coeffs

{- -----------------------------------------------------------------
 - polyListDegree
 - -----------------------------------------------------------------
 - Description: 
 -    This function looks for the largest nonzero conefficient in a function, if there is a case where all the coefficient are zero a -1 is returned.
 -    
 -}
polyListDegree :: (Num a,Eq a) => PolyList a -> Int
polyListDegree (PolyList coeffs) =
  let nonZeroIndices = [i | (i, coef) <- zip [0..] coeffs, coef /= 0]
  in if null nonZeroIndices then -1 else maximum nonZeroIndices

{- -----------------------------------------------------------------
 - polyListSum
 - -----------------------------------------------------------------
 - Description:
 -    This fcuntion takes two polynomials, and adds them together. In a case where both functions are not the same length terms with a coefficient of zero are added.
 -}
polyListSum :: Num a => PolyList a -> PolyList a -> PolyList a
polyListSum (PolyList p1) (PolyList p2) =
  PolyList (zipWith (+) (pad p1 maxLen) (pad p2 maxLen))
  where
    maxLen = max (length p1) (length p2)
    pad lst n = lst ++ replicate (n - length lst) 0

{- -----------------------------------------------------------------
 - polyListProd
 - -----------------------------------------------------------------
 - Description:
 -    I couldnt figure this out.
-}


{- -----------------------------------------------------------------
 - polyListToPoly
 - -----------------------------------------------------------------
 - Description:
 -    This functions takes the values in a polynomial list and then uses them to form a polynomial function.
-}
polyListToPoly :: Num a => PolyList a -> Poly a
polyListToPoly (PolyList []) = Coef 0  
polyListToPoly (PolyList (c:cs)) = Sum (Coef c) (Prod X (polyListToPoly (PolyList cs)))

{- -----------------------------------------------------------------
  - polyToPolyList
  - -----------------------------------------------------------------
  - Description:
  -    This fcuntion converts a polynomial and then trasferws it into a list uses multiple helper functions aswell as a recursive case. The first helper function "collectTerms" this funcitons takes 
  -    all the terms in the polynomial and transferws it into a list. "addlists" this function makes sure that the two lists are the same length then adds. "mulLists" takes all the terms in a list and then adds X's to them.
  -    "trimZeros" removes the extra zeros that were added. 
-}
polyToPolyList :: (Num a, Eq a) => Poly a -> PolyList a
polyToPolyList poly = PolyList (trimZeros (collectTerms poly))
  where
    
    collectTerms :: (Num a) => Poly a -> [a]
    collectTerms (Coef c) = [c]
    collectTerms X        = [0, 1]  
    collectTerms (Sum p q) = addLists (collectTerms p) (collectTerms q)
    collectTerms (Prod p q) = mulLists (collectTerms p) (collectTerms q)
    
    
    addLists xs ys = zipWith (+) (pad xs) (pad ys)
      where
        pad zs = zs ++ replicate (maxLen - length zs) 0
        maxLen = max (length xs) (length ys)

    
    mulLists xs ys = foldl addLists [] $ zipWith mulByScalar ys [0..]
      where
        mulByScalar coeff pow = replicate pow 0 ++ map (coeff *) xs
    
    
    trimZeros = reverse . dropWhile (== 0) . reverse
    




--- Test Cases:
{-
Function: polyFun
Test Case Number: 1, 2, 3, 4
Input: (X,3), coef(5),7, Sum(coef(2),X),4, prod(X,coef(3)),2
Expected Output: 3,5,6,6
Actual Output: 3,5,6,6
Rationale: These cases were tested because they were simple cases, to make sure the function could deal with a case of simple numbers, summation and products.
-}
{-
Function: polyDegree
Test Case Numbers: 1, 2, 3, 4
Input: X, Coef(0), Sum(Coef(5),X), Prod(Sum(Coef(2),X),Prod(X,Coef(3))), Coef(7)
Expected Output: 1, -1, 1, 3, 0
Actual Output: 1, -1, 1, 3, 0
Rationale: These cases were picked because it involves many different cases and types of cases 
-}
{-
Function:polyListFun
Test Case Numbers: 1, 2, 3
Input: PolyList [1,2,3], 2; PolyList [0,0,5], 3; PolyList [4], 10
Expected Output: 17, 45, 4
Actual Output: 17, 45, 4
Rationale: This was a simple case, a case with mostly zeros, and a case with a short list.
-}
{-
Function: polyDegree  
Test Case Numbers: 1, 2, 3, 4, 5  
Input: X, Coef(0), Sum(Coef(5),X), Prod(Sum(Coef(2),X),Prod(X,Coef(3))), Coef(7)  
Expected Output: 1, -1, 1, 3, 0  
Actual Output: 1, -1, 1, 3, 0  
Rationale: These were random cases
-}
{-
Function: polyListSum  
Test Case Numbers: 1, 2, 3  
Input: ([1, 2, 3], [4, 5, 6]), ([1, 2], [3, 4, 5]), ([0, 0, 1], [0, 0, 2])  
Expected Output: [5, 7, 9], [4, 6, 5], [0, 0, 3]  
Actual Output: [5, 7, 9], [4, 6, 5], [0, 0, 3]  
Rationale: These test cases were slected because there is one case where the functions are simple one where they are different length and one where they have mostly zeros 
-}
{-
Function: polyListProd  
Test Case Numbers:
Input: 
Expected Output: 
Actual Output: 
Rationale: 
-}
{-
Function: polyListToPoly
Test Case Numbers: 1, 2, 3
Input: PolyList [], PolyList [3], PolyList [1,2,3]
Expected Output: Coef 0, Coef 3, Sum (Coef 1) (Prod X (Sum (Coef 2) (Prod X (Coef 3))))
Actual Output: Coef 0, Coef 3, Sum (Coef 1) (Prod X (Sum (Coef 2) (Prod X (Coef 3))))
Rationale: these are different cases that were set up to test different lengths of lists and different values inside those lists. using an empty list and a full list
-}
{-
Function: polyToPolyList
Test Case Numbers: 1, 2, 3
Input: Coef 5, X, Sum (Coef 2) (Prod X (Coef 3))
Expected Output: PolyList [5], PolyList [0,1], PolyList [2,3]
Actual Output: PolyList [5], PolyList [0,1], PolyList [2,3]
Rationale: This was three different functions all using differnet cases of a simple function multiplication or addition.
-}