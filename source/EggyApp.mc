using Toybox.Application;
using Toybox.WatchUi;

class EggyApp extends Application.AppBase {
    function initialize() {
        AppBase.initialize();
    }

    function onStart(state) {
    }

    function onStop(state) {
    }

    function getInitialView() {
        var view = new EggyView();
        var delegate = new EggyDelegate(view);
        return [view, delegate];
    }
}
