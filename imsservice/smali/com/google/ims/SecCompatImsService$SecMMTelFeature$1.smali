.class Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;
.super Lcom/android/ims/internal/IImsRegistrationListener$Stub;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService$SecMMTelFeature;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;


# direct methods
.method constructor <init>(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    invoke-direct {p0}, Lcom/android/ims/internal/IImsRegistrationListener$Stub;-><init>()V

    return-void
.end method

.method static synthetic lambda$registrationAssociatedUriChanged$6([Landroid/net/Uri;Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 173
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationAssociatedUriChanged([Landroid/net/Uri;)V

    return-void
.end method

.method static synthetic lambda$registrationChangeFailed$7(ILandroid/telephony/ims/ImsReasonInfo;Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 179
    invoke-interface {p2, p0, p1}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationChangeFailed(ILandroid/telephony/ims/ImsReasonInfo;)V

    return-void
.end method

.method static synthetic lambda$registrationConnectedWithRadioTech$0(ILcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 122
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationConnectedWithRadioTech(I)V

    return-void
.end method

.method static synthetic lambda$registrationDisconnected$2(Landroid/telephony/ims/ImsReasonInfo;Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 135
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V

    return-void
.end method

.method static synthetic lambda$registrationFeatureCapabilityChanged$4(I[I[ILcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 161
    invoke-interface {p3, p0, p1, p2}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationFeatureCapabilityChanged(I[I[I)V

    return-void
.end method

.method static synthetic lambda$registrationProgressingWithRadioTech$1(ILcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 128
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationProgressingWithRadioTech(I)V

    return-void
.end method

.method static synthetic lambda$registrationServiceCapabilityChanged$3(IILcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 151
    invoke-interface {p2, p0, p1}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationServiceCapabilityChanged(II)V

    return-void
.end method

.method static synthetic lambda$voiceMessageCountUpdate$5(ILcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 167
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsRegistrationListener;->voiceMessageCountUpdate(I)V

    return-void
.end method


# virtual methods
.method public registrationAssociatedUriChanged([Landroid/net/Uri;)V
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # setter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastAssocUris:[Landroid/net/Uri;
    invoke-static {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$602(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[Landroid/net/Uri;)[Landroid/net/Uri;

    .line 173
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$y2c3rlNqgC7VVJCRuiZxLqhvGc0;

    invoke-direct {v1, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$y2c3rlNqgC7VVJCRuiZxLqhvGc0;-><init>([Landroid/net/Uri;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 174
    return-void
.end method

.method public registrationChangeFailed(ILandroid/telephony/ims/ImsReasonInfo;)V
    .registers 5

    .line 178
    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->toRilRadioTech(I)I
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$200(I)I

    move-result p1

    .line 179
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;

    invoke-direct {v1, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$QI0dZo3VROav0SvIPs0NClmqdj0;-><init>(ILandroid/telephony/ims/ImsReasonInfo;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 180
    return-void
.end method

.method public registrationConnected()V
    .registers 3

    .line 107
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    const/16 v1, 0xe

    # setter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$002(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;I)I

    .line 108
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    sget-object v1, Lcom/google/ims/-$$Lambda$1Z_fqWUuFiqeREHdpnqgNdA10xs;->INSTANCE:Lcom/google/ims/-$$Lambda$1Z_fqWUuFiqeREHdpnqgNdA10xs;

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 109
    return-void
.end method

.method public registrationConnectedWithRadioTech(I)V
    .registers 5

    .line 118
    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->toRilRadioTech(I)I
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$200(I)I

    move-result v0

    .line 119
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # setter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I
    invoke-static {v1, v0}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$002(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;I)I

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registrationConnectedWithRadioTech raw="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ril="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " listeners="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    .line 121
    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$300(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 120
    const-string v1, "SecCompatImsService"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$iQYbh6-OUgsZvxkYoDHY8yiBkWM;

    invoke-direct {v1, v0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$iQYbh6-OUgsZvxkYoDHY8yiBkWM;-><init>(I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {p1, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 123
    return-void
.end method

.method public registrationDisconnected(Landroid/telephony/ims/ImsReasonInfo;)V
    .registers 4

    .line 133
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    const/4 v1, -0x1

    # setter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastRegTech:I
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$002(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;I)I

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registrationDisconnected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$qdutInBdFhW5FzvBy8SkeO869JY;

    invoke-direct {v1, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$qdutInBdFhW5FzvBy8SkeO869JY;-><init>(Landroid/telephony/ims/ImsReasonInfo;)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 136
    return-void
.end method

.method public registrationFeatureCapabilityChanged(I[I[I)V
    .registers 6

    .line 157
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # setter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastEnabledFeatures:[I
    invoke-static {v0, p2}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$402(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[I)[I

    .line 158
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    # setter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mLastDisabledFeatures:[I
    invoke-static {v0, p3}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$502(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;[I)[I

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registrationFeatureCapabilityChanged class="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " listeners="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    .line 160
    # getter for: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->mRegListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-static {v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$300(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 159
    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;

    invoke-direct {v1, p1, p2, p3}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RhgoKY33rWbAELpG3fVN_I7KDrc;-><init>(I[I[I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 163
    return-void
.end method

.method public registrationProgressing()V
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    sget-object v1, Lcom/google/ims/-$$Lambda$R-yaim3ywlxGhanUN0LbaCoKHKU;->INSTANCE:Lcom/google/ims/-$$Lambda$R-yaim3ywlxGhanUN0LbaCoKHKU;

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 114
    return-void
.end method

.method public registrationProgressingWithRadioTech(I)V
    .registers 4

    .line 127
    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->toRilRadioTech(I)I
    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$200(I)I

    move-result p1

    .line 128
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$u9Q9-gYRYcYVkXx_D722LAbGty8;

    invoke-direct {v1, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$u9Q9-gYRYcYVkXx_D722LAbGty8;-><init>(I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 129
    return-void
.end method

.method public registrationResumed()V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    sget-object v1, Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;->INSTANCE:Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 141
    return-void
.end method

.method public registrationServiceCapabilityChanged(II)V
    .registers 5

    .line 150
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;

    invoke-direct {v1, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$WjF6x95CcWWWkZXsyzxRq2ilBBc;-><init>(II)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 152
    return-void
.end method

.method public registrationSuspended()V
    .registers 3

    .line 145
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    sget-object v1, Lcom/google/ims/-$$Lambda$eIgPkpbsXTl4MauA07NZJo_F5e4;->INSTANCE:Lcom/google/ims/-$$Lambda$eIgPkpbsXTl4MauA07NZJo_F5e4;

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 146
    return-void
.end method

.method public voiceMessageCountUpdate(I)V
    .registers 4

    .line 167
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->this$0:Lcom/google/ims/SecCompatImsService$SecMMTelFeature;

    new-instance v1, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RRG8aLvqH4hxGUDxqxFWdhtRoiw;

    invoke-direct {v1, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$RRG8aLvqH4hxGUDxqxFWdhtRoiw;-><init>(I)V

    # invokes: Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->notifyRegListeners(Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V
    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature;->access$100(Lcom/google/ims/SecCompatImsService$SecMMTelFeature;Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;)V

    .line 168
    return-void
.end method
