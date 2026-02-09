module Main where

import Graphics.Gloss
import Tooling.Engine (initialState, renderState, updateState)

main :: IO ()
main = simulate
    (InWindow "Particle System" (800, 600) (100, 100))
    black
    60
    initialState
    renderState
    updateState