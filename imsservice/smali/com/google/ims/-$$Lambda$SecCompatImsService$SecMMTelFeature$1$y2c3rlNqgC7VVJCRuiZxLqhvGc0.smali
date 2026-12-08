.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$y2c3rlNqgC7VVJCRuiZxLqhvGc0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# instance fields
.field private final synthetic f$0:[Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>([Landroid/net/Uri;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$y2c3rlNqgC7VVJCRuiZxLqhvGc0;->f$0:[Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMMTelFeature$1$y2c3rlNqgC7VVJCRuiZxLqhvGc0;->f$0:[Landroid/net/Uri;

    invoke-static {v0, p1}, Lcom/google/ims/SecCompatImsService$SecMMTelFeature$1;->lambda$registrationAssociatedUriChanged$6([Landroid/net/Uri;Lcom/android/ims/internal/IImsRegistrationListener;)V

    return-void
.end method
