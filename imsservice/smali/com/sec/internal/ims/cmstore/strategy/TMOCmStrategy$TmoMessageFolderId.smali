.class public Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;
.super Ljava/lang/Object;
.source "TMOCmStrategy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TmoMessageFolderId"
.end annotation


# static fields
.field public static mCallHistory:Ljava/lang/String;

.field public static mMediaFax:Ljava/lang/String;

.field public static mRCSMessageStore:Ljava/lang/String;

.field public static mVVMailGreeting:Ljava/lang/String;

.field public static mVVMailInbox:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 86
    const-string v0, ""

    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mCallHistory:Ljava/lang/String;

    .line 87
    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mMediaFax:Ljava/lang/String;

    .line 88
    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mRCSMessageStore:Ljava/lang/String;

    .line 89
    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailInbox:Ljava/lang/String;

    .line 90
    sput-object v0, Lcom/sec/internal/ims/cmstore/strategy/TMOCmStrategy$TmoMessageFolderId;->mVVMailGreeting:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
