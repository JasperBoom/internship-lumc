# Utils ------------------------------------------------------------------

.smartSortedLevels <- function( nms ) {
  data.frame( n = unique( nms ) ) %>% 
    extract( n, c( "prefix", "num" ), "^([^0-9]*)([0-9]*)", remove = FALSE ) %>% 
    arrange( prefix, as.numeric( num ) ) %>% 
    pull( n )
}

.asSparseMatrix <- function( d, rowVar, colVar, valueVar ) {
  stopifnot( is.data.frame( d ) )
  #stopifnot( is.factor( d[[ rowVar ]] ) );
  #stopifnot( is.factor( d[[ colVar ]] ) );
  d[[ rowVar ]] <- as.factor( d[[ rowVar ]] )
  d[[ colVar ]] <- as.factor( d[[ colVar ]] )
  
  m <- Matrix::sparseMatrix(
    i = as.integer( d[[ rowVar ]] ),
    j = as.integer( d[[ colVar ]] ),
    x = d[[ valueVar ]],
    dims = c( nlevels( d[[ rowVar ]] ), nlevels( d[[ colVar ]] ) )#,
    #dimnames = c( rowVar, colVar )
  );
  rownames( m ) <- levels( d[[ rowVar ]] );
  colnames( m ) <- levels( d[[ colVar ]] );
  m
}

# Units ------------------------------------------------------------------

.unitInfos <- function( ... ) {
  l <- list( ... )
  class( l ) <- "UnitInfos"
  l
}

print.UnitInfos <- function( x ) {
  lapply( names( x ), function( n ) { cat( paste0( n, "[", x[[n]]$unit, "]\n" ) ) } )
}

.getUnitInfos <- function( x, vars = NULL ) {
  if( is.null( vars ) ) {
    attr( x, "unitInfos" )
  } else {
    attr( x, "unitInfos" )[ vars ]
  }
}
getUnitInfos <- .getUnitInfos

.addUnitInfos <- function( x, unitInfos ) {
  stopifnot( !is.null( unitInfos ) )
  
  uis <- attr( x, "unitInfos" )
  if( is.null( uis ) ) { 
    uis <- unitInfos 
  } else {
    for( n in names( unitInfos ) ) uis[[ n ]] <- unitInfos[[ n ]]
  }
  attr( x, "unitInfos" ) <- uis
  x
}

.takeUnitInfos <- function( x, sourceX ) {
  attr( x, "unitInfos" ) <- attr( sourceX, "unitInfos" )
  x
}

# ---

.unitInfo <- function( ... ) {
  l <- list( ... )
  class( l ) <- "UnitInfo"
  l
}

print.UnitInfo <- function( x ) {
  cat( paste0( "[", x$unit, "]" ) )
}

.getUnitInfo <- function( x, var ) {
  stopifnot( !is.null( var ) )
  attr( x, "unitInfos" )[[ var ]]
}
getUnitInfo <- .getUnitInfo

.addUnitInfo <- function( x, var, unitInfo ) {
  stopifnot( !is.null( var ) )
  stopifnot( inherits( unitInfo, "UnitInfo" ) )
  
  uis <- attr( x, "unitInfos" )
  if( is.null( uis ) ) { uis <- .unitInfos() }
  uis[[ var ]] <- unitInfo
  attr( x, "unitInfos" ) <- uis
  x
}

.addCountsUnitInfo <- function( x, var ) {
  unitInfo <- .unitInfo(
    unit = "count",
    viewScale = "log10",
    zeroVal = 0.5,
    correctValsFun = function( v ) { v[ v == 0 ] <- 0.5; v },
    mapValsFun = function( v ) { v[ v == 0 ] <- 0.5; log10( v ) },
    summarizeSampleCounts = function( fun, v ) {
      if( fun == "mean" ) {
        mean( v )
      } else {
        stop( "Unknown summarize function '", fun, "'" )
      }
    },
    summarizeSampleCountsAddUnitInfoFun = function( fun ) {
      if( fun == "mean" ) {
        .addCountsUnitInfo
      } else {
        stop( "Unknown summarize function '", fun, "'" )
      }
    }
  )
  .addUnitInfo( x, var = var, unitInfo = unitInfo )
}

