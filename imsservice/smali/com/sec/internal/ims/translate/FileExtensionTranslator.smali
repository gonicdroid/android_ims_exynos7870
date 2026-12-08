.class public Lcom/sec/internal/ims/translate/FileExtensionTranslator;
.super Ljava/lang/Object;
.source "FileExtensionTranslator.java"


# static fields
.field private static final sExtensionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/MappingTranslator<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 17
    new-instance v0, Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;-><init>()V

    .line 19
    const-string v1, "application/andrew-inset"

    const-string v2, "ez"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 20
    const-string v1, "application/dsptype"

    const-string/jumbo v2, "tsp"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 21
    const-string/jumbo v1, "spl"

    const-string v2, "application/futuresplash"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 22
    const-string v2, "application/hta"

    const-string v3, "hta"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 23
    const-string v2, "application/mac-binhex40"

    const-string v3, "hqx"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 24
    const-string v2, "cpt"

    const-string v3, "application/mac-comctpro"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 25
    const-string v3, "application/mathematica"

    const-string v4, "nb"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 26
    const-string v3, "application/msaccess"

    const-string v4, "mdb"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 27
    const-string v3, "application/msword"

    const-string v4, "doc"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 29
    const-string v3, "application/oda"

    const-string v4, "oda"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 30
    const-string v3, "ogg"

    const-string v4, "application/ogg"

    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 32
    const-string v4, "application/pdf"

    const-string/jumbo v5, "pdf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 33
    const-string v4, "application/pgp-keys"

    const-string v5, "key"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 34
    const-string v4, "application/pgp-signature"

    const-string/jumbo v5, "pgp"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 35
    const-string v4, "application/pics-rules"

    const-string/jumbo v5, "prf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 36
    const-string v4, "application/pkix-cert"

    const-string v5, "cer"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 37
    const-string v4, "application/rar"

    const-string/jumbo v5, "rar"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 38
    const-string v4, "application/rdf+xml"

    const-string/jumbo v5, "rdf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 39
    const-string v4, "application/rss+xml"

    const-string/jumbo v5, "rss"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 40
    const-string v4, "application/ssf"

    const-string/jumbo v5, "ssf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 41
    const-string v4, "application/vnd.android.package-archive"

    const-string v5, "apk"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 42
    const-string v4, "application/vnd.cinderella"

    const-string v5, "cdy"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 43
    const-string v4, "application/vnd.google-earth.kml+xml"

    const-string v5, "kml"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 44
    const-string v4, "application/vnd.google-earth.kmz"

    const-string v5, "kmz"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 45
    const-string v4, "application/vnd.ms-excel"

    const-string/jumbo v5, "xls"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 47
    const-string v4, "application/vnd.ms-pki.stl"

    const-string/jumbo v5, "stl"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 48
    const-string v4, "application/vnd.ms-powerpoint"

    const-string/jumbo v5, "ppt"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 51
    const-string v4, "application/vnd.oasis.opendocument.database"

    const-string v5, "odb"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 52
    const-string v4, "application/vnd.oasis.opendocument.formula"

    const-string v5, "odf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 53
    const-string v4, "application/vnd.oasis.opendocument.graphics"

    const-string v5, "odg"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 54
    const-string v4, "application/vnd.oasis.opendocument.graphics-template"

    const-string/jumbo v5, "otg"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 55
    const-string v4, "application/vnd.oasis.opendocument.image"

    const-string v5, "odi"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 56
    const-string v4, "application/vnd.oasis.opendocument.spreadsheet"

    const-string v5, "ods"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 57
    const-string v4, "application/vnd.oasis.opendocument.spreadsheet-template"

    const-string/jumbo v5, "ots"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 58
    const-string v4, "application/vnd.oasis.opendocument.text"

    const-string v5, "odt"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 59
    const-string v4, "application/vnd.oasis.opendocument.text-master"

    const-string v5, "odm"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 60
    const-string v4, "application/vnd.oasis.opendocument.text-template"

    const-string/jumbo v5, "ott"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 61
    const-string v4, "application/vnd.oasis.opendocument.text-web"

    const-string/jumbo v5, "oth"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 62
    const-string v4, "application/vnd.openxmlformats-officedocument.presentationml.presentation"

    const-string/jumbo v5, "pptx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 65
    const-string v4, "application/vnd.openxmlformats-officedocument.presentationml.slideshow"

    const-string/jumbo v5, "ppsx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 67
    const-string v4, "application/vnd.openxmlformats-officedocument.presentationml.template"

    const-string/jumbo v5, "potx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 69
    const-string v4, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

    const-string/jumbo v5, "xlsx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 71
    const-string v4, "application/vnd.openxmlformats-officedocument.spreadsheetml.template"

    const-string/jumbo v5, "xltx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 73
    const-string v4, "application/vnd.openxmlformats-officedocument.wordprocessingml.document"

    const-string v5, "docx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 75
    const-string v4, "application/vnd.openxmlformats-officedocument.wordprocessingml.template"

    const-string v5, "dotx"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 77
    const-string v4, "application/vnd.oma.drm.content"

    const-string v5, "dcf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 78
    const-string v4, "application/vnd.rim.cod"

    const-string v5, "cod"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 79
    const-string v4, "application/vnd.smaf"

    const-string v5, "mmf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 80
    const-string v4, "application/vnd.stardivision.calc"

    const-string/jumbo v5, "sdc"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 81
    const-string v4, "application/vnd.stardivision.draw"

    const-string/jumbo v5, "sda"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 82
    const-string v4, "application/vnd.stardivision.impress"

    const-string/jumbo v5, "sdd"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 84
    const-string v4, "application/vnd.stardivision.math"

    const-string/jumbo v5, "smf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 85
    const-string v4, "application/vnd.stardivision.writer"

    const-string/jumbo v5, "sdw"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 87
    const-string v4, "application/vnd.stardivision.writer-global"

    const-string/jumbo v5, "sgl"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 88
    const-string v4, "application/vnd.sun.xml.calc"

    const-string/jumbo v5, "sxc"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 89
    const-string v4, "application/vnd.sun.xml.calc.template"

    const-string/jumbo v5, "stc"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 90
    const-string v4, "application/vnd.sun.xml.draw"

    const-string/jumbo v5, "sxd"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 91
    const-string v4, "application/vnd.sun.xml.draw.template"

    const-string/jumbo v5, "std"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 92
    const-string v4, "application/vnd.sun.xml.impress"

    const-string/jumbo v5, "sxi"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 93
    const-string v4, "application/vnd.sun.xml.impress.template"

    const-string/jumbo v5, "sti"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 94
    const-string v4, "application/vnd.sun.xml.math"

    const-string/jumbo v5, "sxm"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 95
    const-string v4, "application/vnd.sun.xml.writer"

    const-string/jumbo v5, "sxw"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 96
    const-string v4, "application/vnd.sun.xml.writer.global"

    const-string/jumbo v5, "sxg"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 97
    const-string v4, "application/vnd.sun.xml.writer.template"

    const-string/jumbo v5, "stw"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 98
    const-string v4, "application/vnd.visio"

    const-string/jumbo v5, "vsd"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 99
    const-string v4, "application/x-abiword"

    const-string v5, "abw"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 100
    const-string v4, "application/x-apple-diskimage"

    const-string v5, "dmg"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 101
    const-string v4, "application/x-bcpio"

    const-string v5, "bcpio"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 102
    const-string v4, "application/x-bittorrent"

    const-string/jumbo v5, "torrent"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 103
    const-string v4, "application/x-cdf"

    const-string v5, "cdf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 104
    const-string v4, "application/x-cdlink"

    const-string/jumbo v5, "vcd"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 105
    const-string v4, "application/x-chess-pgn"

    const-string/jumbo v5, "pgn"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 106
    const-string v4, "application/x-cpio"

    const-string v5, "cpio"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 107
    const-string v4, "application/x-debian-package"

    const-string v5, "deb"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 109
    const-string v4, "application/x-director"

    const-string v5, "dcr"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 112
    const-string v4, "application/x-dms"

    const-string v5, "dms"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 113
    const-string v4, "application/x-doom"

    const-string/jumbo v5, "wad"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 114
    const-string v4, "application/x-dvi"

    const-string v5, "dvi"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 115
    const-string v4, "flac"

    const-string v5, "application/x-flac"

    invoke-virtual {v0, v5, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 116
    const-string v5, "application/x-font"

    const-string/jumbo v6, "pfa"

    invoke-virtual {v0, v5, v6}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 121
    const-string v5, "application/x-freemind"

    const-string v6, "mm"

    invoke-virtual {v0, v5, v6}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 122
    const-string v5, "application/x-futuresplash"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 123
    const-string v1, "application/x-gnumeric"

    const-string v5, "gnumeric"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 124
    const-string v1, "application/x-go-sgf"

    const-string/jumbo v5, "sgf"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 125
    const-string v1, "application/x-graphing-calculator"

    const-string v5, "gcf"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 126
    const-string v1, "application/x-gtar"

    const-string v5, "gtar"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 129
    const-string v1, "application/x-hdf"

    const-string v5, "hdf"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 130
    const-string v1, "application/xhtml+xml"

    const-string/jumbo v5, "xhtml"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 131
    const-string v1, "application/x-ica"

    const-string v5, "ica"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 132
    const-string v1, "application/x-internet-signup"

    const-string v5, "ins"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 134
    const-string v1, "application/x-iphone"

    const-string v5, "iii"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 135
    const-string v1, "application/x-iso9660-image"

    const-string v5, "iso"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 136
    const-string v1, "application/x-jmol"

    const-string v5, "jmz"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 137
    const-string v1, "application/x-kchart"

    const-string v5, "chrt"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 138
    const-string v1, "application/x-killustrator"

    const-string v5, "kil"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 139
    const-string v1, "application/x-koan"

    const-string/jumbo v5, "skp"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 143
    const-string v1, "application/x-kpresenter"

    const-string v5, "kpr"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 145
    const-string v1, "application/x-kspread"

    const-string v5, "ksp"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 146
    const-string v1, "application/x-kword"

    const-string v5, "kwd"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 148
    const-string v1, "application/x-latex"

    const-string v5, "latex"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 149
    const-string v1, "application/x-lha"

    const-string v5, "lha"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 150
    const-string v1, "application/x-lzh"

    const-string v5, "lzh"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 151
    const-string v1, "application/x-lzx"

    const-string v5, "lzx"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 152
    const-string v1, "application/x-maker"

    const-string v5, "frm"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 158
    const-string v1, "application/x-mif"

    const-string v5, "mif"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 159
    const-string v1, "application/x-msi"

    const-string v5, "msi"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 160
    const-string v1, "application/x-ms-wmd"

    const-string/jumbo v5, "wmd"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 161
    const-string v1, "application/x-ms-wmz"

    const-string/jumbo v5, "wmz"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 162
    const-string v1, "application/x-ns-proxy-autoconfig"

    const-string/jumbo v5, "pac"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 163
    const-string v1, "application/x-nwc"

    const-string v5, "nwc"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 164
    const-string v1, "application/x-object"

    const-string v5, "o"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 165
    const-string v1, "application/x-oz-application"

    const-string/jumbo v5, "oza"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 166
    const-string v1, "application/x-pem-file"

    const-string/jumbo v5, "pem"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 167
    const-string v1, "application/x-pkcs12"

    const-string/jumbo v5, "p12"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 169
    const-string v1, "application/x-pkcs7-certreqresp"

    const-string/jumbo v5, "p7r"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 170
    const-string v1, "application/x-pkcs7-crl"

    const-string v5, "crl"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 171
    const-string v1, "application/x-quicktimeplayer"

    const-string/jumbo v5, "qtl"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 172
    const-string v1, "application/x-sasf"

    const-string/jumbo v5, "sasf"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 173
    const-string v1, "application/x-shar"

    const-string/jumbo v5, "shar"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 174
    const-string v1, "application/x-shockwave-flash"

    const-string/jumbo v5, "swf"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 175
    const-string v1, "application/x-stuffit"

    const-string/jumbo v5, "sit"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 176
    const-string v1, "application/x-sv4cpio"

    const-string/jumbo v5, "sv4cpio"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 177
    const-string v1, "application/x-sv4crc"

    const-string/jumbo v5, "sv4crc"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 178
    const-string v1, "application/x-tar"

    const-string/jumbo v5, "tar"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 179
    const-string v1, "application/x-texinfo"

    const-string/jumbo v5, "texinfo"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 181
    const-string v1, "application/x-troff"

    const-string/jumbo v5, "t"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 183
    const-string v1, "application/x-troff-man"

    const-string v5, "man"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 184
    const-string v1, "application/x-ustar"

    const-string/jumbo v5, "ustar"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 185
    const-string v1, "application/x-wais-source"

    const-string/jumbo v5, "src"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 186
    const-string v1, "application/x-webarchive"

    const-string/jumbo v5, "webarchive"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 187
    const-string v1, "application/x-webarchive-xml"

    const-string/jumbo v5, "webarchivexml"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 188
    const-string v1, "application/x-wingz"

    const-string/jumbo v5, "wz"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 189
    const-string v1, "crt"

    const-string v5, "application/x-x509-ca-cert"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 190
    const-string v5, "application/x-x509-server-cert"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 191
    const-string v5, "application/x-x509-user-cert"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 192
    const-string v1, "application/x-xcf"

    const-string/jumbo v5, "xcf"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 193
    const-string v1, "application/x-xfig"

    const-string v5, "fig"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 194
    const-string v1, "application/x-7z-compressed"

    const-string v5, "7z"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 195
    const-string v1, "application/zip"

    const-string/jumbo v5, "zip"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 196
    const-string v1, "audio/3gpp"

    const-string v5, "3ga"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 197
    const-string v1, "aac"

    const-string v5, "audio/aac"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 198
    const-string v5, "audio/aac-adts"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 199
    const-string v1, "audio/amr"

    const-string v5, "amr"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 200
    const-string v1, "audio/amr-wb"

    const-string v5, "awb"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 201
    const-string v1, "audio/basic"

    const-string/jumbo v5, "snd"

    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 202
    const-string/jumbo v1, "qcp"

    const-string v5, "audio/evrc"

    invoke-virtual {v0, v5, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 203
    const-string v5, "audio/flac"

    invoke-virtual {v0, v5, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 204
    const-string v4, "audio/imelody"

    const-string v5, "imy"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 205
    const-string v4, "audio/midi"

    const-string v5, "mid"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 211
    const-string v4, "audio/mobile-xmf"

    const-string v5, "mxmf"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 212
    const-string v4, "audio/mp4"

    const-string v5, "m4a"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 214
    const-string v4, "audio/mpeg"

    const-string v5, "mp3"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 217
    const-string v4, "audio/ogg"

    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 221
    const-string v3, "m3u"

    const-string v4, "audio/mpegurl"

    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 222
    const-string v4, "audio/prs.sid"

    const-string/jumbo v5, "sid"

    invoke-virtual {v0, v4, v5}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 223
    const-string v4, "audio/qcelp"

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 224
    const-string v4, "audio/vnd.qcelp"

    invoke-virtual {v0, v4, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 225
    const-string v1, "audio/x-aiff"

    const-string v4, "aif"

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 228
    const-string v1, "audio/x-gsm"

    const-string v4, "gsm"

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 229
    const-string v1, "audio/x-matroska"

    const-string v4, "mka"

    invoke-virtual {v0, v1, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 230
    const-string v1, "audio/x-mpegurl"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 231
    const-string v1, "audio/x-ms-wax"

    const-string/jumbo v3, "wax"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 232
    const-string v1, "audio/x-ms-wma"

    const-string/jumbo v3, "wma"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 233
    const-string/jumbo v1, "ra"

    const-string v3, "audio/x-pn-realaudio"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 236
    const-string v3, "audio/x-realaudio"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 237
    const-string v1, "audio/x-scpls"

    const-string/jumbo v3, "pls"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 238
    const-string v1, "audio/x-sd2"

    const-string/jumbo v3, "sd2"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 239
    const-string v1, "audio/x-wav"

    const-string/jumbo v3, "wav"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 240
    const-string v1, "bmp"

    const-string v3, "image/bmp"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 241
    const-string v3, "image/gif"

    const-string v4, "gif"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 242
    const-string v3, "image/ico"

    const-string v4, "cur"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 244
    const-string v3, "image/ief"

    const-string v4, "ief"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 245
    const-string v3, "image/jpeg"

    const-string v4, "jpeg"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 249
    const-string v3, "image/jpg"

    const-string v4, "jpg"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 250
    const-string v3, "image/pcx"

    const-string/jumbo v4, "pcx"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 251
    const-string v3, "image/png"

    const-string/jumbo v4, "png"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 252
    const-string v3, "image/svg+xml"

    const-string/jumbo v4, "svg"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 254
    const-string v3, "image/tiff"

    const-string/jumbo v4, "tiff"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 256
    const-string v3, "image/vnd.djvu"

    const-string v4, "djvu"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 258
    const-string v3, "image/vnd.wap.wbmp"

    const-string/jumbo v4, "wbmp"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 259
    const-string v3, "image/webp"

    const-string/jumbo v4, "webp"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 260
    const-string v3, "image/x-cmu-raster"

    const-string/jumbo v4, "ras"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 261
    const-string v3, "image/x-coreldraw"

    const-string v4, "cdr"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 262
    const-string v3, "image/x-coreldrawpattern"

    const-string/jumbo v4, "pat"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 263
    const-string v3, "image/x-coreldrawtemplate"

    const-string v4, "cdt"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 264
    const-string v3, "image/x-corelphotopaint"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 265
    const-string v2, "image/x-icon"

    const-string v3, "ico"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 266
    const-string v2, "image/x-jg"

    const-string v3, "art"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 267
    const-string v2, "image/x-jng"

    const-string v3, "jng"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 268
    const-string v2, "image/x-ms-bmp"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 269
    const-string v1, "image/x-photoshop"

    const-string/jumbo v2, "psd"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 270
    const-string v1, "image/x-portable-any.map"

    const-string/jumbo v2, "pnm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 271
    const-string v1, "image/x-portable-bit.map"

    const-string/jumbo v2, "pbm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 272
    const-string v1, "image/x-portable-gray.map"

    const-string/jumbo v2, "pgm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 273
    const-string v1, "image/x-portable-pix.map"

    const-string/jumbo v2, "ppm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 274
    const-string v1, "image/x-rgb"

    const-string/jumbo v2, "rgb"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 275
    const-string v1, "image/x-xbit.map"

    const-string/jumbo v2, "xbm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 276
    const-string v1, "image/x-xpix.map"

    const-string/jumbo v2, "xpm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 277
    const-string v1, "image/x-xwindowdump"

    const-string/jumbo v2, "xwd"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 278
    const-string v1, "model/iges"

    const-string v2, "igs"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 280
    const-string v1, "model/mesh"

    const-string v2, "msh"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 283
    const-string/jumbo v1, "text/calendar"

    const-string v2, "ics"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 285
    const-string/jumbo v1, "text/comma-separated-values"

    const-string v2, "csv"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 286
    const-string/jumbo v1, "text/css"

    const-string v2, "css"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 287
    const-string/jumbo v1, "text/h323"

    const-string v2, "323"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 288
    const-string/jumbo v1, "text/html"

    const-string v2, "htm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 290
    const-string/jumbo v1, "text/iuls"

    const-string/jumbo v2, "uls"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 291
    const-string/jumbo v1, "text/mathml"

    const-string v2, "mml"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 292
    const-string/jumbo v1, "text/plain"

    const-string/jumbo v2, "txt"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 297
    const-string/jumbo v1, "text/richtext"

    const-string/jumbo v2, "rtx"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 298
    const-string/jumbo v1, "text/rtf"

    const-string/jumbo v2, "rtf"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 299
    const-string/jumbo v1, "text/tab-separated-values"

    const-string/jumbo v2, "tsv"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 300
    const-string/jumbo v1, "ts"

    const-string/jumbo v2, "text/texmacs"

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 301
    const-string/jumbo v2, "text/text"

    const-string/jumbo v3, "phps"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 302
    const-string/jumbo v2, "vcf"

    const-string/jumbo v3, "text/vcard"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 303
    const-string/jumbo v3, "text/x-bibtex"

    const-string v4, "bib"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 304
    const-string/jumbo v3, "text/x-boo"

    const-string v4, "boo"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 305
    const-string/jumbo v3, "text/x-c++hdr"

    const-string v4, "hpp"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 309
    const-string/jumbo v3, "text/x-c++src"

    const-string v4, "cpp"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 313
    const-string/jumbo v3, "text/x-chdr"

    const-string v4, "h"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 314
    const-string/jumbo v3, "text/x-component"

    const-string v4, "htc"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 315
    const-string/jumbo v3, "text/x-csh"

    const-string v4, "csh"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 316
    const-string/jumbo v3, "text/x-csrc"

    const-string v4, "c"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 317
    const-string/jumbo v3, "text/x-dsrc"

    const-string v4, "d"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 318
    const-string/jumbo v3, "text/x-haskell"

    const-string v4, "hs"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 319
    const-string/jumbo v3, "text/x-java"

    const-string v4, "java"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 320
    const-string/jumbo v3, "text/x-literate-haskell"

    const-string v4, "lhs"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 321
    const-string/jumbo v3, "text/xml"

    const-string/jumbo v4, "xml"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 322
    const-string/jumbo v3, "text/x-moc"

    const-string v4, "moc"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 323
    const-string/jumbo v3, "text/x-pascal"

    const-string/jumbo v4, "p"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 325
    const-string/jumbo v3, "text/x-pcs-gcd"

    const-string v4, "gcd"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 326
    const-string/jumbo v3, "text/x-setext"

    const-string v4, "etx"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 327
    const-string/jumbo v3, "text/x-tcl"

    const-string/jumbo v4, "tcl"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 328
    const-string/jumbo v3, "text/x-tex"

    const-string/jumbo v4, "tex"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 332
    const-string/jumbo v3, "text/x-vcalendar"

    const-string/jumbo v4, "vcs"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 333
    const-string/jumbo v3, "text/x-vcard"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 334
    const-string/jumbo v2, "text/x-vnote"

    const-string/jumbo v3, "vnt"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 335
    const-string/jumbo v2, "text/x-vtodo"

    const-string/jumbo v3, "vts"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 336
    const-string/jumbo v2, "video/3gpp"

    const-string v3, "3gpp"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 338
    const-string/jumbo v2, "video/3gpp2"

    const-string v3, "3gpp2"

    invoke-virtual {v0, v2, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 340
    const-string v2, "avi"

    const-string/jumbo v3, "video/avi"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 341
    const-string/jumbo v3, "video/divx"

    const-string v4, "divx"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 342
    const-string/jumbo v3, "video/dl"

    const-string v4, "dl"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 343
    const-string/jumbo v3, "video/dv"

    const-string v4, "dif"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 345
    const-string/jumbo v3, "video/fli"

    const-string v4, "fli"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 346
    const-string/jumbo v3, "video/m4v"

    const-string v4, "m4v"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 347
    const-string/jumbo v3, "video/mp2ts"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 348
    const-string/jumbo v1, "video/h263"

    const-string v3, "3gp"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 349
    const-string v1, "mp4"

    const-string/jumbo v3, "video/mp4"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 350
    const-string/jumbo v3, "video/mpeg"

    const-string v4, "mpeg"

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 354
    const-string/jumbo v3, "video/mpeg4"

    invoke-virtual {v0, v3, v1}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 355
    const-string/jumbo v1, "video/quicktime"

    const-string/jumbo v3, "qt"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 357
    const-string/jumbo v1, "video/vnd.mpegurl"

    const-string v3, "mxu"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 358
    const-string/jumbo v1, "video/webm"

    const-string/jumbo v3, "webm"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 359
    const-string/jumbo v1, "video/x-la-asf"

    const-string v3, "lsf"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 361
    const-string/jumbo v1, "video/x-matroska"

    const-string v3, "mkv"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 362
    const-string/jumbo v1, "video/x-mng"

    const-string v3, "mng"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 363
    const-string/jumbo v1, "video/x-ms-asf"

    const-string v3, "asf"

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 365
    const-string/jumbo v1, "video/x-msvideo"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 366
    const-string/jumbo v1, "video/x-ms-wm"

    const-string/jumbo v2, "wm"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 367
    const-string/jumbo v1, "video/x-ms-wmv"

    const-string/jumbo v2, "wmv"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 368
    const-string/jumbo v1, "video/x-ms-wmx"

    const-string/jumbo v2, "wmx"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 369
    const-string/jumbo v1, "video/x-ms-wvx"

    const-string/jumbo v2, "wvx"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 370
    const-string/jumbo v1, "video/x-sgi-movie"

    const-string v2, "movie"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 371
    const-string/jumbo v1, "video/x-webex"

    const-string/jumbo v2, "wrf"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 372
    const-string/jumbo v1, "x-conference/x-cooltalk"

    const-string v2, "ice"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 373
    const-string/jumbo v1, "x-epoc/x-sisx-app"

    const-string/jumbo v2, "sisx"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->map(Ljava/lang/Object;Ljava/lang/Object;)Lcom/sec/internal/ims/util/MappingTranslator$Builder;

    move-result-object v0

    .line 374
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/MappingTranslator$Builder;->buildTranslator()Lcom/sec/internal/ims/util/MappingTranslator;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->sExtensionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    .line 17
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isTranslationDefined(Ljava/lang/String;)Z
    .locals 2
    .param p0, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 383
    sget-object v0, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->sExtensionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator;->isTranslationDefined(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static translate(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;,
            Lcom/sec/internal/ims/translate/TranslationException;
        }
    .end annotation

    .line 378
    sget-object v0, Lcom/sec/internal/ims/translate/FileExtensionTranslator;->sExtensionTranslator:Lcom/sec/internal/ims/util/MappingTranslator;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/MappingTranslator;->translate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
