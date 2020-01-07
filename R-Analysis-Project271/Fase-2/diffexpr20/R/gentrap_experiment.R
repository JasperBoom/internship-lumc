# ------------------------------------------------------------------------

gentrapExperiment <- function( 
  countsMatrix, 
  samplesData, featuresData, metaData
) {
  stopifnot( is.data.frame( countsMatrix ) )
  stopifnot( all( c( "feature" ) %in% colnames( countsMatrix ) ) )
  stopifnot( !anyDuplicated( countsMatrix$feature ) )
  countsMatrix$feature <- as.character( countsMatrix$feature )
  
  stopifnot( is.data.frame( samplesData ) )
  
  if( is.null( featuresData ) ) {
    featuresData <- data.frame( feature = countsMatrix$feature, stringsAsFactors = FALSE )
  } else {
    stopifnot( is.data.frame( featuresData ) )
    stopifnot( all( c( "feature" ) %in% colnames( featuresData ) ) )
    stopifnot( !anyDuplicated( featuresData$feature ) )
    featuresData$feature <- as.character( featuresData$feature )
  }
  
  stopifnot( !anyDuplicated( countsMatrix$feature ) )
  stopifnot( all( c( "sample" ) %in% colnames( samplesData ) ) )
  stopifnot( !anyDuplicated( samplesData$sample ) )
  stopifnot( all( samplesData$sample %in% colnames( countsMatrix ) ) )
  
  samplesData$sample <- as.character( samplesData$sample )
  
  l <- list(
    countsMatrix = countsMatrix,
    samplesData = samplesData,
    featuresData = featuresData,
    metaData = metaData
  )
  class( l ) <- c( "GentrapExperiment", class( l ) )
  l
}

print.GentrapExperiment <- function( x, elemNum = 4 ) {
  txt <- c(
    paste0( "Counts:       ", nrow( x$countsMatrix ), " features, ", ncol( x$countsMatrix ), " samples." ),
    paste0( "SamplesData:  (", paste0( colnames( x$samplesData ), collapse = ", " ), ")." ),
    paste0( "FeaturesData: (", paste0( colnames( x$featuresData ), collapse = ", " ), ")." ),
    paste0( "Samples:      (", paste0( head( x$samplesData$sample, elemNum ), collapse = ", " ), ifelse( length( x$samplesData$sample ) > elemNum, "...", "" ), ")." ),
    paste0( "Features:     (", paste0( head( x$featuresData$feature, elemNum ), collapse = ", " ), ifelse( length( x$featuresData$feature ) > elemNum, "...", "" ), ")." )
  )
  cat( paste0( txt, collapse = "\n" ) )
}

getFeatures.GentrapExperiment <- function( x ) {
  features <- as.character( x$countsMatrix$feature )
  .getFeaturesResCheck( features[ !grepl( "^__", features ) ] )
}

getSamples.GentrapExperiment <- function( x ) {
  samples <- as.character( x$samplesData$sample )
  .getSamplesResCheck( samples )
}

getCountsMatrix.GentrapExperiment <- function( 
  x, unit = NULL, features = getFeatures( x ), samples = getSamples( x ) 
) {
  if( is.null( unit ) ) unit <- "count"
  
  if( unit == "count" ) {
    features <- as.character( features )
    samples <- as.character( samples )
    
    d <- data.frame( 
      feature = as.character( features ),
      stringsAsFactors = FALSE
    ) %>% 
      dplyr::left_join( x$countsMatrix, by = "feature" )
    m <- as.matrix( d[ samples ] ) %>% .addCountsUnitInfo( "count" )
    rownames( m ) <- d$feature
    names( dimnames( m ) ) <- c( "feature", "sample" )
  } else {
    stop( "Don't know how to handle unit='", unit, "'" )
  }
  .getCountsMatrixResCheck( m, unit = unit )
}

getCountsData.GentrapExperiment <- function( 
  x, unit = NULL, features = getFeatures( x ), samples = getSamples( x ) 
) {
  if( is.null( unit ) ) unit <- "count"
  
  if( unit == "count" ) {
    features <- as.character( features )
    samples <- as.character( samples )
    
    d <- x$countsMatrix[ , c( "feature", samples ) ] %>% 
      tidyr::gather( "sample", "count", samples ) %>% 
      dplyr::mutate( feature = factor( feature, levels = features ) ) %>% 
      dplyr::filter( !is.na( feature ) ) %>% 
      dplyr::mutate( sample = factor( sample, levels = samples ) ) %>% 
      .addCountsUnitInfo( "count" )
  } else {
    stop( "Don't know how to handle unit='", unit, "'" )
  }
  .getCountsDataResCheck( d, unit = unit )
}

.getSamplesTotalCountsData <- function( x ) {
  x$countsMatrix %>% 
    select( -feature ) %>% 
    as.matrix() %>% 
    colSums() %>% 
    tibble::enframe() %>% 
    rename( sample = name, total_count = value )
}

.getSamplesAlignmentCountsData <- function( x ) {
  summaryFeatures <- grep( "^__", x$countsMatrix$feature, value = TRUE )

  d1 <- x$countsMatrix %>% 
    filter( !( feature %in% summaryFeatures ) ) %>%
    select( -feature ) %>% 
    as.matrix() %>% 
    colSums() %>% 
    tibble::enframe() %>% 
    rename( sample = name, on_feature = value )
  
  d2 <- x$countsMatrix %>% 
    filter( feature %in% summaryFeatures ) %>%
    gather( sample, .count, -feature ) %>% 
    spread( feature, .count )
  colnames( d2 ) <- gsub( "^__", "", colnames( d2 ) )
  
  left_join( d1, d2, by = "sample" )
}

getSamplesData.GentrapExperiment <- function(
  x, samples = getSamples( x ), groups = c( "ann", "alignmentCounts", "totalCounts" )
) {
  samples <- as.character( samples )
  
  d <- data.frame( 
    sample = samples,
    stringsAsFactors = FALSE
  )
  if( is.null( groups ) || "ann" %in% groups ) {
    d <- d %>% dplyr::left_join( x$samplesData, by = "sample" )
  }
  if( is.null( groups ) || "totalCounts" %in% groups ) {
    d <- d %>% dplyr::left_join( .getSamplesTotalCountsData( x ), by = "sample" )
  }
  if( is.null( groups ) || "alignmentCounts" %in% groups ) {
    d <- d %>% dplyr::left_join( .getSamplesAlignmentCountsData( x ), by = "sample" )
  }
  d
}

getFeaturesData.GentrapExperiment <- function(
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
