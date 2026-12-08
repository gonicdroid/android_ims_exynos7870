.class Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;
.super Ljava/lang/Object;
.source "GeolocationController.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/GeolocationController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GeolocationListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/imsservice/GeolocationController;)V
    .locals 0

    .line 568
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/GeolocationController;Lcom/sec/internal/ims/imsservice/GeolocationController$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/imsservice/GeolocationController;
    .param p2, "x1"    # Lcom/sec/internal/ims/imsservice/GeolocationController$1;

    .line 568
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;-><init>(Lcom/sec/internal/ims/imsservice/GeolocationController;)V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 4
    .param p1, "location"    # Landroid/location/Location;

    .line 571
    invoke-static {}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$500()Z

    move-result v0

    const-string v1, "GeolocationCon"

    if-eqz v0, :cond_0

    .line 572
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLocationChanged : location = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 574
    :cond_0
    const-string v0, "onLocationChanged : location = xxx"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    :goto_0
    if-eqz p1, :cond_1

    .line 579
    :try_start_0
    const-string v0, "onLocationChanged : removing location listener"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    const v0, 0x30000035

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 581
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->access$600(Lcom/sec/internal/ims/imsservice/GeolocationController;Landroid/location/Location;)V

    .line 582
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/GeolocationController$GeolocationListener;->this$0:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->sendEmptyMessage(I)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 585
    goto :goto_1

    .line 583
    :catch_0
    move-exception v0

    .line 584
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLocationChanged ex: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :cond_1
    :goto_1
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0
    .param p1, "var1"    # Ljava/lang/String;

    .line 596
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0
    .param p1, "var1"    # Ljava/lang/String;

    .line 593
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "var1"    # Ljava/lang/String;
    .param p2, "var2"    # I
    .param p3, "var3"    # Landroid/os/Bundle;

    .line 590
    return-void
.end method