.addCPMUnitInfo <- function( 
  x, var, mv = x, zeroVal = min( mv[ mv > 0 ], na.rm = TRUE ) / 2 
) {
  unitInfo <- .unitInfo(
    unit = "CPM",
    viewScale = "log10",
    zeroVal = zeroVal,
    correctValsFun = function( v ) { v[ v == 0 ] <- zeroVal; v },
    mapValsFun = function( v ) { v[ v == 0 ] <- zeroVal; log10( v ) },
    summarizeSampleCounts = function( fun, v ) {
      if( fun == "mean" ) {
        v[ v == 0 ] <- zeroVal
        exp( mean( log( v ) ) )
      } else {
        stop( "Unknown summarize function '", fun, "'" )
      }
    },
    summarizeSampleCountsAddUnitInfoFun = function( fun ) {
      if( fun == "mean" ) {
        .addCountsUnitInfo
      } else {
        stop( "Unknown summarize function '", fun, "'" )
      }
    }
  )
  .addUnitInfo( x, var = var, unitInfo = unitInfo )
}

.addRPKMUnitInfo <- function( 
  x, var, mv = x, zeroVal = min( mv[ mv > 0 ], na.rm = TRUE ) / 2 
) {
  unitInfo <- .unitInfo(
    unit = "RPKM",
    viewScale = "log10",
    zeroVal = zeroVal,
    correctValsFun = function( v ) { v[ v == 0 ] <- zeroVal; v },
    mapValsFun = function( v ) { v[ v == 0 ] <- zeroVal; log10( v ) }
  )
  .addUnitInfo( x, var = var, unitInfo = unitInfo )
}

.addTPMUnitInfo <- function( 
  x, var, mv = x, zeroVal = min( mv[ mv > 0 ], na.rm = TRUE ) / 2 
) {
  unitInfo <- .unitInfo(
    unit = "TPM",
    viewScale = "log10",
    zeroVal = zeroVal,
    correctValsFun = function( v ) { v[ v == 0 ] <- zeroVal; v },
    mapValsFun = function( v ) { v[ v == 0 ] <- zeroVal; log10( v ) }
  )
  .addUnitInfo( x, var = var, unitInfo = unitInfo )
}

# ---

.counts2tpm <- function( m, lens ) {
  for( cc in 1:ncol( m ) ) m[ , cc ] <- m[ , cc ] / ( lens / 1000 )
  totalTranscriptNums <- colSums( m, na.rm = TRUE )
  for( rr in 1:nrow( m ) ) m[ rr, ] <- 1e6 * m[ rr, ] / totalTranscriptNums
  m
}

.doAddScaleXY <- function( p, ui, addZeroLine, addScaleFun, addGeomFun ) {
  stopifnot( !is.null( ui ) )
  if( ui$viewScale == "log10" ) {
    p <- addScaleFun( p,
      name = ui$unit,
      sec.axis = sec_axis(
        ~ . ,
        breaks = scales::trans_breaks('log2', function(x) 2^x), 
        labels = scales::trans_format('log2', scales::math_format(2^.x))
      )
    )
    if( !is.null( ui$zeroVal ) && addZeroLine ) {
      p <- addGeomFun( p, ui$zeroVal, linetype = 3, color = "lightgray", size = 1 )
    }
  } else {
    stop( "Unknown scale." )
  }
  p
}

.addScaleX <- function( p, ui, addZeroLine = TRUE ) .doAddScaleXY( 
  p = p, ui = ui, addZeroLine = addZeroLine,
  addScaleFun = function( p, ... ) p + scale_x_log10( ... ), 
  addGeomFun = function( p, pos, ... ) p + geom_vline( xintercept = pos, ... )
) 

.addScaleY <- function( p, ui, addZeroLine = TRUE ) .doAddScaleXY( 
  p = p, ui = ui, addZeroLine = addZeroLine,
  addScaleFun = function( p, ... ) p + scale_y_log10( ... ), 
  addGeomFun = function( p, pos, ... ) p + geom_hline( yintercept = pos, ... )
) 

# RefExp interface -------------------------------------------------------

refExp <- function( mainExp, refExp ) {
  structure(
    list(
      mainExp = mainExp,
      refExp = refExp
    ),
    class = "RefExp"
  )
}

getFeatures.RefExp <- function( x ) {
  features <- getFeatures( x$mainExp, refExp = x$refExp )
  if( is.null( features ) ) {
    features <- getFeatures( x$refExp )
  }
  features
}

