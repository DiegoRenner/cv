# LaTeX CV & PDF generating script

The PDFs in the repo should always be up to date. If they need to compiled for any reason anyways that can be done as follows:

## Usage

Clone this repository and mak the PDF generating script executable:

```
clone git@github.com:DiegoRenner/CV.git 
cd CV 
chmod +x generate_PDFs.sh
```

Now the PDFs can be generated using the script as described below:

```
./generate_PDFs.sh [OPTION]
```

This script generates the dark and light themed CV PDFs according to the arguments. If no arguments are passed both versions are generated.\

\-l, --light Generate CV with light theme. \
\-d, --dark Generate CV with dark theme. \
\-h, --help Disaply this message.

## Publications

The publication list is not typed into `cv.tex`. It is read from `publications.bib` and laid out by `publications-setup.tex`: every `@article` is printed under "Journal articles" and every `@online` under "Preprints", newest first, with the name set in `\cvOwnerFamily` in bold.

`publications.bib` is meant to be the automatic export of a Zotero collection: with the Better BibTeX plugin, right-click the collection, "Export Collection", format "Better BibLaTeX", tick "Keep updated" and save over `publications.bib`. After that, add or change papers in Zotero and regenerate the PDFs.

The build uses `bibtex`, which `latexmk` runs by itself. Where `biber` is installed, `backend=biber` in `publications-setup.tex` is a one-word switch.

## License

Format is MIT but all the data is owned by Diego Renner.

## Acknowledgments

* To [@sb2nov](https://github.com/sb2nov/) for the initial code!
* And to others contributors listed [here](https://github.com/sb2nov/resume/graphs/contributors)