module TomaTech.EntryPoint (entrypoint) where

import Control.Monad.IO.Class (MonadIO (liftIO))
import Options.Declarative (Arg, Cmd, Def, Flag, Option (get), run_)
import TomaTech.Timer ()

entrypoint :: IO ()
entrypoint = do
  run_ tomatech

-- Comamnd
tomatech ::
  Flag "g" '["greet"] "STRING" "greeting message" (Def "Hello" String) ->
  Arg "NAME" String ->
  Cmd "Simple CLI Pomodoro Timer" ()
tomatech msg name =
  liftIO $ putStrLn $ get msg ++ ", " ++ get name ++ "!"
