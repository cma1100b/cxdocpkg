<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Package `cxtrace`: traceability items

Traceability items (requirements, and in the future use cases, test cases,
test results and analysis validations) defined **apart from the document
that prints them**. Each item usually lives in its own file and only stores
its data; the document decides where and what to print. The same item can
then be used in several documents.

Only requirements are implemented so far. It works with any class.

```text
reqs.tex        document: inputs the requirements and prints them
reqs/
    REQ-001.tex
    REQ-002.tex
```

See [`examples/cxtrace.tex`](../../examples/cxtrace.tex) and
[`examples/reqs/`](../../examples/reqs/) for a complete example.

## Defining a requirement

```latex
% reqs/REQ-002.tex: stores the requirement, prints nothing
\begin{requirement}{REQ-002}
        \name{PDF output}
        \type{Functional}
        \priority{High}
        \precedence{REQ-001, REQ-004}

        The system shall produce every document as a PDF file.
\end{requirement}
```

The argument is the ID. The fields go at the **start** of the environment,
in any order; everything after them is the description, which can have
several paragraphs. All the fields are optional, but a requirement without
`\name` gives a warning.

| Field                     | Content                                        |
| ------------------------- | ---------------------------------------------- |
| `\name{…}`                | Short name                                     |
| `\type{…}`                | Free text, e.g. `Functional`                   |
| `\priority{…}`            | Free text, e.g. `High` or `Must`               |
| `\precedence{<id>, <id>}` | IDs of the requirements it derives from        |

The field commands only exist inside the environment. A field written after
the description gives an error.

## Printing

```latex
\usepackage{cxtrace}
\input{reqs/REQ-001}   % in the preamble or the document
\input{reqs/REQ-002}

\begin{document}
\listofrequirements
\printrequirements
As stated in \ref{REQ-002}, ...
Table~\ref{tab:reqs} lists the requirements.
\requirementstable[System requirements][tab:reqs]
```

| Command                                  | Result                                       |
| ---------------------------------------- | -------------------------------------------- |
| `\printrequirement{<id>}`                | The requirement block, where it is called    |
| `\printrequirements`                     | Every requirement block, in definition order |
| `\listofrequirements`                    | Unnumbered section with a summary table      |
| `\requirementstable[<caption>][<label>]` | The summary table as a numbered table        |
| `\ref{<id>}`, `\pageref`                 | Standard references to a printed requirement |

- The block is a table as wide as the line, so it also works in two-column
  mode. Empty fields are not printed.
- The summary table lists every defined requirement (ID, name, type and
  priority). `\listofrequirements` prints it in its own unnumbered section,
  like `\listoffigures`; `\requirementstable` prints it as one more table,
  with a numbered caption (`Requirements` by default), which appears in
  `\listoftables` and can be referenced with the optional label. Like any
  `longtable`, it can span several pages, repeating the header, but cannot
  be used in two-column mode.
- Printing a requirement creates a label named after its ID, so `\ref` and
  `\pageref` work as usual. Print each requirement once per document, and
  do not use its ID as another label.
- In the precedence row and the summary table, IDs link to their block if
  the requirement is printed in the document, and are plain text otherwise
  (e.g. a requirement that derives from one in another document).

## Checks

| Situation                                   | Result             |
| ------------------------------------------- | ------------------ |
| Two requirements with the same ID           | Error              |
| A field after the description               | Error              |
| A requirement without `\name`               | Warning            |
| A precedence that is not defined            | Warning at the end |
| `\printrequirement` of an undefined ID      | Warning            |

## Labels

The labels can be redefined, e.g. to translate them:

| Command                       | Default                |
| ----------------------------- | ---------------------- |
| `\listrequirementname`        | `List of requirements` |
| `\requirementstablename`      | `Requirements`         |
| `\requirementidname`          | `ID`                   |
| `\requirementnamename`        | `Name`                 |
| `\requirementtypename`        | `Type`                 |
| `\requirementpriorityname`    | `Priority`             |
| `\requirementdescriptionname` | `Description`          |
| `\requirementprecedencename`  | `Precedence`           |

## Limitations

- The description is read as an argument, so it cannot contain `verbatim`
  or `\verb`.
- IDs cannot contain spaces.
