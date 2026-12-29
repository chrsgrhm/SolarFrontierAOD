import Toybox.Lang;
import Toybox.WatchUi;

// Seconds AOD: if the per-second updates ever cost more than the watch allows, it stops them. The face then goes back
// to seconds on wrist raise only, instead of showing a second that stands still.
class PowerDelegate extends WatchUi.WatchFaceDelegate {
    private var mFace;

    function initialize(face) {
        WatchFaceDelegate.initialize();
        mFace = face;
    }

    function onPowerBudgetExceeded(info as WatchFacePowerInfo) as Void {
        mFace.secOk = false;
        WatchUi.requestUpdate();
    }
}
