{-# LANGUAGE DeriveGeneric #-}

-- Haskell language test: algebraic data types, typeclasses, higher-order
-- functions, pattern matching, records, and IO.
module Main (main) where

import Data.List (sortOn)
import GHC.Generics (Generic)

data Role = Admin | Editor | Viewer
  deriving (Eq, Ord, Show)

data User = User
  { userId :: Int,
    userName :: String,
    userRole :: Role
  }
  deriving (Eq, Show, Generic)

class Describable a where
  describe :: a -> String

instance Describable User where
  describe user = userName user ++ " (" ++ show (userRole user) ++ ")"

roleLabel :: Role -> String
roleLabel Admin = "administrator"
roleLabel Editor = "editor"
roleLabel Viewer = "viewer"

findUser :: Int -> [User] -> Either String User
findUser wantedId = go
  where
    go [] = Left ("user " ++ show wantedId ++ " not found")
    go (user : users)
      | userId user == wantedId = Right user
      | otherwise = go users

privileged :: User -> Bool
privileged user = userRole user `elem` [Admin, Editor]

main :: IO ()
main = do
  let users =
        [ User 1 "Alice" Admin,
          User 2 "Bob" Editor,
          User 3 "Carol" Viewer
        ]
      sortedUsers = sortOn userName users
      names = map userName sortedUsers

  case (findUser 1 users, findUser 99 users) of
    (Right user, Left missing) -> do
      putStrLn (describe user)
      putStrLn missing
    _ -> error "unexpected lookup result"

  if length (filter privileged users) == 2
    then putStrLn ("roles: " ++ unwords (map (roleLabel . userRole) users))
    else error "unexpected privileged-user count"

  if names == ["Alice", "Bob", "Carol"]
    then putStrLn "Haskell test passed"
    else error "unexpected sort order"
