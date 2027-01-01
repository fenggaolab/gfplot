test_that("plot_KMCurve aligns legend labels with survfit strata order", {
  skip_if_not_installed("survminer")
  time <- c(2, 10, 2, 10, 2, 10)
  event <- c(1, 0, 1, 0, 1, 0)
  labels <- c("Low", "High", "Low", "High", "Low", "High")
  clinical <- survival::Surv(time, event)

  p <- plot_KMCurve(clinical, labels, risk.table = FALSE)
  low_rows <- p$data[p$data$strata == "Low" & p$data$time >= 2, , drop = FALSE]
  high_rows <- p$data[p$data$strata == "High" & p$data$time >= 2, , drop = FALSE]
  expect_equal(min(low_rows$surv), 0)
  expect_equal(min(high_rows$surv), 1)

  # Named colors preserve requested level ordering and match strata identity.
  p_named <- plot_KMCurve(
    clinical, labels,
    color = c(Low = "#111111", High = "#222222"),
    risk.table = FALSE
  )
  expect_equal(levels(p_named$data$strata), c("Low", "High"))
  expect_equal(min(p_named$data$surv[p_named$data$strata == "Low" & p_named$data$time >= 2]), 0)
  expect_equal(min(p_named$data$surv[p_named$data$strata == "High" & p_named$data$time >= 2]), 1)
})

test_that("plot_pr_curve reaches AUC 1.0 on perfect ranking and is tie-order invariant", {
  scores_perfect <- c(3, 2, 1, 0)
  labels_perfect <- c(1, 1, 0, 0)
  p_perf <- plot_pr_curve(scores_perfect, labels_perfect)
  lbl <- p_perf$scales$get_scales("colour")$labels
  expect_match(lbl, "AUC 1\\.00")

  pr_a <- gfplot:::gfplot_precision_recall(c(2, 2, 1), c(1, 0, 1), "g")
  pr_b <- gfplot:::gfplot_precision_recall(c(2, 2, 1), c(0, 1, 1), "g")
  expect_equal(pr_a, pr_b)
  expect_equal(pr_a$recall[1], 0)
  expect_equal(pr_a$precision[1], 1)
})

test_that("plot_MulROC drops label NAs and keeps fixed direction '<'", {
  set.seed(12)
  labels_a <- c(0, 0, 0, 0, 1, 1, 1, 1, NA)
  scores_a <- c(10, 9, 8, 7, 4, 3, 2, 1, 5)
  labels_b <- c(0, 0, 0, 0, 1, 1, 1, 1)
  scores_b <- c(1, 2, 3, 4, 7, 8, 9, 10)

  p <- plot_MulROC(
    list(reversed = scores_a, good = scores_b),
    list(labels_a, labels_b)
  )
  expect_s3_class(p, "ggplot")
  lbls <- p$scales$get_scales("colour")$labels
  expect_match(lbls[1], "AUC 0\\.00")
  expect_match(lbls[2], "AUC 1\\.00")
})

test_that("plot_calibration and gfplot_calibration_bins validate ci_level and binary outcome", {
  prob <- seq(0.1, 0.9, length.out = 20)
  outcome <- rep(c(0, 1), each = 10)

  for (bad_ci in list(0, 1, -0.5, 1.5, NA_real_, Inf, c(0.9, 0.95))) {
    expect_error(
      plot_calibration(prob, outcome, bins = 4, ci_level = bad_ci),
      "ci_level"
    )
    expect_error(
      gfplot:::gfplot_calibration_bins(prob, outcome, "g", bins = 4, ci_level = bad_ci),
      "ci_level"
    )
  }
  expect_error(
    gfplot:::gfplot_calibration_bins(prob, rep(c(0, 2), each = 10), "g", bins = 4, ci_level = 0.95),
    "binary"
  )
})
