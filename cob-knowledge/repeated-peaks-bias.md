# Repeated peaks bias | Catalog of Bias

# Repeated peaks bias

A distortion that arises when accumulating data are repeatedly analysed without appropriate statistical adjustment, and decisions about continuing, stopping or reporting a study are influenced by the observed results.

## Background

Interim, or sequential, analyses are common and, if done correctly, can be justifiable. Some reasons suggested for conducting interim analyses include [limiting research costs and avoiding unnecessary oversampling](https://www.nature.com/articles/s41467-019-09941-0?utm_source=chatgpt.com), especially in clinical trials and research involving animal testing.

This practice becomes problematic, and repeated peeks bias can occur, when appropriate methods are not specified before the study is conducted and statistical adjustments are not made to account for multiple testing. [Repeated peeks bias occurs when researchers](https://online.ucpress.edu/collabra/article/11/1/143711/213260/The-Consequences-of-Optional-Stopping-on-the?utm_source=chatgpt.com) (1) test for statistical significance prior to the completion of data collection, (2) decide whether to continue data collection on the basis of these interim results, and (3) do so without appropriate planned stopping procedures and decision criteria. This bias [increases the chance of finding a false positive result (Type I error)](https://pubmed.ncbi.nlm.nih.gov/25694303/?utm_source=chatgpt.com) because repeated analyses provide additional opportunities for a statistically significant result to arise by chance. This can lead researchers to reach premature conclusions and [inappropriately stop a research study](https://pubmed.ncbi.nlm.nih.gov/11802034/?utm_source=chatgpt.com). By increasing the number of opportunities to reject the null hypothesis, the [chance of incorrectly rejecting it is also increased](https://academic.oup.com/jrsssa/article/132/2/235/7104382?utm_source=chatgpt.com).

It has also been suggested that [repeated peeks bias may interact with publication bias](https://online.ucpress.edu/collabra/article/11/1/143711/213260/The-Consequences-of-Optional-Stopping-on-the?utm_source=chatgpt.com), as the preference for publishing studies with positive results may encourage researchers to conduct repeated analyses in an attempt to obtain statistically significant findings. Although the original definition of this bias applied to randomised controlled trials (RCTs), it can occur in any quantitative research.

Repeated peeks bias, or optional stopping bias, is related to [*Early stopping bias*](https://catalogofbias.org/biases/early-stopping-bias/?utm_source=chatgpt.com), which concerns the potential distortion of effect estimates when studies terminate early. Repeated peeks bias can also constitute a form of [Data-dredging bias](https://catalogofbias.org/biases/data-dredging-bias/?utm_source=chatgpt.com), particularly when undisclosed decisions about further data collection are driven by interim results. Unlike other forms of multiple testing, repeated peeks typically involve testing the same hypothesis repeatedly as data accumulate.

## Example

Studies have explored how frequently research practices associated with repeated peeks bias occur and suggest that they may be relatively common. A [survey of 2,155 academic psychologists](https://pubmed.ncbi.nlm.nih.gov/22508865/?utm) asked respondents whether they had ever engaged in one or more of 10 ‘questionable research practices’, including “deciding whether to collect more data after looking to see whether the results were significant” and “stopping collecting data earlier than planned because one found the result that one had been looking for” on at least one occasion. Among respondents incentivised to answer honestly, 58% and 22.5%, respectively, reported having engaged in these practices.

An example of repeated peeks bias was acknowledged by the first author of a [study published in 2010](https://pubmed.ncbi.nlm.nih.gov/20855902/) investigating the effects of adopting powerful body postures (‘power posing’) on hormone levels and risk-taking behaviour. In a [statement published in 2016](https://faculty.haas.berkeley.edu/dana_carney/pdf_my%20position%20on%20power%20poses.pdf), the author described how participants had been recruited in batches and the effect on risk-taking examined as data accumulated. The author explained that, at the time, this practice was considered a way of saving money rather than a problematic research practice.

Documented examples, such as the ‘power posing’ study, are difficult to identify because unplanned, unadjusted repeated analyses are rarely reported in published research.

## Impact

Simulation studies have sought to show the impact that repeated peeking have on the researcher’s ability to find apparently significant results. [Simmons,Nelson and Simonsohn](https://doi.org/10.1177/0956797611417632?utm) showed that if a simulated researcher collected 20 observations per group, analysed the data and, if the results were not statistically significant, collected a further 10 observations per group before repeating the analysis, the false-positive rate would increase by approximately 50%, from 5% to 7.7%.  Continuing to peek at increments of 10 additional observations per group until a statistically significant result was achieved (or a maximum sample size of 50 per group was reached) increased the false-positive rate to 11.5% (Figure 1).

***Figure 1.** The impact of the frequency of repeated peeks on the false-positive rate.* *[![](https://catalogofbias.org/wp-content/uploads/sites/2/2026/12/Repeated_Peeks_Figure_1.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2026/12/Repeated_Peeks_Figure_1.png)*

[Albers](https://www.nature.com/articles/s41467-019-09941-0?utm) demonstrated that increasing the number of sequential analyses without proper statistical adjustment increases the false-positive rate. In a simulation in which analyses were conducted after each additional observation per group, the false-positive rate exceeded 25% by the time 25 observations per group had been collected. Starting to peek early and at frequent intervals exacerbates the problem.

Furthermore, stopping data collection once a statistically significant result is obtained can also lead to an exaggeration of the effect size. In a [simulated study by Guarino and Anderson](https://doi.org/10.1525/collabra.143711?utm), with a true standardised mean difference (SMD) of 0.20 and a planned sample size of 64 per group, the average effect size among published studies was 0.59 in those using repeated peeks, compared with 0.45 in those without repeated peeks. This demonstrates the additional exaggeration of the effect sizes attributable to repeated peeks beyond that attributable to publication bias (Figure 2).

[Guarino and Anderson](https://doi.org/10.1525/collabra.143711?utm_source=chatgpt.com) also demonstrated how repeated peeks and subsequent decisions to stop data collection before reaching the planned sample size can result in smaller studies being published. Of one million simulated studies, approximately three-quarters of a million met the criteria for publication. The average sample size per group was 35 in published studies using repeated peeks, compared with 58 in published studies where analysis was only conducted once the planned sample size had been reached. This effect was generally exacerbated by more frequent peeks, resulting in smaller sample sizes among published studies.

***Figure 2.** Exaggeration of effect sizes associated with repeated peeks.* *[![](https://catalogofbias.org/wp-content/uploads/sites/2/2026/12/Repeated_Peeks_Figure_2.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2026/12/Repeated_Peeks_Figure_2.png)*

## Preventive steps

Prespecified, preregistered and transparently reported research, in which a sample size sufficient to detect meaningful effects, a plan for interim analyses and specific rules for stopping data collection are clearly laid out, may reduce the risk of repeated peeks bias. Publications should report all planned analyses, including the number and timing of interim analyses, the stopping criteria and disclose any deviations from the analysis plan. If unplanned methodological decisions are informed by the data, the resulting analyses should be identified as exploratory or hypothesis-generating. Findings arising from such analyses may require confirmation in independent studies.

Appropriate statistical methods should also be prespecified and applied to account for repeated analyses, such as [group sequential methods and alpha-spending approaches](https://pmc.ncbi.nlm.nih.gov/articles/PMC10260346/?utm). Alternatively, appropriately specified [Bayesian methods](https://pubmed.ncbi.nlm.nih.gov/18087943/?utm) may be used.

In clinical trials, interim analyses may be undertaken by an independent data monitoring committee to minimise the influence of accumulating results on the conduct of the study.

### Cite as

 Catalogue of Bias Collaboration, Friedemann Smith, C., McFadden, E., Bankhead, CR. **Repeated peeks bias**. In: Catalogue of Bias. 2026.

### Related biases

[Data-dredging bias](https://catalogofbias.org/biases/data-dredging-bias/)
[Early stopping bias](https://catalogofbias.org/biases/early-stopping-bias/)
[Outcome reporting bias](https://catalogofbias.org/biases/outcome-reporting-bias/)

## Sources

Albers, C. The problem with unadjusted multiple and sequential statistical testing. *Nat Commun* 10, 1921 (2019). <https://doi.org/10.1038/s41467-019-09941-0>

Armitage, P., McPherson, C. K., & Rowe, B. C. (1969). Repeated Significance Tests on Accumulating Data. Journal of the Royal Statistical Society. Series A (General), 132(2), 235–244. <https://doi.org/10.2307/2343787>

Ciolino JD, Kaizer AM, Bonner LB. Guidance on interim analysis methods in clinical trials. J Clin Transl Sci. 2023 May 15;7(1):e124. doi: 10.1017/cts.2023.552. PMID: 37313374; PMCID: PMC10260346.

Guarino, KJ, Anderson, SF; The Consequences of Optional Stopping on the Research Literature. Collabra: Psychology 2 January 2025; 11 (1): 143711. doi: https://doi.org/10.1525/collabra.143711 <https://pmc.ncbi.nlm.nih.gov/articles/PMC11376104/>

Hartman JM, Forsen JW, Wallace MS, Neely JG. Tutorials in clinical research: Part IV: recognizing and controlling bias. Laryngoscope. 2002;112:23–31. 10.1097/00005537-200201000-00005

John, L.K., Loewenstein, G., and Prelec, D. (2012). Measuring the Prevalence of Questionable Research Practices With Incentives for Truth Telling. Psychological Science, 23(5), 524–532. <https://doi.org/10.1177/0956797611430953>

Li Zhu, Liyun Ni & Bin Yao (2011) Group Sequential Methods and Software

Applications, The American Statistician, 65:2, 127-135, DOI: 10.1198/tast.2011.10213

Sackett, D (1979). Bias in analytic research. J Chron Dis Vol. 32. pp. 51 to 63

Simmons, J. P., Nelson, L. D., & Simonsohn, U. (2011). False-Positive Psychology: Undisclosed Flexibility in Data Collection and Analysis Allows Presenting Anything as Significant: Undisclosed Flexibility in Data Collection and Analysis Allows Presenting Anything as Significant. *Psychological Science*, *22*(11), 1359-1366. <https://doi.org/10.1177/0956797611417632> (Original work published 2011)

Wagenmakers, EJ. A practical solution to the pervasive problems ofp values. Psychonomic Bulletin & Review 14, 779–804 (2007). <https://doi.org/10.3758/BF03194105>

Wagenmakers, EJ. A practical solution to the pervasive problems of*p* values. *Psychonomic Bulletin & Review* 14, 779–804 (2007). https://doi.org/10.3758/BF03194105

Warden, G. (2015). Definitions of Bias in Clinical Research. In: Parfrey, P., Barrett, B. (eds) Clinical Epidemiology. Methods in Molecular Biology, vol 1281. Humana Press, New York, NY. <https://doi.org/10.1007/978-1-4939-2428-8_3>

### PubMed feed
