#! /bin/sh
# Script to build the www.openmicroscopy.org website using Docker

set -e
set -u

docker pull jekyll/builder:pages
docker run --rm -v $PWD:/srv/jekyll -eJEKYLL_UID=$UID jekyll/builder:pages jekyll build --config _config.yml,_prod.yml
# Report 4xx status codes except 429 errors (Too Many Requests)
# typically sent by GitHub while linkchecking the downloads
docker run --rm -v $(pwd)/_site:/site jekyll/builder:pages /usr/gem/bin/htmlproofer /site --only_4xx --ignore-status-codes "429" --ignore-files "/site/minutes/,/minutes/,/site/2014/,/site/2018/,/site/citing-ome/,/site/teams/,/site/about/" --ignore-urls "/orcid.org/,/cci02.liv.ac.uk/,/www.actelion.com/,/www.icr.ac.uk/,/medium.com/pangeo/,/creativecommons.org/licenses/,/www.broadinstitute.org/,/java.com/en/download/help/java_6.html/,/columbia.edu/,/en.cppreference.com/,/eurobioimaging.eu/,/github.com/openmicroscopy/openmicroscopy/commit/,/icm-institute.org/wp-content/,/figure.openmicroscopy.org/demo/,/fosstodon.org/,/mpinat.mpg.de/,/loci.wisc.edu/,/www.novartis.com/,/www.gu.se/,/www.imba.oeaw.ac.at/,/www.timeanddate.com/,/stri.si.edu/,/www.fas.harvard.edu/,/perkinelmer.com/,/twitter.com/,/www.stowers.org/,/biovisioncenter.uzh.ch/,/www.nih.gov/,/www.dundee.ac.uk/locations/national-phenotypic-screening-centre-npsc/,/trello.com/,/mayachitra.com/,/gnu.org/,/www.vanderbilt.edu/,/github.com/ome/data_repo_config/,/github.com/openmicroscopy/design/,/www.alleninstitute.org/,/www.linkedin.com/,/alleninstitute.org/,/www.mediacy.com/,/scholar.harvard.edu/,/monash.edu/,/micronoxford.com/,/upf.edu/,/scientifica.uk.com/,/livingobjects.ebi.ac.uk/,/biorxiv.org/,/openmicroscopy.org/events/ome-community-meeting-2024/,/meded.hms.harvard.edu/,/www.astrazeneca.com/,/loc.gov/,/royalsocietypublishing.org/,/science.1082602/,/www.softwarecollections.org/,/zenodo.org/,/www.facebook.com/openmicroscopy/,/sourceforge.net/p/icu/mailman/message/35232691/,/www.mathworks.com/,/www.imim.cat/,/www.vrtx.com/,/www.elixir-europe.org/,/www.w3.org/TR/SVG/coords.html#TransformAttribute/,/www.mail-archive.com/tiff@lists.osgeo.org/msg00421.html/,/www.w3.org/TR/referrer-policy/#referrer-policies/" --no-enforce-https --allow-missing-href --typhoeus='{"headers" : {"User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Brave Chrome/91.0.4472.164 Safari/537.36"}}'

# Test file existence
echo "Checking Schemas existence"
test -f _site/Schemas/OME/2016-06/ome.xsd
echo "Checking meeting minutes existence"
test -f _site/minutes/README.md
