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
-- Date: TODO add date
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
 -    TODO add comments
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
 -    TODO add comments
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
 -    TODO add comments
 -}
polyListFun :: Num a => PolyList a -> a -> a
polyListFun (PolyList coeffs) c =
  foldr (\a acc -> a + c * acc) 0 coeffs

{- -----------------------------------------------------------------
 - polyListDegree
 - -----------------------------------------------------------------
 - Description:
 -    TODO add comments
 -}
polyListDegree :: (Num a,Eq a) => PolyList a -> Int
polyListDegree (PolyList coeffs) =
  let nonZeroIndices = [i | (i, coef) <- zip [0..] coeffs, coef /= 0]
  in if null nonZeroIndices then -1 else maximum nonZeroIndices

{- -----------------------------------------------------------------
 - polyListSum
 - -----------------------------------------------------------------
 - Description:
 -    TODO add comments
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
 -    TODO add comments
-}
polyListProd :: Num a => PolyList a -> PolyList a -> PolyList a
polyListProd (PolyList p) (PolyList q) = PolyList (multiplyLists p q)

-- Multiplies two coefficient lists
multiplyLists :: Num a => [a] -> [a] -> [a]
multiplyLists p q = foldl addTerm (replicate (length p + length q - 1) 0) (zip [0..] p)
  where
    addTerm acc (n, c) = zipWith (+) acc (replicate n 0 ++ map (* c) q)

{- -----------------------------------------------------------------
 - polyListToPoly
 - -----------------------------------------------------------------
 - Description:
 -    TODO add comments
-}
polyListToPoly :: Num a => PolyList a -> Poly a
polyListToPoly (PolyList []) = Coef 0  -- Base case: empty list is the zero polynomial
polyListToPoly (PolyList (c:cs)) = Sum (Coef c) (Prod X (polyListToPoly (PolyList cs)))

{- -----------------------------------------------------------------
  - polyToPolyList
  - -----------------------------------------------------------------
  - Description:
  -    TODO add comments
-}
polyToPolyList :: (Num a, Eq a) => Poly a -> PolyList a
polyToPolyList poly = PolyList (trimZeros (collectTerms poly))
  where
    -- Collects terms as a list of coefficients
    collectTerms :: (Num a) => Poly a -> [a]
    collectTerms (Coef c) = [c]
    collectTerms X        = [0, 1]  -- x = 0 + 1x
    collectTerms (Sum p q) = addLists (collectTerms p) (collectTerms q)
    collectTerms (Prod p q) = mulLists (collectTerms p) (collectTerms q)
    
    -- Adds two coefficient lists
    addLists xs ys = zipWith (+) (pad xs) (pad ys)
      where
        pad zs = zs ++ replicate (maxLen - length zs) 0
        maxLen = max (length xs) (length ys)

    -- Multiplies two coefficient lists (polynomial multiplication)
    mulLists xs ys = foldl addLists [] $ zipWith mulByScalar ys [0..]
      where
        mulByScalar coeff pow = replicate pow 0 ++ map (coeff *) xs
    
    -- Remove trailing zeros for proper form
    trimZeros = reverse . dropWhile (== 0) . reverse