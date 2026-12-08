.class public Lcom/sec/internal/ims/config/GlobalSettingsInternal;
.super Ljava/lang/Object;
.source "GlobalSettingsInternal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/GlobalSettingsInternal$Entitlement;,
        Lcom/sec/internal/ims/config/GlobalSettingsInternal$RCS;,
        Lcom/sec/internal/ims/config/GlobalSettingsInternal$SS;,
        Lcom/sec/internal/ims/config/GlobalSettingsInternal$Call;,
        Lcom/sec/internal/ims/config/GlobalSettingsInternal$Registration;
    }
.end annotation


# static fields
.field public static final CONTENT_URI:Landroid/net/Uri;

.field public static final LOG_TAG:Ljava/lang/String; = "GlobalSettingsInternal"

.field public static final NAME:Ljava/lang/String; = "mnoname"


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 276
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-string v0, "content://com.sec.ims.settings/global"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z
    .locals 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "field"    # Ljava/lang/String;
    .param p3, "defaultVal"    # Z

    .line 265
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    .line 266
    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    .line 267
    .local v0, "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 268
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_2

    .line 269
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 270
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 271
    .local v5, "value":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 272
    const-string/jumbo v6, "true"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "1"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    .line 276
    :cond_1
    :goto_0
    invoke-static {v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 272
    return v1

    .line 267
    .end local v5    # "value":Ljava/lang/String;
    :catchall_0
    move-exception v1

    .end local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "phoneId":I
    .end local p2    # "field":Ljava/lang/String;
    .end local p3    # "defaultVal":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 276
    .restart local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "phoneId":I
    .restart local p2    # "field":Ljava/lang/String;
    .restart local p3    # "defaultVal":Z
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    if-eqz v2, :cond_3

    invoke-static {v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 278
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_3
    return p3
.end method

.method public static getInt(Landroid/content/Context;ILjava/lang/String;I)I
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "field"    # Ljava/lang/String;
    .param p3, "defaultVal"    # I

    .line 314
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    .line 315
    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    .line 316
    .local v0, "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    move v1, p3

    .line 317
    .local v1, "result":I
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 318
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 319
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 320
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_0

    .line 322
    :try_start_1
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v1, v3

    .line 326
    goto :goto_0

    .line 323
    :catch_0
    move-exception v5

    .line 324
    .local v5, "e":Ljava/lang/NumberFormatException;
    :try_start_2
    const-string v6, "GlobalSettingsInternal"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getInt excpetion : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 325
    nop

    .line 330
    invoke-static {v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 325
    return p3

    .line 317
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :catchall_0
    move-exception v3

    .end local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .end local v1    # "result":I
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "phoneId":I
    .end local p2    # "field":Ljava/lang/String;
    .end local p3    # "defaultVal":I
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 330
    .restart local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .restart local v1    # "result":I
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "phoneId":I
    .restart local p2    # "field":Ljava/lang/String;
    .restart local p3    # "defaultVal":I
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    invoke-static {v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 332
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    return v1
.end method

.method public static getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "field"    # Ljava/lang/String;
    .param p3, "defaultVal"    # Ljava/lang/String;

    .line 282
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    .line 283
    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    .line 284
    .local v0, "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    move-object v1, p3

    .line 285
    .local v1, "result":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v4}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 286
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    .line 287
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 288
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move-object v3, p3

    :goto_0
    move-object v1, v3

    goto :goto_1

    .line 285
    :catchall_0
    move-exception v3

    .end local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .end local v1    # "result":Ljava/lang/String;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "phoneId":I
    .end local p2    # "field":Ljava/lang/String;
    .end local p3    # "defaultVal":Ljava/lang/String;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 291
    .restart local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .restart local v1    # "result":Ljava/lang/String;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "phoneId":I
    .restart local p2    # "field":Ljava/lang/String;
    .restart local p3    # "defaultVal":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 293
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v1
.end method

.method public static getStringArray(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I
    .param p2, "field"    # Ljava/lang/String;
    .param p3, "defaultVal"    # [Ljava/lang/String;

    .line 297
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    .line 298
    invoke-virtual {v0, p0, p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getGlobalSettings(Landroid/content/Context;I)Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;

    move-result-object v0

    .line 299
    .local v0, "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v3}, Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;->query([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 300
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 301
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 302
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 303
    .local v2, "values":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 304
    const-string v4, "\\[|\\]|\""

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 308
    invoke-static {v3, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 304
    return-object v4

    .line 299
    .end local v2    # "values":Ljava/lang/String;
    :catchall_0
    move-exception v2

    .end local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "phoneId":I
    .end local p2    # "field":Ljava/lang/String;
    .end local p3    # "defaultVal":[Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 308
    .restart local v0    # "settings":Lcom/sec/internal/ims/imsservice/GlobalSettingsRepo;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "context":Landroid/content/Context;
    .restart local p1    # "phoneId":I
    .restart local p2    # "field":Ljava/lang/String;
    .restart local p3    # "defaultVal":[Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v3, v1}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 310
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object p3
.end method
