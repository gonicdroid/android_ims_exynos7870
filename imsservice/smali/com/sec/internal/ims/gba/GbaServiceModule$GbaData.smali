.class public Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;
.super Ljava/lang/Object;
.source "GbaServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/gba/GbaServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GbaData"
.end annotation


# instance fields
.field cipkey:Ljava/lang/String;

.field intkey:Ljava/lang/String;

.field password:Ljava/lang/String;

.field phoneId:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "password"    # Ljava/lang/String;
    .param p2, "cipKey"    # Ljava/lang/String;
    .param p3, "intKey"    # Ljava/lang/String;

    .line 728
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 726
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->phoneId:I

    .line 729
    iput-object p1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->password:Ljava/lang/String;

    .line 730
    iput-object p2, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->cipkey:Ljava/lang/String;

    .line 731
    iput-object p3, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->intkey:Ljava/lang/String;

    .line 732
    return-void
.end method


# virtual methods
.method public getCipkey()Ljava/lang/String;
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->cipkey:Ljava/lang/String;

    return-object v0
.end method

.method public getIntkey()Ljava/lang/String;
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->intkey:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 735
    iget-object v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getPhoneId()I
    .locals 1

    .line 751
    iget v0, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->phoneId:I

    return v0
.end method

.method public setPhoneId(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 747
    iput p1, p0, Lcom/sec/internal/ims/gba/GbaServiceModule$GbaData;->phoneId:I

    .line 748
    return-void
.end method
