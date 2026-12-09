.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:Landroid/telephony/ims/ImsCallProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;->f$1:Landroid/telephony/ims/ImsCallProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$2$B7kGwKz8eS8m09UhmLq7XFyBw-I;->f$1:Landroid/telephony/ims/ImsCallProfile;

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$2;->lambda$sendRttModifyRequest$18(Lcom/android/ims/internal/IImsCallSession;Landroid/telephony/ims/ImsCallProfile;)V

    return-void
.end method
