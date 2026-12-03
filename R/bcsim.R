#' Simulation results of the paper
#'
#' Reads one of the tables of results of the simulation study and of the
#' application of the paper, stored as CSV files in the \code{extdata} folder
#' of the package.
#'
#' \describe{
#'   \item{\code{"size"}}{empirical size under the multivariate normal
#'     distribution, for the four hypotheses, \eqn{p=3,5}, \eqn{n=100,400};
#'     columns \code{hypothesis}, \code{p}, \code{n}, \code{scheme}, \code{eps},
#'     \code{method}, \code{rej} (the proportion of rejections at the five per
#'     cent level) and \code{se} (its Monte Carlo standard error).}
#'   \item{\code{"size_n50"}}{the same with \eqn{n=50}.}
#'   \item{\code{"power"}}{empirical power, \eqn{p=3}, with the distance to the
#'     null hypothesis in the column \code{delta}.}
#'   \item{\code{"contamination"}}{empirical size under contamination, schemes
#'     \code{"cont.scale"}, \code{"cont.shift"} and \code{"t5"} of
#'     \code{\link{bcsample}}.}
#'   \item{\code{"contamination_fine"}}{the same on a finer grid of \code{beta},
#'     \eqn{n=200}, \eqn{\varepsilon=0.05}; column \code{beta} instead of
#'     \code{method}.}
#'   \item{\code{"contiguous"}}{power under contiguous alternatives,
#'     simulated (\code{sim}) and asymptotic (\code{theo}), with the trace and
#'     the noncentrality parameter, and the theoretical and implied asymptotic
#'     relative efficiencies.}
#'   \item{\code{"roots_n50"}}{proportion of samples, \eqn{n=50}, in which the
#'     starts reach different roots (\code{multi}).}
#'   \item{\code{"heptathlon_full"}, \code{"heptathlon_clean"}}{the
#'     test-statistic of equicorrelation for the heptathlon data, with all the
#'     athletes and with the most outlying one deleted, over a grid of
#'     \code{beta}, in the format of \code{\link{bcpath}}.}
#' }
#'
#' In the column \code{method}, \code{"beta=b"} denotes the Rao's
#' \eqn{\beta}-score test with \eqn{\beta=b}, and \code{"LRT"},
#' \code{"Bartlett"}, \code{"Jennrich"}, \code{"Lawley"} and \code{"Spearman"}
#' the classical tests of \code{\link{bcclassical}}.
#'
#' @param name The name of the table; with no argument, the available names are
#'   returned.
#' @return A data frame, or a character vector of names.
#' @examples
#' bcsim()
#' sz <- bcsim("size")
#' subset(sz, hypothesis == "equi.unknown" & p == 5 & n == 100)
#' @export
bcsim <- function(name) {
  dir <- system.file("extdata", package = "betascoreCor")
  avail <- sub("\\.csv$", "", list.files(dir, pattern = "\\.csv$"))
  if (missing(name)) return(avail)
  name <- match.arg(name, avail)
  utils::read.csv(file.path(dir, paste0(name, ".csv")), stringsAsFactors = FALSE)
}
