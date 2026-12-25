{ lib, ... }: {
  config.system.defaults.trackpad = lib.mapAttrs (_: lib.mkDefault) {
    ActuateDetents = true;
    ActuationStrength = 1;
    Clicking = false;
    DragLock = false;
    Dragging = false;
    FirstClickThreshold = 1;
    ForceSuppressed = true;
    SecondClickThreshold = 1;
    TrackpadCornerSecondaryClick = 0;
    TrackpadFourFingerHorizSwipeGesture = 0;
    TrackpadFourFingerPinchGesture = 2;
    TrackpadFourFingerVertSwipeGesture = 0;
    TrackpadMomentumScroll = true;
    TrackpadPinch = false;
    TrackpadRightClick = true;
    TrackpadRotate = false;
    TrackpadThreeFingerDrag = false;
    TrackpadThreeFingerHorizSwipeGesture = 1;
    TrackpadThreeFingerTapGesture = 0;
    TrackpadThreeFingerVertSwipeGesture = 0;
    TrackpadTwoFingerDoubleTapGesture = false;
    TrackpadTwoFingerFromRightEdgeSwipeGesture = 0;
  };
}
