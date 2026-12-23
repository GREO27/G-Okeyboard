.class Lkl/ime/go/DialogThemeHelper$RowStyler;
.super Ljava/lang/Object;
.implements Landroid/view/ViewGroup$OnHierarchyChangeListener;

# gok-rowstyler: referenced by DialogThemeHelper but absent from the
# original 193 dex; recreated so dialog/list row styling cannot throw
# NoClassDefFoundError. Styles each added child with the colour triple.

.field private final a:I

.field private final b:I

.field private final c:I


.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->a:I

    iput p2, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->b:I

    iput p3, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->c:I

    return-void
.end method

.method public onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
    .locals 3

    iget v0, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->a:I

    iget v1, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->b:I

    iget v2, p0, Lkl/ime/go/DialogThemeHelper$RowStyler;->c:I

    invoke-static {p2, v0, v1, v2}, Lkl/ime/go/DialogThemeHelper;->styleRowTree(Landroid/view/View;III)V

    return-void
.end method

.method public onChildViewRemoved(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    return-void
.end method
