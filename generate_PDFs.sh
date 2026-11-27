#!/bin/bash

usage() {
	echo "usage: ./generate_pdfs.sh [OPTION]"
	echo ""
	echo "This script generates the dark and light themed CV PDFs according to the arguments."
   	echo "If no arguments are passed both versions are generated."
	echo ""
	echo "-l, --light	Generate CV with light theme."
	echo "-d, --dark	Generate CV with dark theme."
	echo "-h, --help	Disaply this message."
}

# The publication list is the Zotero collection below, exported by the Better BibTeX plugin.
# When Zotero is running on this machine the list is fetched before every build;
# when it is not, the committed publications.bib is used as it is.
ZOTERO=http://127.0.0.1:23119
ZOTERO_COLLECTION="My publications"

refresh_publications() {
	if ! curl -sf -m 5 -o /dev/null "$ZOTERO/connector/ping"; then
		echo "Zotero is not running: using the committed publications.bib."
		return
	fi
	local tmp
	tmp=$(mktemp)
	if curl -sf -m 30 -o "$tmp" "$ZOTERO/better-bibtex/export/collection?/1/${ZOTERO_COLLECTION// /%20}.biblatex" \
		&& grep -q '^@' "$tmp"; then
		if cmp -s "$tmp" publications.bib; then
			echo "publications.bib matches the Zotero collection \"$ZOTERO_COLLECTION\"."
		else
			cp "$tmp" publications.bib
			echo "publications.bib refreshed from the Zotero collection \"$ZOTERO_COLLECTION\"."
		fi
	else
		echo "WARNING: Zotero is running but the collection \"$ZOTERO_COLLECTION\" could not be exported: using the committed publications.bib." >&2
	fi
	rm -f "$tmp"
}

case " $* " in
	*" -h "*|*" --help "*) ;;
	*) refresh_publications ;;
esac

if [ $# -ne 0 ] 
then
	while :; do
		case $1 in 
			-l|--light)
				echo "Generating CV with light theme."
				latexmk -pdf -outdir=aux -auxdir=aux -jobname=light cv.tex > /dev/null 2>&1
				mv aux/light.pdf .
				;;
			-d|--dark)
				echo "Generating CV with dark theme."
				latexmk -pdf -outdir=aux -auxdir=aux -jobname=dark cv.tex > /dev/null 2>&1
				mv aux/dark.pdf .
				;;
			-h|--help)
				usage
				exit
				;;
			--)
				shift
				break
				;;
			-?*)
				echo "Unknown option.";
				;;
			*)
				break
		esac
		shift
	done
# getopts variant
#	while getopts "ld" opt; do
#		case $opt in
#			l)
#				echo "Generating CV with light theme."
#				latexmk -pdf -outdir=aux -auxdir=aux -jobname=light CV.tex > /dev/null 2>&1
#				mv aux/light.pdf .
#				;;
#			d)
#				echo "Generating CV with dark theme."
#				latexmk -pdf -outdir=aux -auxdir=aux -jobname=dark CV.tex > /dev/null 2>&1
#				mv aux/dark.pdf .
#				;;
#			\?)
#				echo "Invalid option: -$OPTARG" >&2
#				exit 1
#				;;
#		esac
#	done
else
			echo "Generating CV with light theme."
			latexmk -pdf -outdir=aux -auxdir=aux -jobname=light cv.tex > /dev/null 2>&1
			echo "Generating CV with dark theme."
			latexmk -pdf -outdir=aux -auxdir=aux -jobname=dark cv.tex > /dev/null 2>&1
			mv aux/light.pdf .
			mv aux/dark.pdf .
fi

echo "Removing auxiliary files."
rm -rf aux
echo "Done."
