.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:[Ljava/lang/String;

.field private final synthetic f$2:Landroid/telephony/ims/ImsCallProfile;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;->f$2:Landroid/telephony/ims/ImsCallProfile;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$v8Bx4NWFQqJyMqGgth8IIdyuZPY;->f$2:Landroid/telephony/ims/ImsCallProfile;

    invoke-static {v0, v1, v2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->lambda$startConference$4(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;Landroid/telephony/ims/ImsCallProfile;)V

    return-void
.end method
