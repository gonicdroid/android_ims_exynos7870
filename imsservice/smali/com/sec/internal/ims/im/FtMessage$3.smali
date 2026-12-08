.class synthetic Lcom/sec/internal/ims/im/FtMessage$3;
.super Ljava/lang/Object;
.source "FtMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/FtMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sec$internal$ims$im$CancelReason:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1053
    invoke-static {}, Lcom/sec/internal/ims/im/CancelReason;->values()[Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sec/internal/ims/im/FtMessage$3;->$SwitchMap$com$sec$internal$ims$im$CancelReason:[I

    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/FtMessage$3;->$SwitchMap$com$sec$internal$ims$im$CancelReason:[I

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->DEDICATED_BEARER_UNAVAILABLE_TIMEOUT:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/CancelReason;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    return-void
.end method
