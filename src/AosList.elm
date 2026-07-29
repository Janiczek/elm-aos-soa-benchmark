module AosList exposing
    ( Model
    , generate
    , kineticEnergy
    , step
    , sumXFold
    , sumXMap
    )

import Types exposing (Particle, particleAt)


type alias Model =
    List Particle


generate : Int -> Model
generate n =
    List.map particleAt (List.range 0 (n - 1))


step : Model -> Model
step particles =
    List.map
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
        |> List.foldl
            (\p acc -> acc + 0.5 * p.mass * (p.vx * p.vx + p.vy * p.vy))
            0


sumXFold : Model -> Float
sumXFold particles =
    particles
        |> List.foldl
            (\p acc -> acc + p.x)
            0


sumXMap : Model -> Float
sumXMap particles =
    particles
        |> List.map .x
        |> List.sum
