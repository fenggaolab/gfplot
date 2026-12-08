# Package index

## Survival figures

- [`plot_KMCurve()`](https://fenggaolab.github.io/gfplot/reference/plot_KMCurve.md)
  : Plot a Kaplan-Meier curve with risk table and hazard ratio
- [`generate_time_event()`](https://fenggaolab.github.io/gfplot/reference/generate_time_event.md)
  : Build event indicators for one or more follow-up limits

## Discrimination figures

- [`plot_ROC()`](https://fenggaolab.github.io/gfplot/reference/plot_ROC.md)
  : Plot ROC curves for one or more markers
- [`plot_TimeROC()`](https://fenggaolab.github.io/gfplot/reference/plot_TimeROC.md)
  : Plot time-dependent ROC curves
- [`plot_MulROC()`](https://fenggaolab.github.io/gfplot/reference/plot_MulROC.md)
  : Plot several ROC curves from separate datasets

## Effect estimates

- [`plot_forest()`](https://fenggaolab.github.io/gfplot/reference/plot_forest.md)
  : Forest plot of effect estimates

## Prediction performance

- [`plot_pr_curve()`](https://fenggaolab.github.io/gfplot/reference/plot_pr_curve.md)
  : Precision-recall curve
- [`plot_calibration()`](https://fenggaolab.github.io/gfplot/reference/plot_calibration.md)
  : Calibration curve
- [`plot_decision_curve()`](https://fenggaolab.github.io/gfplot/reference/plot_decision_curve.md)
  : Decision curve

## Time-to-event

- [`plot_cumulative_incidence()`](https://fenggaolab.github.io/gfplot/reference/plot_cumulative_incidence.md)
  : Cumulative incidence of competing events

## Genomic and omics

- [`plot_volcano()`](https://fenggaolab.github.io/gfplot/reference/plot_volcano.md)
  : Volcano plot
- [`plot_waterfall()`](https://fenggaolab.github.io/gfplot/reference/plot_waterfall.md)
  : Waterfall plot of response

## Matrix and confusion

- [`plot_heatmap()`](https://fenggaolab.github.io/gfplot/reference/plot_heatmap.md)
  : Heatmap of a matrix
- [`plot_confusion()`](https://fenggaolab.github.io/gfplot/reference/plot_confusion.md)
  : Confusion matrix

## Distributions

- [`plot_violin()`](https://fenggaolab.github.io/gfplot/reference/plot_violin.md)
  : Compare distributions across groups

## Projections

- [`plot_embedding()`](https://fenggaolab.github.io/gfplot/reference/plot_embedding.md)
  : Grouped embedding scatter
- [`plot_tsne()`](https://fenggaolab.github.io/gfplot/reference/plot_tsne.md)
  : t-SNE projection of samples coloured by group

## Figure specifications

- [`gfplot_spec()`](https://fenggaolab.github.io/gfplot/reference/gfplot_spec.md)
  : Build a figure specification
- [`gfplot_render()`](https://fenggaolab.github.io/gfplot/reference/gfplot_render.md)
  : Draw a figure from a specification
- [`gfplot_families()`](https://fenggaolab.github.io/gfplot/reference/gfplot_families.md)
  : List the figures gfplot can draw

## Sample-level figures

- [`plot_RiskScore()`](https://fenggaolab.github.io/gfplot/reference/plot_RiskScore.md)
  : Plot a risk score ordered by patient
- [`plot_Boxplot()`](https://fenggaolab.github.io/gfplot/reference/plot_Boxplot.md)
  : Boxplot with optional pairwise significance annotations
- [`plot_barplot()`](https://fenggaolab.github.io/gfplot/reference/plot_barplot.md)
  : Grouped bar plot with optional significance annotations
- [`plot_cor()`](https://fenggaolab.github.io/gfplot/reference/plot_cor.md)
  : Plot the correlation between two variables

## Projections and models

- [`plot_PCA()`](https://fenggaolab.github.io/gfplot/reference/plot_PCA.md)
  : Principal component analysis plot
- [`plot_UMAP()`](https://fenggaolab.github.io/gfplot/reference/plot_UMAP.md)
  : UMAP projection plot
- [`plot_lasso()`](https://fenggaolab.github.io/gfplot/reference/plot_lasso.md)
  : Plot lasso coefficient paths

## Enrichment and immune figures

- [`plot_GO()`](https://fenggaolab.github.io/gfplot/reference/plot_GO.md)
  : Dot plot of enriched terms
- [`viewGSEA()`](https://fenggaolab.github.io/gfplot/reference/viewGSEA.md)
  : Plot a running enrichment score for an HTSanalyzeR2 result
- [`ggGSEA()`](https://fenggaolab.github.io/gfplot/reference/ggGSEA.md)
  : Plot a running enrichment score for a ranked gene list
- [`plot_immune()`](https://fenggaolab.github.io/gfplot/reference/plot_immune.md)
  : Radar chart of immune-cell infiltration by group

## Helpers

- [`get_color()`](https://fenggaolab.github.io/gfplot/reference/get_color.md)
  : Colour palettes used by the plotting functions
- [`gfplot_colors()`](https://fenggaolab.github.io/gfplot/reference/gfplot_colors.md)
  : House colours by semantic role
- [`gfplot_theme()`](https://fenggaolab.github.io/gfplot/reference/gfplot_theme.md)
  : House theme for publication figures
- [`gfplot_legend()`](https://fenggaolab.github.io/gfplot/reference/gfplot_legend.md)
  : Legend layout for a set of series labels
- [`gfplot_font_setup()`](https://fenggaolab.github.io/gfplot/reference/gfplot_font_setup.md)
  : Check which devices can render the figure font
- [`gfplot_save()`](https://fenggaolab.github.io/gfplot/reference/gfplot_save.md)
  : Save a figure using a device that can render the requested font
