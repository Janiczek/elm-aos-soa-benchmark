module Types exposing
    ( Particle
    , nthMass
    , nthVx
    , nthVy
    , nthX
    , nthY
    , particleAt
    )


type alias Particle =
    { x : Float
    , y : Float
    , vx : Float
    , vy : Float
    , mass : Float
    }


particleAt : Int -> Particle
particleAt i =
    { x = nthX i
    , y = nthY i
    , vx = nthVx i
    , vy = nthVy i
    , mass = nthMass i
    }


nthX : Int -> Float
nthX i =
    sin (toFloat i) * 1000


nthY : Int -> Float
nthY i =
    cos (toFloat i) * 1000


nthVx : Int -> Float
nthVx i =
    sin (toFloat i * 0.37) * 10


nthVy : Int -> Float
nthVy i =
    cos (toFloat i * 0.53) * 10


nthMass : Int -> Float
nthMass i =
    1 + toFloat (modBy 100 i)
