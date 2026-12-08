.class Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;
.super Ljava/lang/Object;
.source "StackIF.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/handler/secims/StackIF;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SipDebugMessage"
.end annotation


# instance fields
.field private mIsRx:Z

.field private mMethod:Ljava/lang/String;

.field private mSipMessage:Ljava/lang/String;

.field private mTimestamp:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .param p1, "sip"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "timestamp"    # Ljava/lang/String;
    .param p4, "isRx"    # Z

    .line 5725
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5726
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mSipMessage:Ljava/lang/String;

    .line 5727
    iput-object p3, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mTimestamp:Ljava/lang/String;

    .line 5728
    iput-boolean p4, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mIsRx:Z

    .line 5729
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mMethod:Ljava/lang/String;

    .line 5730
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/imsservice/handler/secims/StackIF$1;)V
    .locals 0
    .param p1, "x0"    # Ljava/lang/String;
    .param p2, "x1"    # Ljava/lang/String;
    .param p3, "x2"    # Ljava/lang/String;
    .param p4, "x3"    # Z
    .param p5, "x4"    # Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$1;

    .line 5719
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 5734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mTimestamp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mIsRx:Z

    if-eqz v1, :cond_0

    const-string v1, "[<--] "

    goto :goto_0

    :cond_0
    const-string v1, "[-->] "

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mMethod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/handler/secims/StackIF$SipDebugMessage;->mSipMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
