# ------------------------------------------------------------------------

tpmExperiment <- function( 
  tpmMatrix, 
  samplesData, featuresData, metaData
) {
  stopifnot( is.data.frame( tpmMatrix ) )
  stopifnot( all( c( "feature" ) %in% colnames( tpmMatrix ) ) )
  stopifnot( !anyDuplicated( tpmMatrix$feature ) )
  tpmMatrix$feature <- as.character( tpmMatrix$feature )
  
  stopifnot( is.data.frame( samplesData ) )
  
  if( is.null( featuresData ) ) {
    featuresData <- data.frame( feature = tpmMatrix$feature, stringsAsFactors = FALSE )
  } else {
    stopifnot( is.data.frame( featuresData ) )
    stopifnot( all( c( "feature" ) %in% colnames( featuresData ) ) )
    stopifnot( !anyDuplicated( featuresData$feature ) )
    featuresData$feature <- as.character( featuresData$feature )
  }
  
  stopifnot( !anyDuplicated( tpmMatrix$feature ) )
  stopifnot( all( c( "sample" ) %in% colnames( samplesData ) ) )
  stopifnot( !anyDuplicated( samplesData$sample ) )
  stopifnot( all( samplesData$sample %in% colnames( tpmMatrix ) ) )
  
  samplesData$sample <- as.character( samplesData$sample )
  
  l <- list(
    tpmMatrix = tpmMatrix,
    samplesData = samplesData,
    featuresData = featuresData,
    metaData = metaData
  )
  class( l ) <- c( "TPMExperiment", class( l ) )
  l
}

print.TPMExperiment <- function( x, elemNum = 4 ) {
  txt <- c(
    paste0( "TPMs:          ", nrow( x$tpmMatrix ), " features, ", ncol( x$tpmMatrix ), " samples." ),
    paste0( "SamplesData:  (", paste0( colnames( x$samplesData ), collapse = ", " ), ")." ),
    paste0( "FeaturesData: (", paste0( colnames( x$featuresData ), collapse = ", " ), ")." ),
    paste0( "Samples:      (", paste0( head( x$samplesData$sample, elemNum ), collapse = ", " ), ifelse( length( x$samplesData$sample ) > elemNum, "...", "" ), ")." ),
    paste0( "Features:     (", paste0( head( x$featuresData$feature, elemNum ), collapse = ", " ), ifelse( length( x$featuresData$feature ) > elemNum, "...", "" ), ")." )
  )
  cat( paste0( txt, collapse = "\n" ) )
}

getFeatures.TPMExperiment <- function( x ) {
  features <- as.character( x$tpmMatrix$feature )
  .getFeaturesResCheck( features )
}

getSamples.TPMExperiment <- function( x ) {
  samples <- as.character( x$samplesData$sample )
  .getSamplesResCheck( samples )
}

getCountsMatrix.TPMExperiment <- function( 
  x, unit = NULL, features = getFeatures( x ), samples = getSamples( x ) 
) {
  if( is.null( unit ) ) unit <- "TPM"
  
  if( unit == "TPM" ) {
    features <- as.character( features )
    samples <- as.character( samples )
    
    d <- data.frame( 
      feature = as.character( features ),
      stringsAsFactors = FALSE
    ) %>% 
      dplyr::left_join( x$tpmMatrix, by = "feature" )
    m <- as.matrix( d[ samples ] ) %>% .addCountsUnitInfo( "TPM" )
    rownames( m ) <- d$feature
    names( dimnames( m ) ) <- c( "feature", "sample" )
  } else {
    stop( "Don't know how to handle unit='", unit, "'" )
  }
  .getCountsMatrixResCheck( m, unit = unit )
}

getCountsData.TPMExperiment <- function( 
  x, unit = NULL, features = getFeatures( x ), samples = getSamples( x ) 
) {
  if( is.null( unit ) ) unit <- "TPM"
  
  if( unit == "TPM" ) {
    features <- as.character( features )
    samples <- as.character( samples )
    
    d <- x$tpmMatrix[ , c( "feature", samples ) ] %>% 
      tidyr::gather( "sample", "count", samples ) %>% 
      dplyr::mutate( feature = factor( feature, levels = features ) ) %>% 
      dplyr::filter( !is.na( feature ) ) %>% 
      dplyr::mutate( sample = factor( sample, levels = samples ) ) %>% 
      .addCountsUnitInfo( "TPM" )
  } else {
    stop( "Don't know how to handle unit='", unit, "'" )
  }
  .getCountsDataResCheck( d, unit = unit )
}

getSamplesData.TPMExperiment <- function(
  x, samples = getSamples( x ), groups = c( "ann" )
) {
  samples <- as.character( samples )
  
  d <- data.frame( 
    sample = samples,
    stringsAsFactors = FALSE
  )
  if( is.null( groups ) || "ann" %in% groups ) {
    d <- d %>% dplyr::left_join( x$samplesData, by = "sample" )
  }
  d
}

getFeaturesData.TPMExperiment <- function(
  x, features = getFeatures( x ) 
) {
  features <- as.character( features )
  
  d <- data.frame( 
    feature = features,
    stringsAsFactors = FALSE
  ) %>% 
    dplyr::left_join( x$featuresData, by = "feature" )
  d
}

# ------------------------------------------------------------------------
