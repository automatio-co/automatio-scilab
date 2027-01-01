# Automatio for Scilab

Looks things up on the web from Scilab. `automatio_ask` answers a question with text and links; `automatio_table` returns values as a matrix, with notes on the pages they come from.

A large language model at [automatio.ai](https://automatio.ai) writes the answers. It can be wrong: check the sources before you build on a value.

```scilab
[values, notes] = automatio_table("Thermal conductivity of pure copper, aluminium, iron and titanium at 25 degrees Celsius", ["material", "W/(m K)"]);
k = strtod(values(:, 2));
bar(k);
```

![The values as a bar chart](docs/chart.png)

`values` and the first lines of `notes` from the run behind this picture:

```
  "copper"     "400"
  "aluminium"  "235"
  "iron"       "80"
  "titanium"   "21.9"

All four values are confirmed on WebElements element pages, whose data notes state "Values are given at 25 °C" in W·m⁻¹·K⁻¹.
```

## Install

Needs Scilab 2026.1 or later.

1. Take the source archive from the [releases](https://github.com/automatio-co/automatio-scilab/releases) and unpack it.
2. In Scilab: `exec("automatio-1.0.0/builder.sce"); exec("automatio-1.0.0/loader.sce");`
3. Make an API key at [automatio.ai](https://automatio.ai) under Integrations, API keys, switch on agent runs for it, and keep it in Scilab once: `automatio_key("your key");`

An account is free to start, with 1,000 credits and no card; paid plans start at $18 a month. Each call uses credits.

## Functions

| | |
| --- | --- |
| `answer = automatio_ask(question, about, seconds)` | Text as a column of lines. `about` is optional: a text the question is about, for example an error message. |
| `[values, notes] = automatio_table(question, columns, seconds)` | A matrix of strings with one column for each name in `columns`; an empty string where nothing was found. |
| `isSet = automatio_key(key)` | Keeps the key in the file `automatio.key` in `SCIHOME`, readable only by you on Linux and macOS. The variable `AUTOMATIO_API_KEY` of the system goes before it. |

Both functions wait for the answer, from some seconds to a few minutes and 900 seconds at most; `seconds` changes that. Only the text you pass is sent, never variables or files. `help automatio_table` shows the page in Scilab, and there is a demo under Applications, Demonstrations.

## Tests

On every change the toolbox is built and loaded in Scilab 2026.1.0 and 2027.0.0 on Linux, in the window and in the console without graphics, and both functions are called. A small program in `ci/` plays automatio.ai there and gives back answers the real agent wrote. `test_run(pwd())` runs the unit test.

Not tested: Windows and macOS.

## Licence

MIT. Questions: support@automatio.ai or an issue here.
