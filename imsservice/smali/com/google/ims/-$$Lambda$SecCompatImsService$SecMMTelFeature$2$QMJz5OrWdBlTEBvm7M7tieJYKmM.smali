.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:Landroid/telephony/ims/aidl/IImsCallSessionListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;->f$1:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$QMJz5OrWdBlTEBvm7M7tieJYKmM;->f$1:Landroid/telephony/ims/aidl/IImsCallSessionListener;

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->lambda$setListener$1(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/aidl/IImsCallSessionListener;)V

    return-void
.end method
