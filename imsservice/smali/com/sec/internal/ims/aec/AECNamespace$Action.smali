.class public Lcom/sec/internal/ims/aec/AECNamespace$Action;
.super Ljava/lang/Object;
.source "AECNamespace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECNamespace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Action"
.end annotation


# static fields
.field public static final AKA_TOKEN_RETRIEVED:Ljava/lang/String; = "com.samsung.nsds.action.AKA_TOKEN_RETRIEVED"

.field public static final COMPLETED_ENTITLEMENT:Ljava/lang/String; = "com.sec.imsservice.aec.action.COMPLETED_ENTITLEMENT"

.field public static final CONNECTIVITY_CHANGE:Ljava/lang/String; = "android.net.conn.CONNECTIVITY_CHANGE"

.field public static final INET_CONDITION_ACTION:Ljava/lang/String; = "android.net.conn.INET_CONDITION_ACTION"

.field public static final LAB_CREATE_NEW_USER:Ljava/lang/String; = "com.sec.imsservice.aec.action.LAB_CREATE_NEW_USER"

.field public static final LAB_SEND_PUSH_NOTIFICATION:Ljava/lang/String; = "com.sec.imsservice.aec.action.LAB_SEND_PUSH_NOTIFICATION"

.field public static final LAB_TRIGGER_ENTITLEMENT:Ljava/lang/String; = "com.sec.imsservice.aec.action.LAB_TRIGGER_ENTITLEMENT"

.field public static final LAB_UPDATE_RESPONSE:Ljava/lang/String; = "com.sec.imsservice.aec.action.LAB_UPDATE_RESPONSE"

.field public static final OPEN_VOWIFI_WEB_SERVICE:Ljava/lang/String; = "com.sec.aecwebapp.action.OPEN_WEB_SERVICE"

.field public static final READY_PUSH_TOKEN:Ljava/lang/String; = "com.sec.imsservice.aec.action.READY_PUSH_TOKEN"

.field public static final RECEIVED_PUSH_MESSAGE:Ljava/lang/String; = "com.sec.imsservice.aec.action.RECIEVED_PUSH_MESSAGE"

.field public static final SIM_STATE_CHANGED:Ljava/lang/String; = "android.intent.action.SIM_STATE_CHANGED"

.field public static final TOKEN_VALIDITY_TIMEOUT:Ljava/lang/String; = "com.sec.imsservice.aec.action.TOKEN_VALIDITY_TIMEOUT"

.field public static final VERSION_VALIDITY_TIMEOUT:Ljava/lang/String; = "com.sec.imsservice.aec.action.VERSION_VALIDITY_TIMEOUT"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
