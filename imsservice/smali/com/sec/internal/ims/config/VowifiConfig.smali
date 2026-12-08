.class public Lcom/sec/internal/ims/config/VowifiConfig;
.super Landroid/os/Handler;
.source "VowifiConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/VowifiConfig$ROAM_PREF;,
        Lcom/sec/internal/ims/config/VowifiConfig$HOME_PREF;,
        Lcom/sec/internal/ims/config/VowifiConfig$STATUS;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "VowifiConfig"

.field public static final NODE_VOWIFI_CALL_ENABLE:Ljava/lang/String; = "wifi_call_enable"

.field public static final NODE_VOWIFI_CALL_PREFERRED:Ljava/lang/String; = "wifi_call_preferred"

.field public static final NODE_VOWIFI_CALL_WHEN_ROAMING:Ljava/lang/String; = "wifi_call_when_roaming"

.field private static final UNKNOWN:I = -0x1

.field private static mInstance0:Lcom/sec/internal/ims/config/VowifiConfig;

.field private static mInstance1:Lcom/sec/internal/ims/config/VowifiConfig;

.field private static final mLock0:Ljava/lang/Object;

.field private static final mLock1:Ljava/lang/Object;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mPhoneId:I

.field private mUri:Landroid/net/Uri;

.field private mVowifiEnabled:I

.field private mVowifiPreferred:I

