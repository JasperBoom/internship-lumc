# General functions ------------------------------------------------------

# List
getMetaInfo <- function( x, ... ) UseMethod( "getMetaInfo" )

# Character
getFeatures <- function( x ) UseMethod( "getFeatures" );
.getFeaturesResCheck <- function( ret ) {
  stopifnot( is.character( ret ) )
  ret
}
  
# Character
getSamples <- function( x ) UseMethod( "getSamples" );
.getSamplesResCheck <- function( ret ) {
  stopifnot( is.character( ret ) )
  ret
}

# Columns: feature, sample, count
# Key: (feature,sample)
# feature and sample as factors
getCountsData <- function( x, unit = NULL, ... ) UseMethod( "getCountsData" );
.getCountsDataResCheck <- function( ret, unit ) {
  stopifnot( is.data.frame( ret ) )
  stopifnot( all( c( "feature", "sample", "count" ) %in% colnames( ret ) ) )
  if( !is.null( unit ) && unit == "count" ) {
    stopifnot( all( ret$count >= 0 ) )
  }
  ret
}

# Matrix: features*samples
getCountsMatrix <- function( x, unit = NULL, ... ) UseMethod( "getCountsMatrix" );
.getCountsMatrixResCheck <- function( ret, unit ) {
  stopifnot( is.matrix( ret ) )
  stopifnot( is.numeric( ret ) )
  if( !is.null( unit ) && unit == "count" ) {
    stopifnot( sum( ret < 0 ) == 0 )
  }
  ret
}

# Columns: sample, ...
# Key: (sample)
getSamplesData <- function( x, ... ) UseMethod( "getSamplesData" );

# Columns: feature, ...
# Key: (feature)
getFeaturesData <- function( x, ... ) UseMethod( "getFeaturesData" );

# Columns: feature, contrast, log2FC, log2AvgExpr, pValue, adjPValue
# Key: (feature,contrast)
getDEData <- function( x, ... ) UseMethod( "getDEData" );

# ------------------------------------------------------------------------

convertToDGEList <- function( x, features = getFeatures( x ), samples = getSamples( x ) ) {
  features <- as.character( features )
  samples <- as.character( samples )
  
  m <- getCountsMatrix( x, features = features, samples = samples )
  
  stopifnot( is.matrix( m ) )
  stopifnot( all( rownames( m ) == features ) )
  stopifnot( all( colnames( m ) == samples ) )
  
  samplesData <- as.data.frame( getSamplesData( x, samples = samples ) )
  rownames( samplesData ) <- samplesData$sample

  featuresData <- as.data.frame( getFeaturesData( x, features = features ) )
  rownames( featuresData ) <- featuresData$feature

  edgeR::DGEList(
    counts = m,
    samples = samplesData[ samples, ],
    genes = featuresData[ features, ]
  )
}

# ------------------------------------------------------------------------

getClassFeatures <- function( x, class, values = NULL ) {
  d <- getFeaturesData( x )
  if( class == "XY" || class == "sex" ) {
    stopifnot( "chromosome_name" %in% colnames( d ) )
    d <- d %>% filter( chromosome_name %in% c( "chrY", "Y", "chrX", "X" ) )
    features <- unique( d$feature )
  } else if( class == "Y" || class == "male" ) {
    stopifnot( "chromosome_name" %in% colnames( d ) )
    d <- d %>% filter( chromosome_name %in% c( "chrY", "Y" ) )
    features <- unique( d$feature )
  } else {
    stop( "Unknown class '", class, "'" )
  }
  features
}

# ------------------------------------------------------------------------

.getAnnotatedCountsData <- function( 
  experiment, countUnit, features = NULL, featureIdVar = NULL,
  addFeaturesData = FALSE,
  addSamplesData = FALSE
) {
  d <- getCountsData( experiment, unit = countUnit )
  countUI <- .getUnitInfo( d, "count" )
  
  if( !is.null( features ) ) {
    d <- d %>% filter( feature %in% features )
  }
  if( addFeaturesData ) {
    d <- d %>% 
      left_join( getFeaturesData( experiment ), by = "feature" )
  }
  if( !is.null( features ) ) {
    d <- d %>% 
      mutate( feature = factor( feature, level = features ) )
  }
  
  if( addSamplesData ) {
    d <- d %>% 
      left_join( getSamplesData( experiment ), by = "sample" )
  }
  if( !is.null( featureIdVar ) && featureIdVar != "feature" ) {
    dd <- data.frame( feature = features ) %>% 
      left_join( d %>% distinct( feature, !!rlang::sym( featureIdVar ) ) )
    d[[ featureIdVar ]] <- factor( d[[ featureIdVar ]], levels = dd[[ featureIdVar ]] )
  }
  
  list( d = d, countUI = countUI )
}

