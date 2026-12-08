.class public final enum Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;
.super Ljava/lang/Enum;
.source "CloudMessageBufferDBEventSchedulingRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "InitialSyncStatusFlag"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

.field public static final enum FAIL:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

.field public static final enum FINISHED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

.field public static final enum START:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 136
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    const/4 v1, 0x0

    const-string v2, "START"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->START:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    .line 137
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    const/4 v2, 0x1

    const-string v3, "FINISHED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FINISHED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    .line 138
    new-instance v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    const/4 v3, 0x2

    const-string v4, "FAIL"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FAIL:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    .line 135
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->START:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FINISHED:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->FAIL:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 135
    const-class v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;
    .locals 1

    .line 135
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->$VALUES:[Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    return-object v0
.end method
