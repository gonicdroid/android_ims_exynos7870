.class Lcom/sec/internal/ims/euc/EucFactory$2;
.super Ljava/lang/Object;
.source "EucFactory.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/data/IDialogData;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/euc/EucFactory;->createDialogData(Lcom/sec/internal/ims/euc/data/EucMessageKey;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/euc/data/IDialogData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/euc/EucFactory;

.field final synthetic val$acceptButton:Ljava/lang/String;

.field final synthetic val$eucMessageKey:Lcom/sec/internal/ims/euc/data/EucMessageKey;

.field final synthetic val$language:Ljava/lang/String;

.field final synthetic val$rejectButton:Ljava/lang/String;

.field final synthetic val$subject:Ljava/lang/String;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/euc/EucFactory;Lcom/sec/internal/ims/euc/data/EucMessageKey;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/euc/EucFactory;

    .line 216
    iput-object p1, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->this$0:Lcom/sec/internal/ims/euc/EucFactory;

    iput-object p2, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$eucMessageKey:Lcom/sec/internal/ims/euc/data/EucMessageKey;

    iput-object p3, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$language:Ljava/lang/String;

    iput-object p4, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$subject:Ljava/lang/String;

    iput-object p5, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$text:Ljava/lang/String;

    iput-object p6, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$acceptButton:Ljava/lang/String;

    iput-object p7, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$rejectButton:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAcceptButton()Ljava/lang/String;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$acceptButton:Ljava/lang/String;

    return-object v0
.end method

.method public getKey()Lcom/sec/internal/ims/euc/data/EucMessageKey;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$eucMessageKey:Lcom/sec/internal/ims/euc/data/EucMessageKey;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$language:Ljava/lang/String;

    return-object v0
.end method

.method public getRejectButton()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$rejectButton:Ljava/lang/String;

    return-object v0
.end method

.method public getSubject()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$subject:Ljava/lang/String;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucFactory$2;->val$text:Ljava/lang/String;

    return-object v0
.end method
