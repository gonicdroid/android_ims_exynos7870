.class Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;
.super Ljava/lang/Object;
.source "BufferDBTranslation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MmsParticipant"
.end annotation


# instance fields
.field mBcc:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mCc:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mFrom:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mTo:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 102
    .local p1, "from":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p2, "to":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p3, "bcc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local p4, "cc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mFrom:Ljava/util/Set;

    .line 104
    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    .line 105
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mBcc:Ljava/util/Set;

    .line 106
    iput-object p4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mCc:Ljava/util/Set;

    .line 107
    return-void
.end method
