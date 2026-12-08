.class public Lcom/sec/internal/ims/config/workflow/WorkflowSin;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.source "WorkflowSin.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$Store;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$Parse;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$Authorize;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchOtp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttps;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$FetchHttp;,
        Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;
    }
.end annotation


# static fields
.field public static final INTENT_ACTION_RCS_ENABLE:Ljava/lang/String; = "android.intent.action.RCS_ENABLE"

.field public static final INTENT_PARAM_RCS_ENABLE:Ljava/lang/String; = "RCS_ENABLE"

.field public static final INTENT_PARAM_RCS_ENABLE_TYPE:Ljava/lang/String; = "action_type"

.field public static final INTENT_VALUE_RCS_ENABLE_TYPE_ALL_RCS:Ljava/lang/String; = "ALL_RCS"

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 41
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    .line 42
    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public enableRcs(Z)V
    .locals 3
    .param p1, "enable"    # Z

    .line 353
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableRcs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 356
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.RCS_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 357
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "action_type"

    const-string v2, "ALL_RCS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 358
    const-string v1, "RCS_ENABLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 359
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 360
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    const-string v2, "enableRcs: Intent has been transmitted sucessfully !!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method protected getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 1
    .param p1, "type"    # I

    .line 85
    const/4 v0, 0x0

    return-object v0
.end method

.method work()V
    .locals 10

    .line 46
    const-string/jumbo v0, "wait 2 sec. and retry"

    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    .line 47
    .local v1, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    const/16 v3, 0x14

    .line 49
    .local v3, "count":I
    :goto_0
    if-eqz v1, :cond_1

    if-lez v3, :cond_1

    .line 51
    const-wide/16 v4, 0x7d0

    :try_start_0
    invoke-interface {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v4
    :try_end_0
    .catch Lcom/sec/internal/ims/config/exception/NoInitialDataException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/sec/internal/ims/config/exception/UnknownStatusException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v4

    .line 77
    :goto_1
    goto/16 :goto_2

    .line 69
    :catch_0
    move-exception v4

    .line 70
    .local v4, "e":Ljava/lang/Exception;
    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 71
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "unknown exception occur:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :cond_0
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v6, "wait 1 sec. and retry"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    const-wide/16 v5, 0x3e8

    invoke-virtual {p0, v5, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->sleep(J)V

    .line 75
    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    invoke-direct {v5, p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v1, v5

    .line 76
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_2

    .line 64
    .end local v4    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v4

    .line 65
    .local v4, "e":Landroid/database/sqlite/SQLiteFullException;
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SQLiteFullException occur:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteFullException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    const-string v6, "finish workflow"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    new-instance v5, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;

    invoke-direct {v5, p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Finish;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v1, v5

    .line 68
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteFullException;->printStackTrace()V

    .end local v4    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_1

    .line 58
    :catch_2
    move-exception v6

    .line 59
    .local v6, "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "UnknownStatusException occur:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->sleep(J)V

    .line 62
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    invoke-direct {v4, p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v1, v4

    .line 63
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->printStackTrace()V

    .end local v6    # "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    goto/16 :goto_1

    .line 52
    :catch_3
    move-exception v6

    .line 53
    .local v6, "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "NoInitialDataException occur:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->LOG_TAG:Ljava/lang/String;

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;->sleep(J)V

    .line 56
    new-instance v4, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;

    invoke-direct {v4, p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowSin$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowSin;Lcom/sec/internal/ims/config/workflow/WorkflowSin$1;)V

    move-object v1, v4

    .line 57
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->printStackTrace()V

    .end local v6    # "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    goto/16 :goto_1

    .line 78
    :goto_2
    add-int/lit8 v3, v3, -0x1

    goto/16 :goto_0

    .line 80
    :cond_1
    return-void
.end method
