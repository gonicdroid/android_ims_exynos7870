.class Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;
.super Lcom/sec/internal/ims/imsservice/ISimEventListener;
.source "RcsSettingsUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;


# direct methods
.method private constructor <init>(Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;)V
    .locals 0

    .line 1080
    iput-object p1, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;->this$0:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ISimEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    .param p2, "x1"    # Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$1;

    .line 1080
    invoke-direct {p0, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;-><init>(Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;)V

    return-void
.end method


# virtual methods
.method public onReady(IZ)V
    .locals 3
    .param p1, "subId"    # I
    .param p2, "absent"    # Z

    .line 1083
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;->this$0:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->access$100(Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReady: subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " absent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1084
    if-eqz p2, :cond_0

    .line 1085
    return-void

    .line 1088
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils$SimEventListener;->this$0:Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    invoke-virtual {v0}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->loadCCAndAC()V

    .line 1089
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->initialize()V

    .line 1090
    return-void
.end method