getSamples.RefExp <- function( x ) {
  samples <- getSamples( x$mainExp, refExp = x$refExp )
  if( is.null( samples ) ) {
    samples <- getSamples( x$refExp )
  }
  samples
}

getCountsData.RefExp <- function( x, ... ) {
  countsData <- getCountsData( x$mainExp, ..., refExp = x$refExp )
  if( is.null( countsData ) ) {
    countsData <- getCountsData( x$refExp, ... )
  }
  countsData
}

getCountsMatrix.RefExp <- function( x, ... ) {
  countsMatrix <- getCountsMatrix( x$mainExp, ..., refExp = x$refExp )
  if( is.null( countsMatrix ) ) {
    countsMatrix <- getCountsMatrix( x$refExp, ... )
  }
  countsMatrix
}

getSamplesData.RefExp <- function( x, ... ) {
  samplesData <- getSamplesData( x$mainExp, ..., refExp = x$refExp )
  if( is.null( samplesData ) ) {
    samplesData <- getSamplesData( x$refExp, ... )
  }
  samplesData
}

getFeaturesData.RefExp <- function( x, ... ) {
  featuresData <- getFeaturesData( x$mainExp, ..., refExp = x$refExp )
  if( is.null( featuresData ) ) {
    featuresData <- getFeaturesData( x$refExp, ... )
  }
  featuresData
}

getDEData.RefExp <- function( x, ... ) {
  deData <- getDEData( x$mainExp, ..., refExp = x$refExp )
  if( is.null( deData ) ){
    deData <- getDEData( x$refExp, ... )
  }
  deData
}

# Designs and contrasts --------------------------------------------------

designAndPairedContrasts <- function( form, ss, var ) {
  design <- model.matrix( form, data = ss )
  varLevelPairs <- combn( levels( ss[[var]] ), 2 )
  exs <- apply( varLevelPairs, 2, function( ns ) {
    paste0( 
      paste0( ns, collapse = "_" ), 
      " = ", 
      paste0( paste0( var, ns ), collapse = " - " ) 
    )
  } )
  exs <- apply( varLevelPairs, 2, function( ns ) {
    paste0( paste0( var, rev( ns ) ), collapse = " - " ) 
  } )
  contr <- makeContrasts( contrasts = exs, levels = colnames( design ) )
  colnames( contr ) <- apply( varLevelPairs, 2, function( ns ) {
    paste0( rev( ns ), collapse = "_" )
  } )
  list(
    design = design,
    contr = contr
  )
}

# Voom/limma interface: DGEList ------------------------------------------

.getFeatures.EList_DGEList <- function( x, refExp = NULL ) {
  rownames( cpm( x ) )
}
getFeatures.DGEList <- .getFeatures.EList_DGEList
getFeatures.EList <- .getFeatures.EList_DGEList

.getSamples.EList_DGEList <- function( x, refExp = NULL ) {
  colnames( cpm( x ) )
}
getSamples.DGEList <- .getSamples.EList_DGEList
getSamples.EList <- .getSamples.EList_DGEList

# Columns: feature, sample, count
# Key: (feature,sample)
# feature and sample as factors
.getCountsData.EList_DGEList <- function( x, unit = NULL, refExp = NULL ) {
  cts <- .getCountsMatrix.EList_DGEList( x, unit = unit )
  unitInfo <- .getUnitInfo( cts, "count" )
  
  samples <- colnames( cts )
  d <- cts %>%
    as.data.frame() %>% 
    tibble::rownames_to_column( var = "feature" ) %>% 
    tidyr::gather( "sample", "count", samples ) %>% 
    .addUnitInfo( "count", unitInfo = unitInfo )
  .getCountsDataResCheck( d, unit = unitInfo$unit )
}
getCountsData.EList <- .getCountsData.EList_DGEList
getCountsData.DGEList <- .getCountsData.EList_DGEList

# Matrix: features*samples
.getCountsMatrix.EList_DGEList <- function( x, unit = NULL, refExp = NULL ) {
  if( is.null( unit ) ) unit <- "CPM"
  
  if( unit == "CPM" ) {
    m <- cpm( x ) %>% .addCPMUnitInfo( "count" )
  } else if( unit == "RPKM" ) {
    m <- rpkm( x, gene.length = "exonLength" ) %>% .addRPKMUnitInfo( "count" )
  } else if( unit == "TPM" ) {
    m <- .counts2tpm( x$counts, x$genes[[ "exonLength" ]] ) %>% .addTPMUnitInfo( "count" )
  } else if( unit == "count" ) {
    m <- x$counts %>% .addCountsUnitInfo( "count" )
  } else {
    stop( "Don't know how to handle unit='", unit, "'" )
  }
  .getCountsMatrixResCheck( m, unit = unit )
}
getCountsMatrix.DGEList <- .getCountsMatrix.EList_DGEList
getCountsMatrix.EList <- .getCountsMatrix.EList_DGEList

