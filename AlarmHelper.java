package org.alarmer;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;

public class AlarmHelper {
    private static AlarmManager getAlarmManager() {
        return (AlarmManager) QtNative.activity().getSystemService(Context.ALARM_SERVICE);
    }

    public static void scheduleAlarm(long delayMs, int alarmId, String puzzleType) {
        Intent intent = new Intent(QtNative.activity(), AlarmReceiver.class);
        intent.putExtra("alarmId", alarmId);
        intent.putExtra("puzzleType", puzzleType);

        PendingIntent pendingIntent = PendingIntent.getBroadcast(
            QtNative.activity(),
            alarmId,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE
        );

        AlarmManager am = getAlarmManager();
        long triggerTime = System.currentTimeMillis() + delayMs;

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerTime, pendingIntent);
        } else {
            am.setExact(AlarmManager.RTC_WAKEUP, triggerTime, pendingIntent);
        }
    }

    public static void cancelAlarm(int alarmId) {
        Intent intent = new Intent(QtNative.activity(), AlarmReceiver.class);
        PendingIntent pendingIntent = PendingIntent.getBroadcast(
            QtNative.activity(),
            alarmId,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE
        );
        getAlarmManager().cancel(pendingIntent);
    }
}