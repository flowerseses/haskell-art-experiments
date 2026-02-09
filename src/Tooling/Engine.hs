module Tooling.Engine (Particle(..), initialState, renderState, updateState) where

import Graphics.Gloss
import Graphics.Gloss.Data.ViewPort

-- | define a particle/agent
data Particle = Particle
    { position :: Point
    , velocity :: Vector
    }

type State = [Particle]

moveParticle :: Float -> Particle -> Particle
moveParticle dt p =
    let (x, y) = position p
        (vx, vy) = velocity p
        newX = x + vx * dt
        newY = y + vy * dt

        newVX = if newX > 400 || newX < -400 then -vx else vx
        newVY = if newY > 300 || newY < -300 then -vy else vy
    in
        p { position = (newX, newY), velocity = (newVX, newVY) }

renderState :: State -> Picture
renderState state = pictures $ map renderParticle state

renderParticle :: Particle -> Picture
renderParticle p =
    let (x, y) = position p
    in translate x y $ color red $ circleSolid 5

initialState :: State
initialState =
    [ Particle {position = (0, 0), velocity = (vx, vy)}
    | x <- [1..50]
    , let xFloat = fromIntegral x
    , let vx = sin xFloat*100
    , let vy = sin xFloat*100
    ]

updateState :: ViewPort -> Float -> [Particle] -> [Particle]
updateState _ dt state = map (moveParticle dt) state