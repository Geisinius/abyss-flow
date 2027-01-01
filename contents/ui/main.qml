import QtQuick
import org.kde.plasma.plasmoid

WallpaperItem {
    id: root
    PauseMonitor {
        id: monitor
        fullscreen: root.configuration.PauseFullscreen
        maximized: root.configuration.PauseMaximized
        allScreens: root.configuration.PauseAllScreens
        battery: root.configuration.PauseBattery
    }
    ShaderEffect {
        id: flow
        anchors.fill: parent
        layer.enabled: monitor.paused
        layer.live: false
        property real phase: 0
        property real driftX: Math.random() * 200 * Math.PI
        property real driftY: Math.random() * 200 * Math.PI
        property real morph: Math.random() * 2 * Math.PI
        // Sample the old moving viewport directly. The paused layer now
        // needs only the screen-sized texture, without the overscan.
        readonly property real radius: height * root.configuration.Radius / 100
        readonly property real scaleToField: 10 / (height + 2 * radius + 4)
        readonly property real ratio: (width + 2 * radius + 4) * scaleToField / 10
        readonly property vector2d span: Qt.vector2d(width*scaleToField, height*scaleToField)
        // Scalar bindings avoid constructing two QML vectors on every tick.
        readonly property real originX: (2 + radius - radius*Math.cos(3*phase))*scaleToField
        readonly property real originY: (2 + radius - radius*Math.sin(3*phase))*scaleToField
        readonly property real orbitX: 1.6*Math.cos(phase)
        readonly property real orbitY: 1.6*Math.sin(phase)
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
        function advance(dt) {
            const scale = 1.92*density, shape = morph
            // Read QML state once per frame. Only differentiate the field
            // when the particle needs to move or correct its position.
            function field(x,y,s,tolerance) {
                const a = y*1.41+1, b = x*1.41+3
                const c = x*2.7+y, d = y*2.7+x
                const u = x + .72*Math.sin(a) + .21*Math.cos(c)
                const v = y + .72*Math.sin(b) + .21*Math.cos(d)
                const e = u+v*.61+shape, f = v*1.72-u*.35-shape
                const g = u*2.1-v*.7, h = x*3.1+y*2.3
                const value = scale*(Math.sin(e)+Math.cos(f)+.56*Math.sin(g)+.21*Math.cos(h))
                if (s && Math.abs(s.level-value) >= tolerance) {
                    const ce = Math.cos(e), sf = Math.sin(f), cg = .56*Math.cos(g)
                    const du = ce+.35*sf+2.1*cg, dv = .61*ce-1.72*sf-.7*cg
                    const sc = .21*Math.sin(c), sd = .21*Math.sin(d), sh = .21*Math.sin(h)
                    s.gx = scale*(du*(1-2.7*sc) + dv*(.72*1.41*Math.cos(b)-sd) - 3.1*sh)
                    s.gy = scale*(du*(.72*1.41*Math.cos(a)-sc) + dv*(1-2.7*sd) - 2.3*sh)
                }
                return value
            }
            const cx = driftX + orbitX + 5*ratio
            const cy = driftY + orbitY + 5
            const period = 200*Math.PI
            const steps = Math.max(1,Math.ceil(dt/.035))
            const particles = sparks
            for (let i=0; i<16; ++i) {
                let s = particles[i]
                if (!s || s.life<=0) {
                    const px = cx+(Math.random()-.5)*8*ratio
                    const py = cy+(Math.random()-.5)*8
                    s = {px,py,gx:0,gy:0,level:Math.round(field(px,py,null,0)),age:0,life:8+Math.random()*12,
                         speed:(i%2 ? 1 : -1)*(1.3+Math.random()*.8)}
                    particles[i] = s
                }
                s.px += period*Math.round((cx-s.px)/period)
                s.py += period*Math.round((cy-s.py)/period)
                for (let j=0;j<steps;++j) {
                    // Move tangent to the line, then project back onto its exact level.
                    for (let k=0;k<3;++k) {
                        const tolerance = k===2 ? .00001 : 0
                        const h = field(s.px,s.py,s,tolerance)
                        if (Math.abs(h-s.level)<tolerance) break
                        const gx = s.gx, gy = s.gy
                        const norm = Math.max(.001,Math.sqrt(gx*gx+gy*gy))
                        const along = k===0 ? s.speed*dt/steps : 0
                        const across = Math.max(-.08,Math.min(.08,(s.level-h)/norm))
                        s.px += (gx*across-gy*along)/norm
                        s.py += (gy*across+gx*along)/norm
                    }
                }
                s.age += dt
                s.life -= dt
                if (Math.abs(field(s.px,s.py,null,0)-s.level)>.025 ||
                    Math.abs(s.px-cx)>5*ratio+.5 || Math.abs(s.py-cy)>5.5) s.life=0
                flow["spark"+i] = Qt.vector4d(s.px,s.py,s.level,Math.max(0,Math.min(1,s.age*3,s.life*3)))
            }
        }
        fragmentShader: Qt.resolvedUrl("adjustable.frag.qsb")
        Timer {
            interval: Math.max(1, Math.round(1000 / root.configuration.Fps))
            repeat: true
            running: flow.visible && flow.width > 0 && flow.height > 0 &&
                     flow.Window.visibility !== Window.Hidden &&
                     flow.Window.visibility !== Window.Minimized && !monitor.paused
            onRunningChanged: if (running) previous = Date.now()
            property double previous: Date.now()
            // This state has no UI bindings and needs no change notifications.
            readonly property var motion: ({heading: Math.random()*2*Math.PI, turn:0, remaining:0, morphRate:0})
            onTriggered: {
                const now = Date.now()
                const dt = Math.max(0, Math.min(250, now - previous)) * root.configuration.Speed / 100000
                previous = now
                const tau = 2 * Math.PI
                const m = motion
                if (m.remaining <= 0) {
                    m.remaining = 6 + Math.random() * 10
                    m.turn = (Math.random() - 0.5) * 0.32
                    m.morphRate = 0.06 + Math.random() * 0.12
                }
                m.remaining -= dt
                m.heading = (m.heading + m.turn * dt) % tau
                // All spatial frequencies are multiples of 0.01; wrap at 100 cycles.
                const period = 100 * tau
                flow.driftX = (flow.driftX + 0.22 * dt * Math.cos(m.heading) + period) % period
                flow.driftY = (flow.driftY + 0.22 * dt * Math.sin(m.heading) + period) % period
                flow.morph = (flow.morph + m.morphRate * dt) % tau
                flow.phase = (flow.phase + dt * tau / 60) % tau
                if (flow.glowMode === 2 && flow.glow > 0) flow.advance(dt)
            }
        }
    }
}
