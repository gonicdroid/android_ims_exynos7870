.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$DvHmF1Us0N_LcX9B1aOSYtcI0kM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImTranslation;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImTranslation;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$DvHmF1Us0N_LcX9B1aOSYtcI0kM;->f$0:Lcom/sec/internal/ims/im/ImTranslation;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$DvHmF1Us0N_LcX9B1aOSYtcI0kM;->f$0:Lcom/sec/internal/ims/im/ImTranslation;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImTranslation;->onDeviceOutOfMemory()V

    return-void
.end method
