pragma Singleton

import qs.config
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    // property list<int> values: Array(Config.dashboard.visualiserBars)
    // property int refCount
    property string text
    property bool alerting

    // Connections {
    //     target: Config.dashboard
    //
    //     function onVisualiserBarsChanged() {
    //         root.values = Array(Config.dashboard.visualiserBars);
    //         alertProc.running = false;
    //         alertProc.running = true;
    //     }
    // }

    function refresh() {
        alertProc.running = true        
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        onTriggered: refresh()
    }

    Process {
        id: alertProc

        running: true
        // command: ["sh", "-c", `printf '[general]\nframerate=60\nbars=${Config.dashboard.visualiserBars}\nsleep_timer=3\n[output]\nchannels=mono\nmethod=raw\nraw_target=/dev/stdout\ndata_format=ascii\nascii_max_range=100' | cava -p /dev/stdin`]
        command: ["bash", "/home/mollekopf/.config/waybar/dashboardstatus.sh"]
        stdout: StdioCollector {
            onStreamFinished: {
                console.warn("script completed " + text);
                root.text = text
                if (text == "") {
                    root.alerting = false;
                } else {
                    root.alerting = true;
                }
            }
        }
    }


    // function reload(): void {
    //     Requests.get(`https://alertmanager-prometheus.apps.ocp04.ait-msp-infra.net/api/v2/alerts`, text => {
    //             // const json = JSON.parse(text).current_condition[0];
    //             // icon = Icons.getWeatherIcon(json.weatherCode);
    //             // description = json.weatherDesc[0].value;
    //             // tempC = `${parseFloat(json.temp_C)}°C`;
    //             // tempF = `${parseFloat(json.temp_F)}°F`;
    //         timer.restart();
    //     })
    //
    //     // if (Config.services.weatherLocation)
    //     //     loc = Config.services.weatherLocation;
    //     // else if (!loc || timer.elapsed() > 900)
    //     //     Requests.get("https://ipinfo.io/json", text => {
    //     //         loc = JSON.parse(text).loc ?? "";
    //     //         timer.restart();
    //     //     });
    // }

// count=$(curl https://alertmanager-prometheus.apps.ocp04.ait-msp-infra.net/api/v2/alerts | jq 'map(select ( .status.state | contains("active") )) | map( select( .receivers[] | .name | contains("critical-alerts") )) | length')

    // Component.onCompleted: reload()

    // ElapsedTimer {
    //     id: timer
    // }

}
