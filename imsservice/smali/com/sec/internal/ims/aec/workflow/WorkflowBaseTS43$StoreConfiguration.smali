.class Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;
.super Ljava/lang/Object;
.source "WorkflowBaseTS43.java"

# interfaces
.implements Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StoreConfiguration"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;
    .param p2, "x1"    # Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;

    .line 247
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)V

    return-void
.end method


# virtual methods
.method public run()Lcom/sec/internal/ims/aec/workflow/WorkflowBaseImpl$Workflow;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-static {v0}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mTryCnt:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "] move to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v2, v2, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 252
    iget-object v0, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v0, v0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/aec/AECSharedInfo;->getParsedXml()Ljava/util/Map;

    move-result-object v0

    .line 253
    .local v0, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 255
    .local v1, "temp":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    const-string v3, ""

    const-string/jumbo v4, "root/application/0/appid"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->getServiceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 256
    .local v2, "serviceId_0":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    const-string/jumbo v5, "root/application/1/appid"

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->getServiceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 257
    .local v4, "serviceId_1":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    const-string/jumbo v6, "root/application/2/appid"

    invoke-interface {v0, v6, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->getServiceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 259
    .local v3, "serviceId_2":Ljava/lang/String;
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 260
    .local v6, "key":Ljava/lang/String;
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 261
    .local v7, "value":Ljava/lang/String;
    const-string/jumbo v8, "root/application/0"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 262
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "0"

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    .line 263
    :cond_0
    const-string/jumbo v8, "root/application/1"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 264
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "1"

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    .line 265
    :cond_1
    const-string/jumbo v8, "root/application/2"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 266
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "2"

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    .line 268
    :cond_2
    :goto_1
    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    .end local v6    # "key":Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    goto :goto_0

    .line 271
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 272
    .local v5, "currTime":J
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7, v5, v6}, Ljava/util/Date;-><init>(J)V

    .line 273
    .local v7, "currDate":Ljava/util/Date;
    new-instance v8, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    const-string/jumbo v10, "yyyy-MM-dd\'T\'HH:mm:ssZZZZZ"

    invoke-direct {v8, v10, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 274
    .local v8, "sdf":Ljava/text/SimpleDateFormat;
    invoke-virtual {v8, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    const-string/jumbo v10, "root/timestamp"

    invoke-interface {v1, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    iget-object v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    invoke-static {v9}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->access$300(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "StoreConfiguration: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget-object v12, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget v12, v12, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mPhoneId:I

    invoke-static {v9, v10, v12}, Lcom/sec/internal/ims/aec/util/AECLog;->d(Ljava/lang/String;Ljava/lang/String;I)V

    .line 277
    iget-object v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v9, v9, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 279
    iget-object v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v9, v9, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mParserAdapter:Lcom/sec/internal/ims/aec/AECParser;

    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/aec/AECParser;->debugPrint(Ljava/util/Map;)V

    .line 280
    iget-object v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v9, v9, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSharedInfo:Lcom/sec/internal/ims/aec/AECSharedInfo;

    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/aec/AECSharedInfo;->setParsedXml(Ljava/util/Map;)V

    .line 281
    iget-object v9, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    iget-object v9, v9, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;->mSpHelper:Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;

    invoke-virtual {v9, v1}, Lcom/sec/internal/ims/aec/persist/AECSharedPrefHelper;->setMap(Ljava/util/Map;)V

    .line 283
    new-instance v9, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;

    iget-object v10, p0, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$StoreConfiguration;->this$0:Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;

    const/4 v11, 0x0

    invoke-direct {v9, v10, v11}, Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$Finish;-><init>(Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43;Lcom/sec/internal/ims/aec/workflow/WorkflowBaseTS43$1;)V

    return-object v9
.end method
