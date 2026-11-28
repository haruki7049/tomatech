{-# LANGUAGE GADTs #-}

module TomaTech.Timer (Timer (Timer), TimerState (Running, Paused, Idle)) where

data TimerState where
  Running :: TimerState
  Paused :: TimerState
  Idle :: TimerState

data Timer = Timer TimerState
