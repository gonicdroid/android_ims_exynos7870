.class synthetic Lcom/sec/internal/ims/im/ImModule$3;
.super Ljava/lang/Object;
.source "ImModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sec$internal$ims$im$ImError:[I

.field static final synthetic $SwitchMap$com$sec$internal$ims$im$MessageBase$RevocationStatus:[I

.field static final synthetic $SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 6829
    invoke-static {}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->values()[Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$MessageBase$RevocationStatus:[I

    const/4 v0, 0x1

    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$MessageBase$RevocationStatus:[I

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->NONE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->ordinal()I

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
    sget-object v2, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$MessageBase$RevocationStatus:[I

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SUCCESS:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->ordinal()I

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
    sget-object v3, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$MessageBase$RevocationStatus:[I

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->FAILED:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v3

    .line 6127
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/im/ImError;->values()[Lcom/sec/internal/ims/im/ImError;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    :try_start_3
    sget-object v3, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_NO_WARNING_HEADER:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v3

    :goto_3
    :try_start_4
    sget-object v3, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$ImError:[I

    sget-object v4, Lcom/sec/internal/ims/im/ImError;->FORBIDDEN_SERVICE_NOT_AUTHORISED:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImError;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v3

    .line 5060
    :goto_4
    invoke-static {}, Lcom/sec/internal/ims/im/event/Result$Type;->values()[Lcom/sec/internal/ims/im/event/Result$Type;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    :try_start_5
    sget-object v3, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v4, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_5

    :catch_5
    move-exception v0

    :goto_5
    :try_start_6
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v3, Lcom/sec/internal/ims/im/event/Result$Type;->MSRP_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v3

    aput v1, v0, v3
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_6

    :catch_6
    move-exception v0

    :goto_6
    :try_start_7
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_7

    :catch_7
    move-exception v0

    :goto_7
    :try_start_8
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RELEASE:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_8

    :catch_8
    move-exception v0

    :goto_8
    :try_start_9
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NETWORK_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_9

    :catch_9
    move-exception v0

    :goto_9
    :try_start_a
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->DEDICATED_BEARER_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    goto :goto_a

    :catch_a
    move-exception v0

    :goto_a
    :try_start_b
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->REMOTE_PARTY_CANCELED:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    goto :goto_b

    :catch_b
    move-exception v0

    :goto_b
    :try_start_c
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->NONE:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    goto :goto_c

    :catch_c
    move-exception v0

    :goto_c
    :try_start_d
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SUCCESS:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    goto :goto_d

    :catch_d
    move-exception v0

    :goto_d
    :try_start_e
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->ENGINE_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    goto :goto_e

    :catch_e
    move-exception v0

    :goto_e
    :try_start_f
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->UNKNOWN_ERROR:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    goto :goto_f

    :catch_f
    move-exception v0

    :goto_f
    :try_start_10
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SESSION_RSRC_UNAVAILABLE:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    goto :goto_10

    :catch_10
    move-exception v0

    :goto_10
    :try_start_11
    sget-object v0, Lcom/sec/internal/ims/im/ImModule$3;->$SwitchMap$com$sec$internal$ims$im$event$Result$Type:[I

    sget-object v1, Lcom/sec/internal/ims/im/event/Result$Type;->SIP_PROVISIONAL:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/event/Result$Type;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    goto :goto_11

    :catch_11
    move-exception v0

    :goto_11
    return-void
.end method
