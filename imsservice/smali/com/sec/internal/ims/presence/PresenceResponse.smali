.class public Lcom/sec/internal/ims/presence/PresenceResponse;
.super Ljava/lang/Object;
.source "PresenceResponse.java"


# instance fields
.field protected mError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

.field protected mErrorPhrase:Ljava/lang/String;

.field protected mPhoneId:I

.field protected mRetryTime:I

.field protected mSipErrorCode:I

.field protected mSuccess:Z


# direct methods
.method public constructor <init>(ZILjava/lang/String;II)V
    .locals 1
    .param p1, "success"    # Z
    .param p2, "error"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "retryTime"    # I
    .param p5, "phoneId"    # I

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-boolean p1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mSuccess:Z

    .line 24
    iput p2, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mSipErrorCode:I

    .line 25
    iput-object p3, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mErrorPhrase:Ljava/lang/String;

    .line 26
    if-nez p1, :cond_0

    .line 27
    invoke-virtual {p0, p2, p3}, Lcom/sec/internal/ims/presence/PresenceResponse;->translateSipError(ILjava/lang/String;)Lcom/sec/internal/ims/presence/PresenceFailureReason;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 29
    :cond_0
    iput p4, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mRetryTime:I

    .line 30
    iput p5, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mPhoneId:I

    .line 31
    return-void
.end method


# virtual methods
.method public getErrorDescription()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mErrorPhrase:Ljava/lang/String;

    return-object v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mPhoneId:I

    return v0
.end method

.method public getReason()Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    return-object v0
.end method

.method public getRetryTime()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mRetryTime:I

    return v0
.end method

.method public getSipError()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mSipErrorCode:I

    return v0
.end method

.method public isSuccess()Z
    .locals 1

    .line 34
    iget-boolean v0, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mSuccess:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PresenceResponse [mSuccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSipErrorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mSipErrorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mError="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mError:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mErrorPhrase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mErrorPhrase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mRetryTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mRetryTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/presence/PresenceResponse;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected translateSipError(ILjava/lang/String;)Lcom/sec/internal/ims/presence/PresenceFailureReason;
    .locals 2
    .param p1, "error"    # I
    .param p2, "phrase"    # Ljava/lang/String;

    .line 62
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->UNSPECIFIED_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 63
    .local v0, "reason":Lcom/sec/internal/ims/presence/PresenceFailureReason;
    if-eqz p2, :cond_0

    .line 64
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 66
    :cond_0
    const-string p2, ""

    .line 69
    :goto_0
    const/16 v1, 0x384

    if-lt p1, v1, :cond_1

    const/16 v1, 0x3e8

    if-ge p1, v1, :cond_1

    .line 70
    const/16 p1, 0x3e7

    .line 73
    :cond_1
    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_1

    .line 142
    :sswitch_0
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->NO_RESPONSE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 143
    goto/16 :goto_1

    .line 138
    :sswitch_1
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DOES_NOT_EXIST_ANYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 139
    goto :goto_1

    .line 135
    :sswitch_2
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->DECLINE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 136
    goto :goto_1

    .line 132
    :sswitch_3
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BUSY_EVERYWHERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 133
    goto :goto_1

    .line 129
    :sswitch_4
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVICE_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 130
    goto :goto_1

    .line 126
    :sswitch_5
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->SERVER_INTERNAL_ERROR:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 127
    goto :goto_1

    .line 123
    :sswitch_6
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BAD_EVENT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 124
    goto :goto_1

    .line 120
    :sswitch_7
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->BUSY_HERE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 121
    goto :goto_1

    .line 117
    :sswitch_8
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 118
    goto :goto_1

    .line 114
    :sswitch_9
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INTERVAL_TOO_SHORT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 115
    goto :goto_1

    .line 111
    :sswitch_a
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->UNSUPPORTED_MEDIA_TYPE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 112
    goto :goto_1

    .line 108
    :sswitch_b
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->ENTITY_TOO_LARGE:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 109
    goto :goto_1

    .line 105
    :sswitch_c
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->CONDITIONAL_REQUEST_FAILED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 106
    goto :goto_1

    .line 98
    :sswitch_d
    const-string/jumbo v1, "transaction timeout"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 99
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT_RETRY:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    goto :goto_1

    .line 101
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->REQUEST_TIMEOUT:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 103
    goto :goto_1

    .line 90
    :sswitch_e
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->METHOD_NOT_ALLOWED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 91
    goto :goto_1

    .line 87
    :sswitch_f
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_FOUND:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 88
    goto :goto_1

    .line 78
    :sswitch_10
    const-string v1, "not authorized for presence"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 79
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_PROVISIONED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    goto :goto_1

    .line 80
    :cond_3
    const-string/jumbo v1, "user not registered"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 81
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->USER_NOT_REGISTERED:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    goto :goto_1

    .line 83
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->FORBIDDEN:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 85
    goto :goto_1

    .line 75
    :sswitch_11
    sget-object v0, Lcom/sec/internal/ims/presence/PresenceFailureReason;->INVALID_REQUEST:Lcom/sec/internal/ims/presence/PresenceFailureReason;

    .line 76
    nop

    .line 146
    :goto_1
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x190 -> :sswitch_11
        0x193 -> :sswitch_10
        0x194 -> :sswitch_f
        0x195 -> :sswitch_e
        0x198 -> :sswitch_d
        0x19c -> :sswitch_c
        0x19d -> :sswitch_b
        0x19f -> :sswitch_a
        0x1a7 -> :sswitch_9
        0x1e0 -> :sswitch_8
        0x1e6 -> :sswitch_7
        0x1e9 -> :sswitch_6
        0x1f4 -> :sswitch_5
        0x1f7 -> :sswitch_4
        0x258 -> :sswitch_3
        0x25b -> :sswitch_2
        0x25c -> :sswitch_1
        0x2c4 -> :sswitch_0
        0x3e7 -> :sswitch_0
    .end sparse-switch
.end method