countsPerSamplePlot <- function( 
  experiment, countUnit = NULL,
  features = NULL, featureIdVar = "feature",
  x = rlang::quo( sample ),
  addZeroLine = FALSE,
  ...
) {
  l <- .getAnnotatedCountsData(
    experiment = experiment, countUnit = countUnit,
    features = features, featureIdVar = featureIdVar,
    addFeaturesData = TRUE, addSamplesData = TRUE
  )
  
  p <- ggplot( l$d ) +
    aes_string( x = {{ x }}, y = "count", ... )
  p <- p %>% .addScaleY( l$countUI, addZeroLine = addZeroLine )
  p <- p +
    geom_point( alpha = 0.8 ) +
    theme_bw() +
    theme( axis.text.x = element_text( angle = 90, vjust = 0.5, hjust = 1 ) )
  p <- p +
    facet_wrap( facets = featureIdVar, scales = "free_y" )
  p
}

countsPerSampleBoxPlot <- function( 
  experiment, countUnit = NULL,
  features = NULL,
  x = rlang::quo( sample ),
  ...
) {
  l <- .getAnnotatedCountsData(
    experiment = experiment, countUnit = countUnit,
    features = features,
    addFeaturesData = FALSE, addSamplesData = TRUE
  )
  
  p <- ggplot( l$d ) +
    aes_string( x = {{ x }}, y = "count", ... )
  p <- p %>% .addScaleY( l$countUI )
  p <- p +
    geom_boxplot( outlier.size = .1, outlier.color = "darkgray" ) +
    theme_bw() +
    theme( axis.text.x = element_text( angle = 90, vjust = 0.5, hjust = 1 ) );
  p
}

countsPerSampleDensityPlot <- function( 
  experiment, countUnit = NULL,
  features = NULL,
  group = rlang::quo( sample ),
  lineAlpha = 0.75,
  ...
) {
  l <- .getAnnotatedCountsData(
    experiment = experiment, countUnit = countUnit,
    features = features,
    addFeaturesData = FALSE, addSamplesData = TRUE
  )
  
  p <- ggplot( l$d ) +
    aes_string( x = "count", group = {{ group }}, ... )
  p <- p %>% .addScaleX( l$countUI )
  p <- p +
    stat_density( geom = "line", position = "identity", alpha = lineAlpha ) +
    theme_bw() +
    theme( axis.text.x = element_text( angle = 90, vjust = 0.5, hjust = 1 ) );
  p
}

countsPerSampleHeatmap <- function( 
  experiment, countUnit = NULL,
  topGenesNum = 300,
  features = NULL,
  yVar = "feature", xVar = "sample",
  orderBy = NULL, scale = "none"
) {
  l <- .getAnnotatedCountsData(
    experiment = experiment, countUnit = countUnit,
    features = features,
    addFeaturesData = TRUE, addSamplesData = TRUE
  )

  d <- l$d
  stopifnot( all( c( xVar, yVar, "count" ) %in% colnames( d ) ) )
  d$count <- l$countUI$mapValsFun( d$count )
  
  d[[ xVar ]] <- droplevels( as.factor( d[[ xVar ]] ) )
  d[[ yVar ]] <- as.factor( d[[ yVar ]] )
  d <- as.matrix( .asSparseMatrix( d, yVar, xVar, "count" ) )
  
  Rowv = NA
  if( is.null( orderBy ) ) {
    d <- d %>% head( topGenesNum )
  } else if( orderBy == "mean" ) {
    rows <- order( rowMeans( d ), decreasing = TRUE )
    d <- d[ head( rows, topGenesNum ), ]
  } else if( orderBy == "sd" ) {
    rows <- order( apply( d, 1, sd ), decreasing = TRUE )
    d <- d[ head( rows, topGenesNum ), ]
  } else if( orderBy == "dend" ) {
    d <- d %>% head( topGenesNum )
    Rowv = NULL
  } else {
    stop( "Don't understand orderBy argument." )
  }
  
  heatmap( d[ nrow( d ):1, ], scale = scale, Rowv = Rowv )
}

