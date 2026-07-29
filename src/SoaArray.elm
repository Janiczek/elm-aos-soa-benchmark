module SoaArray exposing
    ( Model
    , generate
    , kineticEnergyGet
    , kineticEnergyList
    , kineticEnergyMap3Fold
    , kineticEnergyMap3List
    , stepList
    , stepNative
    , sumX
    )

import Array exposing (Array)
import Array.Extra
import Types exposing (nthMass, nthVx, nthVy, nthX, nthY)


type alias Model =
    { xs : Array Float
    , ys : Array Float
    , vxs : Array Float
    , vys : Array Float
    , masses : Array Float
    }


generate : Int -> Model
generate n =
    { xs = Array.initialize n nthX
    , ys = Array.initialize n nthY
    , vxs = Array.initialize n nthVx
    , vys = Array.initialize n nthVy
    , masses = Array.initialize n nthMass
    }


arrGet : Int -> Array Float -> Float
arrGet i arr =
    case Array.get i arr of
        Nothing ->
            0

        Just x ->
            x


stepNative : Model -> Model
stepNative m =
    { xs = Array.indexedMap (\i x -> x + arrGet i m.vxs) m.xs
    , ys = Array.indexedMap (\i y -> y + arrGet i m.vys) m.ys
    , vxs = m.vxs
    , vys = m.vys
    , masses = m.masses
    }


stepList : Model -> Model
stepList m =
    { xs = Array.fromList (List.map2 (+) (Array.toList m.xs) (Array.toList m.vxs))
    , ys = Array.fromList (List.map2 (+) (Array.toList m.ys) (Array.toList m.vys))
    , vxs = m.vxs
    , vys = m.vys
    , masses = m.masses
    }


kineticEnergyGet : Model -> Float
kineticEnergyGet m =
    let
        n =
            Array.length m.xs

        go i acc =
            if i >= n then
                acc

            else
                let
                    vx =
                        arrGet i m.vxs

                    vy =
                        arrGet i m.vys

                    mass =
                        arrGet i m.masses
                in
                go (i + 1) (acc + 0.5 * mass * (vx * vx + vy * vy))
    in
    go 0 0


kineticEnergyMap3List : Model -> Float
kineticEnergyMap3List m =
    Array.Extra.map3 (\mass vx vy -> 0.5 * mass * (vx * vx + vy * vy))
        m.masses
        m.vxs
        m.vys
        |> Array.toList
        |> List.sum


kineticEnergyMap3Fold : Model -> Float
kineticEnergyMap3Fold m =
    Array.Extra.map3 (\mass vx vy -> 0.5 * mass * (vx * vx + vy * vy))
        m.masses
        m.vxs
        m.vys
        |> Array.foldl (+) 0


kineticEnergyList : Model -> Float
kineticEnergyList m =
    List.map3 (\mass vx vy -> 0.5 * mass * (vx * vx + vy * vy))
        (Array.toList m.masses)
        (Array.toList m.vxs)
        (Array.toList m.vys)
        |> List.sum


sumX : Model -> Float
sumX m =
    Array.foldl (+) 0 m.xs
