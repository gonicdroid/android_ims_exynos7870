.class public Lcom/sec/internal/ims/aec/AECNamespace$HANDLE_MSG;
.super Ljava/lang/Object;
.source "AECNamespace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/aec/AECNamespace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HANDLE_MSG"
.end annotation


# static fields
.field public static final CONNECTIVITY_CHANGE:I = 0x7

.field public static final ENTITLEMENT_COMPLETE:I = 0x4

.field public static final ENTITLEMENT_START:I = 0x3

.field public static final ENTITLEMENT_STOP:I = 0x5

.field public static final SIM_LOADED:I = 0x1

.field public static final SIM_REMOVED:I = 0x2

.field public static final SMS_RECEIVED:I = 0x6

.field public static final WEB_SHEET_RESULT:I = 0x8


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
