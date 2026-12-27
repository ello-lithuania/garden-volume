\name{bags_needed}
\alias{bags_needed}
\title{Number of bags to buy}
\description{Number of bags to buy.}
\usage{
bags_needed(litres, bag_litres)
}
\arguments{
\item{litres}{Volume needed in litres.}
\item{bag_litres}{Size of one bag in litres.}
}
\value{Whole number of bags, rounded up.}
\examples{
bags_needed(bed_volume(2.4, 1.2, 30), 50)
}