countsPerFeatureBoxPlot <- function( 
  experiment, countUnit = NULL,
  features = NULL, 
  geom = NULL,
  x = "feature",
  ...
) {
  l <- .getAnnotatedCountsData(
    experiment = experiment, countUnit = countUnit,
    features = features,
    addFeaturesData = TRUE, addSamplesData = TRUE
  )

  d <- l$d
  if( !is.null( features ) && x != "feature" ) {
    if( x != "feature" ) {
      d$.x. <- d[[ x ]]
      dd <- d %>% distinct( feature, .x. ) %>% arrange( feature )
      d[[ x ]] <- factor( d[[ x ]], levels = dd$.x. )
    }
  }
  
  if( is.null( geom ) ) {
    geom <- function( p ) p + geom_boxplot( outlier.size = .1, position = "identity", alpha = 0.4 )
  } else if( geom == "point" ) {
    geom <- function( p ) p + geom_point( alpha = 0.75, shape = "-", size = 7 )
  }
  
  p <- ggplot( d ) +
    aes_string( x = {{ x }}, y = "count", ... ) +
    theme_bw() +
    theme( axis.text.x = element_text( angle = 90, vjust = 0.5, hjust = 1 ) );
  p <- p %>% .addScaleY( l$countUI )
  p <- p %>% geom()
  p
}

# Biotypes summary -------------------------------------------------------

biotypeCountsBarPlot <- function(
  x, countUnit = NULL,
  showFractions = TRUE,
  sampleVar = "sample",
  biotypesMaxNum = 8,
  biotypeVar = "biotype"
) {
  d <- getCountsData( x, unit = countUnit ) %>% 
    left_join( getFeaturesData( x ), by = "feature" ) %>%
    filter( !is.na( !!rlang::sym( biotypeVar ) ) ) %>% 
    group_by( sample, !!rlang::sym( biotypeVar ) ) %>% 
    summarise( count = sum( count ) ) %>% 
    ungroup()
  
  dd <- d %>% 
    group_by( !!rlang::sym( biotypeVar ) ) %>% 
    summarise( count = sum( count ) ) %>% 
    ungroup() %>% 
    arrange( desc( count ) ) %>% 
    head( biotypesMaxNum )
  
  d[[ biotypeVar ]] <- factor( 
    d[[ biotypeVar ]], 
    levels = rev( as.character( dd[[ biotypeVar ]] ) ), 
    ordered = TRUE
  )
  
  d <- d %>% 
    filter( !is.na( !!rlang::sym( biotypeVar ) ) )
  
  d <- d %>% 
    left_join( getSamplesData( x = x, groups = "ann" ), by = "sample" )
  
  p <- ggplot( d ) + 
    aes_string( x = sampleVar ) +
    aes( y = count ) +
    aes_string( fill = biotypeVar )

  if( showFractions ) {
    p <- p +
      geom_col( position = "fill", color = "black", size = .1 ) +
      scale_y_continuous( labels = scales::percent, name = "count fraction" )
  } else {
    p <- p +
      geom_col( color = "black", size = .1 ) +
      scale_y_continuous( labels = scales::unit_format( unit = "M" ) )
  }
  p <- p +
    theme_bw() +
    theme( axis.text.x = element_text( angle = 90, vjust = 0.5, hjust = 1 ) );
  p
}

# Alignment summary ------------------------------------------------------

