.class public interface abstract Lcom/sec/internal/ims/im/IChatbotXmlUtils;
.super Ljava/lang/Object;
.source "IChatbotXmlUtils.java"


# virtual methods
.method public abstract composeAnonymizeXml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract composeSpamXml(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public abstract parseXml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
