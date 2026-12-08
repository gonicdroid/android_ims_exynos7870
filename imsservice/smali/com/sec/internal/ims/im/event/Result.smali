.class public Lcom/sec/internal/ims/im/event/Result;
.super Ljava/lang/Object;
.source "Result.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/event/Result$ReasonHeader;,
        Lcom/sec/internal/ims/im/event/Result$WarningHeader;,
        Lcom/sec/internal/ims/im/event/Result$Type;
    }
.end annotation


# instance fields
.field private final mImError:Lcom/sec/internal/ims/im/ImError;

.field private final mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

.field private final mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

.field private final mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

.field private final mType:Lcom/sec/internal/ims/im/event/Result$Type;

.field private final mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/SipResponse;Lcom/sec/internal/ims/im/MsrpResponse;Lcom/sec/internal/ims/im/event/Result$WarningHeader;Lcom/sec/internal/ims/im/event/Result$ReasonHeader;)V
    .locals 1
    .param p1, "imError"    # Lcom/sec/internal/ims/im/ImError;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "type"    # Lcom/sec/internal/ims/im/event/Result$Type;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "sipResponse"    # Lcom/sec/internal/ims/im/SipResponse;
    .param p4, "msrpResponse"    # Lcom/sec/internal/ims/im/MsrpResponse;
    .param p5, "warningHeader"    # Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .param p6, "reasonHeader"    # Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImError;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mImError:Lcom/sec/internal/ims/im/ImError;

    .line 37
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/event/Result$Type;

    iput-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mType:Lcom/sec/internal/ims/im/event/Result$Type;

    .line 38
    iput-object p3, p0, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    .line 39
    iput-object p4, p0, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    .line 40
    iput-object p5, p0, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    .line 41
    iput-object p6, p0, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    .line 42
    return-void
.end method

.method public static create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;)Lcom/sec/internal/ims/im/event/Result;
    .locals 8
    .param p0, "imError"    # Lcom/sec/internal/ims/im/ImError;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "type"    # Lcom/sec/internal/ims/im/event/Result$Type;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 19
    new-instance v7, Lcom/sec/internal/ims/im/event/Result;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/im/event/Result;-><init>(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/SipResponse;Lcom/sec/internal/ims/im/MsrpResponse;Lcom/sec/internal/ims/im/event/Result$WarningHeader;Lcom/sec/internal/ims/im/event/Result$ReasonHeader;)V

    return-object v7
.end method

.method public static create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/SipResponse;Lcom/sec/internal/ims/im/MsrpResponse;Lcom/sec/internal/ims/im/event/Result$WarningHeader;Lcom/sec/internal/ims/im/event/Result$ReasonHeader;)Lcom/sec/internal/ims/im/event/Result;
    .locals 8
    .param p0, "imError"    # Lcom/sec/internal/ims/im/ImError;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "type"    # Lcom/sec/internal/ims/im/event/Result$Type;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "sipResponse"    # Lcom/sec/internal/ims/im/SipResponse;
    .param p3, "msrpResponse"    # Lcom/sec/internal/ims/im/MsrpResponse;
    .param p4, "warningHeader"    # Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .param p5, "reasonHeader"    # Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    .line 30
    new-instance v7, Lcom/sec/internal/ims/im/event/Result;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/im/event/Result;-><init>(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/SipResponse;Lcom/sec/internal/ims/im/MsrpResponse;Lcom/sec/internal/ims/im/event/Result$WarningHeader;Lcom/sec/internal/ims/im/event/Result$ReasonHeader;)V

    return-object v7
.end method

.method public static create(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result;)Lcom/sec/internal/ims/im/event/Result;
    .locals 8
    .param p0, "imError"    # Lcom/sec/internal/ims/im/ImError;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "base"    # Lcom/sec/internal/ims/im/event/Result;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 23
    new-instance v7, Lcom/sec/internal/ims/im/event/Result;

    iget-object v2, p1, Lcom/sec/internal/ims/im/event/Result;->mType:Lcom/sec/internal/ims/im/event/Result$Type;

    iget-object v3, p1, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    iget-object v4, p1, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    iget-object v5, p1, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    iget-object v6, p1, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    move-object v0, v7

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/im/event/Result;-><init>(Lcom/sec/internal/ims/im/ImError;Lcom/sec/internal/ims/im/event/Result$Type;Lcom/sec/internal/ims/im/SipResponse;Lcom/sec/internal/ims/im/MsrpResponse;Lcom/sec/internal/ims/im/event/Result$WarningHeader;Lcom/sec/internal/ims/im/event/Result$ReasonHeader;)V

    return-object v7
.end method


# virtual methods
.method public getImError()Lcom/sec/internal/ims/im/ImError;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mImError:Lcom/sec/internal/ims/im/ImError;

    return-object v0
.end method

.method public getMsrpResponse()Lcom/sec/internal/ims/im/MsrpResponse;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    return-object v0
.end method

.method public getReasonHdr()Lcom/sec/internal/ims/im/event/Result$ReasonHeader;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    return-object v0
.end method

.method public getSipResponse()Lcom/sec/internal/ims/im/SipResponse;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    return-object v0
.end method

.method public getType()Lcom/sec/internal/ims/im/event/Result$Type;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mType:Lcom/sec/internal/ims/im/event/Result$Type;

    return-object v0
.end method

.method public getWarningHdr()Lcom/sec/internal/ims/im/event/Result$WarningHeader;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    return-object v0
.end method

.method public toCriticalLog()Ljava/lang/String;
    .locals 3

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "T="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mType:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 144
    .local v0, "str":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mImError:Lcom/sec/internal/ims/im/ImError;

    if-eqz v1, :cond_0

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",i="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mImError:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 147
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    if-eqz v1, :cond_1

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",s="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 150
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    if-eqz v1, :cond_2

    .line 151
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",m=="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 153
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    if-eqz v1, :cond_3

    .line 154
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",w="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 156
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    if-eqz v1, :cond_4

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",r="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 159
    :cond_4
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Result [mType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mType:Lcom/sec/internal/ims/im/event/Result$Type;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    .local v0, "str":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mImError:Lcom/sec/internal/ims/im/ImError;

    if-eqz v1, :cond_0

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mImError="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mImError:Lcom/sec/internal/ims/im/ImError;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 126
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    if-eqz v1, :cond_1

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mSipResponse="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mSipResponse:Lcom/sec/internal/ims/im/SipResponse;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 129
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    if-eqz v1, :cond_2

    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mMsrpResponse="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mMsrpResponse:Lcom/sec/internal/ims/im/MsrpResponse;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 132
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    if-eqz v1, :cond_3

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mWarningHdr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mWarningHdr:Lcom/sec/internal/ims/im/event/Result$WarningHeader;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 135
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    if-eqz v1, :cond_4

    .line 136
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mReasonHdr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/event/Result;->mReasonHdr:Lcom/sec/internal/ims/im/event/Result$ReasonHeader;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 138
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    return-object v0
.end method