alignmentCountsBarPlot <- function( 
  experiment,
  showFractions = FALSE,
  sampleVar = "sample"
) {
  d <- getSamplesData( x = experiment, groups = "alignmentCounts" ) %>% 
    gather( category, count, -sample, factor_key = TRUE ) %>% 
    mutate( count = count / 1e6 )
  d$category <- ordered( d$category, levels = rev( levels( d$category ) ) )
  d <- d %>% 
    left_join( getSamplesData( x = experiment, groups = "ann" ), by = "sample" )
  
  p <- ggplot( d ) + 
    aes_string( x = sampleVar ) +
    aes( y = count, fill = category )
  
  if( showFractions ) {
    p <- p +
      geom_col( position = "fill", color = "black", size = .1 ) +
      scale_y_continuous( labels = scales::percent, name = "count fraction" )
  } else {
    p <- p +
      geom_col( color = "black", size = .1 ) +
      scale_y_continuous( labels = scales::unit_format( unit = "M" ) )
  }
  p +
    theme_bw() +
    theme( axis.text.x = element_text( angle = 90, vjust = 0.5, hjust = 1 ) );
}  

# PCA --------------------------------------------------------------------

calcCountsPCA <- function( 
  x, countUnit = NULL, 
  topGenesNum = 300, k = 2, features = NULL 
) {
  d <- getCountsMatrix( x, unit = countUnit )
  countUI <- .getUnitInfo( d, "count" )
  if( !is.null( features ) ) {
    d <- d[ rownames( d ) %in% features, ]
  }
  
  rows <- head( order( rowMeans( d ), decreasing = TRUE ), topGenesNum )
  d <- d[ rows, ]
  mds <- cmdscale( dist( t( d ) ), k = k, eig = TRUE )
  
  points <- as.data.frame( mds$points ) %>% 
    setNames( paste0( "MDS", 1:ncol( mds$points ) ) ) %>% 
    rownames_to_column( var = "sample" ) %>% 
    left_join( getSamplesData( x ), by = "sample" )
  
  explainedVariance <- tibble( 
    explainedVariancePercent = mds$eig * 100 / sum( mds$eig )
  ) %>% 
    mutate( 
      component = factor( 1:n() ),
      cumulativeVariancePercent = cumsum( explainedVariancePercent )
    )
  
  l <- list(
    points = points,
    explainedVariance = explainedVariance
  )
  class( l ) <- c( "CountsPCA", class( l ) )
  l
}

explainedVariancePCAPlot <- function(
  countsPCA,
  y = rlang::quo( explainedVariancePercent ),
  cumulativeVariancePercentMax = 97,
  ...  
) {
  stopifnot( inherits( countsPCA, "CountsPCA" ) )
  ggplot( 
    countsPCA$explainedVariance %>% 
      filter( cumulativeVariancePercent <= cumulativeVariancePercentMax )
  ) +
    aes( x = component ) +
    aes_string( y = y, ... ) +
    geom_col() +
    theme_bw()
}

pointsPCAPlot <- function( 
  countsPCA,
  x = rlang::quo( MDS1 ),
  y = rlang::quo( MDS2 ),
  label = rlang::quo( sample ), labelSize = 2,
  ... # aes vars
) {
  stopifnot( inherits( countsPCA, "CountsPCA" ) )
  p <- ggplot( countsPCA$points ) +
    aes_string( x = x, y = y, label = label, ... )
  p <- p +
    geom_point( alpha = 0.8 ) +
    theme_bw()
  if( !is.null( label ) ) {
    p <- p +
      ggrepel::geom_text_repel( size = labelSize )
  }
  p
}

# ------------------------------------------------------------------------

pValueHistogram <- function( x ) {
  d <- getDEData( x )
  
  ggplot( d ) +
    aes( x = pValue ) +
    geom_histogram( boundary = 0, binwidth = 1.00001 / 31, fill = "lightgray", color = "black") +
    facet_wrap( ~ contrast ) +
    theme_bw()
}

fcExprPlot <- function( 
  x, 
  adjPValueThreshold = 0.05,
  ndePointSize = .1,
  dePointSize = .5
) {
  d <- getDEData( x )
  
  nonSigD <- d %>% filter( adjPValue > adjPValueThreshold )
  sigD <- d %>% filter( adjPValue <= adjPValueThreshold )
  
  p <- ggplot( d ) +
    aes( x = log2AvgExpr, y = log2FC ) +
    geom_point( 
      data = nonSigD, 
      size = ndePointSize, alpha = 0.3, color = "black"
    ) +
    geom_point( 
      data = sigD, 
      size = dePointSize, alpha = 0.7, color = "red"
    ) +
    theme_bw() +
    facet_wrap( ~ contrast )
  p
}

# ------------------------------------------------------------------------
