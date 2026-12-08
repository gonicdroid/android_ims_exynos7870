.class public final synthetic Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field private final synthetic f$0:I

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;->f$0:I

    iput p2, p0, Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;->f$1:I

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 2

    iget v0, p0, Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;->f$0:I

    iget v1, p0, Lcom/google/ims/-$$Lambda$GoogleImsService$BXNejVS9_xj3Hn7l19bpmwymNOI;->f$1:I

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, p1}, Lcom/google/ims/GoogleImsService;->lambda$open$0(IILjava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method
