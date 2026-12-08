.class public final synthetic Lcom/sec/internal/ims/im/-$$Lambda$ImModule$Ud3AiWZLeehLKptbT67hOtOArfc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/sec/internal/ims/im/ImModule;


# direct methods
.method public synthetic constructor <init>(Lcom/sec/internal/ims/im/ImModule;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$Ud3AiWZLeehLKptbT67hOtOArfc;->f$0:Lcom/sec/internal/ims/im/ImModule;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/sec/internal/ims/im/-$$Lambda$ImModule$Ud3AiWZLeehLKptbT67hOtOArfc;->f$0:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->lambda$onUltraPowerSavingModeChanged$45$ImModule()V

    return-void
.end method
