using Toybox.WatchUi;
using Toybox.Graphics;
using Toybox.Timer;
using Toybox.Attention;

enum {
    STATE_IDLE,
    STATE_RUNNING,
    STATE_DONE
}

class EggyView extends WatchUi.View {
    var state = STATE_IDLE;
    var secondsRemaining = 180;
    var timer;
    var sadImage;
    var happyImage;

    function initialize() {
        View.initialize();
        timer = new Timer.Timer();
    }

    function onLayout(dc) {
        sadImage = WatchUi.loadResource(Rez.Drawables.EggySad);
        happyImage = WatchUi.loadResource(Rez.Drawables.EggyHappy);
    }

    function startTimer() {
        state = STATE_RUNNING;
        secondsRemaining = 180;
        timer.start(method(:onTick), 1000, true);
        WatchUi.requestUpdate();
    }

    function resetTimer() {
        state = STATE_IDLE;
        secondsRemaining = 180;
        timer.stop();
        WatchUi.requestUpdate();
    }

    function onTick() as Void {
        secondsRemaining--;
        if (secondsRemaining <= 0) {
            secondsRemaining = 0;
            state = STATE_DONE;
            timer.stop();
            if (Attention has :vibrate) {
                var vibePattern = [new Attention.VibeProfile(100, 2000)];
                Attention.vibrate(vibePattern);
            }
        }
        WatchUi.requestUpdate();
    }

    function onUpdate(dc) {
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        var screenWidth = dc.getWidth();
        var screenHeight = dc.getHeight();

        var eggImage;
        if (state == STATE_DONE) {
            eggImage = happyImage;
        } else {
            eggImage = sadImage;
        }

        var imgWidth = eggImage.getWidth();
        var imgHeight = eggImage.getHeight();
        var imgX = (screenWidth - imgWidth) / 2;
        var imgY = (screenHeight - imgHeight) / 2 - 30;
        dc.drawBitmap(imgX, imgY, eggImage);

        if (state == STATE_RUNNING) {
            var minutes = secondsRemaining / 60;
            var seconds = secondsRemaining % 60;
            var timeStr = minutes.format("%d") + ":" + seconds.format("%02d");
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.drawText(screenWidth / 2, imgY + imgHeight + 10, Graphics.FONT_LARGE, timeStr, Graphics.TEXT_JUSTIFY_CENTER);
        } else if (state == STATE_DONE) {
            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.drawText(screenWidth / 2, imgY + imgHeight + 10, Graphics.FONT_LARGE, "Done!", Graphics.TEXT_JUSTIFY_CENTER);
        }
    }
}
