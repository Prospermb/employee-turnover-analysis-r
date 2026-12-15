# employee-turnover-analysis-r

# Can an engagement survey predict employee turnover?

An R analysis of 300 employee records from a fictional company that lost about one in five employees in a year. It tests whether the company's engagement survey is reliable, whether engagement is linked to turnover, and which employee benefits go with higher engagement.

## Key findings

- **Lower engagement goes with higher turnover.** Each one-point increase on the 9-point engagement scale was associated with about 45% lower odds of leaving (odds ratio 0.55, 95% CI 0.40 to 0.76, p < .001).
- **Engagement can't pick out who will leave.** At a 50% cutoff, the model caught only 3 of the 64 employees who left.
- **Two of the eight survey questions didn't belong.** Supervisor support and overall job satisfaction barely related to the other six questions, and they measure something other than engagement.
- **Flexible work and the employee assistance program (EAP) were linked to higher engagement.** Both differences were about half a point. Teambuilding, the most widely used of the three, showed no clear link.

| Average engagement score | Predicted chance of leaving |
|---|---|
| 3 | 47% |
| 5 (about average) | 21% |
| 7 | 7% |

## Recommendations

1. **Use the survey as a group-level warning sign.** Falling scores in a team are worth investigating, but the score shouldn't be used to label individuals as likely to leave.
2. **Remove or separately report the two weak questions,** then improve the remaining six. Their reliability (Cronbach's alpha 0.68) is just under the usual 0.70 benchmark.
3. **Look at flexible work and the EAP before adding more teambuilding.** Pilot any expansion first, because this data can't show that the benefits caused the higher engagement.

## Benefits compared

| Benefit | Employees using it | Average engagement: with vs without | Difference | Cohen's d (95% CI) | p-value |
|---|---|---|---|---|---|
| Flexible work | 33% | 5.46 vs 4.92 | 0.54 | 0.62 (0.38 to 0.87) | < .001 |
| EAP | 44% | 5.36 vs 4.89 | 0.47 | 0.54 (0.30 to 0.77) | < .001 |
| Teambuilding | 76% | 5.13 vs 4.99 | 0.14 | 0.16 (-0.11 to 0.42) | .24 |

The flexible work and EAP differences are moderate in size. The teambuilding difference is small enough that it could be chance.

## Method

1. **Check the survey:** Cronbach's alpha and principal component analysis on all eight questions, then again on the six that were kept.
2. **Score engagement:** the average of those six questions for each employee.
3. **Model turnover:** logistic regression with engagement as the only predictor.
4. **Compare benefits:** independent-samples t-tests, with Cohen's d to show the size of each difference.

**Tools:** R, `psych`, `MBESS`

## Data

The dataset was supplied for a graduate course and isn't included here. It has 300 rows, one per employee, and no missing values.

| Column | Meaning |
|---|---|
| `Turnover` | Left the company: 1 = Yes, 2 = No |
| `Flexwork`, `EAP`, `Teambuilding` | Has or used the benefit: 1 = No, 2 = Yes |
| `Engagement1` to `Engagement8` | Survey answers from 1 (not at all) to 9 (very much so) |

`Turnover` is coded in the opposite direction to the other columns. The script sets "No" as the reference level so that the model predicts leaving, not staying.

## Limitations

- **The data is fictional.** The method carries over to real workforce data, but the numbers don't.
- **These are associations, not causes.** Engaged employees may be more likely to use a benefit in the first place.
- **Benefits were compared on engagement, not turnover.** The analysis doesn't show whether employees with these benefits were less likely to leave.
- **The model has one predictor.** Pay, tenure, role and manager weren't in the data.
- **It was tested on the same data used to build it,** so it could do worse on new employees.

## How to run it

1. Install R and the packages: `install.packages(c("psych", "MBESS"))`
2. Put a CSV with the columns above in the project folder and name it `finalAssignmentData.csv`.
3. Run `employee_turnover_analysis.R` from that folder.

## Credits

Group project for an MBA data analysis course at the University of Prince Edward Island, completed with two classmates. My contribution: TODO.ith two classmates. My contribution: TODO.
