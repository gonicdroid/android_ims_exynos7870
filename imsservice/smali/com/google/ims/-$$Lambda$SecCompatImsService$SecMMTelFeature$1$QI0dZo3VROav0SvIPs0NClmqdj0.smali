.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:Landroid/telephony/ims/ImsReasonInfo;


# direct methods
.method public synthetic constructor <init>(ILandroid/telephony/ims/ImsReasonInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;->f$0:I

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;->f$1:Landroid/telephony/ims/ImsReasonInfo;

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 4

    iget v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;->f$0:I

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;->f$1:Landroid/telephony/ims/ImsReasonInfo;

    invoke-static {v0, v1, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationChangeFailed$7(ILandroid/telephony/ims/ImsReasonInfo;Lcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
