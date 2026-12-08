.class public final Lcom/sec/internal/ims/scab/CABNamespaces$CABApiNamespace;
.super Ljava/lang/Object;
.source "CABNamespaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABNamespaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CABApiNamespace"
.end annotation


# static fields
.field public static final DEL_CTC:Ljava/lang/String; = "deleteConsumerContactRequest"

.field public static final GET_BAD:Ljava/lang/String; = "getBusinessAddressBookRequest"

.field public static final GET_BAN:Ljava/lang/String; = "getBANinfo"

.field public static final GET_CAD:Ljava/lang/String; = "getConsumerAddressBookRequest"

.field public static final PUT_CAD:Ljava/lang/String; = "putConsumerAddressBookRequest"

.field public static final PUT_CTC:Ljava/lang/String; = "putConsumerContactRequest"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
