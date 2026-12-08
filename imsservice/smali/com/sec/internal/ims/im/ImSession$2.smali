.class synthetic Lcom/sec/internal/ims/im/ImSession$2;
.super Ljava/lang/Object;
.source "ImSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sec$internal$ims$im$ImError:[I

.field static final synthetic $SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

.field static final synthetic $SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 5629
    invoke-static {}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->values()[Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v2, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->INITIAL:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    const/4 v1, 0x2

    :try_start_1
    sget-object v2, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v3, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->PENDING_INVITE:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    :goto_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v4, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ESTABLISHED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v3

    :goto_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v5, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v4

    :goto_3
    const/4 v4, 0x5

    :try_start_4
    sget-object v5, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v6, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->STARTED:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v5

    :goto_4
    const/4 v5, 0x6

    :try_start_5
    sget-object v6, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v7, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ACCEPTING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v6

    :goto_5
    const/4 v6, 0x7

    :try_start_6
    sget-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$event$ImSessionInfo$ImSessionState:[I

    sget-object v8, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->CLOSING:Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/event/ImSessionInfo$ImSessionState;->ordinal()I

    move-result v8

    aput v6, v7, v8
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v7

    .line 3816
    :goto_6
    invoke-static {}, Lcom/sec/internal/ims/im/ImError;->values()[Lcom/sec/internal/ims/im/ImError;

    move-result-object v7

    array-length v7, v7

    new-array v7, v7, [I

    sput-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    :try_start_7
    sget-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    sget-object v8, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v8

    aput v0, v7, v8
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    move-exception v7

    :goto_7
    :try_start_8
    sget-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    sget-object v8, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_VERSION_NOT_SUPPORTED:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v8

    aput v1, v7, v8
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_8

    :catch_8
    move-exception v7

    .line 2063
    :goto_8
    invoke-static {}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->values()[Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    move-result-object v7

    array-length v7, v7

    new-array v7, v7, [I

    sput-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    :try_start_9
    sget-object v7, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v8, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->SUCCESS:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v8

    aput v0, v7, v8
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_9

    :catch_9
    move-exception v0

    :goto_9
    :try_start_a
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v7, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_IMMEDIATE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v7

    aput v1, v0, v7
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    goto :goto_a

    :catch_a
    move-exception v0

    :goto_a
    :try_start_b
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    goto :goto_b

    :catch_b
    move-exception v0

    :goto_b
    :try_start_c
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_WITH_NEW_CONTACT_HEADER:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    goto :goto_c

    :catch_c
    move-exception v0

    :goto_c
    :try_start_d
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_SESSION:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aput v4, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    goto :goto_d

    :catch_d
    move-exception v0

    :goto_d
    :try_start_e
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aput v5, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    goto :goto_e

    :catch_e
    move-exception v0

    :goto_e
    :try_start_f
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->DISPLAY_ERROR:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    aput v6, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    goto :goto_f

    :catch_f
    move-exception v0

    :goto_f
    :try_start_10
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->RETRY_AFTER_REGI:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    goto :goto_10

    :catch_10
    move-exception v0

    :goto_10
    :try_start_11
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_SLM_FILE:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    goto :goto_11

    :catch_11
    move-exception v0

    :goto_11
    :try_start_12
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$2;->$SwitchMap$com$sec$internal$ims$im$strategy$IMnoStrategy$StatusCode:[I

    sget-object v1, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->FALLBACK_TO_LEGACY:Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StatusCode;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    goto :goto_12

    :catch_12
    move-exception v0

    :goto_12
    return-void
.end method
