# Immortal time bias | Catalog of Bias

# Immortal time bias

A distortion that modifies an association between an exposure and an outcome, caused when a cohort study is designed so that follow-up includes a period of time where participants in the exposed group cannot experience the outcome and are essentially ‘immortal’.

## Background

‘Immortal time’ is when participants of a cohort study cannot experience the outcome during some period of follow-up time. When immortal time is misclassified or excluded during analysis, immortal time bias leads to a biased association. This usually happens when researchers assign participants to treated or exposed groups by using information that is observed after the participant enters the study (after time-zero). This is common in pharmacoepidemiological studies where there is a delay in classifying participants as ‘treated’ until they fill their first prescription some time after entering the study. Because these participants must have survived (be alive or event-free) the time between entering the cohort and filling their first prescription, they are considered ‘immortal’ and contribute ‘immortal time’ to the treated group by design. Bias is introduced when this period of ‘immortality’ is misclassified or excluded during analysis, resulting in a distortion of observed effects in favour of the treatment (or exposure) under study by conferring a spurious survival advantage to the treated (or exposed) group (Figure 1).

[![](https://catalogofbias.org/wp-content/uploads/sites/2/2020/05/Screenshot-2020-05-16-at-15.59.38.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2020/05/Screenshot-2020-05-16-at-15.59.38.png)

**Figure 1.** The structure of immortal time bias

## Example

The earliest example of immortal time bias was recorded in 1972 by Gail in a study of heart transplantation.[1] Later, Suissa (2007) reviewed a selection of 20 examples in pharmacoepidemiology and more examples have surfaced since.[2]

To highlight one example, several observational studies reported that inhaled corticosteroids could effectively prevent readmission and mortality in patients previously hospitalised with COPD. In the original studies, immortal time bias was introduced because participants entered the cohort on the day they were discharged and were then assigned to the treated group if they filled a prescription for a corticosteroid within the first 90 days from discharge. By design, participants allocated to the treated group could not have died or been readmitted between the time of entering the cohort and the time of filling their first prescription. In effect, they contributed ‘immortal time’ to the treated group. The original studies misclassified this immortal person-time to the treated group (rather than the untreated group) and immortal time bias was induced (see Figure 2).[3]

[![](https://catalogofbias.org/wp-content/uploads/sites/2/2020/05/Screenshot-2020-05-16-at-16.02.28.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2020/05/Screenshot-2020-05-16-at-16.02.28.png)

[![](https://catalogofbias.org/wp-content/uploads/sites/2/2020/05/Screenshot-2020-05-16-at-16.04.47.png)](https://catalogofbias.org/wp-content/uploads/sites/2/2020/05/Screenshot-2020-05-16-at-16.04.47.png)

## Impact

In the corticosteroid example, by misclassifying immortal person-time to the treated group, the original studies produced a rate ratio of 0.66 in favour of the treated group. Suissa’s new analysis that correctly reclassified immortal person-time to the untreated group produced a rate ratio of 0.79.[3]

Immortal time bias can also reverse conclusions. For example, a cohort study showed that statins could reduce the risk of diabetes progression (adjusted hazard ratio 0.74, 95% CI 0.58 to 0.95). But in this study, they misclassified immortal time and used a naive time-fixed analysis. A proper time-dependent analysis that correctly classified immortal person-time to the untreated group reversed the effect and revealed that the hazard ratio was 1.97 (1.53 to 2.52). This reanalysis also showed that the magnitude of immortal-time bias increases as the duration of immortal time increases.[4]

## Preventive steps

The only way to prevent immortal time bias is by designing studies so that participants are assigned to exposure groups based on their data at time-zero, rather than their data after time-zero. In other words, assignment and time-zero must be aligned. If the study cannot be designed to avoid immortal time bias, then time-dependent analyses can be used to reduce its impact. These methods use person-time definitions to correctly classify participants who are in immortal-time into the unexposed group (rather than the exposed group).  Although these analyses can be useful, they cannot fully eliminate immortal time bias and they also run the risk of inducing other types of biases.

### Cite as

Catalogue of Bias Collaboration. Lee H, Nunan D. **Immortal time bias**. In: Catalogue of Bias 2020. https://catalogofbias.org/biases/immortaltimebias/

### Related biases

[Confounding](https://catalogofbias.org/biases/confounding/)
[Confounding by indication](https://catalogofbias.org/biases/confounding-by-indication/)
[Starting time bias](https://catalogofbias.org/biases/starting-time-bias/)

## Sources

1. Gail MH. Does cardiac transplantation prolong life?: A reassessment. *Ann Intern Med* 1972; **76**: 815–7.
2. Suissa S. Immortal time bias in observational studies of drug effects. *Pharmacoepidemiol Drug Saf* 2007; **16**: 241–9.
3. Suissa S. Effectiveness of inhaled corticosteroids in chronic obstructive pulmonary disease: Immortal time bias in observational studies. *Am J Respir Crit Care Med* 2003; **168**: 49–53.
4. Lévesque LE, Hanley JA, Kezouh A, Suissa S. Problem of immortal time bias in cohort studies: Example using statins for preventing progression of diabetes. *BMJ* 2010; **340**: 907–11.
5. Zhou Z, Rahme E, Abrahamowicz M, Pilote L. Survival bias associated with time-to-treatment initiation in drug effectiveness evaluation: A comparison of methods. *Am J Epidemiol* 2005; **162**: 1016–23.

### PubMed updates

The following link runs a relevant PubMed search in a new window:

[View more →](https://www.ncbi.nlm.nih.gov/pubmed?term=(Therapy%2FBroad%5Bfilter%5D)%20AND%20(immortal%20time%20bias))
