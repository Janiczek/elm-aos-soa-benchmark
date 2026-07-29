module SoaList exposing
    ( Model
    , generate
    , kineticEnergy
    , step
    , sumX
    )

import Types exposing (nthMass, nthVx, nthVy, nthX, nthY)


type alias Model =
    { xs : List Float
    , ys : List Float
    , vxs : List Float
    , vys : List Float
    , masses : List Float
    }


generate : Int -> Model
generate n =
    let
        indices =
            List.range 0 (n - 1)
    in
    { xs = List.map nthX indices
    , ys = List.map nthY indices
    , vxs = List.map nthVx indices
    , vys = List.map nthVy indices
    , masses = List.map nthMass indices
    }


step : Model -> Model
step m =
    { xs = List.map2 (+) m.xs m.vxs
    , ys = List.map2 (+) m.ys m.vys
    , vxs = m.vxs
    , vys = m.vys
    , masses = m.masses
    }


kineticEnergy : Model -> Float
kineticEnergy m =
    List.map3 (\mass vx vy -> 0.5 * mass * (vx * vx + vy * vy))
        m.masses
        m.vxs
        m.vys
        |> List.sum


sumX : Model -> Float
sumX m =
    List.sum m.xs
