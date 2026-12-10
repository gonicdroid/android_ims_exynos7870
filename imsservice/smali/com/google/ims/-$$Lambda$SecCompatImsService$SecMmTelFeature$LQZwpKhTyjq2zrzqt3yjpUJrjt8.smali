.class public final synthetic Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

.field private final synthetic f$1:Landroid/app/PendingIntent;


# direct methods
.method public synthetic constructor <init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Landroid/app/PendingIntent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iput-object p2, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;->f$1:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;->f$0:Lcom/google/ims/SecCompatImsService$SecMmTelFeature;

    iget-object v1, p0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;->f$1:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->lambda$onFeatureReady$0$SecCompatImsService$SecMmTelFeature(Landroid/app/PendingIntent;)V

    return-void
.end method