# Columns: sample, ...
# Key: (sample)
.getSamplesData.EList_DGEList <- function( x, ..., refExp = NULL ) {
  if( !is.null( refExp ) ) {
    return(
      getSamplesData( refExp, ... ) %>% filter( sample %in% getSamples( x ) )
    )
  }
  NULL
}
getSamplesData.DGEList <- .getSamplesData.EList_DGEList
getSamplesData.EList <- .getSamplesData.EList_DGEList

# Columns: feature, ...
# Key: (feature)
getFeaturesData.EList_DGEList <- function( x, ..., refExp = NULL ) {
  if( !is.null( refExp ) ) {
    return(
      getFeaturesData( refExp, ... ) %>% filter( feature %in% getFeatures( x ) )
    )
  }
  NULL
}
getFeaturesData.DGEList <- getFeaturesData.EList_DGEList
getFeaturesData.EList <- getFeaturesData.EList_DGEList

getDEData.DGEList <- function( x, ... ) {
  stop( "This object does not contain DE data." )
}
getDEData.EList <- function( x, ... ) {
  stop( "This object does not contain DE data." )
}

# Voom/limma interface: MArrayLM -----------------------------------------

# Columns: feature, contrast, log2FC, log2AvgExpr, pValue, adjPValue
# Key: (feature,contrast)
getDEData.MArrayLM <- function( x, ... ) {
  contrasts <- colnames( coef( x ) );
  if( length( contrasts ) > 1 ) {
    d <- limma::topTable( x, sort.by = "F", n = Inf, genelist = NULL ) %>%
      tibble::rownames_to_column( var = "feature" ) %>% 
      tidyr::gather( "contrast", "log2FC", !!! rlang::syms( contrasts ) ) %>%
      dplyr::rename(
        log2AvgExpr = AveExpr, 
        pValue = P.Value, adjPValue = adj.P.Val
      )
  } else {
    d <- limma::topTable( x, sort.by = "P", n = Inf, genelist = NULL ) %>%
      tibble::rownames_to_column( var = "feature" ) %>% 
      dplyr::rename(
        log2FC = logFC, log2AvgExpr = AveExpr, 
        pValue = P.Value, adjPValue = adj.P.Val
      ) %>% 
      dplyr::mutate( contrast = "unknown" )
  }
  d
}

asDETable <- function( d, contrast = "unknown" ) {
  if( inherits( d, "TopTags" ) ) {
    cns <- grep( "^logFC[.]", colnames( d ), value = TRUE )
    if( length( cns ) > 0 ) {
      dd <- as.data.frame( d )[ , c( "feature", cns ) ] %>% 
        gather( contrast, log2FC, -feature ) %>% 
        mutate( contrast = factor( contrast ) )
      levels( dd$contrast ) <- gsub( "^logFC[.]", "", levels( dd$contrast ) )
      d <- d %>%
        as.data.frame() %>% 
        dplyr::select(
          log2AvgExpr = logCPM, 
          pValue = PValue, adjPValue = FDR
        ) %>% 
        tibble::rownames_to_column( var = "feature" ) %>% 
        left_join( dd, by = "feature" )
      class( d ) <- c( "LimmaTopTableMulti", class( d ) )
      return( d )
    } else {
      d <- d %>%
        as.data.frame() %>% 
        dplyr::select(
          log2FC = logFC, log2AvgExpr = logCPM, 
          pValue = PValue, adjPValue = FDR
        ) %>% 
        tibble::rownames_to_column( var = "feature" )
      d$contrast <- contrast
      class( d ) <- c( "LimmaTopTableSingle", class( d ) )
      return( d )
    }
  } else if( 
    # checking for limma::topTable or limma::topTreat result for a single contrast
    is.data.frame( d ) &&
    all( c( "logFC", "AveExpr", "t", "P.Value", "adj.P.Val" ) %in% colnames( d ) ) &&
    !is.null( rownames( d ) ) 
  ) {
    d <- d %>% 
      dplyr::select(
        log2FC = logFC, log2AvgExpr = AveExpr, 
        pValue = P.Value, adjPValue = adj.P.Val
      ) %>% 
      tibble::rownames_to_column( var = "feature" )
    d$contrast <- contrast
    class( d ) <- c( "LimmaTopTableSingle", class( d ) )
    return( d )
  } else {
    stop( "Can't recognize table format" )
  }
}

