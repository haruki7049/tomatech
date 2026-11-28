module TomaTech.TimerSpec (spec) where

import Test.Hspec (Spec, describe, it, shouldNotBe)

spec :: Spec
spec = do
  describe "For testing the TDD way. Testing for 0 :: Int" $ do
    it "is not 1" $ do
      let left :: Int
          left = 0
          right :: Int
          right = 1

      left `shouldNotBe` right
