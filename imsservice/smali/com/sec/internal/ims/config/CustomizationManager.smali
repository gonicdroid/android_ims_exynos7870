.class public Lcom/sec/internal/ims/config/CustomizationManager;
.super Ljava/lang/Object;
.source "CustomizationManager.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    const-class v0, Lcom/sec/internal/ims/config/CustomizationManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    .line 51
    iget-object v0, p0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v1, "init CustomizationManager"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    return-void
.end method


# virtual methods
.method public getConfigManager(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;I)Lcom/sec/internal/ims/config/interfaces/IWorkflow;
    .locals 16
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "phoneId"    # I

    .line 56
    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move/from16 v10, p4

    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v11

    .line 57
    .local v11, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v1, 0x0

    invoke-static {v8, v10, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getAutoconfigSourceWithFeature(Landroid/content/Context;II)I

    move-result v12

    .line 60
    .local v12, "autoconfigSource":I
    const/4 v2, 0x2

    if-ne v12, v2, :cond_0

    .line 61
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "get config from local file."

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 62
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 63
    :cond_0
    const/4 v2, 0x3

    if-ne v12, v2, :cond_1

    .line 64
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "get config from SDcard."

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 65
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFilefromSDcard;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 68
    :cond_1
    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2, v10}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileLoaderInternalWithFeature(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    .line 69
    .local v13, "rcsProfile":Ljava/lang/String;
    const/high16 v2, 0x13010000

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ",RCSP:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 70
    invoke-static {v13}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 71
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->BELL:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 72
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowBell"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 73
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowBell;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowBell;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 74
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VZW"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 75
    invoke-virtual {v11}, Lcom/sec/internal/ims/util/Mno;->getSalesCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VPP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 79
    :cond_3
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowVzw"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 80
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowVzw;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 82
    :cond_4
    invoke-static {v8, v10}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    .line 83
    .local v7, "rcsAs":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 84
    .local v1, "isRcsSupportChatbotService":Ljava/lang/Boolean;
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getProfiles()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/ims/settings/ImsProfile;

    .line 85
    .local v3, "profile":Lcom/sec/ims/settings/ImsProfile;
    const-string v4, "chatbot-communication"

    invoke-virtual {v3, v4}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 86
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 87
    move-object v14, v1

    goto :goto_1

    .line 89
    .end local v3    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_5
    goto :goto_0

    .line 84
    :cond_6
    move-object v14, v1

    .line 90
    .end local v1    # "isRcsSupportChatbotService":Ljava/lang/Boolean;
    .local v14, "isRcsSupportChatbotService":Ljava/lang/Boolean;
    :goto_1
    const-string v1, "jibe"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 91
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowJibe"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 92
    new-instance v15, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;

    move-object v1, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowJibe;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v15

    .line 93
    :cond_7
    const-string/jumbo v1, "sec"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 94
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowSec"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 95
    new-instance v15, Lcom/sec/internal/ims/config/workflow/WorkflowSec;

    move-object v1, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSec;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v15

    .line 96
    :cond_8
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_PARAGUAY:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->PERSONAL_ARGENTINA:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_PANAMA:Lcom/sec/internal/ims/util/Mno;

    .line 97
    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_NICARAGUA:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_HONDURAS:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_GUATEMALA:Lcom/sec/internal/ims/util/Mno;

    .line 98
    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_ELSALVADOR:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CLARO_COSTARICA:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_2

    .line 102
    :cond_9
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowUp"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 103
    new-instance v15, Lcom/sec/internal/ims/config/workflow/WorkflowUp;

    move-object v1, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowUp;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v15

    .line 99
    :cond_a
    :goto_2
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowTce"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 100
    new-instance v15, Lcom/sec/internal/ims/config/workflow/WorkflowTce;

    move-object v1, v15

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowTce;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v15

    .line 107
    .end local v7    # "rcsAs":Ljava/lang/String;
    .end local v14    # "isRcsSupportChatbotService":Ljava/lang/Boolean;
    :cond_b
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SINGTEL:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->STARHUB:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_3

    .line 111
    :cond_c
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 112
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowCmcc"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 113
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowCmcc;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 116
    :cond_d
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 117
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowRjil"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 118
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowRjil;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 121
    :cond_e
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 122
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v1

    .line 123
    const-string v2, "CscFeature_IMS_ConfigMdmnType"

    invoke-virtual {v1, v10, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 122
    const-string v2, "Softphone"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    .line 125
    .local v7, "isSoftPhone":Z
    if-eqz v7, :cond_f

    .line 126
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Use local config for SoftPhone"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 127
    new-instance v14, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;

    move-object v1, v14

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v14

    .line 129
    :cond_f
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowAtt"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 130
    new-instance v14, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    move-object v1, v14

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v14

    .line 134
    .end local v7    # "isSoftPhone":Z
    :cond_10
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 135
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowPrimaryDevice for Telstra"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 136
    new-instance v14, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    new-instance v6, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceTelstra;

    invoke-direct {v6, v8, v9, v10}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceTelstra;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    move-object v1, v14

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;I)V

    return-object v14

    .line 140
    :cond_11
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v11, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 141
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowTmo"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 142
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7

    .line 145
    :cond_12
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowPrimaryDevice"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 146
    new-instance v14, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;

    new-instance v6, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDevice;

    invoke-direct {v6, v8, v9, v10}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDevice;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    move-object v1, v14

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/config/workflow/WorkflowPrimaryDevice;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;I)V

    return-object v14

    .line 108
    :cond_13
    :goto_3
    iget-object v1, v0, Lcom/sec/internal/ims/config/CustomizationManager;->LOG_TAG:Ljava/lang/String;

    const-string v2, "WorkflowSin"

    invoke-static {v1, v10, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 109
    new-instance v7, Lcom/sec/internal/ims/config/workflow/WorkflowSin;

    move-object v1, v7

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v11

    move/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/config/workflow/WorkflowSin;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    return-object v7
.end method
