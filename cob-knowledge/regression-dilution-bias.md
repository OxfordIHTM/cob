# Regression dilution bias | Catalog of Bias

# Regression dilution bias

A distortion that arises from measurement imprecision of an exposure variable causing an underestimation (dilution) in the strength of an association between an exposure and an outcome.

## Background

Regression dilution describes the attenuation that occurs when estimating the strength of association between an exposure, such as a biomarker, and an outcome, making the association look weaker than it actually is. The bias is more likely to occur in exposures with significant within-person variation (variation in repeat measurements on the same person). Failing to account for regression dilution leads to an underestimation of the strength of association between an exposure and an outcome.

Regression dilution can occur whenever an exposure fails to represent an individual’s usual long-term exposure in a given study design, and is more likely when an exposure with within-person variability is measured only once. Regression dilution bias is particularly important in prospective observational studies, especially longitudinal cohort studies, but it is not restricted to these designs. It is common for exposures such as blood pressure ([MacMahon et al. 1990](https://www.thelancet.com/journals/lancet/article/PII0140-6736%2890%2990878-9/fulltext)) and biomarkers ([Rutter et al. 2023](https://doi.org/10.1093/ije/dyad082)).

For example, when individuals are categorised based on a single systolic blood pressure measurement, those assigned to the lowest group will include some whose usual blood pressure exceeds the recorded value, while those assigned to the highest group will include some whose usual blood pressure is lower. Consequently, the average underlying blood pressure in the lowest group will be higher than its observed mean, and in the highest group, lower. Assuming cardiovascular risk increases with usual systolic blood pressure, this can result in an overestimation of risk relative to the recorded exposure in the lowest group and an underestimation in the highest group, thereby flattening the observed exposure–risk relationship and potentially obscuring its true magnitude (see figure).

[![](https://catalogofbias.org/wp-content/uploads/sites/2/2026/11/unnamed.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2026/11/unnamed.png)

## Example

When studying the association of diastolic blood pressure (DBP) with stroke and coronary heart disease (CHD) across nine prospective observational studies including 420,000 individuals, 843 strokes, and 4856 CHD events, with 6-25 (mean 10) years of follow-up, the uncorrected association of DBP just at baseline with subsequent disease rates substantially underestimated the true association due to random fluctuations in DBP within individuals (i.e. an individual’s long-term average DBP). After correction for this “regression dilution” bias, prolonged differences in usual DBP of 5, 7·5, and 10 mm Hg were respectively associated with at least 34%, 46%, and 56% less stroke, and at least 21%. 29%, and 37% less CHD. The estimated associations between usual blood pressure and cardiovascular outcomes were approximately 60% greater after correcting for regression dilution bias than in uncorrected analyses ([MacMahon et al. 1990](https://www.thelancet.com/journals/lancet/article/PII0140-6736%2890%2990878-9/fulltext)).

[![](https://catalogofbias.org/wp-content/uploads/sites/2/2026/11/Screenshot-2026-11-18-at-11.01.17.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2026/11/Screenshot-2026-11-18-at-11.01.17.png)

This phenomenon has also been observed in large-dataset studies of exposure-outcome associations.  A UK Biobank study of the effect of random measurement error in repeat measures of three biomarkers (CRP, vitamin D and red blood cell distribution width (RDW)) and the association with all-cause mortality showed that higher RDW and levels of CRP were associated with higher risk of all-cause mortality, and higher concentration of vitamin D with lower risk. After correction for random measurement error (and thus correcting for regression dilution bias), all three associations with mortality became stronger ([Rutter et al. 2023](https://doi.org/10.1093/ije/dyad082)).

## Impact

Regression dilution can mask excess risk at normal exposure levels and distort dose–response relationships, including the appearance of J-shaped curves ([Hedner et al., 2009](https://www.tandfonline.com/doi/full/10.1080/08037050903145386)).  MacMahon et al. found no convincing evidence of a J-shaped relationship between diastolic blood pressure and cardiovascular risk after accounting for regression dilution bias. Following correction for regression dilution, the relationship between diastolic blood pressure and cardiovascular risk was approximately continuous and positive, with progressively lower blood pressure associated with lower risk across the range studied. These findings suggested that previously reported J-shaped associations might, at least in part, reflect methodological artefacts rather than a genuine increase in cardiovascular risk at low diastolic blood pressure levels.

## Preventive steps

Regression dilution bias can be minimised at the design stage by taking repeated measures of the exposure, rather than relying on a single baseline measurement. This is particularly important in clinical epidemiology, where biochemical markers and physiological variables such as blood pressure exhibit both analytical imprecision and within-subject biological variation. In some cases, it may be possible to reduce dilution bias by opting for more accurate instruments rather than more convenient or cheaper measurement methods.

Regression dilution can sometimes be corrected for using a regression dilution ratio (RDR); the proportion of observed variation attributable to genuine between-subject differences to the total observed variation.  [Lewington et al. (2002)](https://www.thelancet.com/journals/lancet/article/PIIS0140-6736%2802%2911911-8/fulltext) used this approach in their meta-analysis of the age-specific relevance of usual blood pressure to vascular mortality.

The regression dilution ratio (RDR) is closely related to the intraclass correlation coefficient (ICC), with the two measures being equivalent when the underlying exposure remains stable over the duration of study. Consequently, the ICC provides a theoretical basis for estimating the attenuation of epidemiological associations arising from measurement unreliability. [Berglund 2012](https://pmc.ncbi.nlm.nih.gov/articles/PMC3410287/) provides a non-technical article on the design of *reliability* studies and correction methods for regression dilution bias for the case of a simple linear regression model.

### Cite as

Catalogue of Bias Collaboration, Plüddemann A, Oke, JL. **Regression dilution bias.** In: Catalogue of Bias. 2026. www.catalogofbias.org/biases/regression-dilution-bias

## Sources

MacMahon S, et al. Blood pressure, stroke, and coronary heart disease. Part 1, Prolonged differences in blood pressure: prospective observational studies corrected for the regression dilution bias. Lancet 1990; 335(8692):765-74. doi: 10.1016/0140-6736(90)90878-9.

Hedner, T., et al. The J-curve phenomenon revisited. Blood Pressure. 2009; 18(4): 168–170. https://doi.org/10.1080/08037050903145386

Rutter C, et al. Exploring regression dilution bias using repeat measurements of 2858 variables in ≤49 000 UK Biobank participants. International Journal of Epidemiology. 2023; 52(5): 1545–1556, <https://doi.org/10.1093/ije/dyad082>

Lewington S, et al. Age-specific relevance of usual blood pressure to vascular mortality: a meta-analysis of individual data for one million adults in 61 prospective studies. Meta-Analysis Lancet 2002;360(9349):1903-13. doi: 10.1016/s0140-6736(02)11911-8.

Berglund L. Regression dilution bias: tools for correction methods and sample size calculation. Ups J Med Sci. 2012 Aug;117(3):279-83. doi: 10.3109/03009734.2012.668143. Epub 2012 Mar 8.

### PubMed feed

[View more →](https://pubmed.ncbi.nlm.nih.gov/?term=regression+dilution+bias&sort=date)