getDEData.LimmaTopTableSingle <- function( x, ... ) {
  x
}

getDEData.LimmaTopTableMulti <- function( x, ... ) {
  x
}

# ------------------------------------------------------------------------

summarizeSamplesCountsData <- function( 
  x, var,
  fun = "mean",
  varName = NULL,
  countUnit = NULL,
  samplesData = getSamplesData( x ),
  ... 
) {
  stopifnot( !missing( var ) || is.null( var ) )
  stopifnot( !is.null( samplesData ) )
  
  if( is.null( varName ) ) {
    varName <- "sampleGroup"
  }

  ss <- samplesData %>% 
    transmute( sample, .sampleGroup = {{ var }} )
  firstD <- getCountsData( x, unit = countUnit, ... )
  ui <- .getUnitInfo( firstD, "count" )
  addUnitInfoFun <- ui$summarizeSampleCountsAddUnitInfoFun( fun )
  d <- firstD %>% 
    left_join( ss, by = "sample" ) %>%
    group_by( feature, .sampleGroup ) %>% 
    summarize( count = ui$summarizeSampleCounts( fun, count ) )
  colnames( d )[[ which( colnames( d ) == ".sampleGroup" ) ]] <- varName
  d %>% .takeUnitInfos( firstD )
}

summarizeSamplesCountsMatrix <- function(
  x, var,
  varName = NULL,
  ... 
) {
  stopifnot( !missing( var ) )
  if( is.null( varName ) ) {
    varName <- "sampleGroup"
  }
  
  d <- summarizeSamplesCountsData( x, var = {{ var }}, ..., varName = varName )
  m <- as.matrix( .asSparseMatrix( d, "feature", varName, "count" ) )
  names( dimnames( m ) ) <- c( "feature", varName )
  m %>% .takeUnitInfos( d )
}

getBioMartFeaturesData <- function( x ) {
  ensembl <- biomaRt::useMart( "ensembl", dataset = "hsapiens_gene_ensembl" )
  features <- getFeatures( x )
  d <- biomaRt::getBM(
    attributes = c(
      'ensembl_gene_id', "hgnc_symbol",
      'chromosome_name','start_position','end_position','strand',
      'gene_biotype'
      ), 
    filters = c('ensembl_gene_id'),
    values = features, 
    mart = ensembl
  )
  d %>% 
    dplyr::select( 
      feature = ensembl_gene_id,
      chromosome_name = chromosome_name,
      start = start_position,
      end = end_position,
      strand = strand,
      gene_name = hgnc_symbol,
      biotype = gene_biotype
    )
}

# GSEA -------------------------------------------------------------------

getMSigDbSets <- function( x, gsCatSel = NULL, species = "Homo sapiens" ) {
  #install.packages("msigdbr")
  featuresData <- getFeaturesData( x ) %>% 
    select( feature, gene_name = geneName )
  mSigDb <- msigdbr::msigdbr( species = species ) %>%
    select( gs_name, gs_id, gs_cat, gs_subcat, gene_name = gene_symbol )
  if( !is.null( gsCatSel ) ) {
    mSigDb <- mSigDb %>% filter( gs_cat %in% gsCatSel )
  }
  d <- mSigDb %>% 
    left_join( featuresData, by = "gene_name" ) %>% 
    filter( !is.na( feature ) ) %>% 
    select( gs_id, feature ) %>% 
    group_by( gs_id ) %>%
    summarise( features = list( feature ) ) %>% 
    ungroup()
  l <- setNames( d$features, d$gs_id )
  l
}

gtAnalysis <- function( x, sets ) {
  samplesData <- getSamplesData( x )
  m <- t( getCountsMatrix( x, unit = "CPM" ) )
  stopifnot( identical( rownames( m ), samplesData$sample ) )
  g <- gt( group, alternative = m, data = samplesData, subset = sets )
  g
}

# ------------------------------------------------------------------------
