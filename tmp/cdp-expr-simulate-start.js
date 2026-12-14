(async () => {
  const out = {};
  try {
    // Clear old test notifs
    const cap = window.Capacitor;
    // Import path used by app isn't available; call the same public APIs via nativePromise
    // Simulate what usePomodoroTimer.schedulePhaseEnd does: schedulePushGroup('pomodoro', ...)
    // We can't import modules, but we can observe whether clicking Start would work by
    // directly using the same plugin path the built code uses.

    const endsAt = Date.now() + 45000;
    // Exact ID formula from nativeNotifications: base + ((salt*150 + i) % 999999)
    const base = 2000000;
    const salt = Math.floor(Date.now() / 1000) % 10000;
    const id = base + ((salt * 150 + 0) % 999999);

    // LocalNotifications + AlarmManager like scheduleNativeGroup
    let LN = null;
    try { LN = cap.registerPlugin('LocalNotifications'); } catch {}
    if (!LN && cap.Plugins) LN = cap.Plugins.LocalNotifications;

    if (LN) {
      const perms = await LN.requestPermissions();
      out.perms = perms;
      await LN.createChannel({
        id: 'bloomora-alarms-v3', name: 'Alarmas de Bloomora', description: 'x',
        importance: 5, visibility: 1, vibration: true, lights: true, lightColor: '#C2417A'
      }).catch(()=>{});
      await LN.schedule({
        notifications: [{
          id,
          title: 'Enfoque terminado',
          body: '¡Buen trabajo! Abre Bloomora para detener la alarma.',
          channelId: 'bloomora-alarms-v3',
          schedule: { at: new Date(endsAt).toISOString(), allowWhileIdle: true },
          extra: { kind: 'pomodoro', tag: 'bloomora-pomodoro', url: '/app/pomodoro' },
          autoCancel: true,
          foreground: true,
        }]
      });
      out.lnOk = true;
    }

    const alarmRes = await cap.nativePromise('BloomoraAlarm', 'schedule', {
      alarms: [{
        id,
        at: endsAt,
        title: 'Enfoque terminado',
        body: '¡Buen trabajo! Abre Bloomora para detener la alarma.',
        url: '/app/pomodoro',
        kind: 'pomodoro',
      }]
    });
    out.alarmRes = alarmRes;
    out.id = id;
    out.endsAt = new Date(endsAt).toISOString();

    // Also check if the app bundle mentions pomodoroSession (string search in loaded scripts)
    const texts = [];
    for (const s of document.scripts) {
      if (!s.src) continue;
      if (!/index-|Pomodoro|bloomoraPush/.test(s.src)) continue;
      try {
        const r = await fetch(s.src);
        const t = await r.text();
        texts.push({
          src: s.src.split('/').pop(),
          hasSession: t.includes('pomodoroSession'),
          hasPomodoroGroup: t.includes("'pomodoro'") || t.includes('`pomodoro`') || t.includes('"pomodoro"'),
          hasSchedulePomodoro: /schedulePushGroup\([^)]*pomodoro/.test(t) || t.includes('schedulePushGroup("pomodoro")') || t.includes("schedulePushGroup('pomodoro')") || t.includes('schedulePushGroup(`pomodoro`'),
        });
      } catch (e) {
        texts.push({ src: s.src, err: String(e) });
      }
    }
    out.bundle = texts;
  } catch (e) {
    out.error = String(e && e.message || e);
  }
  return JSON.stringify(out);
})()
