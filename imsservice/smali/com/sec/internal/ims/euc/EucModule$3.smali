.class Lcom/sec/internal/ims/euc/EucModule$3;
.super Ljava/lang/Object;
.source "EucModule.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/locale/IDeviceLocale$IDeviceLocaleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/euc/EucModule;->performStartupRegistrations()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/euc/EucModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/euc/EucModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/euc/EucModule;

    .line 918
    iput-object p1, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocaleChanged(Ljava/util/Locale;)V
    .locals 4
    .param p1, "newLocale"    # Ljava/util/Locale;

    .line 922
    iget-object v0, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v0}, Lcom/sec/internal/ims/euc/EucModule;->access$200(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/locale/IDeviceLocale;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/sec/internal/ims/euc/locale/IDeviceLocale;->getLanguageCode(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 923
    .local v0, "languageCode":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/euc/EucModule;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onLocaleChanged, languageCode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v1}, Lcom/sec/internal/ims/euc/EucModule;->access$300(Lcom/sec/internal/ims/euc/EucModule;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 926
    invoke-static {}, Lcom/sec/internal/ims/euc/EucModule;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Changing languageCode to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/euc/EucModule;->access$302(Lcom/sec/internal/ims/euc/EucModule;Ljava/lang/String;)Ljava/lang/String;

    .line 928
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v1}, Lcom/sec/internal/ims/euc/EucModule;->access$400(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->changeLanguage(Ljava/lang/String;)V

    .line 929
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v1}, Lcom/sec/internal/ims/euc/EucModule;->access$500(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->changeLanguage(Ljava/lang/String;)V

    .line 930
    iget-object v1, p0, Lcom/sec/internal/ims/euc/EucModule$3;->this$0:Lcom/sec/internal/ims/euc/EucModule;

    invoke-static {v1}, Lcom/sec/internal/ims/euc/EucModule;->access$600(Lcom/sec/internal/ims/euc/EucModule;)Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/euc/workflow/IEucWorkflow;->changeLanguage(Ljava/lang/String;)V

    .line 932
    :cond_0
    return-void
.end method
