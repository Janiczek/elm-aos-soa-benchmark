module AosArray exposing
    ( Model
    , generate
    , kineticEnergy
    , step
    , sumXListMap
    , sumXMapList
    , sumXNative
    )

import Array exposing (Array)
import Types exposing (Particle, particleAt)


type alias Model =
    Array Particle


generate : Int -> Model
generate n =
    Array.initialize n particleAt


step : Model -> Model
step particles =
    Array.map
        (\p ->
            { x = p.x + p.vx
            , y = p.y + p.vy
            , vx = p.vx
            , vy = p.vy
            , mass = p.mass
            }
        )
        particles


kineticEnergy : Model -> Float
kineticEnergy particles =
    particles
        |> Array.foldl
            (\p acc -> acc + 0.5 * p.mass * (p.vx * p.vx + p.vy * p.vy))
            0


sumXNative : Model -> Float
sumXNative particles =
    particles
        |> Array.foldl (\p acc -> acc + p.x) 0


sumXListMap : Model -> Float
sumXListMap particles =
    particles
        |> Array.toList
        |> List.map .x
        |> List.sum


sumXMapList : Model -> Float
sumXMapList particles =
    particles
        |> Array.map .x
        |> Array.toList
        |> List.sum
