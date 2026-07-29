module Benchmarks exposing (suite)

import AosArray
import AosList
import Bench exposing (Benchmark)
import SoaArray
import SoaList


suite : Benchmark
suite =
    Bench.describe "AoS vs SoA" (List.map sizeSuite sizes)


sizes : List Int
sizes =
    [ 10, 100, 1000 ]


ignore _ =
    ()


sizeSuite : Int -> Benchmark
sizeSuite n =
    let
        aosList =
            AosList.generate n

        aosArray =
            AosArray.generate n

        soaList =
            SoaList.generate n

        soaArray =
            SoaArray.generate n
    in
    Bench.describe (String.fromInt n ++ " particles")
        [ Bench.rank "generate"
            (\thunk -> thunk ())
            [ ( "AoS List", \_ -> ignore <| AosList.generate n )
            , ( "AoS Array", \_ -> ignore <| AosArray.generate n )
            , ( "SoA List", \_ -> ignore <| SoaList.generate n )
            , ( "SoA Array", \_ -> ignore <| SoaArray.generate n )
            ]
        , Bench.rank "step (x y <- x y vx vy)"
            (\thunk -> thunk ())
            [ ( "AoS List", \_ -> ignore <| AosList.step aosList )
            , ( "AoS Array", \_ -> ignore <| AosArray.step aosArray )
            , ( "SoA List", \_ -> ignore <| SoaList.step soaList )
            , ( "SoA Array - native", \_ -> ignore <| SoaArray.stepNative soaArray )
            , ( "SoA Array - list", \_ -> ignore <| SoaArray.stepList soaArray )
            ]
        , Bench.rank "kineticEnergy: _ <- mass vx vy"
            (\thunk -> thunk ())
            [ ( "AoS List", \_ -> AosList.kineticEnergy aosList )
            , ( "AoS Array", \_ -> AosArray.kineticEnergy aosArray )
            , ( "SoA List", \_ -> SoaList.kineticEnergy soaList )
            , ( "SoA Array - get", \_ -> SoaArray.kineticEnergyGet soaArray )
            , ( "SoA Array - list", \_ -> SoaArray.kineticEnergyList soaArray )
            , ( "SoA Array - map3 fold", \_ -> SoaArray.kineticEnergyMap3Fold soaArray )
            , ( "SoA Array - map3 list", \_ -> SoaArray.kineticEnergyMap3List soaArray )
            ]
            |> Bench.skipEqualityCheck
        , Bench.rank "sumX: _ <- x"
            (\thunk -> thunk ())
            [ ( "AoS List - fold", \_ -> AosList.sumXFold aosList )
            , ( "AoS List - map", \_ -> AosList.sumXMap aosList )
            , ( "AoS Array - list map", \_ -> AosArray.sumXListMap aosArray )
            , ( "AoS Array - map list", \_ -> AosArray.sumXMapList aosArray )
            , ( "AoS Array - native", \_ -> AosArray.sumXNative aosArray )
            , ( "SoA List", \_ -> SoaList.sumX soaList )
            , ( "SoA Array", \_ -> SoaArray.sumX soaArray )
            ]
            |> Bench.skipEqualityCheck
        ]
