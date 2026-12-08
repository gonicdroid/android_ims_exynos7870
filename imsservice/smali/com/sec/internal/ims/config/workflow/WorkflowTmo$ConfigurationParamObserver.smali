.class Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;
.super Landroid/database/ContentObserver;
.source "WorkflowTmo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConfigurationParamObserver"
.end annotation


# static fields
.field private static final AUTOCONFIG_START_DELAY:I = 0x7d0


# instance fields
.field private mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Landroid/content/Context;)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;

    .line 326
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    .line 327
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 328
    iput-object p2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->mContext:Landroid/content/Context;

    .line 329
    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->getCurrentConfigurationParams()Z

    move-result v0

    return v0
.end method

.method private createNewAutoConfigXml()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 388
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "<RCSConfig>"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 389
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    .line 390
    .local v0, "start":I
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "</RCSConfig>"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 393
    .local v1, "end":I
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$502(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 398
    nop

    .line 399
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "<?xml version=\"1.0\"?>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$502(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/lang/String;)Ljava/lang/String;

    .line 400
    return-void

    .line 394
    :catch_0
    move-exception v2

    .line 395
    .local v2, "ex":Ljava/lang/StringIndexOutOfBoundsException;
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    const-string v4, ""

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$502(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/lang/String;)Ljava/lang/String;

    .line 396
    new-instance v3, Lcom/sec/internal/ims/config/exception/NoInitialDataException;

    const-string v4, "Configuration Params in ContentProvider is not valid"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private getAutoConfigFromDb(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 10
    .param p1, "resolver"    # Landroid/content/ContentResolver;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 373
    const-string v0, ""

    .line 374
    .local v0, "value":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 375
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v2

    .line 376
    .local v2, "imsi":Ljava/lang/String;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$800()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "imsi: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    const-string v3, "device_config"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x1

    new-array v8, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v8, v3

    const/4 v9, 0x0

    const-string v7, "imsi=?"

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 379
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_1

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 380
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v3

    goto :goto_2

    .line 377
    :catchall_0
    move-exception v3

    .end local v0    # "value":Ljava/lang/String;
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v2    # "imsi":Ljava/lang/String;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;
    .end local p1    # "resolver":Landroid/content/ContentResolver;
    .end local p2    # "uri":Landroid/net/Uri;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 382
    .restart local v0    # "value":Ljava/lang/String;
    .restart local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v2    # "imsi":Ljava/lang/String;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;
    .restart local p1    # "resolver":Landroid/content/ContentResolver;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v5

    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v6

    invoke-virtual {v3, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v5

    :cond_1
    :goto_2
    if-eqz v4, :cond_2

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 384
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v3, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$502(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/lang/String;)Ljava/lang/String;

    .line 385
    return-void
.end method

.method private getCurrentConfigurationParams()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 363
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$1000()Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->getAutoConfigFromDb(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 364
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-static {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 365
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$800()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Not the correct imsi"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    const/4 v0, 0x0

    return v0

    .line 368
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->createNewAutoConfigXml()V

    .line 369
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 4
    .param p1, "selfChange"    # Z
    .param p2, "uri"    # Landroid/net/Uri;

    .line 333
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 334
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$800()Ljava/lang/String;

    move-result-object v0

    const-string v1, "device config is changed so start autoconfiguration."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$800()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Device config is changed, start autoconfig"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->addEventLog(Ljava/lang/String;)V

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    iget v1, v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",CHDC"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020201

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 337
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$902(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Z)Z

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->this$0:Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->sendEmptyMessageDelayed(IJ)Z

    .line 339
    return-void
.end method

.method public registerObserver()V
    .locals 3

    .line 342
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$800()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConfigurationParamObserver/registerObserver()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$1000()Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 347
    goto :goto_0

    .line 345
    :catch_0
    move-exception v0

    .line 348
    :goto_0
    return-void
.end method

.method public unregisterObserver()V
    .locals 2

    .line 351
    invoke-static {}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->access$800()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConfigurationParamObserver/unregisterObserver()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 356
    goto :goto_0

    .line 354
    :catch_0
    move-exception v0

    .line 357
    :goto_0
    return-void
.end method
