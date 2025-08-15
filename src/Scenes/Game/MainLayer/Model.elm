module Scenes.Game.MainLayer.Model exposing (layer)

{-| Layer configuration module

Set the Data Type, Init logic, Update logic, View logic and Matcher logic here.

@docs layer

-}

import Color exposing (Color(..))
import Lib.Base exposing (SceneMsg)
import Lib.UserData exposing (UserData)
import Messenger.GeneralModel exposing (Matcher)
import Messenger.Layer.Layer exposing (ConcreteLayer, LayerInit, LayerStorage, LayerUpdate, LayerUpdateRec, LayerView, genLayer)
import REGL.BuiltinPrograms as P exposing (..)
import REGL.Common exposing (Renderable, group)
import Scenes.Game.SceneBase exposing (..)


type alias Data =
    { clickCnt : Int
    , error : Int
    }


init : LayerInit SceneCommonData UserData LayerMsg Data
init env initMsg =
    { clickCnt = 0
    , error = 0
    }


update : LayerUpdate SceneCommonData UserData LayerTarget LayerMsg SceneMsg Data
update env evt data =
    ( data, [], ( env, False ) )


updaterec : LayerUpdateRec SceneCommonData UserData LayerTarget LayerMsg SceneMsg Data
updaterec env msg data =
    ( data, [], env )


view : LayerView SceneCommonData UserData Data
view env data =
    buttongen ( 100, 100 ) ( 50, 50 ) "Click me"


matcher : Matcher Data LayerTarget
matcher data tar =
    tar == "MainLayer"


layercon : ConcreteLayer Data SceneCommonData UserData LayerTarget LayerMsg SceneMsg
layercon =
    { init = init
    , update = update
    , updaterec = updaterec
    , view = view
    , matcher = matcher
    }


buttongen : ( Float, Float ) -> ( Float, Float ) -> String -> Renderable
buttongen ( x, y ) ( w, h ) str =
    let
        r =
            if w > h then
                h / 8

            else
                w / 8

        rr =
            r + 2.0
    in
    group []
        [ buttonr ( x, y ) ( w, h ) rr Color.black
        , buttonr ( x, y ) ( w, h ) r Color.white
        , P.textboxCentered ( x, y ) (r * 4) str "consolas" Color.black
        ]


buttonr : ( Float, Float ) -> ( Float, Float ) -> Float -> Color -> Renderable
buttonr ( x, y ) ( w, h ) r c =
    let
        cir ( a, b ) =
            P.circle ( a, b ) r c
    in
    group []
        [ cir ( x - w / 2, y - h / 2 )
        , cir ( x + w / 2, y - h / 2 )
        , cir ( x - w / 2, y + h / 2 )
        , cir ( x + w / 2, y + h / 2 )
        , P.rectCentered ( x, y ) ( w + 2 * r, h ) 0 c
        , P.rectCentered ( x, y ) ( w, h + 2 * r ) 0 c
        ]


{-| Layer generator
-}
layer : LayerStorage SceneCommonData UserData LayerTarget LayerMsg SceneMsg
layer =
    genLayer layercon
