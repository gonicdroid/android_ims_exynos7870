.class Lcom/sec/internal/ims/ss/CallBarringData$Rule;
.super Ljava/lang/Object;
.source "CallBarringData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/CallBarringData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Rule"
.end annotation


# instance fields
.field actions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/ss/ActionElm;",
            ">;"
        }
    .end annotation
.end field

.field allow:Z

.field conditions:Lcom/sec/internal/ims/ss/Condition;

.field ruleId:Ljava/lang/String;

.field target:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lcom/sec/internal/ims/ss/Condition;

    invoke-direct {v0}, Lcom/sec/internal/ims/ss/Condition;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->conditions:Lcom/sec/internal/ims/ss/Condition;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->actions:Ljava/util/List;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/ss/CallBarringData$Rule;->target:Ljava/util/List;

    .line 19
    return-void
.end method
