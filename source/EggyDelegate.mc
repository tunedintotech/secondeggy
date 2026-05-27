using Toybox.WatchUi;

class EggyDelegate extends WatchUi.BehaviorDelegate {
    var view;

    function initialize(view) {
        BehaviorDelegate.initialize();
        self.view = view;
    }

    function onTap(clickEvent) {
        if (view.state == STATE_IDLE) {
            view.startTimer();
        } else if (view.state == STATE_DONE) {
            view.resetTimer();
        }
        return true;
    }
}
