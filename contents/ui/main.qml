import QtQuick
import org.kde.plasma.plasmoid

WallpaperItem {
    id: root
    clip: true
    PauseMonitor {
        id: monitor
        fullscreen: root.configuration.PauseFullscreen
        maximized: root.configuration.PauseMaximized
        allScreens: root.configuration.PauseAllScreens
        battery: root.configuration.PauseBattery
    }
    ShaderEffect {
        id: flow
        layer.enabled: monitor.paused
        layer.live: false
        property real phase: 0
        property real driftX: Math.random() * 200 * Math.PI
        property real driftY: Math.random() * 200 * Math.PI
        property real morph: Math.random() * 2 * Math.PI
        property real ratio: width / Math.max(height, 1)
        property real radius: root.height * root.configuration.Radius / 100
        property real thickness: root.configuration.Thickness / 100
        property real density: root.configuration.Density / 100
        property real brightness: root.configuration.Brightness / 100
        property real glow: root.configuration.Glow / 100
        property real glowMode: root.configuration.GlowMode
        property color baseTint: root.configuration.BaseTint
        property color accentA: root.configuration.AccentA
        property color accentB: root.configuration.AccentB
        property vector4d spark0
        property vector4d spark1
        property vector4d spark2
        property vector4d spark3
        property vector4d spark4
        property vector4d spark5
        property vector4d spark6
        property vector4d spark7
        property vector4d spark8
        property vector4d spark9
        property vector4d spark10
        property vector4d spark11
        property vector4d spark12
        property vector4d spark13
        property vector4d spark14
        property vector4d spark15
        property var sparks: []
        // Same contour field as the fragment shader, in warped coordinates.
        function field(x,y) {
            const u = x + .72*Math.sin(y*1.41+1) + .21*Math.cos(x*2.7+y)
            const v = y + .72*Math.sin(x*1.41+3) + .21*Math.cos(y*2.7+x)
            return 1.92*density*(Math.sin(u+v*.61+morph)+Math.cos(v*1.72-u*.35-morph)
                +.56*Math.sin(u*2.1-v*.7)+.21*Math.cos(x*3.1+y*2.3))
        }
        function advance(dt) {
            const cx = driftX + 1.6*Math.cos(phase) + 5*ratio
            const cy = driftY + 1.6*Math.sin(phase) + 5
            const period = 200*Math.PI
            for (let i=0; i<16; ++i) {
                let s = sparks[i]
                if (!s || s.life<=0) {
                    const px = cx+(Math.random()-.5)*8*ratio
                    const py = cy+(Math.random()-.5)*8
                    s = {px,py,level:Math.round(field(px,py)),age:0,life:8+Math.random()*12,
                         speed:(i%2 ? 1 : -1)*(1.3+Math.random()*.8)}
                    sparks[i] = s
                }
                s.px += period*Math.round((cx-s.px)/period)
                s.py += period*Math.round((cy-s.py)/period)
                const steps = Math.max(1,Math.ceil(dt/.035))
                for (let j=0;j<steps;++j) {
                    // Move tangent to the line, then project back onto its exact level.
                    for (let k=0;k<3;++k) {
                        const h = field(s.px,s.py)
                        const gx = (field(s.px+.001,s.py)-h)*1000
                        const gy = (field(s.px,s.py+.001)-h)*1000
                        const norm = Math.max(.001,Math.sqrt(gx*gx+gy*gy))
                        const along = k===0 ? s.speed*dt/steps : 0
                        const across = Math.max(-.08,Math.min(.08,(s.level-h)/norm))
                        s.px += (gx*across-gy*along)/norm
                        s.py += (gy*across+gx*along)/norm
                    }
                }
                s.age += dt
                s.life -= dt
                if (Math.abs(field(s.px,s.py)-s.level)>.025 ||
                    Math.abs(s.px-cx)>5*ratio+.5 || Math.abs(s.py-cy)>5.5) s.life=0
                flow["spark"+i] = Qt.vector4d(s.px,s.py,s.level,Math.max(0,Math.min(1,s.age*3,s.life*3)))
            }
        }
        width: root.width + 2 * radius + 4
        height: root.height + 2 * radius + 4
        x: -2 - radius + radius * Math.cos(phase * 3)
        y: -2 - radius + radius * Math.sin(phase * 3)
        fragmentShader: Qt.resolvedUrl("adjustable.frag.qsb")
        Timer {
            interval: Math.max(1, Math.round(1000 / root.configuration.Fps))
            repeat: true
            running: flow.visible && !monitor.paused
            onRunningChanged: if (running) previous = Date.now()
            property double previous: Date.now()
            property real heading: Math.random() * 2 * Math.PI
            property real turn: 0
            property real remaining: 0
            property real morphRate: 0
            onTriggered: {
                const now = Date.now()
                const dt = Math.max(0, Math.min(250, now - previous)) * root.configuration.Speed / 100000
                previous = now
                const tau = 2 * Math.PI
                if (remaining <= 0) {
                    remaining = 6 + Math.random() * 10
                    turn = (Math.random() - 0.5) * 0.32
                    morphRate = 0.06 + Math.random() * 0.12
                }
                remaining -= dt
                heading = (heading + turn * dt) % tau
                // All spatial frequencies are multiples of 0.01; wrap at 100 cycles.
                const period = 100 * tau
                flow.driftX = (flow.driftX + 0.22 * dt * Math.cos(heading) + period) % period
                flow.driftY = (flow.driftY + 0.22 * dt * Math.sin(heading) + period) % period
                flow.morph = (flow.morph + morphRate * dt) % tau
                flow.phase = (flow.phase + dt * tau / 60) % tau
                if (flow.glowMode === 2) flow.advance(dt)
            }
        }
    }
}
