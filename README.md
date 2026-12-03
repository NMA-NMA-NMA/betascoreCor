# betascoreCor

Rao's beta-score tests on the correlation matrix of a multivariate normal
distribution, robust to outliers, for four hypotheses: a specified correlation
matrix, a fixed equicorrelation, complete uncorrelatedness and an
equicorrelation with an unknown common coefficient. The tuning parameter
`beta >= 0` balances robustness and efficiency, and `beta = 0` gives the
classical Rao's score test. Every test is reported together with the classical
tests of the same hypothesis (likelihood ratio, Bartlett, Jennrich, Lawley).

## Installation

```r
# install.packages("remotes")
remotes::install_github("NMA-NMA-NMA/betascoreCor", build_vignettes = TRUE)
```

## Example

```r
library(betascoreCor)
data("heptathlon", package = "HSAUR2")
X <- as.matrix(heptathlon[, 1:7])
run <- c("hurdles", "run200m", "run800m")
X[, run] <- -X[, run]

bctest(X, "equi.unknown", beta = 0.1)      # robust test and classical tests
plot(bcpath(X, "equi.unknown"))            # test-statistic against beta
bcare(c(0.05, 0.1, 0.2), p = 7)            # price of robustness
```

## Reference

Martin, N. and Almaraz, E. Rao's score tests on correlation matrices.
arXiv:2012.14238. <https://doi.org/10.48550/arXiv.2012.14238>
