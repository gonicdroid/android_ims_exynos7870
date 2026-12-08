.class Lcom/sec/internal/ims/ss/CallForwardingData$Rule;
.super Ljava/lang/Object;
.source "CallForwardingData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/CallForwardingData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Rule"
.end annotation


# instance fields
.field conditions:Lcom/sec/internal/ims/ss/Condition;

.field fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

.field ruleId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 14
    new-instance v0, Lcom/sec/internal/ims/ss/ForwardTo;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/ForwardTo;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    .line 15
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 18
    new-instance v0, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 19
    new-instance v0, Lcom/sec/internal/ims/ss/ForwardTo;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/ForwardTo;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallForwardingData$Rule;->fwdElm:Lcom/sec/internal/ims/ss/ForwardTo;

    .line 20
    return-void
.end method
