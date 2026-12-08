.class public Lcom/sec/internal/ims/aec/AECNamespace$PushMsgExtras;
.super Ljava/lang/Object;
.source "AECNamespace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECNamespace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PushMsgExtras"
.end annotation


# static fields
.field public static final APP:Ljava/lang/String; = "app"

.field public static final ERROR:Ljava/lang/String; = "error"

.field public static final FROM:Ljava/lang/String; = "from"

.field public static final PUSH_MESSAGE:Ljava/lang/String; = "push_message"

.field public static final SENDERID:Ljava/lang/String; = "senderid"

.field public static final TIMESTAMP:Ljava/lang/String; = "timestamp"

.field public static final TOKEN:Ljava/lang/String; = "token"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
