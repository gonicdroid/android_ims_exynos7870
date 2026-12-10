.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;


# instance fields
.field private final synthetic f$0:Lcom/android/ims/internal/IImsCallSession;

.field private final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;->f$0:Lcom/android/ims/internal/IImsCallSession;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$8$b1Nel-RZEXx-lTD7KwmOC69rZ48;->f$1:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;->lambda$inviteParticipants$13(Lcom/android/ims/internal/IImsCallSession;[Ljava/lang/String;)V

    return-void
.end method
