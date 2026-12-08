.class public final synthetic Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$ImsLoggerPlus$RdIL6FgN3E9sLzmgn6-ssU7PKZw;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/imsservice/imslogger/ImsLoggerPlus;

.field private final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/imsservice/imslogger/ImsLoggerPlus;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$ImsLoggerPlus$RdIL6FgN3E9sLzmgn6-ssU7PKZw;->f$0:Lcom/sec/internal/ims/imsservice/imslogger/ImsLoggerPlus;

    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$ImsLoggerPlus$RdIL6FgN3E9sLzmgn6-ssU7PKZw;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$ImsLoggerPlus$RdIL6FgN3E9sLzmgn6-ssU7PKZw;->f$0:Lcom/sec/internal/ims/imsservice/imslogger/ImsLoggerPlus;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/imslogger/-$$Lambda$ImsLoggerPlus$RdIL6FgN3E9sLzmgn6-ssU7PKZw;->f$1:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/imslogger/ImsLoggerPlus;->lambda$sendViaIntentService$0$ImsLoggerPlus(Landroid/content/Intent;)V

    return-void
.end method
