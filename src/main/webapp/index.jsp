<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Sensor Dashboard</title>
  <style>
    body {
      margin: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      background-color: #0f172a;
      color: #f8fafc;
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 2rem;
    }

    /* Container layout */
    .dashboard {
      max-width: 600px;
      width: 100%;
      display: flex;
      flex-direction: column;
      gap: 3rem;
    }

    .card {
      background: #1e293b;
      padding: 1.5rem;
      border-radius: 12px;
      box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
    }

    /* Spacer to allow scrolling to test the Intersection Observer */
    .scroll-spacer {
      height: 60vh;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #64748b;
      font-style: italic;
    }

    /* Hero Waveform styling */
    .hero-container {
      text-align: center;
    }

    .readout {
      font-size: 2.5rem;
      font-weight: bold;
      color: #38bdf8;
      margin-bottom: 1rem;
    }

    .waveform-svg {
      width: 100%;
      height: auto;
      background: #0f172a;
      border-radius: 8px;
    }

    #waveform {
      fill: none;
      stroke: #38bdf8;
      stroke-width: 2;
      stroke-linejoin: round;
    }

    /* Gauge styling */
    .gauge-wrap {
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
    }

    .gauge-svg {
      width: 200px;
      height: 200px;
    }

    #gaugeArc {
      fill: none;
      stroke: #38bdf8;
      stroke-width: 12;
      stroke-dasharray: 251;
      stroke-dashoffset: 251; /* Matches fullOffset in JS */
      transition: stroke-dashoffset 1.5s ease-out;
      stroke-linecap: round;
    }

    .gauge-bg {
      fill: none;
      stroke: #334155;
      stroke-width: 12;
    }

    .gauge-readout {
      font-size: 2rem;
      font-weight: bold;
      margin-top: 0.5rem;
    }
  </style>
</head>
<body>

  <div class="dashboard">
    <!-- Hero Waveform Section -->
    <div class="card hero-container">
      <h2>Live Emission Sensor</h2>
      <div class="readout"><span id="ppmValue">42</span> <small style="font-size: 1rem;">PPM</small></div>
      <svg class="waveform-svg" viewBox="0 0 520 260">
        <path id="waveform" d="" />
      </svg>
    </div>

    <!-- Scroll spacer to force scrolling -->
    <div class="scroll-spacer">
      <p>↓ Scroll down to trigger the gauge animation ↓</p>
    </div>

    <!-- Project Gauge Section -->
    <div class="card gauge-wrap">
      <h2>Emission Level</h2>
      <svg class="gauge-svg" viewBox="0 0 100 100">
        <!-- Background track -->
        <circle class="gauge-bg" cx="50" cy="50" r="40" />
        <!-- Animated Arc (2 * PI * r = ~251) -->
        <circle id="gaugeArc" cx="50" cy="50" r="40" transform="rotate(-90 50 50)" />
      </svg>
      <div class="gauge-readout"><span id="gaugeValue">0</span> <small style="font-size: 1rem;">PPM</small></div>
    </div>
  </div>

  <!-- Client-side JavaScript -->
  <script>
    // ---- Hero waveform: idles flat, then periodically spikes like a live sensor trace ----
    (function () {
      const path = document.getElementById('waveform');
      const ppmValue = document.getElementById('ppmValue');
      if (!path) return;

      const width = 520;
      const baseline = 130;
      let t = 0;

      function flatSegment(x, len) {
        return `L${x + len},${baseline}`;
      }

      function spikeSegment(x) {
        // a small irregular pulse, evoking a sensor reading a passing emission event
        return `L${x + 10},${baseline - 8} L${x + 20},${baseline + 14} L${x + 30},${baseline - 34} L${x + 42},${baseline}`;
      }

      function buildPath(offset) {
        let d = `M${-offset},${baseline}`;
        let x = -offset;
        let spikeAt = 160;
        while (x < width + 60) {
          if (x >= spikeAt && x < spikeAt + 42) {
            d += spikeSegment(x);
            x += 42;
            spikeAt += 260;
          } else {
            d += flatSegment(x, 6);
            x += 6;
          }
        }
        return d;
      }

      function animate() {
        t += 1.4;
        path.setAttribute('d', buildPath(t % 260));
        requestAnimationFrame(animate);
      }

      const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
      if (!prefersReducedMotion) {
        animate();
      } else {
        path.setAttribute('d', buildPath(0));
      }

      // gently fluctuate the ppm readout
      if (ppmValue && !prefersReducedMotion) {
        setInterval(() => {
          const base = 42;
          const variance = Math.floor(Math.random() * 7) - 3;
          ppmValue.textContent = base + variance;
        }, 2200);
      }
    })();

    // ---- Project gauge: animates in once when scrolled into view ----
    (function () {
      const arc = document.getElementById('gaugeArc');
      const gaugeValue = document.getElementById('gaugeValue');
      const wrap = document.querySelector('.gauge-wrap');
      if (!arc || !wrap) return;

      const fullOffset = 251; // matches stroke-dasharray in CSS
      const targetPct = 0.62; // ~38ppm out of an illustrative scale

      let animated = false;

      function runGauge() {
        if (animated) return;
        animated = true;
        arc.style.strokeDashoffset = String(fullOffset - fullOffset * targetPct);

        if (gaugeValue) {
          let current = 0;
          const target = 38;
          const step = () => {
            current += 2;
            if (current >= target) {
              gaugeValue.textContent = target;
              return;
            }
            gaugeValue.textContent = current;
            requestAnimationFrame(step);
          };
          requestAnimationFrame(step);
        }
      }

      const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) runGauge();
        });
      }, { threshold: 0.4 });

      observer.observe(wrap);
    })();
  </script>
</body>
</html>