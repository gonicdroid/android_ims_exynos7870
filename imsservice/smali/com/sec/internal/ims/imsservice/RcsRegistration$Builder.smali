.class public Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;
.super Ljava/lang/Object;
.source "RcsRegistration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RcsRegistration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mPassword:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    .line 26
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;->mPassword:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public build()Lcom/sec/internal/ims/imsservice/RcsRegistration;
    .locals 1

    .line 35
    new-instance v0, Lcom/sec/internal/ims/imsservice/RcsRegistration;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/RcsRegistration;-><init>(Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;)V

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;
    .locals 0
    .param p1, "password"    # Ljava/lang/String;

    .line 30
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;->mPassword:Ljava/lang/String;

    .line 31
    return-object p0
.end method