.field private mVowifiWhenRoaming:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mLock0:Ljava/lang/Object;

    .line 22
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mLock1:Ljava/lang/Object;

    .line 51
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance0:Lcom/sec/internal/ims/config/VowifiConfig;

    .line 52
    sput-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance1:Lcom/sec/internal/ims/config/VowifiConfig;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 76
    const-string v0, "VowifiConfig"

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 47
    const/4 v1, -0x1

    iput v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiEnabled:I

    .line 48
    iput v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiPreferred:I

    .line 49
    iput v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiWhenRoaming:I

    .line 77
    iput-object p1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mContext:Landroid/content/Context;

    .line 78
    iput p2, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mPhoneId:I

    .line 79
    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne p2, v1, :cond_0

    .line 80
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    .line 81
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOWIFI_SLOT2:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    :goto_0
    iput-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mUri:Landroid/net/Uri;

    .line 85
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mUri:Landroid/net/Uri;

    const/4 v3, 0x1

    new-instance v4, Lcom/sec/internal/ims/config/VowifiConfig$1;

    invoke-direct {v4, p0, p0}, Lcom/sec/internal/ims/config/VowifiConfig$1;-><init>(Lcom/sec/internal/ims/config/VowifiConfig;Landroid/os/Handler;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 107
    :catch_0
    move-exception v1

    .line 108
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "fail to register observer"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    .line 104
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v1

    .line 105
    .local v1, "e":Ljava/lang/SecurityException;
    const-string v2, "fail to register observer, check epdg supported or not"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 110
    .end local v1    # "e":Ljava/lang/SecurityException;
    :goto_1
    nop

    .line 111
    :goto_2
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/VowifiConfig;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/VowifiConfig;

    .line 14
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mPhoneId:I

    return v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/VowifiConfig;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/VowifiConfig;
    .param p1, "x1"    # I

    .line 14
    iput p1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiEnabled:I

    return p1
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/config/VowifiConfig;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/VowifiConfig;
    .param p1, "x1"    # I

    .line 14
    iput p1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiPreferred:I

    return p1
.end method

.method static synthetic access$302(Lcom/sec/internal/ims/config/VowifiConfig;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/VowifiConfig;
    .param p1, "x1"    # I

    .line 14
    iput p1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiWhenRoaming:I

    return p1
.end method

.method public static getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/config/VowifiConfig;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 55
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne p1, v0, :cond_2

    .line 56
    sget-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance0:Lcom/sec/internal/ims/config/VowifiConfig;

    if-nez v0, :cond_1

    .line 57
    sget-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mLock0:Ljava/lang/Object;

    monitor-enter v0

    .line 58
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance0:Lcom/sec/internal/ims/config/VowifiConfig;

    if-nez v1, :cond_0

    .line 59
    new-instance v1, Lcom/sec/internal/ims/config/VowifiConfig;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/config/VowifiConfig;-><init>(Landroid/content/Context;I)V

    sput-object v1, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance0:Lcom/sec/internal/ims/config/VowifiConfig;

    .line 61
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 63
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance0:Lcom/sec/internal/ims/config/VowifiConfig;

    return-object v0

    .line 65
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance1:Lcom/sec/internal/ims/config/VowifiConfig;

    if-nez v0, :cond_4

    .line 66
    sget-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mLock1:Ljava/lang/Object;

    monitor-enter v0

    .line 67
    :try_start_1
    sget-object v1, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance1:Lcom/sec/internal/ims/config/VowifiConfig;

    if-nez v1, :cond_3

    .line 68
    new-instance v1, Lcom/sec/internal/ims/config/VowifiConfig;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/config/VowifiConfig;-><init>(Landroid/content/Context;I)V

    sput-object v1, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance1:Lcom/sec/internal/ims/config/VowifiConfig;

    .line 70
    :cond_3
    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw v1

    .line 72
    :cond_4
    :goto_1
    sget-object v0, Lcom/sec/internal/ims/config/VowifiConfig;->mInstance1:Lcom/sec/internal/ims/config/VowifiConfig;

    return-object v0
.end method

.method public static getPrefMode(Landroid/content/Context;I)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultValue"    # I

    .line 126
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    invoke-static {p0, p1, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->getPrefMode(Landroid/content/Context;II)I

    move-result v0

    return v0
.end method

.method public static getPrefMode(Landroid/content/Context;II)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultValue"    # I
    .param p2, "phoneId"    # I

    .line 122
    invoke-static {p0, p2}, Lcom/sec/internal/ims/config/VowifiConfig;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/config/VowifiConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->getPrefMode(I)I

    move-result v0

    return v0
.end method

.method public static getRoamPrefMode(Landroid/content/Context;II)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "defaultValue"    # I
    .param p2, "phoneId"    # I

    .line 130
    invoke-static {p0, p2}, Lcom/sec/internal/ims/config/VowifiConfig;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/config/VowifiConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->getRoamPrefMode(I)I

    move-result v0

    return v0
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .locals 1
    .param p0, "context"    # Landroid/content/Context;

    .line 118
    sget v0, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    invoke-static {p0, v0}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v0

    return v0
.end method

.method public static isEnabled(Landroid/content/Context;I)Z
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 114
    invoke-static {p0, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/config/VowifiConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled()Z

    move-result v0

    return v0
.end method

.method private read(Ljava/lang/String;I)I
    .locals 7
    .param p1, "column"    # Ljava/lang/String;
    .param p2, "defaultValue"    # I

    .line 155
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, v3, v0

    .line 156
    .local v3, "projections":[Ljava/lang/String;
    move v0, p2

    .line 158
    .local v0, "readValue":I
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mUri:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 160
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 161
    invoke-interface {v1, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v2

    goto :goto_1

    .line 158
    :catchall_0
    move-exception v2

    .end local v0    # "readValue":I
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projections":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    .end local p1    # "column":Ljava/lang/String;
    .end local p2    # "defaultValue":I
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 163
    .restart local v0    # "readValue":I
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projections":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    .restart local p1    # "column":Ljava/lang/String;
    .restart local p2    # "defaultValue":I
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v5

    :try_start_4
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "readValue":I
    .end local v3    # "projections":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    .end local p1    # "column":Ljava/lang/String;
    .end local p2    # "defaultValue":I
    :goto_0
    throw v4

    .restart local v0    # "readValue":I
    .restart local v3    # "projections":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    .restart local p1    # "column":Ljava/lang/String;
    .restart local p2    # "defaultValue":I
    :cond_0
    :goto_1
    if-eqz v1, :cond_1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_0

    .line 165
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    goto :goto_2

    .line 163
    :catch_0
    move-exception v1

    .line 164
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 167
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Read Vowifi Setting ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VowifiConfig"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    return v0
.end method

.method public static setEnabled(Landroid/content/Context;II)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "vowifiStatus"    # I
    .param p2, "phoneId"    # I

    .line 173
    invoke-static {p0, p2}, Lcom/sec/internal/ims/config/VowifiConfig;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/config/VowifiConfig;

    move-result-object v0

    const-string/jumbo v1, "wifi_call_enable"

    invoke-direct {v0, v1, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->write(Ljava/lang/String;I)V

    .line 174
    return-void
.end method

.method public static setRoamPrefMode(Landroid/content/Context;II)V
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pref"    # I
    .param p2, "phoneId"    # I

    .line 177
    invoke-static {p0, p2}, Lcom/sec/internal/ims/config/VowifiConfig;->getInstance(Landroid/content/Context;I)Lcom/sec/internal/ims/config/VowifiConfig;

    move-result-object v0

    const-string/jumbo v1, "wifi_call_when_roaming"

    invoke-direct {v0, v1, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->write(Ljava/lang/String;I)V

    .line 178
    return-void
.end method

.method private declared-synchronized write(Ljava/lang/String;I)V
    .locals 4
    .param p1, "column"    # Ljava/lang/String;
    .param p2, "value"    # I

    monitor-enter p0

    .line 181
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 182
    .local v0, "values":Landroid/content/ContentValues;
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mUri:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 188
    goto :goto_0

    .line 186
    .end local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    :catch_0
    move-exception v1

    .line 187
    .local v1, "e":Ljava/lang/RuntimeException;
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 190
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :goto_0
    const-string v1, "VowifiConfig"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Write Vowifi Setting ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mPhoneId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 191
    monitor-exit p0

    return-void

    .line 180
    .end local v0    # "values":Landroid/content/ContentValues;
    .end local p1    # "column":Ljava/lang/String;
    .end local p2    # "value":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public declared-synchronized getPrefMode(I)I
    .locals 2
    .param p1, "defaultValue"    # I

    monitor-enter p0

    .line 141
    :try_start_0
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiPreferred:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 142
    const-string/jumbo v0, "wifi_call_preferred"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->read(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiPreferred:I

    .line 144
    .end local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiPreferred:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 140
    .end local p1    # "defaultValue":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getRoamPrefMode(I)I
    .locals 2
    .param p1, "defaultValue"    # I

    monitor-enter p0

    .line 148
    :try_start_0
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiWhenRoaming:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 149
    const-string/jumbo v0, "wifi_call_when_roaming"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->read(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiWhenRoaming:I

    .line 151
    .end local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiWhenRoaming:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 147
    .end local p1    # "defaultValue":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized isEnabled()Z
    .locals 3

    monitor-enter p0

    .line 134
    :try_start_0
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiEnabled:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 135
    const-string/jumbo v0, "wifi_call_enable"

    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/config/VowifiConfig;->read(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiEnabled:I

    .line 137
    .end local p0    # "this":Lcom/sec/internal/ims/config/VowifiConfig;
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/config/VowifiConfig;->mVowifiEnabled:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    monitor-exit p0

    return v1

    .line 133
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
