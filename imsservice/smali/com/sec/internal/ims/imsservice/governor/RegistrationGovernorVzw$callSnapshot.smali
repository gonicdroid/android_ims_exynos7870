.class Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;
.super Ljava/lang/Object;
.source "RegistrationGovernorVzw.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "callSnapshot"
.end annotation


# instance fields
.field private mCallType:I

.field private mError:Lcom/sec/ims/util/SipError;

.field private mEvent:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_UNKNOWN:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mEvent:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    .line 119
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mEvent:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)Lcom/sec/ims/util/SipError;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mError:Lcom/sec/ims/util/SipError;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;

    .line 112
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mCallType:I

    return v0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 128
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_UNKNOWN:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mEvent:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    .line 129
    return-void
.end method

.method public isEmpty()Z
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mEvent:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_UNKNOWN:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setCallSnapshot(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 0
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 122
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mEvent:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    .line 123
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mError:Lcom/sec/ims/util/SipError;

    .line 124
    iput p3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorVzw$callSnapshot;->mCallType:I

    .line 125
    return-void
.end method
