.class public Lcom/sec/internal/ims/im/strategy/TmoStrategy$TMOFtCancelReasonResumableOptionCodeMap;
.super Ljava/lang/Object;
.source "TmoStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/strategy/TmoStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TMOFtCancelReasonResumableOptionCodeMap"
.end annotation


# static fields
.field private static final mTMOFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;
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

    .line 278
    new-instance v0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->UNKNOWN:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 280
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_USER:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 281
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 283
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 284
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REJECTED_BY_REMOTE:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 285
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->TIME_OUT:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 286
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->REMOTE_TEMPORARILY_UNAVAILABLE:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 288
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->ERROR:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 290
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->CONNECTION_RELEASED:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 291
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->DEVICE_UNREGISTERED:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_AUTOMATICALLY_RESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 293
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->NOT_AUTHORIZED:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 295
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->FORBIDDEN_NO_RETRY_FALLBACK:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 296
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/CancelReason;->MSRP_SESSION_ERROR_NO_RESUME:Lcom/sec/internal/ims/im/CancelReason;

    sget-object v2, Lcom/sec/internal/ims/im/FtResumableOption;->NOTRESUMABLE:Lcom/sec/internal/ims/im/FtResumableOption;

    .line 298
    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 300
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/strategy/TmoStrategy$TMOFtCancelReasonResumableOptionCodeMap;->mTMOFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 278
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static translateCancelReason(Lcom/sec/internal/ims/im/CancelReason;)Lcom/sec/internal/ims/im/FtResumableOption;
    .locals 1
    .param p0, "value"    # Lcom/sec/internal/ims/im/CancelReason;

    .line 303
    sget-object v0, Lcom/sec/internal/ims/im/strategy/TmoStrategy$TMOFtCancelReasonResumableOptionCodeMap;->mTMOFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/MappingTranslator;->isTranslationDefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 304
    sget-object v0, Lcom/sec/internal/ims/im/strategy/TmoStrategy$TMOFtCancelReasonResumableOptionCodeMap;->mTMOFtResumableOptionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0

    .line 306
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/FtResumableOption;->MANUALLY_RESUMABLE_ONLY:Lcom/sec/internal/ims/im/FtResumableOption;

    return-object v0
.end method
