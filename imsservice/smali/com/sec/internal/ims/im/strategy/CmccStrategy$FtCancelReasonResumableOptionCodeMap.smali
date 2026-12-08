.class public Lcom/sec/internal/ims/im/strategy/CmccStrategy$FtCancelReasonResumableOptionCodeMap;
.super Ljava/lang/Object;
.source "CmccStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/strategy/CmccStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FtCancelReasonResumableOptionCodeMap"
.end annotation


# static fields
.field private static final mCMCCFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/MappingTranslator<",
            "Lcom/sec/internal/ims/im/CancelReason;",
            "Lcom/sec/internal/ims/im/FtResumableOption;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 150
    new-instance v0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 152
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 153
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 154
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 156
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 157
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->TIME_OUT:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 158
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 159
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 161
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 162
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_AUTOMATICALLY_RESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 164
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->NOT_AUTHORIZED:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 166
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 167
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 169
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 171
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy$FtCancelReasonResumableOptionCodeMap;->mCMCCFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 150
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static translateCancelReason(Lcom/sec/internal/ims/im/CancelReason;)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 1
    .param p0, "value"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 174
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy$FtCancelReasonResumableOptionCodeMap;->mCMCCFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/MappingTranslator;->isTranslationDefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    sget-object v0, Lcom/sec/internal/ims/im/strategy/CmccStrategy$FtCancelReasonResumableOptionCodeMap;->mCMCCFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 177
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0
.end method
