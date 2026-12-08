.class public Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;
.super Ljava/lang/Object;
.source "XmlElement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/util/XmlElement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Attribute"
.end annotation


# instance fields
.field public mName:Ljava/lang/String;

.field public mNamespace:Ljava/lang/String;

.field public mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mName:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mValue:Ljava/lang/String;

    .line 31
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    .line 32
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .line 46
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 47
    return v0

    .line 49
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 50
    return v1

    .line 52
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    .line 53
    return v1

    .line 55
    :cond_2
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;

    .line 56
    .local v2, "other":Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mName:Ljava/lang/String;

    if-nez v3, :cond_3

    .line 57
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mName:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 58
    return v1

    .line 60
    :cond_3
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 61
    return v1

    .line 64
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mValue:Ljava/lang/String;

    if-nez v3, :cond_5

    .line 65
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mValue:Ljava/lang/String;

    if-eqz v3, :cond_6

    .line 66
    return v1

    .line 68
    :cond_5
    iget-object v4, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mValue:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 69
    return v1

    .line 72
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_8

    .line 73
    iget-object v3, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_7

    goto :goto_0

    :cond_7
    move v0, v1

    :goto_0
    return v0

    .line 74
    :cond_8
    iget-object v0, v2, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 5

    .line 36
    const/16 v0, 0x1f

    .line 37
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 38
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mName:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_0
    add-int/2addr v2, v3

    .line 39
    .end local v1    # "result":I
    .local v2, "result":I
    mul-int/lit8 v1, v2, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mValue:Ljava/lang/String;

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v1, v3

    .line 40
    .end local v2    # "result":I
    .restart local v1    # "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lcom/sec/internal/ims/entitlement/util/XmlElement$Attribute;->mNamespace:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    :goto_2
    add-int/2addr v2, v4

    .line 41
    .end local v1    # "result":I
    .restart local v2    # "result":I
    return v2
.end method
