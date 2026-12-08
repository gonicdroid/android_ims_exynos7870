.class public Lcom/google/ims/internal/ServiceProfile;
.super Ljava/lang/Object;
.source "ServiceProfile.java"


# instance fields
.field private mIncomingCallIntent:Landroid/app/PendingIntent;

.field private mPhoneId:I

.field private mRegistrationListener:Lcom/android/ims/internal/IImsRegistrationListener;

.field private mServiceClass:I


# direct methods
.method public constructor <init>(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)V
    .locals 1
    .param p1, "phoneId"    # I
    .param p2, "serviceClass"    # I
    .param p3, "incomingCallIntent"    # Landroid/app/PendingIntent;
    .param p4, "listener"    # Lcom/android/ims/internal/IImsRegistrationListener;

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lcom/google/ims/internal/ServiceProfile;->mPhoneId:I

    .line 9
    iput v0, p0, Lcom/google/ims/internal/ServiceProfile;->mServiceClass:I

    .line 10
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/ims/internal/ServiceProfile;->mIncomingCallIntent:Landroid/app/PendingIntent;

    .line 11
    iput-object v0, p0, Lcom/google/ims/internal/ServiceProfile;->mRegistrationListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 15
    iput p1, p0, Lcom/google/ims/internal/ServiceProfile;->mPhoneId:I

    .line 16
    iput p2, p0, Lcom/google/ims/internal/ServiceProfile;->mServiceClass:I

    .line 17
    iput-object p3, p0, Lcom/google/ims/internal/ServiceProfile;->mIncomingCallIntent:Landroid/app/PendingIntent;

    .line 18
    iput-object p4, p0, Lcom/google/ims/internal/ServiceProfile;->mRegistrationListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 19
    return-void
.end method


# virtual methods
.method public getIncomingCallIntent()Landroid/app/PendingIntent;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/google/ims/internal/ServiceProfile;->mIncomingCallIntent:Landroid/app/PendingIntent;

    return-object v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/google/ims/internal/ServiceProfile;->mPhoneId:I

    return v0
.end method

.method public getRegistrationListener()Lcom/android/ims/internal/IImsRegistrationListener;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/google/ims/internal/ServiceProfile;->mRegistrationListener:Lcom/android/ims/internal/IImsRegistrationListener;

    return-object v0
.end method

.method public getServiceClass()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/google/ims/internal/ServiceProfile;->mServiceClass:I

    return v0
.end method

.method public setRegistrationListener(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/android/ims/internal/IImsRegistrationListener;

    .line 22
    iput-object p1, p0, Lcom/google/ims/internal/ServiceProfile;->mRegistrationListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 23
    return-void
.end method
