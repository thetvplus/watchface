import Toybox.Application;
import Toybox.Application.Properties;
import Toybox.Lang;
import Toybox.System;
import Toybox.WatchUi;

class TvLedApp extends Application.AppBase {
    var face as LedFace?;

    function initialize() { AppBase.initialize(); }

    function getInitialView() as [Views] or [Views, InputDelegates] {
        var view = new LedFace();
        face = view;
        return [view];
    }

    function onDisplayModeChanged() as Void {
        var view = face;
        if (view == null) { return; }
        view.mode = System.getDisplayMode();
        if (view.mode == System.DISPLAY_MODE_HIGH_POWER && !(Application.AppBase has :onDeviceSettingChanged)) {
            view.use24 = System.getDeviceSettings().is24Hour;
        }
        // Recheck wall time on wake. A same-minute wake can reuse the rendered clock.
        view.nextRead = null;
        if (view.mode != System.DISPLAY_MODE_OFF) { WatchUi.requestUpdate(); }
    }

    function onDeviceSettingChanged(key as Symbol, value as Object) as Void {
        var view = face;
        if (key == :is24Hour && view != null && view.use24 != (value as Boolean)) {
            view.use24 = value as Boolean;
            view.nextRead = null;
            if (view.mode != System.DISPLAY_MODE_OFF) { WatchUi.requestUpdate(); }
        }
    }

    function onSettingsChanged() as Void {
        var view = face;
        if (view == null) { return; }
        view.loadPreferences();
        if (view.mode != System.DISPLAY_MODE_OFF) { WatchUi.requestUpdate(); }
    }

    function getSettingsView() as [Views] or [Views, InputDelegates] or Null {
        var menu = new WatchUi.Menu2({:title => Rez.Strings.AppName});
        menu.addItem(new WatchUi.MenuItem(Rez.Strings.Color, null, COLOR_KEY, {}));
        menu.addItem(new WatchUi.MenuItem(Rez.Strings.Size, null, SIZE_KEY, {}));
        menu.addItem(new WatchUi.MenuItem(Rez.Strings.Height, null, HEIGHT_KEY, {}));
        menu.addItem(new WatchUi.MenuItem(Rez.Strings.ClockSync, null, SYNC_KEY, {}));
        return [menu, new LedMenu()];
    }

    function onValidateProperty(key as String, value as Properties.ValueType) as Boolean or String {
        if (key.equals(COLOR_KEY) && parseHexColor(value) == null) {
            return WatchUi.loadResource(Rez.Strings.InvalidHex) as String;
        }
        if (key.equals(HEIGHT_KEY) && readRange(value, 50, 150) == null) {
            return WatchUi.loadResource(Rez.Strings.InvalidHeight) as String;
        }
        if (key.equals(SYNC_KEY) && readInterval(value) == null) {
            return WatchUi.loadResource(Rez.Strings.InvalidSeconds) as String;
        }
        return true;
    }
}
