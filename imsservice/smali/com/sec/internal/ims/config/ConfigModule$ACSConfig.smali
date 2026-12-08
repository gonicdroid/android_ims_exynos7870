.class public Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;
.super Ljava/lang/Object;
.source "ConfigModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ConfigModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ACSConfig"
.end annotation


# instance fields
.field private mAcsCompleted:Z

.field private mAcsLastError:I

.field private mAcsVersion:I

.field private mIsTriggeredByNrcr:Z

.field private mNeedForceAcs:Z

.field private mRcsBlocked:Z

.field private mRcsDormantMode:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 2169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 2241
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsVersion:I

    .line 2242
    iput v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsLastError:I

    .line 2243
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsCompleted:Z

    .line 2244
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mRcsDormantMode:Z

    .line 2245
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mNeedForceAcs:Z

    .line 2246
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mRcsBlocked:Z

    .line 2247
    return-void
.end method

.method public disableRcsByAcs(Z)V
    .locals 0
    .param p1, "set"    # Z

    .line 2192
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mRcsBlocked:Z

    .line 2193
    return-void
.end method

.method public getAcsLastError()I
    .locals 1

    .line 2196
    iget v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsLastError:I

    return v0
.end method

.method public getAcsVersion()I
    .locals 1

    .line 2204
    iget v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsVersion:I

    return v0
.end method

.method public isAcsCompleted()Z
    .locals 1

    .line 2212
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsCompleted:Z

    return v0
.end method

.method public isRcsDisabled()Z
    .locals 1

    .line 2188
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mRcsBlocked:Z

    return v0
.end method

.method public isRcsDormantMode()Z
    .locals 1

    .line 2180
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mRcsDormantMode:Z

    return v0
.end method

.method public isTriggeredByNrcr()Z
    .locals 1

    .line 2232
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mIsTriggeredByNrcr:Z

    return v0
.end method

.method public needForceAcs()Z
    .locals 1

    .line 2216
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mNeedForceAcs:Z

    return v0
.end method

.method public resetAcsSettings()V
    .locals 1

    .line 2236
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsCompleted:Z

    .line 2237
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mNeedForceAcs:Z

    .line 2238
    return-void
.end method

.method public setAcsCompleteStatus(Z)V
    .locals 0
    .param p1, "set"    # Z

    .line 2220
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsCompleted:Z

    .line 2221
    return-void
.end method

.method public setAcsLastError(I)V
    .locals 0
    .param p1, "lastErrorCode"    # I

    .line 2200
    iput p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsLastError:I

    .line 2201
    return-void
.end method

.method public setAcsVersion(I)V
    .locals 0
    .param p1, "version"    # I

    .line 2208
    iput p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mAcsVersion:I

    .line 2209
    return-void
.end method

.method public setForceAcs(Z)V
    .locals 0
    .param p1, "set"    # Z

    .line 2224
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mNeedForceAcs:Z

    .line 2225
    return-void
.end method

.method public setIsTriggeredByNrcr(Z)V
    .locals 0
    .param p1, "set"    # Z

    .line 2228
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mIsTriggeredByNrcr:Z

    .line 2229
    return-void
.end method

.method public setRcsDormantMode(Z)V
    .locals 0
    .param p1, "set"    # Z

    .line 2184
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->mRcsDormantMode:Z

    .line 2185
    return-void
.end method
