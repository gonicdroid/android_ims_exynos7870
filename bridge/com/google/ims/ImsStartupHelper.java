package com.google.ims;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.util.concurrent.atomic.AtomicBoolean;

public final class ImsStartupHelper {
    private static final String TAG = "ImsStartupHelper";
    private static volatile Context sApp;
    private static final AtomicBoolean sStarted = new AtomicBoolean(false);

    private ImsStartupHelper() {}

    public static void deferImsFrameworkInit(final Context app) {
        if (app == null) return;
        sApp = app;
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                ensureInitialized();
            }
        });
    }

    public static void ensureInitialized() {
        Context app = sApp;
        if (app == null) return;
        if (Looper.myLooper() != Looper.getMainLooper()) return;
        if (!sStarted.compareAndSet(false, true)) return;
        try {
            Log.i(TAG, "ensureInitialized: starting ImsServiceStub");
            Class<?> stubCls = Class.forName("com.sec.internal.ims.imsservice.ImsServiceStub");
            stubCls.getMethod("makeImsService", Context.class).invoke(null, app);
            Class<?> svcCls = Class.forName("com.sec.internal.ims.imsservice.ImsService");
            app.startService(new Intent(app, svcCls));
        } catch (Throwable e) {
            Log.e(TAG, "ensureInitialized failed", e);
        }
    }
}
