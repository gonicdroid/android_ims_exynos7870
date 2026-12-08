.class public final synthetic Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tROZAdU8AG4S1fWY0IQ0CchPpMI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field private final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tROZAdU8AG4S1fWY0IQ0CchPpMI;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/-$$Lambda$RegistrationGovernorRjil$tROZAdU8AG4S1fWY0IQ0CchPpMI;->f$0:Ljava/util/List;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorRjil;->lambda$filterService$0(Ljava/util/List;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
