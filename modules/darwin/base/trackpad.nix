# system.defaults.trackpad は Magic Trackpad の設定にも同じ値を書く。
# 上下スワイプと4本指ピンチは Dock 側の *GestureEnabled とも組み合わさって効く (Dock 側は管理していない)。
{ ... }:
{
  system.defaults.trackpad = {
    Clicking = true;
    TrackpadRightClick = true;
    TrackpadCornerSecondaryClick = 0;
    # クリックの強さ (0: 弱い、1: 中、2: 強い)
    FirstClickThreshold = 1;
    SecondClickThreshold = 1;
    # 触覚フィードバック
    ActuateDetents = true;
    # Force Touch を止めない
    ForceSuppressed = false;

    TrackpadThreeFingerDrag = true;
    Dragging = false;
    DragLock = false;

    TrackpadMomentumScroll = true;
    TrackpadPinch = true;
    TrackpadRotate = true;
    TrackpadTwoFingerDoubleTapGesture = true;
    # 3本指タップで「調べる」をしない
    TrackpadThreeFingerTapGesture = 0;

    # 3本指ドラッグを使うので、スワイプは4本指に割り当てる (0: 無効、2: 有効)
    TrackpadThreeFingerHorizSwipeGesture = 0;
    TrackpadThreeFingerVertSwipeGesture = 0;
    TrackpadFourFingerHorizSwipeGesture = 2;
    TrackpadFourFingerVertSwipeGesture = 2;
    TrackpadFourFingerPinchGesture = 2;
    # 右端から2本指で通知センター (3: 有効)
    TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;
  };

  # 軌跡の速さ (0〜3)
  system.defaults.NSGlobalDomain."com.apple.trackpad.scaling" = 2.0;
}
