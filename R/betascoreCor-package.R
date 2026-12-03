#' betascoreCor: Robust Rao's Score Tests on Correlation Matrices
#'
#' Rao's \eqn{\beta}-score tests for four hypotheses on the correlation matrix
#' of a multivariate normal distribution, built on the restricted minimum
#' density power divergence estimators. A tuning parameter
#' \eqn{\beta \ge 0} balances robustness and efficiency, and \eqn{\beta = 0}
#' gives the classical Rao's score tests. Every robust test is reported together
#' with the classical tests of the same hypothesis.
#'
#' The main functions are
#' \describe{
#'   \item{\code{\link{bctest}}}{the test at a single value of \eqn{\beta},
#'     with the classical tests of the same hypothesis;}
#'   \item{\code{\link{bcpath}}}{the test-statistic over a grid of values of
#'     \eqn{\beta}, with the root diagnostic and a \code{plot} method;}
#'   \item{\code{\link{bcfit}}}{the restricted minimum density power divergence
#'     estimators;}
#'   \item{\code{\link{bcare}}}{the asymptotic relative efficiency, for the
#'     choice of \eqn{\beta};}
#'   \item{\code{\link{bcsample}}}{samples with and without contamination;}
#'   \item{\code{\link{bcsim}}}{the simulation results of the paper.}
#' }
#'
#' @references
#' Martin, N. and Almaraz, E. Rao's score tests on correlation matrices.
#' arXiv:2012.14238. \doi{10.48550/arXiv.2012.14238}
#'
#' @importFrom graphics abline legend lines plot points
#' @importFrom stats cor mad median optim pchisq qchisq rbinom rchisq rnorm sd
#'   uniroot
#' @importFrom utils read.csv
#' @keywords internal
"_PACKAGE"
