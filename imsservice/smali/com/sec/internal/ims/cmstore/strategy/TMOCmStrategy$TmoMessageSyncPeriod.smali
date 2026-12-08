.class public Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;
.super Ljava/lang/Object;
.source "TMOCmStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TmoMessageSyncPeriod"
.end annotation


# static fields
.field public static CALL_LOG:J

.field public static FAX:J

.field public static GREETING:J

.field public static MESSAGE:J

.field public static PUSH_SYNC_DELAY:J

.field public static VVM:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 94
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->VVM:J

    .line 95
    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->MESSAGE:J

    .line 96
    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->CALL_LOG:J

    .line 97
    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->FAX:J

    .line 98
    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->GREETING:J

    .line 99
    sput-wide v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageSyncPeriod;->PUSH_SYNC_DELAY:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
